Algoritmo TemperaturasSemana
	
	definir temp como entero
	definir matriz como entero
	definir i, opcion, dia, mayor, diamayor como entero
	definir dias como caracter
	
	dimension matriz[7,2]
	dimension dias[7]
	
	dias[1] <- "lunes"
	dias[2] <- "martes"
	dias[3] <- "miercoles"
	dias[4] <- "jueves"
	dias[5] <- "viernes"
	dias[6] <- "sabado"
	dias[7] <- "domingo"
	
	para i <- 1 hasta 7 hacer
		escribir "ingrese temperatura minima del dia ", dias[i]
		leer matriz[i,1]
		
		escribir "ingrese temperatura maxima del dia ", dias[i]
		leer matriz[i,2]
	finpara
	
	
	
	mientras opcion <> 3 hacer
		escribir " "
		escribir "1. consultar dia con mayor temperatura maxima"
		escribir "2. consultar temperatura de un dia"
		escribir "3. salir"
		leer opcion
		
		segun opcion hacer
			
			1:
				mayor <- matriz[1,2]
				diamayor <- 1
				
				para i <- 2 hasta 7 hacer
					si matriz[i,2] > mayor entonces
						mayor <- matriz[i,2]
						diamayor <- i
					finsi
				finpara
				
				escribir "el dia ", dias[diamayor], " la temperatura maxima fue de ", mayor, " grados"
				
			2:
				escribir "ingrese numero de dia (1 a 7)"
				leer dia
				
				si dia >= 1 y dia <= 7 entonces
					escribir "dia ", dias[dia]
					escribir "temperatura minima: ", matriz[dia,1]
					escribir "temperatura maxima: ", matriz[dia,2]
				sino
					escribir "dia no valido"
				finsi
				
			3:
				escribir "saliendo"
				
			de otro modo:
				escribir "opcion no valida"
				
		finsegun
		
	finmientras
	
FinAlgoritmo
