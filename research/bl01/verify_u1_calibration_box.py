"""Exact rational/Decimal sufficient-box audit for the unchanged PR183 table.
An inconclusive result is not a counterexample or a device-safety verdict.
"""
from fractions import Fraction as F
from decimal import Decimal as D, getcontext
from pathlib import Path
import json, math
getcontext().prec=70
def dec(x):return D(x.numerator)/D(x.denominator)
def expbox(x):
    value=dec(x).exp();guard=D('1e-35')
    return F(value-guard),F(value+guard)
def sinhbox(x):
    lo,hi=expbox(x);ml,mh=expbox(-x)
    return (lo-mh)/2,(hi-ml)/2

DEFAULT={'a_radius':F(1,1000),'epsilon_radius':F(1,10000),
         'nu_radius':F(1,1000),'frequency_radius':F(1,1000),
         'variance_radius':F(1,100000),'cov2_radius':F(1,10**7),
         'cov4_radius':F(1,10**8)}

def audit(radii):
    al,au=F(1,2)-radii['a_radius'],F(1,2)+radii['a_radius']
    el,eu=F(1,16)-radii['epsilon_radius'],F(1,16)+radii['epsilon_radius']
    hl,hu=1-2*eu,1-2*el
    nl,nu=F(1,2)-radii['nu_radius'],F(1,2)+radii['nu_radius']
    ll,lu=1-radii['frequency_radius'],1+radii['frequency_radius']
    vl,vh=F(9,100)-radii['variance_radius'],F(91,1000)+radii['variance_radius']
    c2l,c2u=F(15329,10**7)-radii['cov2_radius'],F(15628,10**7)+radii['cov2_radius']
    c4l=F(1544,10**7)-radii['cov4_radius']
    if not (0<al<=au<1 and 0<=el<=eu<F(1,2) and 0<nl<=nu<1 and 0<ll<=lu and 0<vl<vh and 0<c2l<c2u and c4l>0):
        return {'status':'outside_hypotheses'}
    xl,xu=c2l/vh,c2u/vl;yl=c4l/vh;yu=xu/4;zu=xu/50
    rho=au*hu*hu;gl,gu=1-au*au,1-al*al
    sig2=nu*nu*(1-expbox(-2*lu*lu)[0])/2
    if not (xu<F(1,50) and yu<F(1,200) and nu*nu<1-F(36,49) and sig2<F(1,9) and rho<1):
        return {'status':'outside_hypotheses'}
    M=gu/(3*(1-rho));E=rho*M/(7*(1-rho))
    kA=hu**3*M*M*F(9,4)
    kB=hl**2*(gl*nl*nl*expbox(-lu*lu)[0]*ll*ll-E*F(33,96))
    dc=F(7,12)*nu*nu*lu
    crest=hu*rho*(M*F(33,32)*(dc*xu*yu/3+nu*lu*zu)+M/3*(F(4,15)*xu)**3)
    lead_l=-hu*gu*nu*nu*expbox(-ll*ll)[1]*sinhbox(lu*lu*xu)[1]
    lead_u=-hl*gl*nl*nl*expbox(-lu*lu)[0]*sinhbox(ll*ll*xl)[0]
    Clo,Chi=lead_l-crest,lead_u+crest
    Bhi=-kB*yl;Aabs=kA*xu
    p,q=-F(3,50000),-F(517,500000)
    Cerr=max(abs(Clo-q),abs(Chi-q))
    margin=2*abs(p)*(-Bhi-abs(q)*Aabs)-p*p-Cerr*Cerr
    # Every actual residual rotation remains a function of its local X_j.
    delta24=nu**51/(2*(1-nu*nu))
    pulse=F(1,10**12)
    eta=F(1,10**10);score=F(1,10**11)
    penalty=24*(delta24+pulse)/(1-au)+4*eta+eta*eta+8*score
    final=margin-penalty
    return {'status':'certified_positive' if final>0 else 'inconclusive',
            'ideal_margin':margin,'combined_margin':final,'penalty':penalty,
            'A_abs_upper':Aabs,'B_upper':Bhi,'C_lower':Clo,'C_upper':Chi,
            'mu_norm_bound':M,'mu_linear_residual_bound':E,
            'c_chaos_tail_bound':crest,'local_rotation_error':pulse,
            'report_error':eta,'score_initial_trace_error':score,
            'delta24_max':delta24,'memory_contraction_ceiling':au,
            'variance_interval':[vl,vh],'x_interval':[xl,xu]}

