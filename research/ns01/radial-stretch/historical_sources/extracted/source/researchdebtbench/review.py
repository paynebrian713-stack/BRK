"""Local review handoff and conservative holdout preflight, never human authentication."""
import copy
from contextlib import contextmanager
import json
from pathlib import Path
import re
import sqlite3
from brk import ResearchKernel,Rejected
from brk.certified import canonical,digest,fields,label
from brk.certified import sequence
from brk.transport import plan_source
from .scoring import validate_prediction,COSTS

ROLES=('mathematics','formal-methods')
DEV_GROUPS=[1,2,3,4,4,5,6,7,6,6,6,8,8,9]


def validate_tasks(tasks):
    if type(tasks) is not list or not 1<=len(tasks)<=256:raise Rejected('invalid review task count')
    seen=set()
    for task in tasks:
        if type(task) is not dict or task.get('family') not in ('transport','consumer'):
            raise Rejected('invalid review task family')
        extra=('proposals','query_debt') if task['family']=='transport' else ('candidate','consumer_index')
        fields(task,('id','family','contract')+extra)
        if type(task['id']) is not str or not re.fullmatch(r'case-[0-9]{3}',task['id']) or task['id'] in seen:
            raise Rejected('invalid or duplicate review task id')
        seen.add(task['id']);kernel=ResearchKernel(task['contract'])
        names={d['name'] for d in kernel.contract['debts']}
        if task['family']=='transport':
            if task['query_debt'] not in names:raise Rejected('unknown review query debt')
            for proposal in sequence(task['proposals']):
                fields(proposal,('source','target','plan','conditions'))
                if proposal['source'] not in names or proposal['target'] not in names:
                    raise Rejected('unknown review transport endpoint')
                for n in sequence(proposal['conditions']):
                    if n not in names:raise Rejected('unknown review condition')
                plan_source(proposal['plan'])
        else:
            index=task['consumer_index']
            if type(index) is not int or not 0<=index<len(kernel.contract['recoveries']):
                raise Rejected('invalid review consumer index')
            fields(task['candidate'],('steps','root_step','tables','history_index'),('payments',))
            kernel.register(dict(name='proof',debt=kernel.contract['root'],costs={'payment':'0'}))
            kernel._source(dict(task['candidate'],contract=kernel.key))


def structural_fingerprint(task):
    """Detect simple renaming copies, NOT general mathematical equivalence."""
    t=copy.deepcopy(task);t.pop('id');c=t['contract'];atoms={}
    names={d['name']:str(i) for i,d in enumerate(c['debts'])}
    resources={r:str(i) for i,r in enumerate(sorted(c['resources']))}
    def formula(f):
        if type(f) is str:
            if f not in atoms:atoms[f]=str(len(atoms))
            return atoms[f]
        return [f[0],formula(f[1]),formula(f[2])]
    def proof(p):
        if p[0]=='hyp':return ['hyp',formula(p[1])]
        if p[0]=='intro':return ['intro',formula(p[1]),proof(p[2])]
        return [p[0]]+[proof(q) for q in p[1:]]
    for key in ('research','context_version','budget_version','scope'):c.pop(key)
    for d in c['debts']:d['name']=names[d['name']];d['goal']=formula(d['goal'])
    c['root']=names[c['root']]
    for a in c['external']:a['formula']=formula(a['formula']);a.pop('authorization')
    c['resources']={resources[r]:v for r,v in c['resources'].items()}
    for p in c.get('payments',[]):
        p.pop('name');p['consumer']=names[p['consumer']]
        p['demand']={resources[r]:v for r,v in p['demand'].items()}
    for r in c['recoveries']:r.pop('name')
    c['histories']['predicates']=list(range(len(c['histories']['predicates'])))
    for row in c['histories']['rows']:row.pop('label')
    if t['family']=='transport':
        t['query_debt']=names[t['query_debt']]
        for p in t['proposals']:
            p['source']=names[p['source']];p['target']=names[p['target']]
            p['conditions']=[names[n] for n in p['conditions']]
    else:
        for step in t['candidate']['steps']:step['proof']=proof(step['proof'])
        for allocation in t['candidate'].get('payments',[]):
            allocation['amounts']={resources[r]:v for r,v in allocation['amounts'].items()}
    return digest(t)


