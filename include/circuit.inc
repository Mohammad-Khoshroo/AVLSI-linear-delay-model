.INC "custom_gates.inc"

.subckt CFUNC A i j k l out out_bar Vdd Vss size_x=5 size_y=6 
$ custom finction circuit

$ Level-1
X_NOR2    A Vss A_bar           Vdd Vss NOR2 scale=8 $ ~(0 + A) = ~A

$Level-2 : ~(~A) = A
X_NOR3_1  A_bar Vss Vss i       Vdd Vss NOR3 scale='size_x' 
X_NOR3_2  A_bar Vss Vss nor_out Vdd Vss NOR3 scale='size_x' $ on-path
X_NOR3_3  A_bar Vss Vss j       Vdd Vss NOR3 scale='size_x'

$Level-3 ~ (A & 1) = ~A
X_NAND2_1 Vdd nor_out k         Vdd Vss NAND2 scale='size_y'
X_NAND2_2 Vdd nor_out out       Vdd Vss NAND2 scale='size_y' $ on-path
X_NAND2_3 Vdd nor_out l         Vdd Vss NAND2 scale='size_y'

$fanout 
X_INV  out out_bar              Vdd Vss INV scale=26 $ ~(~A) = A

.ends CFUNC