def serial(obj):
    if isinstance(obj,F):return {'rational':str(obj),'approx':float(obj)}
    if isinstance(obj,dict):return {k:serial(v) for k,v in obj.items()}
    if isinstance(obj,list):return [serial(v) for v in obj]
    return obj

root=audit(DEFAULT)
assert root['status']=='certified_positive'
assert root['combined_margin']>F(1,10**9)
assert audit({key:F(0) for key in DEFAULT})['combined_margin']>F(1,10**9)
stress=[]
for factor in (F(1,2),F(1),F(2),F(5)):
    result=audit({key:factor*value for key,value in DEFAULT.items()})
    stress.append({'radii_factor':factor,'result':result})

# Temperature example: beta in [2*pi-1/20000,2*pi+1/20000].
db=F(1,20000)
# beta>=6, beta<=7 and distances<=3 or<=5.
dc2=F(15628,10**7)*(expbox(F(11,21)*db)[1]-1)
dc4=F(15717,10**8)*(expbox(F(55,63)*db)[1]-1)
dv=F(1,4)/36*db  # ||f||_2^2 <= e^-2 < 1/4.
assert dc2<DEFAULT['cov2_radius'] and dc4<DEFAULT['cov4_radius'] and dv<DEFAULT['variance_radius']
assert sum((F(800,201)**k/F(math.factorial(k)) for k in range(24)),F(0))>50
assert sum((F(400,201)**k/F(math.factorial(k)) for k in range(12)),F(0))>4
assert F(1999,2000)**2*(1-DEFAULT['variance_radius']/F(9,100))>F(999,1000)**2
assert F(2001,2000)**2*(1+DEFAULT['variance_radius']/F(9,100))<F(1001,1000)**2
# One-sided rate/time perturbations respect the previous upper resource cap.
dimless=2*F(D(2).ln()-D('1e-35'))
least_D=dimless*F(1999,2000)**2
most_a=expbox(-least_D/2)[1]
assert F(1,2)<=most_a<F(501,1000)

out={'evidence':'analytic sufficient-box bounds with exact rational arithmetic and guarded Decimal exponentials; no formal acceptance',
     'table_source':'PR183@53ea69e022d0590e929f1e444e99863a5f85a5a5',
     'default_radii':DEFAULT,'root':root,'guaranteed_gain':'1/1000000000',
     'geometric_kernel_hypotheses':['all off-diagonal normalized covariances negative',
                                  '|R_(k+1)| <= |R_k|/4','|R_(k+2)| <= |R_k|/50'],
     'stress_diagnostics':stress,
     'temperature_bridge':{'absolute_beta_radius':db,'variance_change_upper':dv,
                           'cov2_absolute_change_upper':dc2,'cov4_absolute_change_upper':dc4},
     'control_bridge':{'relative_lambda_radius':F(1,2000),
                      'rate_and_time_ratios':[F(1999,2000),F(1)],'a_upper_from_time_rate':most_a}}
Path(__file__).with_name('u1-calibration-box-check-20261202.json').write_text(json.dumps(serial(out),indent=2)+'\n',encoding='utf-8')
print(json.dumps({'root_status':root['status'],'ideal_margin':float(root['ideal_margin']),
                  'combined_margin':float(root['combined_margin']),
                  'A_abs_upper':float(root['A_abs_upper']),'B_upper':float(root['B_upper']),
                  'C_interval':[float(root['C_lower']),float(root['C_upper'])],
                  'temperature_bridge':{k:float(v) for k,v in out['temperature_bridge'].items()},
                  'max_a_from_capped_rate_time':float(most_a),
                  'stress':[{'factor':float(x['radii_factor']),'status':x['result']['status'],
                             'margin':float(x['result']['combined_margin']) if 'combined_margin' in x['result'] else None}
                            for x in stress]},indent=2))

