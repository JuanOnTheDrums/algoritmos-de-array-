Algoritmo VentaBoletasConcierto
	
	definir cedulas como caracter
	definir cantmax, disponibles, i, indice, opcion, cantidad como entero
	definir cedula como caracter
	definir existe como logico
	
	cantmax <- 100
	disponibles <- cantmax
	indice <- 0
	
	dimension cedulas[cantmax]

	
	mientras opcion <> 2 hacer
		
		escribir " "
		escribir "boletas disponibles: ", disponibles
		escribir "1. Comprar boleta"
		escribir "2. salir"
		leer opcion
		
		segun opcion hacer
			
			1:
				si disponibles = 0 entonces
					escribir "boletas agotadas"
					
				sino
					escribir "ingrese cedula"
					leer cedula
					
					existe <- falso
					i <- 1
					
					mientras i <= indice y existe = falso hacer
						si cedulas[i] = cedula entonces
							existe <- verdadero
						finsi
						i <- i + 1
					finmientras
					
					si existe entonces
						escribir "venta rechazada, cedula repetida"
					sino
						repetir
							escribir "cuantas boletas desea (1 a 4)"
							leer cantidad
						hasta que cantidad >= 1 y cantidad <= 4
						
						si cantidad <= disponibles entonces
							indice <- indice + 1
							cedulas[indice] <- cedula
							disponibles <- disponibles - cantidad
							escribir "venta exitosa"
						sino
							escribir "solo quedan ", disponibles
						finsi
					finsi
				finsi
				
			2:
				escribir "saliendo"
				
			de otro modo:
				escribir "opcion no valida"
				
		finsegun
		
	finmientras
	
	si disponibles = 0 entonces
		escribir "todas las boletas vendidas"
	finsi
	
FinAlgoritmo
