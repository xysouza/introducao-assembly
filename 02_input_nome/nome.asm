section .data
  perg db 'Qual é o seu nome? ', 0xA
  lenPerg equ $ - perg

  ola db 'Olá, '
  lenOla equ $ - ola

section .bss
  nome resb 64

section .text
  global _start

_start:
  mov eax, 4
  mov ebx, 1
  mov ecx, perg
  mov edx, lenPerg
  int 0x80

  mov eax, 3
  mov ebx, 0
  mov ecx, nome
  mov edx, 64
  int 0x80

  mov eax, 4
  mov ebx, 1
  mov ecx, ola
  mov edx, lenOla
  int 0x80

  mov eax, 4
  mov ebx, 1
  mov ecx, nome
  mov edx, 64
  int 0x80

  mov eax, 1
  mov ebx, 0
  int 0x80