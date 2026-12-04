.386
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

.data

.code
iseven PROC
	push ebp
	mov ebp,esp
	push 2 ;ebp::[1,ret,(ebp2->ebp),(esp->2)]
	
	push eax
	push edx
	mov eax,DWORD PTR [ebp + TYPE DWORD*2]
	mov edx,0
	div DWORD PTR [ebp - TYPE DWORD*1]
	cmp edx,0
	pop eax
	pop edx
	
	; returns in eax
	mov eax,1 ;number is even
	jz L1 ;skips returning false if number is even
	mov eax,0 ;number is odd
	L1:

	add esp,TYPE DWORD*1 ;gets rid of local vars 
	;mov esp,ebp ; irrelivent?
	pop ebp
	ret
iseven ENDP

main PROC
	mov eax,0

	push 13
	call iseven
	add esp,4
	
	INVOKE ExitProcess, eax
main ENDP

END main        ;specify the program's entry point
