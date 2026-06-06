;=================================================
; Name: Isaiah Alcayde
; Email: ialca006@ucr.edu
; 
; Lab: lab 4, ex 4
; Lab section:  21
; TA:  Javad
; 
;=================================================

.orig x3000
LD R1, ARRAY_PTR ; loads R1 with the ptr which points to 4000
LD R2, NUMBER_ZERO ; loads with 0
LD R3, COUNTER ; loads with the counter 10

; Load Subroutine into address R5
LD R5, SUB_FILL_ARRAY_3200 ; R5 <- x3200

; call subroutine
JSRR R5

; Reload everything / restart
LD R1, ARRAY_PTR
LD R3, COUNTER ; loads with the counter 10
LD R4, ASCII_ADDER


; calls the convert array function
LD R5, SUB_CONVERT_ARRAY_3400
JSRR R5

LD R1, ARRAY_PTR
LD R3, COUNTER

; calls the print array function
LD R5, SUB_PRINT_ARRAY_3600
JSRR R5

; after loop, terminate with a newline
LEA R0, newline
PUTS

LD R1, ARRAY_PTR
LD R3, COUNTER

; call pretty print function
LD R5, SUB_PRETTY_PRINT_ARRAY
JSRR R5


HALT
; Local data
SUB_FILL_ARRAY_3200     .FILL x3200
SUB_CONVERT_ARRAY_3400  .FILL x3400
SUB_PRINT_ARRAY_3600    .FILL x3600
SUB_PRETTY_PRINT_ARRAY  .FILL x3800
ARRAY_PTR               .FILL x4000
NUMBER_ZERO             .FILL #0
COUNTER                 .FILL #10
ASCII_ADDER             .FILL #48
newline                 .STRINGZ "\n"

.END

;---------------------------------------------------------------------------
; Subroutine SUB_FILL_ARRAY
; Parameter (R1): starting address of the array. This should be unchanged
; Post condition: The array has values from 0 through 9
; Return value (none)
;---------------------------------------------------------------------------
.ORIG x3200

BRLoop
    STR R2, R1, #0 ; stores R2 into R1
    ADD R1, R1, #1 ; move the array index over
    ADD R2, R2, #1 ; increment the number zero by 1
    ADD R3, R3, #-1 ; have the loop counter decrement
    BRp BRLoop ; go back to the start of loop if we have not finish array filling
RET

.END


;---------------------------------------------------------------------------
; Subroutine: SUB_CONVER_ARRAY_3400
;Parameter R1, the starting address of the array, this should be unchanged.
; post condition change the array values to characters
; return (none)
;---------------------------------------------------------------------------
.ORIG x3400

BRLoop2
    LDR R0, R1, #0 
    ADD R0, R0, R4 ;changes the value in that to its ascii variant by adding 48
    STR R0, R1, #0 ; stores the value at R5 into R1
    ADD R1, R1, #1 ; add R1 to move array over
    ADD R3, R3, #-1 ; decrement counter
    BRp BRLoop2 ; go back to start

RET
.END
;---------------------------------------------------------------------------
; Subroutine: SUB_PRINT_ARRAY_3600
;Parameter R1, the starting address of the array, this should be unchanged.
; post condition print out the array
; return (none)
;---------------------------------------------------------------------------

.ORIG x3600

BRLoop3
    LDR R0, R1, #0  ;load R1 into R0
    OUT             ;outputs wtv  is at R0
    ADD R1, R1, #1 ; move array over
    ADD R3, R3, #-1 ; decrement counter
    BRp BRLoop3

RET
.END

;------------------------------------------------------------------------
; Subroutine: SUB_PRETTY_PRINT_ARRAY
; Parameter (R1): The starting address of the array. This should be unchanged at the end of the subroutine!
; Postcondition: Prints out “=====” (5 equal signs), prints out the array, and after prints out “=====” again.
; Return Value (None)
;-------------------------------------------------------------------------
.ORIG x3800
ST R7, SAVER7

LEA R0, EQUAL_SIGNZ
PUTS             

LD R5, SUB_PRINT_ARRAY_3600_PTR ; the subroutine never calls
JSRR R5

LEA R0, EQUAL_SIGNZ ; this is causing an infinite loop
PUTS

LD R7, SAVER7           ;load R7 so we can enter the loop

RET

EQUAL_SIGNZ             .STRINGZ "====="
SUB_PRINT_ARRAY_3600_PTR     .FILL x3600
SAVER7                      .BLKW #1        ; saves space for R7 so we can reload it later
.END

; Remote data that has the array 
.ORIG x4000

ARRAY_1 .BLKW #10

.END