TITLE Project 6 String Primitives and Macros     (Proj6_davist7.asm)

; Author: Taylor Davis
; Last Modified: 6/5/2022
; OSU email address: davist7@oregonstate.edu
; Course number/section:   CS271 Section 400
; Project Number:       6          Due Date: 6/5/2022
; Description: Program that gets 10 signed decimal integers from the user, then
;              displays the list of integers, their sum, and their average truncated value.

INCLUDE Irvine32.inc

; MACROS:
; ---------------------------------------------------------------------------------
; Name: mGetString
; 
; Displays a prompt, then get the user’s keyboard input into a memory location.
;
; Preconditions: input is string, output is BYTE 11 array, count is 11, and read
; is DWORD set at 0.
;
; Postconditions: edx, eax, and ecx are changed. read variable is changed.
;
; Receives: input, output, count, and read parameters.
;
; Returns: gets the user's input into memory location and length of string.
; ---------------------------------------------------------------------------------
mGetString		MACRO input,output,count,read
	push	edx
	push	eax
	push	ecx
	mov		edx, input
	call	WriteString
	mov		edx, output
	mov		ecx, count
	call	ReadString
	mov		read, eax
	pop		ecx
	pop		eax
	pop		edx
ENDM

; ---------------------------------------------------------------------------------
; Name: mDisplayString
; 
;  Prints the string which is stored in a specified memory location.
;
; Preconditions: input paramter is string.
;
; Postconditions: edx is changed.
;
; Receives: input string parameter.
;
; Returns: displays string input paramter.
; ---------------------------------------------------------------------------------
mDisplayString	MACRO input
	push	edx
	mov		edx, input
	call	WriteString
	pop		edx
ENDM

; CONSTANTS:
	MAXARRAY		= 10

.data

; VARIABLES:
	prgrmTitle_1	BYTE "PROGRAMMING ASSIGNMENT 6: Designing low-level I/O procedures",0
	prgrmTitle_2	BYTE "Written by: Taylor Davis",0
	intro_1			BYTE "Please provide 10 signed decimal integers.",0
	intro_2			BYTE "Each number needs to be small enough to fit inside a 32 bit register. After you have",0
	intro_3			BYTE "finished inputting the raw numbers I will display a list of the integers, their sum,",0
	intro_4			BYTE "and their average value.",0
	prompt			BYTE "Please enter an signed number: ",0
	errorMsg		BYTE "ERROR: You did not enter a signed number or your number was too big.",0
	displayList		BYTE "You entered the following numbers:",0
	sumStrng		BYTE "The sum of these numbers is: ",0
	avgStrng		BYTE "The truncated average is: ",0
	goodBye			BYTE "Thanks for playing!",0
	array			SDWORD MAXARRAY DUP(?)
	readVar			DWORD 0
	userOutput		BYTE 11 DUP (?)
	sum				SDWORD ?
	average			SDWORD ?
	outPut			BYTE 11 DUP (?)
	sumOutPut		BYTE 11 DUP (?)
	avgOutPut		BYTE 11 DUP (?)
	commaSpace		BYTE ",  ",0


.code
main PROC

; introduces program and instructions
	push			OFFSET prgrmTitle_1
	push			OFFSET prgrmTitle_2
	push			OFFSET intro_1
	push			OFFSET intro_2
	push			OFFSET intro_3
	push			OFFSET intro_4
	call			introduction
; Get 10 valid integers from the user (loop in main)
	mov				ecx, MAXARRAY
	mov				edi, OFFSET array
	_getTen:
	push			edi					
	push			OFFSET prompt		
	push			OFFSET errorMsg		
	push			OFFSET userOutput	
	push			OFFSET readVar		
	call			ReadVal
; Stores these numeric values in an array
	add				edi, 4
	loop			_getTen
