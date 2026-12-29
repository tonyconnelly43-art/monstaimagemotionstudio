"""Find club-impact transients (sharp loud clicks) in each raw clip's audio."""
import subprocess, sys, numpy as np
from scipy.signal import find_peaks
for f in sys.argv[1:]:
    y=np.frombuffer(subprocess.run(['ffmpeg','-loglevel','error','-i',f,'-ac','1','-ar','16000','-af','highpass=f=1500','-f','s16le','-'],capture_output=True).stdout,np.int16).astype(float)/32768
    h=160; e=np.array([np.abs(y[i:i+h]).max() for i in range(0,len(y)-h,h)])
    base=np.median(e)
    pk,pr=find_peaks(e,height=max(base*8,0.15),distance=150,prominence=0.1)
    print(f, 'base',round(base,3), ' '.join(f'{p/100:.1f}({e[p]:.2f})' for p in pk))
