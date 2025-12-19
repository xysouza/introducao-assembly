section .data
  msgPerg db 'Digite um número (0-9): ', 0xA ; pergunta ao usuário
  lenPerg equ $ - msgPerg ; tamanho da pergunta

  msgMaior db 'É maior que 5!', 0xA
  lenMaior equ $ - msgMaior

  msgMenor db 'É menor que 5!', 0xA
  lenMenor equ $ - msgMenor

section .bss
  num resb 2 ; reserva 2 bytes para o número (inclui o caractere de nova linha)

section .text
  global _start

_start:
  mov eax, 4
  mov ebx, 1
  mov ecx, msgPerg
  mov edx, lenPerg
  int 0x80

  mov eax, 3
  mov ebx, 0
  mov ecx, num
  mov edx, 2
  int 0x80

  mov al, [num]
  cmp al, '5' ; == 53 em ASCII
  jg ehMaior
  jmp ehMenor

ehMaior:
  mov ecx, msgMaior
  mov edx, lenMaior
  jmp imprimir

ehMenor:
  mov ecx, msgMenor
  mov edx, lenMenor
  jmp imprimir

imprimir: 
  mov eax, 4
  mov ebx, 1
  int 0x80

  mov eax, 1
  mov ebx, 0
  int 0x80