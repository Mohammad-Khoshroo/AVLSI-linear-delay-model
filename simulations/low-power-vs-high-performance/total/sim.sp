******************** TITLE ********************
*
*   Mohammad Khoshroo - 810102441 
*   Spring 2026
*   AVLSI Course - by Dr. Vahdat
*   Thechnolegy - 32nm_bulk.pm (32nm)
*   Standard MOSFET Model Name : nmos , pmos
*   CFUNC SIMULATION SWEEP ON SIZE_X
*   TEMP(℃) XX
*   CORNER XX
*
**************************** PARAMETERS *****************************

.OPTION NOMOD
.INC "../../../include/32nm_bulk.pm.lib"
.INC "../../../include/circuit.inc"

.PARAM Vdd_val = 1.8                $ supply-1 voltage
.PARAM Vss_val = 0                  $ supply-0 voltage
.PARAM beta = 2                     $ un/up
.PARAM L = 32n                      $ Channel length
.PARAM Wn_min = 32n                 $ Minimum Transistor width for n-types
.PARAM Wp_min = 'beta * Wn_min'     $ Minimum Transistor width for p-types
.PARAM scale = 5

****************************** CIRCUIT ******************************

X_CIRCUIT A i j k l out out_bar Vdd Vss CFUNC size_x=scale   $ Circuit Under TEST/SIMULATION

************************* SIMULATION SETTING ************************

* Supplys Voltage Node
Vdd Vdd 0 DC 'Vdd_val'
Vss Vss 0 DC 'Vss_val'

* input generation (V_first, V_second, delay,  tR, tF, high-width, width )
VA A 0 PULSE (0 'Vdd_val' 10p 10p 10p 200p 400p)
.TRAN 0.01p 1.2n SWEEP DATA=SIZE_X_SWEEP
.DATA SIZE_X_SWEEP
scale  
2.5
2.75        
3
3.25     
3.5
3.75
4
4.25
4.5
4.75
5
5.25
5.5
5.75
6
6.25
6.5
6.75
7
7.25
7.5
.ENDDATA

* ===================================================================
* Timing & Delay

.MEASURE TRAN t_rise   TRIG V(out) VAL= '0.1 * Vdd_val' RISE= 1 TARG V(out) VAL= '0.9 * Vdd_val' RISE= 1
.MEASURE TRAN t_fall   TRIG V(out) VAL= '0.9 * Vdd_val' FALL= 1 TARG V(out) VAL= '0.1 * Vdd_val' FALL= 1

.MEASURE TRAN tpHL TRIG V(A)  VAL= '0.5 * Vdd_val' RISE= 1 TARG V(out) VAL= '0.5 * Vdd_val' FALL= 1
.MEASURE TRAN tpLH TRIG V(A)  VAL= '0.5 * Vdd_val' FALL= 1 TARG V(out) VAL= '0.5 * Vdd_val' RISE= 1
.MEASURE TRAN tp   PARAM= '(tpHL + tpLH)/2'

* ===================================================================
* Power (P)

.MEASURE TRAN P_avg AVG POWER           $ Average Power
.MEASURE TRAN P_max MAX POWER           $ Maximum (Peak) Power
.MEASURE TRAN PDP PARAM = 'P_avg * tp'  $ Power-Delay Product (PDP)

*************************** OUTPUT SETTING **************************

.OPTION POST= 2 PROBE RUNLVL=6
.PROBE V(A) V(out)

.END