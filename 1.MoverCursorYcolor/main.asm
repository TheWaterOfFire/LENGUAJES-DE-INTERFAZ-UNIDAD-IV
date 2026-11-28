   INCLUDE Irvine32.inc

   .data

   aviso BYTE "Presione una tecla para continuar.", 0
   mensajeInicio BYTE "ABCD", 0
   reemplazo BYTE "XY", 0

   .code
   main PROC
       mov eax, green + (yellow*16)
       call setTextColor
       call Clrscr

       mov edx, OFFSET aviso
       call WriteString
       call readChar

       mov dl,60
       mov dh, 20
       call Gotoxy

       mov edx, OFFSET mensajeInicio
       call WriteString
       call readChar

       mov dl, 61
       mov dh, 20
       call Gotoxy
       call readChar


       mov eax, 5 + (white*16)
       call setTextColor

       mov edx, OFFSET reemplazo
       call WriteString 
       call readChar

       exit

   main ENDP
   END main