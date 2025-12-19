section .text
   global _start

  _start:
    mov eax, 10
    mov ebx, 20
    mov ecx, 30

    push eax
    push ebx
    push ecx

    mov eax, 0
    mov ebx, 0
    mov ecx, 0

    pop eax  ; 30 -> ecx
    pop ebx ; 20 -> ebx
    pop ecx ; 10 -> eax

    mov eax, 1      ; função 1 - sys_exit (encerrar o programa)
    mov ebx, 0      ; código de saída 0 (sem erros)
    int 0x80        ; chamada do kernel/linux para executar a função