; Display the integers, their sum, and their truncated average.
	call			CrLf
	push			OFFSET array		
	push			OFFSET sum			
	push			OFFSET average		
	call			SumAvgCalc										
	; Display integers
	mDisplayString	OFFSET displayList
	call			CrLf
	mov				esi, OFFSET array
	mov				ecx, MAXARRAY
	_displayLoop:
	push			[esi]
	push			OFFSET outPut
	call			WriteVal
	cmp				ecx, 1
	je				_done
	add				esi, 4
	mDisplayString	OFFSET commaSpace
	loop			_displayLoop
	call			CrLf
	_done:
	call			CrLf
	; Display sum
	mDisplayString	OFFSET sumStrng
	call			CrLf
	push			OFFSET sum
	push			OFFSET sumOutPut
	call			WriteVal										
	call			CrLf
	; Display average
	mDisplayString	OFFSET avgStrng
	call			CrLf
	push			OFFSET average
	push			OFFSET avgOutPut
	call			WriteVal
	call			CrLf
; Says goodbye
	push			OFFSET goodBye
	call			Farewell

	Invoke ExitProcess,0	; exit to operating system
main ENDP

; ADDITIONAL PROCEDURES:
; ---------------------------------------------------------------------------------
; Name: introduction
; 
; Introduces program and instructs user.
;
; Preconditions: intro1-4 and prgrmTItle1-2 are strings and describe program.
;
; Postconditions: EDX and EBP is changed.
;
; Receives: intro_1-4, prgrmTitle_1-2.
;
; Returns: Displays instructions/intro for user.
; ---------------------------------------------------------------------------------
introduction PROC
	push			ebp
	mov				ebp, esp
	mDisplayString	[ebp + 28]
	call			CrLf
	mDisplayString	[ebp + 24]
	call			CrLf
	call			CrLf
	mDisplayString	[ebp + 20]
	call			CrLf
	mDisplayString	[ebp + 16]
	call			CrLf
	mDisplayString	[ebp + 12]
	call			CrLf
	mDisplayString	[ebp + 8]
	call			CrLf
	call			CrLf
	pop				ebp
	ret				24

introduction ENDP

