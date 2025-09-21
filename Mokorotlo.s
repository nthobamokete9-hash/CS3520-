.data
prompt: .asciz "Enter height n: "
star:   .asciz "*"
space:  .asciz " "
newline:.asciz "\n"

.text
.globl _start
_start:
    # Print prompt
    la a0, prompt
    li a7, 4
    ecall

    # Read integer input (height)
    li a7, 5
    ecall
    mv t0, a0        # store input n in t0

    li t1, 1         # row counter i = 1

loop_rows:
    bgt t1, t0, exit  # if i > n, exit

    # --- Print leading spaces ---
    li t2, 1          # space counter
    sub t3, t0, t1    # t3 = n - i  (number of spaces)
space_loop:
    bgt t2, t3, star_loop   # if t2 > spaces, go print stars
    la a0, space
    li a7, 4
    ecall
    addi t2, t2, 1
    j space_loop

    # --- Print stars ---
star_loop:
    li t4, 1
    add t5, t1, t1     # t5 = 2*i
    addi t5, t5, -1    # t5 = 2*i - 1 (number of stars)
star_print:
    bgt t4, t5, new_line  # if stars printed > 2*i-1, go new line
    la a0, star
    li a7, 4
    ecall
    addi t4, t4, 1
    j star_print

new_line:
    la a0, newline
    li a7, 4
    ecall

    addi t1, t1, 1     # i++
    j loop_rows

exit:
    li a7, 10
    ecall
