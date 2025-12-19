; área dos dados estáticos (não mudam durante a execução do programa)
section .data 
  msg db 'Olá, Mundo! Quebrei a maldicao!', 0xA ; ponteiro para a mensagem a ser exibida 
  len equ $ - msg ; calcula o tamanho da meensagem automaticamente $ - msg ponteiro para o final da seção de dados menos o ponteiro para o início da mensagem, $ - msg = tamanho da mensagem 

; área de código executável
section .text
  ; declara o ponto de entrada do programa
  global _start
_start:
  mov eax, 4 ; função 4 - sys_write (escrever na tela)
  mov ebx, 1 ; stdout - 1 (exibir no terminal)
  mov ecx, msg ; ponteiro para a mensagem
  mov edx, len ; tamanho da mensagem
  int 0x80 ; chamada do kernel/linux para executar a função

  ; encerra o programa
  mov eax, 1 ; função 1 - sys_exit (encerrar o programa)
  mov ebx, 0 ; código de saída 0 (sem erros)
  int 0x80 ; chamada do kernel/linux para executar a função