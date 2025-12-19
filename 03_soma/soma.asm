section .data
  msg1 db 'Digite o primeiro número: '
  len1 equ $ - msg1

  msg2 db 'Digite o segundo número: '
  len2 equ $ - msg2

  msgRes db 'A soma é: '
  lenRes equ $ - msgRes

  quebra db 0xA

section .bss
  num1 resb 2 
  num2 resb 2
  res resb 1

section .text
  global _start

_start:
  mov eax, 4     ; syscall: sys_write (escrever)
  mov ebx, 1     ; stdout (tela/terminal)
  mov ecx, msg1  ; pede o primeiro número
  mov edx, len1  ; tamanho da mensagem
  int 0x80   ; chamada do kernel

  mov eax, 3     ; syscall: sys_read (ler)
  mov ebx, 0     ; stdin (teclado)
  mov ecx, num1  ; guarda variável num1
  mov edx, 2     ; lê 2 bytes (o número + o enter)
  int 0x80       ; chamada do kernel

  mov eax, 4     ; syscall: sys_write (escrever)
  mov ebx, 1     ; stdout (tela/terminal)
  mov ecx, msg2  ; pede o segundo número
  mov edx, len2  ; tamanho da mensagem
  int 0x80       ; chamada do kernel

  mov eax, 3     ; syscall: sys_read (ler)
  mov ebx, 0     ; stdin (teclado)
  mov ecx, num2  ; guarda variável num2
  mov edx, 2     ; lê 2 bytes (o número + o enter)
  int 0x80       ; chamada do kernel

  ; converte ASCII para valor numérico
  mov eax, [num1] ; move o texto lido para eax
  sub eax, '0'    ; converte ASCII para número

  mov ebx, [num2] ; move o texto lido para ebx
  sub ebx, '0'    ; converte ASCII para número 

  add eax, ebx    ; soma os dois números

  add eax, '0'    ; converte o resultado de volta para ASCII

  mov [res], eax   ; armazena o resultado

  mov eax, 4       ; syscall: sys_write (escrever)
  mov ebx, 1       ; stdout (tela/terminal)
  mov ecx, msgRes  ; mensagem de resultado
  mov edx, lenRes  ; tamanho da mensagem
  int 0x80         ; chamada do kernel

  mov eax, 4       ; syscall: sys_write (escrever)
  mov ebx, 1       ; stdout (tela/terminal)
  mov ecx, res     ; resultado
  mov edx, 1       ; tamanho do resultado
  int 0x80

  mov eax, 4       ; syscall: sys_write (escrever)
  mov ebx, 1       ; stdout (tela/terminal)
  mov ecx, quebra  ; nova linha
  mov edx, 1       ; tamanho da nova linha
  int 0x80         ; chamada do kernel

  mov eax, 1     ; syscall: sys_exit (encerrar o programa)
  mov ebx, 0     ; código de saída 0 (sem erros)
  int 0x80       ; chamada do kernel