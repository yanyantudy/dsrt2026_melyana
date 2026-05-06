v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -110 -200 -110 -180 {lab=vdd}
N -110 -120 -110 -100 {lab=vss}
C {inverter.sym} -110 -150 0 0 {name=x1}
C {vsource.sym} -390 -160 0 0 {name=VDD value=1.8 savecurrent=false}
C {vsource.sym} -310 -160 0 0 {name=VIN value=0 savecurrent=false}
C {lab_pin.sym} -390 -190 0 0 {name=p1 sig_type=std_logic lab=vdd}
C {lab_pin.sym} -310 -190 0 0 {name=p2 sig_type=std_logic lab=in}
C {lab_pin.sym} -110 -200 0 0 {name=p3 sig_type=std_logic lab=vdd}
C {vsource.sym} -240 -160 0 0 {name=VSS value=0 savecurrent=false}
C {lab_pin.sym} -110 -100 0 0 {name=p4 sig_type=std_logic lab=vss}
C {lab_pin.sym} -240 -190 0 0 {name=p5 sig_type=std_logic lab=vss}
C {lab_pin.sym} -390 -130 0 0 {name=p6 sig_type=std_logic lab=vss}
C {lab_pin.sym} -310 -130 0 0 {name=p7 sig_type=std_logic lab=vss}
C {gnd.sym} -240 -130 0 0 {name=l1 lab=GND}
C {lab_pin.sym} -150 -150 0 0 {name=p8 sig_type=std_logic lab=in}
C {lab_pin.sym} -70 -150 2 0 {name=p9 sig_type=std_logic lab=out}
C {devices/code.sym} -760 -210 0 0 {name=TT_MODELS
only_toplevel=true
format="tcleval( @value )"
value="
** opencircuitdesign pdks install
.lib $::SKYWATER_MODELS/sky130.lib.spice tt
"
spice_ignore=false}
C {code_shown.sym} -610 -200 0 0 {name=tb_dc only_toplevel=false value="
.control
save all
dc VIN 0 1.8 0.01
plot v(in) v(out)
.endc
"}
