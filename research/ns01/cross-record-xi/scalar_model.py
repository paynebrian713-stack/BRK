"""Exact finite-prefix checks for the explicitly declared scalar model, not an NS simulation."""
from fractions import Fraction as F
from pathlib import Path
import json,time

def run():
    started=time.perf_counter();rows=[];checks=0;prefix_mass=F(0);prefix_time=F(0);s=4
    for n in range(8):
        R=s*s;L=s*s*(2*s+1);M=L*L;g=s*s+s;B0=R*R;B1=B0+L
        assert g*g==B1
        Lambda=F(M,g);Xi=Lambda*L;duration=F(L,M*M);mass=g*duration;d=Lambda*mass
        assert Xi==F(L**3,g) and mass==1/Xi and d==F(1,L) and L*d==1
        assert F(L,B0)==F(2,s)+F(1,s*s)
        assert F(1,4*s**7)>=mass
        prefix_mass+=mass;prefix_time+=duration
        for denominator in (8,13):
            for a in range(denominator):
                for b in range(a+1,denominator+1):
                    lo=F(a,denominator);hi=F(b,denominator);width=hi-lo
                    Bb=B0+L*hi;ratio_sq=F(B1)/Bb
                    assert ratio_sq>=1
                    assert ratio_sq<=F(g*g,R*R)
                    # (L_ab*d_ab)^2 = width^4 * B1/Bb; all terms positive.
                    assert width**4*ratio_sq>=width**4
                    checks+=1
            resistance=sum((F(1,denominator)**2)/(L*F(1,denominator)) for _ in range(denominator))
            assert resistance==F(1,L)
        next_s=s*s;next_g=next_s*next_s+next_s;h=F(1,g*g);h_next=F(1,next_g*next_g)
        epsilon=h_next/4;middle=(h-h_next)/2-epsilon;tau=middle+2*epsilon
        assert F(B1,M*M)<duration+tau
        assert middle>0 and tau==(h-h_next)/2+epsilon
        assert h-epsilon-2*middle==h_next+epsilon
        # Reciprocal-square ramps have derivatives 0 -> -2 -> -2 -> 0.
        assert h-epsilon>h_next and h_next+epsilon<h
        upper_transition_mass=F(3,2*g)
        assert 2*epsilon*next_g<=F(1,2*g)
        rows.append(dict(n=n,s=str(s),R=str(R),L=str(L),M=str(M),g=str(g),Xi=str(Xi),window_mass=str(mass),window_duration=str(duration),good_D=str(d),relative_width=str(F(L,B0)),transition_duration=str(tau),transition_mass_upper=str(upper_transition_mass)))
        s=next_s
    masses=[F(x['window_mass']) for x in rows];xis=[F(x['Xi']) for x in rows]
    assert all(xis[i]<xis[i+1] for i in range(len(xis)-1))
    for k,x in enumerate(xis):assert sum(y<=x for y in xis)==k+1
    assert prefix_mass<F(1,65532)
    return dict(passed=True,scope='finite exact-rational checks of a known illustrative scalar construction; no NS field or Lean theorem certified',records=8,threshold_subpairs_checked=checks,rows=rows,prefix_plateau_mass=str(prefix_mass),proven_in_note_total_plateau_mass_upper='1/65532',proven_in_note_total_transition_mass_upper='1/10',python_wall_seconds=time.perf_counter()-started,parent_model_token_cost=None)
if __name__=='__main__':
    import argparse
    parser=argparse.ArgumentParser();parser.add_argument('--output');args=parser.parse_args();result=run()
    if args.output:
        with Path(args.output).open('x',encoding='utf-8') as file:json.dump(result,file,indent=2)
    print(json.dumps({k:v for k,v in result.items() if k!='rows' and k!='prefix_plateau_mass'}))