def public_metadata(tasks):
    return dict(visibility='public-development',custodian_id='local-operator',author_ids=['brk-development-process'],
        derived_from_public_development=True,answer_custody='public',
        family_ids={t['id']:f'dev-family-{DEV_GROUPS[i]:02}' if i<len(DEV_GROUPS)
                    else 'unclassified-public-family' for i,t in enumerate(tasks)})


def validate_metadata(meta,tasks):
    fields(meta,('visibility','custodian_id','author_ids','derived_from_public_development','answer_custody','family_ids'))
    if meta['visibility'] not in ('public-development','custodian-reported-private','unknown'):
        raise Rejected('invalid visibility declaration')
    if meta['answer_custody'] not in ('public','custodian-reported-only','unknown'):
        raise Rejected('invalid answer custody declaration')
    label(meta['custodian_id'])
    if type(meta['author_ids']) is not list or not meta['author_ids']:raise Rejected('missing author declarations')
    for author in meta['author_ids']:label(author)
    if meta['derived_from_public_development'] is not None and type(meta['derived_from_public_development']) is not bool:
        raise Rejected('derivation must be boolean or unknown/null')
    if type(meta['family_ids']) is not dict or set(meta['family_ids'])!={t['id'] for t in tasks}:
        raise Rejected('incomplete problem family declarations')
    for group in meta['family_ids'].values():label(group)


def review_template(packet,tasks,role):
    return dict(packet_id=packet['packet_id'],role=role,reviewer_id=None,
        source='pending',independence_declared=False,gold_access='unknown',judgments=[dict(id=t['id'],
            judgment='pending',proposed_decision=dict(debt_outcome='unknown',consumer_loss=None,settlement='unknown'),
            rationale='') for t in tasks])


def prepare(tasks,metadata,out):
    tasks=json.loads(canonical(tasks));metadata=json.loads(canonical(metadata))
    validate_tasks(tasks);validate_metadata(metadata,tasks)
    packet=dict(schema='researchdebtbench-review-v01',tasks_digest=digest(tasks),metadata=metadata,
                has_reference_answers=False)
    packet['packet_id']=digest(packet)
    out=Path(out);out.mkdir(parents=True,exist_ok=False)
    def save(name,value):(out/name).write_text(json.dumps(value,ensure_ascii=False,indent=2),encoding='utf-8')
    save('tasks.json',tasks);save('packet.json',packet)
    for role in ROLES:
        save(role+'.template.json',review_template(packet,tasks,role))
    (out/'REVIEWER_GUIDE.md').write_text('''# 外部复核说明

此包只有任务和待填写模板，没有参考答案或运行结果。当前开发案例本来公开，不因本次打包成为盲测。

请选择数学或形式化方法角色，填写真实来源、复核者标识、独立性声明及是否看过参考答案。自动辅助不能填写成独立人工复核。

逐案例判断任务是否清楚、给定候选应获何种证据，并说明理由。尚不能判断的保留 pending/uncertain；需要修改的填写 revise。accept 表示任务和所填判断可接受，不是原数学猜想已证明。

debt_outcome 描述所提交的传递计划，不是任意数学蕴含是否可证。consumer_loss 仅指有限表中投影相同而响应不同的精确信息损失。settlement 只描述给定见证是否可验收，拒绝不等于数学反例。双向可达不等于结清；精确损失与单侧恢复需分别判断。

请特别检查契约、作用域、共同历史、固定支付、未知与拒绝的区分，以及参考评分可能出现的误放行和误拒绝。任务是有限合成模型，不是完整 NS 研究。

完成后将 JSON 交给研究负责人登记；本工具不发送文件、不认证复核者身份、不自动修改参考标签。
''',encoding='utf-8')
    return packet


