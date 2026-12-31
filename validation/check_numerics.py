"""Independent numerical checks for the MATLAB coursework (not MATLAB execution)."""
from pathlib import Path
import csv
import numpy as np
from scipy import signal, integrate
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parent
results = []
def record(test, value, condition, units=""):
    assert condition, f"{test}: {value}"
    results.append((test, f"{float(value):.10g}", units, "PASS"))

# Signals and convolution: fixed sample values used in the MATLAB scripts.
dt = .01
t = np.arange(-2000, 2501)*dt
tau = .5*t - 2
x = np.where((tau >= 0) & (tau <= 2), .5*tau, 0.)
b = np.select([(t >= 0)&(t < 3), (t >= 3)&(t < 5),
               (t >= 5)&(t < 6), (t >= 6)&(t <= 7)], [1,-1,1,-1], 0)
h = (9*(t > 0)-7*(t < 0))*b
y = np.convolve(x,h)*dt
yc = np.convolve(h,x)*dt
record("continuous convolution commutativity error", np.max(abs(y-yc)), np.allclose(y,yc,atol=1e-10))
record("continuous convolution energy", sum(y*y)*dt, np.all(np.isfinite(y)) and sum(y*y)>0)
n = np.arange(-30,61)
ia, ib = n/2+6, n/4-6
xd = np.where((ia == np.floor(ia)) & (abs(ia)<=4), 5-abs(ia), 0)
hd = np.where(ib == np.floor(ib), np.select([((ib>=-7)&(ib<=-5))|((ib>=0)&(ib<=3)),
    ((ib>=-4)&(ib<=-1))|((ib>=4)&(ib<=7))],[1,-1],0),0)
yd = np.convolve(xd,hd)
record("discrete convolution commutativity error", max(abs(yd-np.convolve(hd,xd))), np.array_equal(yd,np.convolve(hd,xd)))
record("discrete convolution energy", sum(yd*yd), sum(yd*yd)>0)

# Fourier series coefficients and partial sums.
tf = np.linspace(-6,6,2401)
pulse = ((tf+1)%4<2).astype(float)
w0 = np.pi/2
def synth(n):
    k = np.arange(-n,n+1)
    a = .5*np.sinc(k/2)
    return (a@np.exp(1j*k[:,None]*w0*tf)).real
s8,s50 = synth(8),synth(50)
err8,err50 = np.sqrt(np.mean((s8-pulse)**2)),np.sqrt(np.mean((s50-pulse)**2))
record("Fourier series RMSE at 8 harmonics", err8, err8>err50)
record("Fourier series RMSE at 50 harmonics", err50, err50<err8)

# Centered FFT: verify odd-length bins and inverse reconstruction.
tc = np.arange(-1000,1001)*.01
p = 8*(abs(tc)<=4.5)
freq = np.fft.fftshift(np.fft.fftfreq(len(tc),.01))
omega = 2*np.pi*freq
P = np.fft.fftshift(np.fft.fft(np.fft.ifftshift(p)))*.01
p_inv = np.fft.fftshift(np.fft.ifft(np.fft.ifftshift(P))).real/.01
record("centered odd FFT DC bin", freq[len(tc)//2], freq[len(tc)//2]==0,"Hz")
record("centered FFT round-trip maximum error", max(abs(p-p_inv)),np.allclose(p,p_inv,atol=1e-10))
p8 = np.fft.fftshift(np.fft.ifft(np.fft.ifftshift(P*(abs(omega)<=8)))).real/.01
p80 = np.fft.fftshift(np.fft.ifft(np.fft.ifftshift(P*(abs(omega)<=80)))).real/.01
record("band-limited reconstruction RMSE at 8 rad/s", np.sqrt(np.mean((p8-p)**2)),np.linalg.norm(p8-p)>np.linalg.norm(p80-p))
record("band-limited reconstruction RMSE at 80 rad/s", np.sqrt(np.mean((p80-p)**2)),np.linalg.norm(p80-p)<np.linalg.norm(p8-p))

# Laplace transfer-function impulse response and poles.
tl = np.linspace(0,2,2001)
imp = np.exp(-8*tl)*(np.cos(9*tl)+np.sin(9*tl)/9)
_, imp_ref = signal.impulse(([1,9],[1,16,145]),T=tl)
record("Laplace inverse maximum error", max(abs(imp-imp_ref)),np.allclose(imp,imp_ref,atol=1e-10))
pole = np.roots([1,16,145])
record("Laplace rightmost pole real part", max(pole.real),np.allclose(pole.real,-8))
lap_integral = integrate.quad(lambda z: np.exp(-10*z)*(np.cos(9*z)+np.sin(9*z)/9),0,np.inf)[0]
record("Laplace transform at s=2 absolute error",abs(lap_integral-11/181),abs(lap_integral-11/181)<1e-10)

# Second-order step response and physical state-space initial conditions.
ts = np.linspace(0,10,2001)
_, step = signal.step(([25],[1,6,25]),T=ts)
overshoot = 100*(max(step)-1)
theory = 100*np.exp(-np.pi*.6/np.sqrt(1-.6**2))
record("second-order overshoot",overshoot,abs(overshoot-theory)<.01,"%")
mass = signal.StateSpace([[0,1],[-2,-3]],[[0],[1]],[[1,0]],[[0]])
_, displacement, _ = signal.lsim(mass,np.zeros_like(ts),ts,X0=[.1,.05])
record("mass-spring initial displacement",displacement[0],np.isclose(displacement[0],.1),"m")

# Representative plots, regenerated independently rather than copied from reports.
plt.rcParams.update({"svg.fonttype":"none","font.size":10,"axes.spines.top":False,
                     "axes.spines.right":False,"axes.grid":True,"grid.alpha":.22})
fig, axs = plt.subplots(2,3,figsize=(13,7.2),layout="constrained")
fig.suptitle("MATLAB coursework — independent numerical cross-checks",fontsize=15,fontweight="bold")
axs[0,0].plot(2*t[0]+np.arange(len(y))*dt,y,color="#176b87")
axs[0,0].set(title="Continuous convolution",xlabel="Time (s)",ylabel="y(t)",xlim=(-2,20))
axs[0,1].plot(tf,pulse,color="#64748b",alpha=.65,label="Original")
axs[0,1].plot(tf,s8,label="8 harmonics",color="#d97706")
axs[0,1].plot(tf,s50,label="50 harmonics",color="#176b87")
axs[0,1].set(title="Fourier series synthesis",xlabel="Time (s)"); axs[0,1].legend(fontsize=8)
axs[0,2].plot(omega,abs(P),color="#176b87")
axs[0,2].set(title="Centered FFT magnitude",xlabel="Angular frequency (rad/s)",xlim=(-20,20))
axs[1,0].plot(tl,imp,color="#176b87")
axs[1,0].set(title="Laplace impulse response",xlabel="Time (s)",ylabel="h(t)")
axs[1,1].plot(ts,step,color="#176b87"); axs[1,1].axhline(1,color="#64748b",ls="--")
axs[1,1].set(title="Second-order step response",xlabel="Time (s)",ylabel="Output",xlim=(0,5))
axs[1,2].plot(ts,displacement,color="#176b87")
axs[1,2].set(title="Mass–spring–damper displacement",xlabel="Time (s)",ylabel="Displacement (m)")
fig.savefig(ROOT/"representative_results.svg",metadata={"Date":None})
plt.close(fig)
with (ROOT/"summary.csv").open("w",newline="",encoding="utf-8") as f:
    writer=csv.writer(f)
    writer.writerow(["check","value","unit","status"])
    writer.writerows(results)
print(f"{len(results)} independent numerical checks passed.")
