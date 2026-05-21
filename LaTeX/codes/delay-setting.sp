
* input generation (V_first, V_second, delay,  tR, tF, high-width, width )
VA A 0 PULSE (0 'Vdd_val' 10p 10p 10p 200p 400p)
.TRAN 0.01p 1.2n

* ===================================================================
* Timing & Delay

.MEASURE TRAN t_rise   TRIG V(out) VAL= '0.1 * Vdd_val' RISE= 1 TARG V(out) VAL= '0.9 * Vdd_val' RISE= 1
.MEASURE TRAN t_fall   TRIG V(out) VAL= '0.9 * Vdd_val' FALL= 1 TARG V(out) VAL= '0.1 * Vdd_val' FALL= 1

.MEASURE TRAN tpHL TRIG V(A)  VAL= '0.5 * Vdd_val' RISE= 1 TARG V(out) VAL= '0.5 * Vdd_val' FALL= 1
.MEASURE TRAN tpLH TRIG V(A)  VAL= '0.5 * Vdd_val' FALL= 1 TARG V(out) VAL= '0.5 * Vdd_val' RISE= 1
.MEASURE TRAN tp   PARAM= '(tpHL + tpLH)/2'


