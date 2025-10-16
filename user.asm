global _start

section .text

_start:
   mov rax,1
   mov rdi,1
   mov rsi,msg
   mov rdx,msg_length
   syscall

user_input: 
   mov rax,0
   mov rdi,0
   mov rsi,input
   mov rdx,100
   syscall
   mov rbx,rax

printing_hello:
  mov rax,1
  mov rdi,1
  mov rsi,hello
  mov rdx,hello_length
  syscall 

printing_username: 
  mov rax,1
  mov rdi,1
  mov rsi,input
  mov rdx,rbx
  syscall

exiting_program: 
   mov rax,60
   mov rdi,22
   syscall

section .data
   msg: db 'enter your name:'
   msg_length: equ $-msg
   hello: db 'hello, '
   hello_length: equ $-hello
section .bss
  input: resb 100
