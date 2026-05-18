load Math.hack,
output-file Math.out,
compare-to Math.cmp,
output-list RAM[6]%D2.6.2 RAM[7]%D2.6.2 RAM[8]%D2.6.2 RAM[9]%D2.6.2 RAM[10]%D2.6.2 RAM[11]%D2.6.2 ;

set RAM[0] 1023,  // Set SP
set RAM[1] 0,

set RAM[6] 0,   // Set test arguments
set RAM[7] 2,
set RAM[8] -1;
set RAM[9] -1;
set RAM[10] -1;
set RAM[11] -1;  // Test that program initialized product to 0
repeat 5000 {
  ticktock;
}
set RAM[6] 0,   // Restore arguments in case program used them as loop counter
set RAM[7] 2,
output;

set PC 0,
set RAM[6] 3,   // Set test arguments
set RAM[7] 1,
set RAM[8] -1;
set RAM[9] -1;
set RAM[10] -1;
set RAM[11] -1;  // Test that program initialized product to 0
repeat 5000 {
  ticktock;
}
set RAM[6] 3,   // Restore arguments in case program used them as loop counter
set RAM[7] 1,
output;

set PC 0,
set RAM[6] 2,   // Set test arguments
set RAM[7] 4,
set RAM[8] -1;
set RAM[9] -1;
set RAM[10] -1;
set RAM[11] -1;  // Test that program initialized product to 0
repeat 5000 {
  ticktock;
}
set RAM[6] 2,   // Restore arguments in case program used them as loop counter
set RAM[7] 4,
output;