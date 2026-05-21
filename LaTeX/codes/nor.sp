**************************** NOR .SUBCKT ****************************

.SUBCKT NOR2 in1 in2 out Vdd Vss scale=1 $ out = ~(in1 | in2) 

* Pull-Down Structure
Mn_R    out    in1  Vss   Vss  nmos     L= 'L'    W= 'Wn_min * scale'
Mn_L    out    in2  Vss   Vss  nmos     L= 'L'    W= 'Wn_min * scale'
* Pull-Up Structure
Mp_T    X      in1  Vdd   Vdd  pmos     L= 'L'    W= '2 * Wp_min * scale'
Mp_D    out    in2  X     Vdd  pmos     L= 'L'    W= '2 * Wp_min * scale'

.ENDS NOR2

.SUBCKT NOR3 in1 in2 in3 out Vdd Vss scale=1 $ out = ~(in1 | in2 | in3) 

* Pull-Down Structure
Mn_1    out    in1  Vss   Vss  nmos     L= 'L'    W= 'Wn_min * scale'
Mn_2    out    in2  Vss   Vss  nmos     L= 'L'    W= 'Wn_min * scale'
Mn_3    out    in3  Vss   Vss  nmos     L= 'L'    W= 'Wn_min * scale'
* Pull-Up Structure
Mp_1    X      in1  Vdd   Vdd  pmos     L= 'L'    W= '3 * Wp_min * scale'
Mp_2    Y      in2  X     Vdd  pmos     L= 'L'    W= '3 * Wp_min * scale'
Mp_3    out    in3  Y     Vdd  pmos     L= 'L'    W= '3 * Wp_min * scale'

.ENDS NOR3