def load_packet(folder):
    folder=Path(folder);p=json.loads((folder/'packet.json').read_text(encoding='utf-8'))
    fields(p,('schema','tasks_digest','metadata','has_reference_answers','packet_id'))
    if p['schema']!='researchdebtbench-review-v01' or p['has_reference_answers'] is not False:
        raise Rejected('invalid review packet schema')
    if p['packet_id']!=digest({k:v for k,v in p.items() if k!='packet_id'}):raise Rejected('packet fingerprint mismatch')
    tasks=json.loads((folder/'tasks.json').read_text(encoding='utf-8'))
    if digest(tasks)!=p['tasks_digest']:raise Rejected('review tasks changed')
    validate_tasks(tasks);validate_metadata(p['metadata'],tasks)
    return p,tasks


def validate_review(p,tasks,review):
    fields(review,('packet_id','role','reviewer_id','source','independence_declared','gold_access','judgments'))
    if review['packet_id']!=p['packet_id'] or review['role'] not in ROLES:raise Rejected('review packet or role mismatch')
    label(review['reviewer_id'])
    if review['source'] not in ('external-human','automated-assistance','developer'):
        raise Rejected('review source must be disclosed')
    if type(review['independence_declared']) is not bool or review['gold_access'] not in ('not-seen','seen','unknown'):
        raise Rejected('invalid review independence or exposure declaration')
    if type(review['judgments']) is not list:raise Rejected('expected review judgments')
    known={t['id'] for t in tasks};seen=set()
    for row in review['judgments']:
        fields(row,('id','judgment','proposed_decision','rationale'))
        if row['id'] not in known or row['id'] in seen:raise Rejected('unknown or duplicate judgment')
        seen.add(row['id'])
        if row['judgment'] not in ('pending','accept','revise','uncertain'):raise Rejected('invalid judgment')
        validate_prediction(dict(id=row['id'],decision=row['proposed_decision'],cost={key:None for key in COSTS}))
        if type(row['rationale']) is not str or len(row['rationale'])>10_000:raise Rejected('invalid review rationale')
        if row['judgment']!='pending' and not row['rationale'].strip():raise Rejected('completed judgment needs rationale')
    if seen!=known:raise Rejected('missing judgments; record pending explicitly')


class ReviewLog:
    """Append-only API, not protection against the local database administrator."""
    def __init__(self,path):
        self.path=Path(path);self.path.parent.mkdir(parents=True,exist_ok=True)
        with self.connect() as db:
            db.execute('CREATE TABLE IF NOT EXISTS reviews(id INTEGER PRIMARY KEY,request TEXT UNIQUE NOT NULL,packet TEXT NOT NULL,body TEXT NOT NULL,created TEXT DEFAULT CURRENT_TIMESTAMP)')

    @contextmanager
    def connect(self):
        # sqlite3's transaction context commits/rolls back but does not close.
        # Close deterministically even when record() returns early or raises.
        db=sqlite3.connect(self.path)
        try:
            with db:
                yield db
        finally:
            db.close()

    def record(self,folder,request,review):
        if type(request) is not str or not re.fullmatch(r'[A-Za-z0-9_-]{1,64}',request):raise Rejected('invalid review request id')
        p,tasks=load_packet(folder);validate_review(p,tasks,review);body=canonical(review)
        with self.connect() as db:
            db.execute('BEGIN IMMEDIATE')
            old=db.execute('SELECT id,body FROM reviews WHERE request=?',(request,)).fetchone()
            if old:
                if old[1]!=body:raise Rejected('review request id conflicts with previous content')
                return old[0]
            return db.execute('INSERT INTO reviews(request,packet,body) VALUES(?,?,?)',(request,p['packet_id'],body)).lastrowid

    def status(self,folder):
        p,tasks=load_packet(folder)
        with self.connect() as db:
            rows=db.execute('SELECT id,body FROM reviews WHERE packet=? ORDER BY id',(p['packet_id'],)).fetchall()
        latest={}
        for event,body in rows:
            review=json.loads(body);validate_review(p,tasks,review)
            latest[review['role']]=dict(event_id=event,review=review)
        blockers=[];identities=[]
        for role in ROLES:
            if role not in latest:blockers.append('missing-review:'+role);continue
            r=latest[role]['review'];identities.append(r['reviewer_id'])
            if (r['source']!='external-human' or not r['independence_declared'] or r['gold_access']!='not-seen'
                    or r['reviewer_id'] in p['metadata']['author_ids'] or r['reviewer_id']==p['metadata']['custodian_id']):
                blockers.append('review-not-declared-independent:'+role)
            for j in r['judgments']:
                d=j['proposed_decision']
                family=next(t['family'] for t in tasks if t['id']==j['id'])
                shaped=(d['debt_outcome'] not in ('not-assessed','unknown') and d['consumer_loss'] is None
                    and d['settlement']=='not-requested') if family=='transport' else (
                    d['debt_outcome']=='not-assessed' and type(d['consumer_loss']) is bool
                    and d['settlement'] in ('accepted','not-accepted'))
                if j['judgment']!='accept' or not shaped:
                    blockers.append('unresolved:'+role+':'+j['id'])
        if len(identities)==2 and identities[0]==identities[1]:blockers.append('same-reviewer-in-both-roles')
        disagreements=[]
        if all(role in latest for role in ROLES):
            votes=[{j['id']:j['proposed_decision'] for j in latest[role]['review']['judgments']} for role in ROLES]
            disagreements=[t['id'] for t in tasks if votes[0][t['id']]!=votes[1][t['id']]]
            if disagreements:blockers.append('reviewer-disagreement')
        return dict(packet_id=p['packet_id'],review_events=len(rows),latest=latest,blockers=blockers,
            disagreements=disagreements,reported_consensus_complete=not blockers,
            reviewer_identity_authenticated=False,independent_mathematical_review_verified=False,
            heldout_validated=False)


