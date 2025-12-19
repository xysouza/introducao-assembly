section .data
  msg1 db 'Primeira mensagem', 0xA
  len1 equ $ - msg1

  msg2 db 'Segunda mensagem', 0xA
  len2 equ $ - msg2

section .text
  global _start

_start:
  mov ecx, msg1
  mov edx, len1
  call imprimir

  mov ecx, msg2
  mov edx, len2
  call imprimir

  mov eax, 1
  mov ebx, 0
  int 0x80

imprimir:
  mov eax, 4     ; syscall: sys_write
  mov ebx, 1     ; stdout
  int 0x80       ; call kernel

  ret            ; retorna da função