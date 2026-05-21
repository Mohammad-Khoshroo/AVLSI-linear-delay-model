************************** INVERTER .SUBCKT *************************

.SUBCKT INV in out Vdd Vss scale=1 $ out = ~in

Mn      out     in   Vss  Vss  nmos   L= 'L'    W= 'Wn_min * scale' $ NMOS transistor
Mp      out     in   Vdd  Vdd  pmos   L= 'L'    W= 'Wp_min * scale' $ PMOS transistor

.ENDS INV