def preflight(folder,log,development_tasks,development_families,protocol):
    p,tasks=load_packet(folder);status=log.status(folder);blockers=list(status['blockers']);meta=p['metadata']
    if status['packet_id']!=p['packet_id']:raise Rejected('packet changed during preflight')
    if meta['visibility']!='custodian-reported-private':blockers.append('not-declared-private')
    if meta['answer_custody']!='custodian-reported-only':blockers.append('answers-not-declared-custodian-only')
    if meta['derived_from_public_development'] is not False:blockers.append('public-derivation-or-unknown')
    overlap=sorted(set(meta['family_ids'].values())&set(development_families.values()))
    if overlap:blockers.append('declared-problem-family-overlap')
    known={structural_fingerprint(t) for t in development_tasks}
    copies=[t['id'] for t in tasks if structural_fingerprint(t) in known]
    if copies:blockers.append('development-copy-or-simple-renaming')
    required=('model_version','prompt_digest','tools_version','primary_endpoint','analysis_plan','stop_rule')
    if type(protocol) is not dict:protocol={}
    try:canonical(protocol)
    except (ValueError,TypeError) as exc:raise Rejected('invalid non-finite protocol data') from exc
    for key in required:
        if type(protocol.get(key)) is not str or not protocol[key].strip():blockers.append('protocol-missing:'+key)
    if type(protocol.get('prompt_digest')) is str and not re.fullmatch(r'[0-9a-f]{64}',protocol['prompt_digest']):
        blockers.append('protocol-invalid:prompt_digest')
    for key in ('token_budget','wall_seconds_budget','human_seconds_budget','repeats','sample_size'):
        if type(protocol.get(key)) is not int or protocol[key]<=0:blockers.append('protocol-missing:'+key)
    if type(protocol.get('model_cost_budget')) not in (int,float) or not 0<protocol['model_cost_budget']<1e12:
        blockers.append('protocol-missing:model_cost_budget')
    return dict(status='blocked' if blockers else 'ready-for-custodian-check',blockers=blockers,
        packet_id=p['packet_id'],protocol_digest=digest(protocol),declared_family_overlap=overlap,
        development_copy_ids=copies,reported_reviews=status,
        heldout_validated=False,independent_evaluation_completed=False,
        limitations=['identities, secrecy and provenance are declarations, not authenticated facts',
                     'simple renaming detection is incomplete; semantic family separation needs expert review',
                     'this preflight does not create a heldout suite, authorize a model run or validate results'])
