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

$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$

.subckt CFUNC4 A i j k l out_bar out_fanout Vdd Vss size_x=4 size_y=3 size_z=8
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

$Level-4
X_INV_1   out   out_bar         Vdd Vss INV scale='size_z'

$fanout 
X_INV  out_bar out_fanout       Vdd Vss INV scale=26 $ ~(~A) = A

.ends CFUNC4

$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$

.subckt CFUNC5 A i j k l out out_bar Vdd Vss size_x=3 size_y=8 size_z=4 size_t=2
$ custom finction circuit

$ Level-1
X_NOR2    A Vss A_bar           Vdd Vss NOR2 scale=8 $ ~(0 + A) = ~A

$Level-2 : ~(~A) = A
X_NOR3_1  A_bar Vss Vss i       Vdd Vss NOR3 scale='size_x' 
X_NOR3_2  A_bar Vss Vss nor_out Vdd Vss NOR3 scale='size_x' $ on-path
X_NOR3_3  A_bar Vss Vss j       Vdd Vss NOR3 scale='size_x'

$Level-3 ~ (A & 1) = ~A
X_NAND2_1 Vdd nor_out k         Vdd Vss NAND2 scale='size_y'
X_NAND2_2 Vdd nor_out nand_out  Vdd Vss NAND2 scale='size_y' $ on-path
X_NAND2_3 Vdd nor_out l         Vdd Vss NAND2 scale='size_y'

$Level-4
X_INV_4   nand_out  inv_out     Vdd Vss INV scale='size_z'

$Level-5
X_INV_5   inv_out   out         Vdd Vss INV scale='size_t'

$fanout 
X_INV  out out_bar              Vdd Vss INV scale=26 $ ~(~A) = A

.ends CFUNC5
