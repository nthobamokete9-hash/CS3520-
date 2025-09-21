    .data
prompt:     .asciiz "Enter amount of grains in litres: "
result1:    .asciiz "\nNumber of makokopo (20L): "
result2:    .asciiz "\nRemaining litres: "

    .text
    .globl main

main:
    # Ask user for litres
    li a7, 4                # syscall to print string
    la a0, prompt
    ecall

    # Read integer input (litres)
    li a7, 5                # syscall: read integer
    ecall
    mv t0, a0               # store input litres in t0

    # Divide litres by 20
    li t1, 20               # divisor = 20
    div t2, t0, t1          # t2 = t0 / 20   (number of makokopo)
    rem t3, t0, t1          # t3 = t0 % 20   (remainder litres)

    # Print number of makokopo
    li a7, 4
    la a0, result1
    ecall

    li a7, 1                # syscall: print integer
    mv a0, t2
    ecall

    # Print remainder litres
    li a7, 4
    la a0, result2
    ecall

    li a7, 1
    mv a0, t3
    ecall

    # Exit program
    li a7, 10
    ecall
