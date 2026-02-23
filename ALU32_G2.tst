load ALU32_G2.hdl,
output-file ALU32_G2.out,
compare-to ALU32_G2.cmp,
output-list op%B4.4.4 X%D1.7.1 Y%D1.7.1 Z%D1.7.1 out%D1.8.1 zr%B1.1.1 ng%B1.1.1;

set X 6,
set Y 3,
set Z 10,

set op %B0000,
eval,
output;

set op %B0001,
eval,
output;

set op %B0010,
eval,
output;

set op %B0011,
eval,
output;

set op %B0100,
eval,
output;

set op %B0101,
eval,
output;

set op %B0110,
eval,
output;

set op %B0111,
eval,
output;

set X 8,
set Y 8,
set Z 1,
set op %B0100,
eval,
output;

set X 5,
set Y 5,
set Z 0,
set op %B0010,
eval,
output;
