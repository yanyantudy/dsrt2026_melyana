v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 20 -20 20 10 {lab=out}
N -20 -50 -20 40 {lab=in}
N 20 -80 20 -50 {lab=vdd}
N 20 40 20 70 {lab=vss}
N -40 0 -20 0 {lab=in}
N 20 0 40 0 {lab=out}
N 20 -100 20 -80 {lab=vdd}
N 20 70 20 90 {lab=vss}
C {sky130_fd_pr/pfet_01v8.sym} 0 -50 0 0 {name=M1
W=24
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/nfet_01v8.sym} 0 40 0 0 {name=M2
W=8
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {ipin.sym} -40 0 0 0 {name=p1 lab=in}
C {opin.sym} 40 0 0 0 {name=p2 lab=out}
C {iopin.sym} 20 -100 0 0 {name=p3 lab=vdd}
C {iopin.sym} 20 90 0 0 {name=p4 lab=vss}
