
load Square.hack,
output-file Square.out,
compare-to Square.cmp,
output-list RAM[6]%D2.6.2 RAM[8]%D2.6.2;

set RAM[0] 1023,  // Set SP
set RAM[1] 0,

set RAM[6] 0,   // Set test arguments
set RAM[8] -1;  // Test that program initialized product to 0
repeat 5000 {
  ticktock;
}
set RAM[6] 0,   // Restore arguments in case program used them as loop counter
output;

set PC 0,
set RAM[6] 1,   // Set test arguments
set RAM[8] -1;  // Ensure that program initialized product to 0
repeat 5000 {
  ticktock;
}
set RAM[6] 1,   // Restore arguments in case program used them as loop counter
output;

set PC 0,
set RAM[6] 3,   // Set test arguments
set RAM[8] -1;  // Ensure that program initialized product to 0
repeat 5000 {
  ticktock;
}
set RAM[6] 3,   // Restore arguments in case program used them as loop counter
output;

set PC 0,
set RAM[6] 2,   // Set test arguments
set RAM[8] -1;  // Ensure that program initialized product to 0
repeat 5000 {
  ticktock;
}
set RAM[6] 2,   // Restore arguments in case program used them as loop counter
output;

set PC 0,
set RAM[6] 6,   // Set test arguments
set RAM[8] -1;  // Ensure that program initialized product to 0
repeat 5000 {
  ticktock;
}
set RAM[6] 6,   // Restore arguments in case program used them as loop counter
output;