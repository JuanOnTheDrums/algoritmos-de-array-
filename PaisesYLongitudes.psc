Algoritmo PaisesYLongitudes
	Definir nombresPaises Como Caracter
	Definir cantidadLetras Como Entero
	Definir i Como Entero
	
	Dimension nombresPaises[5]
	Dimension cantidadLetras[5]
	
	Escribir "ingrso de datos"
	Para i <- 1 Hasta 5 Hacer
		Escribir "Ingrese el nombre del país #", i, ":"
		Leer nombresPaises[i]
	FinPara
	
	Para i <- 1 Hasta 5 Hacer
		cantidadLetras[i] <- Longitud(nombresPaises[i])
	FinPara
	

	Escribir " "
	Escribir "Resultados"
	Escribir "País  ->  Letras"
	
	Para i <- 1 Hasta 5 Hacer
		Escribir nombresPaises[i], " -> ", cantidadLetras[i]
	FinPara
	
FinAlgoritmo