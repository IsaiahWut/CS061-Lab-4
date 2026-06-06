;=================================================
; Name: Isaiah Alcayde
; Email: ialca006@ucr.edu
; 
; Lab: lab 4, ex 1
; Lab section:  21
; TA:  Javad
; 
;=================================================

.orig x3000
LD R1, ARRAY_PTR ; loads R1 with the ptr which points to 4000
LD R2, NUMBER_ZERO ; loads with 0
LD R3, COUNTER ; loads with the counter 9

; Load Subroutine into address R5
LD R5, SUB_FILL_ARRAY_3200 ; R5 <- x3200

; call subroutine
JSRR R5


HALT
; Local data
SUB_FILL_ARRAY_3200     .FILL x3200
ARRAY_PTR               .FILL x4000
NUMBER_ZERO             .FILL #0
COUNTER                 .FILL #10

.END

; Subroutine SUB_FILL_ARRAY
; Parameter (R1): starting address of the array. This should be unchanged
; Post condition: The array has values from 0 through 9
; Return value (none)
.ORIG x3200

BRLoop
    STR R2, R1, #0 ; stores R2 into R1
    ADD R1, R1, #1 ; move the array index over
    ADD R2, R2, #1 ; increment the number zero by 1
    ADD R3, R3, #-1 ; have the loop counter decrement
    BRp BRLoop ; go back to the start of loop if we have not finish array filling
RET

.END


; Remote data that has the array 
.ORIG x4000

ARRAY_1 .BLKW #10

.END