Global _start

section .text

_start:
   jmp main
main:
  mov rax,0
  mov rdi,0
  mov rsi,user_key
  mov rdx,64
  syscall

cmp_key:
  cmp rax,original_key_len ;after read syscall rax stores the length of the value
  jne access_denied
  mov rsi,original_key
  mov rdi,user_key
  cmpsb       ;compares two registers(rdi,rsi)
  je access_granted
  jne access_denied

access_granted:
  mov rax,1
  mov rdi,1
  mov rsi,access_granted_msg
  mov rdx,access_granted_msg_len
  syscall
  jmp exiting

access_denied:
  mov rax,1
  mov rdi,1
  mov rsi,access_denied_msg
  mov rdx,access_denied_msg_len
  syscall
  jmp exiting 

exiting:
  mov rax,60
  mov rdi,0
  syscall


section .bss
   user_key: resb 64
section .data
  access_granted_msg:db "Access Granted"
  access_granted_msg_len: equ $-access_granted_msg
  access_denied_msg:db "Access denied"
  access_denied_msg_len: equ $-access_denied_msg
  original_key: db "234-567-89"
  original_key_len:equ $-original_key
