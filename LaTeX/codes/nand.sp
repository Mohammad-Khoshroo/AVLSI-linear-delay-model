**************************** NAND .SUBCKT ***************************

.SUBCKT NAND2 in1 in2 out Vdd Vss scale=1 $ out = ~(in1 & in2) 

* Pull-Down Structure
Mn_T    out    in1  X     Vss  nmos     L= 'L'    W= '2 * Wn_min * scale'
Mn_B    X      in2  Vss   Vss  nmos     L= 'L'    W= '2 * Wn_min * scale'
* Pull-Up Structure
Mp_L    out    in1  Vdd   Vdd  pmos     L= 'L'    W= 'Wp_min * scale'
Mp_R    out    in2  Vdd   Vdd  pmos     L= 'L'    W= 'Wp_min * scale'

.ENDS NAND2

.SUBCKT NAND3 in1 in2 in3 out Vdd Vss scale=1 $ out = ~(in1 & in2 & in3) 

* Pull-Down Structure
Mn_1    out    in1  X     Vss  nmos     L= 'L'    W= '3 * Wn_min * scale'
Mn_2    X      in2  Y     Vss  nmos     L= 'L'    W= '3 * Wn_min * scale'
Mn_3    Y      in3  Vss   Vss  nmos     L= 'L'    W= '3 * Wn_min * scale'
* Pull-Up Structure
Mp_1    out    in1  Vdd   Vdd  pmos     L= 'L'    W= 'Wp_min * scale'
Mp_2    out    in2  Vdd   Vdd  pmos     L= 'L'    W= 'Wp_min * scale'
Mp_3    out    in3  Vdd   Vdd  pmos     L= 'L'    W= 'Wp_min * scale'

.ENDS NAND3

