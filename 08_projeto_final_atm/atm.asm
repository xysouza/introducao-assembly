section .data
    menu_txt db 0xA, ' --- CAIXA ELETRÔNICO ---', 0xA, '1. Consultar Saldo', 0xA, '2. Sair', 0xA, 'Opção: '
    len_menu_txt equ $ - menu_txt

    saldo_txt db 0xA, '$$$ Seu saldo é: 500 Euros $$$', 0xA
    len_saldo_txt equ $ - saldo_txt

    msg_erro db 0xA, 'Opção inválida! Tente novamente.', 0xA
    len_msg_erro equ $ - msg_erro

section .bss
    opcao resb 2 

section .text
    global _start

  _start:
loop_menu:
    call mostrar_menu ; Vai lá em baixo, executa e volta.

    mov eax, 3      ; função 3 - sys_read (ler entrada)
    mov ebx, 0      ; stdin
    mov ecx, opcao  ; buffer para ler a opção
    mov edx, 2      ; número de bytes a ler
    int 0x80        ; chamada do kernel/linux para executar a função

    mov al, [opcao] ; Carrega a opção digitada em al

    cmp al, '1'     ; Compara com '1'
    je ver_saldo

    cmp al, '2'     ; Compara com '2'
    je sair_sistema

    jmp loop_menu ; Se não for nenhuma das opções, volta ao menu

  ver_saldo:
    ; Mostrar saldo
    mov eax, 4
    mov ebx, 1          ; stdout
    mov ecx, saldo_txt  ; mensagem de saldo
    mov edx, len_saldo_txt
    int 0x80

    jmp loop_menu  ; Volta ao menu

  sair_sistema:
    mov eax, 1      ; função 1 - sys_exit (encerrar o programa)
    mov ebx, 0      ; código de saída 0 (sem erros)
    int 0x80        ; chamada do kernel/linux para executar a função

  mostrar_menu:
    push eax
    push ebx
    push ecx
    push edx

    mov eax, 4
    mov ebx, 1          ; stdout
    mov ecx, menu_txt   ; mensagem do menu
    mov edx, len_menu_txt
    int 0x80

    pop edx
    pop ecx
    pop ebx
    pop eax
    
    ret



