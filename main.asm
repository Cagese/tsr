.code
org 100h

start:
    in   al, 21h
    or   al, 02h
    out  21h, al

main_loop:
    in   al, 64h
    test al, 1
    jz   main_loop
    in   al, 60h
    mov  ah, al
    test ah, 80h
    jnz  key_release

key_press:
    cmp  ah, 01h
    je   exit_prog
    mov  ax, 440
    call sound
    jmp  main_loop

key_release:
    cmp  ah, 81h
    je   exit_prog
    mov  ax, 440
    call beep_hw
    jmp  main_loop

beep_hw:
    call sound
    push es
    mov  ax, 40h
    mov  es, ax
    mov  bx, es:[6Ch]
wait_loop:
    mov  ax, es:[6Ch]
    sub  ax, bx
    cmp  ax, 2
    jb   wait_loop
    pop  es
    call nosound
    ret

nosound:
    in   al, 61h
    and  al, 0FCh
    out  61h, al
    ret

sound:
    mov  bx, ax
    mov  dx, 12h
    mov  ax, 34DCh
    div  bx
    mov  bl, al
    mov  al, 0B6h
    out  43h, al
    mov  al, bl
    out  42h, al
    mov  al, ah
    out  42h, al
    in   al, 61h
    or   al, 3
    out  61h, al
    ret

exit_prog:
    call nosound
    in   al, 21h
    and  al, 0FDh
    out  21h, al
    mov  ax, 4C00h
    int  21h

end start
