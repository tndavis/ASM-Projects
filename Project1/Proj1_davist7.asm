TITLE Elementary Arithmetic     (Proj1_davist7.asm)

; Author: Taylor Davis
; Last Modified: 4/15/2022
; OSU email address: davist7@oregonstate.edu
; Course number/section:   CS271 Section 400
; Project Number:       1          Due Date: 4/17/22
; Description: This program introduces myself, displays instructions, asks for 3 descending numbers from the user,
;              calculates the sum and differences of those numbers, and displays a closing message.

INCLUDE Irvine32.inc

; (insert macro definitions here)

; (insert constant definitions here)

.data

 userInputA		DWORD ?
 userInputB		DWORD ?
 userInputC		DWORD ?
 intro_1		BYTE  "Elementary Arithmetic   by Taylor Davis",0
 intro_2		BYTE  "Enter 3 numbers A > B > C, and I'll show you the sums and differences.",0
 promptA		BYTE  "First number: ",0
 promptB		BYTE  "Second number: ",0
 promptC		BYTE  "Third number: ",0
 resultAplusB	DWORD ?
 resultAsubB	DWORD ?
 resultAplusC	DWORD ?
 resultAsubC	DWORD ?
 resultBplusC	DWORD ?
 resultBsubC	DWORD ?
 resultSumall	DWORD ?
 addString		BYTE  " + ",0
 subString		BYTE  " - ",0
 equalString    BYTE  " = ",0
 goodBye		BYTE  "Thanks for using Elementary Arithmetic!  Goodbye!",0


.code
main PROC

; introduction
 mov	EDX, OFFSET intro_1
 call	WriteString
 call	CrLf
 mov	EDX, OFFSET intro_2
 call	WriteString
 call	CrLf


; get data
 mov	EDX, OFFSET promptA		; first number
 call	WriteString
 call	ReadInt
 mov	userInputA, EAX
 call	CrLf
 mov	EDX, OFFSET promptB		; second number
 call	WriteString
 call	ReadInt
 mov	userInputB, EAX
 call	CrLf
 mov	EDX, OFFSET promptC		; third number
 call	WriteString
 call	ReadInt
 mov	UserInputC, EAX
 call	CrLf

; calculate required values
 mov	EAX, userInputA
 add	EAX, userInputB
 mov	resultAplusB, EAX		; A + B

 mov	EAX, userInputA
 sub	EAX, userInputB
 mov	resultAsubB, EAX		; A - B

 mov	EAX, userInputA
 add	EAX, userInputC
 mov	resultAplusC, EAX		; A + C

 mov	EAX, userInputA
 sub	EAX, userInputC
 mov	resultAsubC, EAX		; A - C

 mov	EAX, userInputB
 add	EAX, userInputC
 mov	resultBplusC, EAX		; B + C

 mov	EAX, userInputB
 sub	EAX, userInputC
 mov	resultBsubC, EAX		; B - C

 mov	EAX, userInputA
 add	EAX, userInputB
 add	EAX, userInputC
 mov	resultSumall, EAX		; A + B + c



; display results
 mov	EAX, userInputA
 call	WriteDec
 mov	EDX, OFFSET addString
 call	WriteString
 mov	EAX, userInputB
 call	WriteDec
 mov	EDX, OFFSET equalString
 call	WriteString
 mov	EAX, resultAplusB
 call	WriteDec
 call	CrLf

 mov	EAX, userInputA
 call	WriteDec
 mov	EDX, OFFSET subString
 call	WriteString
 mov	EAX, userInputB
 call	WriteDec
 mov	EDX, OFFSET equalString
 call	WriteString
 mov	EAX, resultAsubB
 call	WriteDec
 call	CrLf

 mov	EAX, userInputA
 call	WriteDec
 mov	EDX, OFFSET addString
 call	WriteString
 mov	EAX, userInputC
 call	WriteDec
 mov	EDX, OFFSET equalString
 call	WriteString
 mov	EAX, resultAplusC
 call	WriteDec
 call	CrLf

 mov	EAX, userInputA
 call	WriteDec
 mov	EDX, OFFSET subString
 call	WriteString
 mov	EAX, userInputC
 call	WriteDec
 mov	EDX, OFFSET equalString
 call	WriteString
 mov	EAX, resultAsubC
 call	WriteDec
 call	CrLf

 mov	EAX, userInputB
 call	WriteDec
 mov	EDX, OFFSET addString
 call	WriteString
 mov	EAX, userInputC
 call	WriteDec
 mov	EDX, OFFSET equalString
 call	WriteString
 mov	EAX, resultBplusC
 call	WriteDec
 call	CrLf

 mov	EAX, userInputB
 call	WriteDec
 mov	EDX, OFFSET subString
 call	WriteString
 mov	EAX, userInputC
 call	WriteDec
 mov	EDX, OFFSET equalString
 call	WriteString
 mov	EAX, resultBsubC
 call	WriteDec
 call	CrLf

 mov	EAX, userInputA
 call	WriteDec
 mov	EDX, OFFSET addString
 call	WriteString
 mov	EAX, userInputB
 call	WriteDec
 mov	EDX, OFFSET addstring
 call	WriteString
 mov	EAX, userInputC
 call	WriteDec
 mov	EDX, OFFSET equalString
 call	WriteString
 mov	EAX, resultAplusB
 call	WriteDec
 call	CrLf


; say goodbye
 mov	EDX, OFFset goodBye
 call	WriteString
 call	CrLf


	Invoke ExitProcess,0	; exit to operating system
main ENDP



END main
