section .data
  numero db '0'
  quebra db 0xA

section .text
  global _start

_start:

voltar_aqui:
  mov eax, 4 ; função 4 - sys_write (escrever na tela)
  mov ebx, 1 ; stdout - 1 (exibir no terminal)
  mov ecx, numero ; ponteiro para o número
  mov edx, 1 ; tamanho do número
  int 0x80 ; chamada do kernel/linux para executar a função

  mov eax, 4 ; função 4 - sys_write (escrever na tela)
  mov ebx, 1 ; stdout - 1 (exibir no terminal)
  mov ecx, quebra ; ponteiro para a quebra de linha
  mov edx, 1 ; tamanho da quebra de linha
  int 0x80 ; chamada do kernel/linux para executar a função

  inc byte [numero] ; incrementa o valor do número em 1

  cmp byte [numero], '9' ; compara se o número é menor ou igual a '9' (57 em ASCII)
  jle voltar_aqui ; se for menor ou igual, volta para o início do loop

  mov eax, 1 ; função 1 - sys_exit (encerrar o programa)
  mov ebx, 0 ; código de saída 0 (sem erros)
  int 0x80 ; chamada do kernel/linux para executar a função