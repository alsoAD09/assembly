global main 

section .text
main:
   mov rax,6 
   imul rax,rax,2

   mov rdx,0
   mov rax,100
   mov rbx,2
   idiv rbx

_exit:
   mov rax,60
   mov rdi,0
   syscall
