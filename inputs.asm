; RAX, RBX, RCX, RDX    ← "Clássicos" (A,B,C,D)
; RSI, RDI              ← Índices (Source, Destination)  
; RBP, RSP              ← Ponteiros (Base, Stack)
; R8, R9, R10, R11      ← Novos registradores
; R12, R13, R14, R15    ← Mais registradores

section .data
    ask_name    db  "Type your name? ", 0
    ask_len     equ $ - ask_name
    
    hello       db  "Hello, ", 0
    hello_len   equ $ - hello
    
    smile       db  "!! ^^", 0
    smile_len   equ $ - smile

    buffer      resb 50
    buf_size    equ 50

section .text
    global _start

_start:
    mov rax, 1 ;syscall write
    mov rdi, 1 ;stdout
    mov rsi, ask_name ;mensagem
    mov rdx, ask_len ;tamanho msg
    syscall ;call

    ; Ler nome
    mov rax, 0          ; READ
    mov rdi, 0          ; stdin
    mov rsi, buffer
    mov rdx, buf_size
    syscall
    mov r8, rax         ; salva tamanho

    ; printar "Hello, "
    mov rax, 1
    mov rdi, 1
    mov rsi, hello
    mov rdx, hello_len
    syscall

    ; printar nome
    mov rax, 1
    mov rdi, 1
    mov rsi, buffer -1 ; ajuste apra n quebrar a linha
    mov rdx, r8         ; tamanho salvo em r8
    syscall

    ; printar "^^"
    mov rax, 1
    mov rdi, 1
    mov rsi, smile
    mov rdx, smile_len
    syscall

    ; Sair
    mov rax, 60
    xor rdi, rdi
    syscall