; ---------------------------------------------------------------------------------
; Name: ReadVal
; 
; Invokes the mGetString macro to get user input in the form of a string of digits.
; Converts (using string primitives) the string of ascii digits to its numeric value
; representation (SDWORD), validating the user’s input is a valid number. Store the
; value in a memory variable.
;
; Preconditions: paramters (input, output, count, read) for mGetString are pushed
; onto stack,
;
; Postconditions: ebp, ecx, edi, esi, ecx, ebx, al, and eax are changed (pushed and
; popped when necessary.
;
; Receives: edi(array), prompt (input param), errorMsg, userOutput(output param),
; readVar (read param),
;
; Returns: Gets user input string number and converts it to decimal value and stores
; in array.
; ---------------------------------------------------------------------------------
ReadVal PROC
	push			ebp
	mov				ebp, esp
	push			ecx
	mov				edi, [ebp + 24]

	; Invoke the mGetString macro to get user input in the form of a string of digits
	_useMacro:
	mGetString		[ebp + 20],[ebp + 12],11,[ebp + 8]
	mov				esi, [ebp + 12]
	mov				ecx, [ebp + 8]
	mov				ebx, 1
	cmp				ecx, 10
	jge				_errorMessage

	; seeing if '-' or '+' sign and between 0-9 digits
	_posSign:
	lodsb
	cmp			al, 43															; - sign
	jne			_subSign
	dec			ecx
	lodsb
	jmp			_numberCheck

	_subSign:
	cmp			al, 45															; + sign
	jne			_numberCheck
	dec			ecx
	mov			ebx, -1															;stores negative character
	lodsb
	
	_numberCheck:
	cld
	cmp			al, 57
	jg			_errorMessage
	cmp			al, 48
	jl			_errorMessage

	;Convert the string of ascii digits to its numeric value representation (SDWORD)
	_continue:
	push		ebx																;save negative if so
	mov			ebx, [edi]
	push		eax																;save al
	push		ebx
	mov			eax, ebx
	mov			ebx, 10
	mul			ebx
	mov			[edi], eax
	pop			ebx
	pop			eax
	sub			al, 48
	add			[edi], al
	dec			ecx
	cmp			ecx, 1
	pop			ebx
	lodsb
	jg			_numberCheck
	cmp			ebx, 1
	je			_done
	mov			eax, [edi]
	neg			eax
	mov			[edi], eax
	jmp			_done

	_errorMessage:
	mDisplayString	[ebp + 16]
	call			CrLf
	jmp				_useMacro

	_done:
	pop				ecx
	pop				ebp
	ret				20



ReadVal ENDP

; ---------------------------------------------------------------------------------
; Name: SumAvgCalc
; 
; Calculates sum and average of input array,
;
; Preconditions: array of 10 numbers, sum SDWORD variable, and average SDWORD variable
; is pushed into stack.
;
; Postconditions: ebp (popped before ret), esi, eax, ecx, ebx, and edx are changed.
;
; Receives: array (ebp + 16), sum SDWORD (ebp + 12), and average SDWORD (ebp + 8).
;
; Returns: Calculates the sum and average of the array and stores it into
; sum and average variables.
; ---------------------------------------------------------------------------------
SumAvgCalc PROC
	push			ebp
	mov				ebp, esp
	mov				esi, [ebp + 16]
	mov				eax, 0
	mov				ecx, MAXARRAY
	_sumLoop:
	add				eax, [esi]
	add				esi, 4
	loop			_sumLoop

	mov				ebx, [ebp + 12]
	mov				[ebx], eax
	xor				edx, edx
	mov				ebx, MAXARRAY
	cdq				
	div				ebx
	mov				ebx, [ebp + 8]
	mov				[ebx], eax

	pop				ebp
	ret				12

SumAvgCalc ENDP

; ---------------------------------------------------------------------------------
; Name: WriteVal
; 
; Converts a numeric SDWORD value (input parameter, by value) to a string of ASCII
; digits and Invoke the mDisplayString macro to print the ASCII representation of
; the SDWORD value to the output.
;
; Preconditions: number/value and empty string output is pushed onto stack.
;
; Postconditions: ebp, ecx, edi, eax, al, ebx, and edx ar changed.
;
; Receives: empty string (ebp + 8) and SDWORD integer (ebp + 12)
;
; Returns: Displays numeric value as string.
; ---------------------------------------------------------------------------------
WriteVal PROC
	push			ebp
	mov				ebp, esp
	push			ecx
	mov				edi, [ebp + 8]						; tba string
	mov				eax, [ebp + 12]	                    ; sdword number
	cmp				eax, 0
	jge				_toASCII

	_negNum:
	push			eax
	mov				al, 45
	stosb
	mDisplayString	[ebp + 8]
	dec				edi
	pop				eax
	neg				eax
	jmp				_toASCII

	_toASCII:
	mov				ebx, 10
	cdq
	div				ebx
	add				edx, 48
	push			eax
	mov				eax, edx
	stosb
	pop				eax
	cmp				eax, 0
	je				_done
	jmp				_toASCII

	_done:
	mDisplayString  [ebp + 8]
	pop				ecx
	pop				ebp
	ret				8

WriteVal ENDP

; ---------------------------------------------------------------------------------
; Name: farewell
; 
; Says goodbye to user
;
; Preconditions: program is finished, goodBye is string
;
; Postconditions: EDX and EBP is changed
;
; Receives: goodBye
;
; Returns: Displays goodbye message to user
; ---------------------------------------------------------------------------------
Farewell PROC
	push			ebp
	mov				ebp, esp
	mDisplayString	[ebp + 8]
	pop				ebp
	ret				4
Farewell ENDP


END main
