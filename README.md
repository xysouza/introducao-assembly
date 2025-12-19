# 🚀 Jornada Assembly: Do Zero ao ATM 🏧

Bem-vindo ao meu repositório de estudos de Assembly! Aqui você encontrará minha jornada de aprendizado, desde o clássico "Olá Mundo" até a criação de um sistema de Caixa Eletrônico (ATM).

Este repositório foi criado para ajudar iniciantes a entenderem os conceitos básicos de Assembly de uma forma simples e prática.

## � Sobre o Material

Todo o código e exemplos deste repositório foram desenvolvidos seguindo o material de estudo **"Introdução ao Assembly"**, criado por mim. Este repositório serve como a parte prática e implementação dos conceitos apresentados nos meus slides e PDF (404CREW).

## �📂 Estrutura do Projeto

O projeto está organizado em níveis de dificuldade crescente:

### 1. 👋 Olá Mundo (`01_ola_mundo`)
O primeiro passo de todo programador. Aqui aprendemos a estrutura básica de um programa em Assembly, seções `.data` e `.text`, e como fazer uma chamada de sistema (`sys_write`) para imprimir texto na tela.

### 2. ✍️ Entrada de Dados (`02_input_nome`)
Aprendendo a interagir com o usuário! Vemos como reservar espaço na memória (`.bss`) e ler dados do teclado usando `sys_read`.

### 3. ➕ Matemática Básica (`03_soma`)
Computadores são ótimas calculadoras. Aqui exploramos operações aritméticas simples e como manipular registradores para somar números.

### 4. ⚖️ Tomada de Decisão (`04_decisao`)
Introduzindo lógica condicional. Como o computador decide se um número é maior ou menor que outro? Usamos comparações (`cmp`) e saltos condicionais (`jg`, `jl`).

### 5. 🔄 Loops (`05_loop`)
Repetição é a chave. Criamos laços de repetição para executar blocos de código várias vezes, essencial para contagens e iterações.

### 6. 📦 Funções (`06_funcoes`)
Organizando o código. Aprendemos a criar sub-rotinas (`call` e `ret`) para reutilizar código e deixá-lo mais limpo.

### 7. 📚 Pilha (`07_pilhas`)
Entendendo a memória Stack. Como salvar e recuperar valores de registradores usando `push` e `pop` para não perder dados importantes.

### 8. 🏧 Desafio Final: Caixa Eletrônico (`08_projeto_final_atm`)
O grande chefão! Juntamos tudo o que aprendemos para criar um simulador de ATM com menu interativo, consulta de saldo e navegação.

---

## � Configuração no Windows (WSL)

Para programar em Assembly no Windows, recomendamos o uso do **WSL (Windows Subsystem for Linux)**. Siga o passo a passo abaixo:

1.  **Instalar o WSL:**
    *   Abra o **Windows PowerShell** como Administrador.
    *   Digite o comando `wsl --install` e pressione Enter.
    *   Reinicie o computador se solicitado.
    *   Após reiniciar, abra o WSL (Ubuntu) e configure seu usuário e senha.

2.  **Instalar Ferramentas (NASM e Build Essentials):**
    *   No terminal do WSL (Ubuntu), execute o seguinte comando para atualizar e instalar os pacotes necessários:
        ```bash
        sudo apt update && sudo apt install nasm build-essential -y
        ```

3.  **Configurar o VS Code:**
    *   Abra o VS Code no Windows.
    *   Vá para a aba de **Extensões** (Ctrl+Shift+X) e instale a extensão **"WSL"** da Microsoft.
    *   No canto inferior esquerdo do VS Code, clique no botão verde/azul `><`.
    *   Selecione a opção **"Connect to WSL"**.
    *   Aguarde a conexão. O canto inferior esquerdo mostrará **"WSL: Ubuntu"**.

## 🚀 Como Rodar (Primeiro Programa)

Se você está começando do zero e quer criar seu primeiro arquivo, siga estes passos dentro do terminal do VS Code (conectado ao WSL):

1.  **Preparar o Diretório:**
    ```bash
    cd ~              # Vai para o diretório principal
    mkdir assembly    # Cria a pasta do projeto
    cd assembly       # Entra na pasta
    ```

2.  **Criar o Arquivo:**
    ```bash
    code ola.asm      # Abre o arquivo no VS Code para edição
    ```
    *Cole o código do exemplo "Olá Mundo" e salve.*

3.  **Compilar, Linkar e Executar:**
    Execute os comandos abaixo sequencialmente:

    ```bash
    # 1. Compilar (Transforma .asm em arquivo objeto .o)
    nasm -f elf32 ola.asm -o ola.o

    # 2. Linkar (Transforma .o em executável)
    ld -m elf_i386 ola.o -o ola

    # 3. Executar
    ./ola
    ```

> **Nota:** Estes exemplos foram escritos para arquitetura x86 (32 bits) no Linux/WSL.

## 🔗 Referências e Links Úteis

Materiais complementares para auxiliar nos estudos:

*   📄 **Tabela ASCII:** [SFOLima4DISSPRT.pdf](https://repositorio.ufu.br/bitstream/123456789/14443/4/SFOLima4DISSPRT.pdf)
*   🐙 **Guia no GitHub:** [Guide-Assembly-x86](https://github.com/code-0x100/Guide-Assembly-x86) - Guia básico de Assembly x86 para iniciantes.
*   🎓 **Slides de Introdução:** [Introdução à Linguagem Assembly](https://pt.scribd.com/presentation/274465271/Assembly-Aula-1)

## � Contribuição

Sinta-se à vontade para estudar, copiar e melhorar os códigos! Se tiver dúvidas ou sugestões, abra uma issue.

Bons estudos! 🚀
