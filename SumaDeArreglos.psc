Algoritmo SumaDeArreglos

	Definir vectorA, vectorB, vectorSuma Como Entero
	Definir i Como Entero

	Dimension vectorA[5]
	Dimension vectorB[5]
	Dimension vectorSuma[5]
	

	Escribir "datos del primer arreglo"
	Para i <- 1 Hasta 5 Hacer
		Escribir "Ingrese el numero para la posición ", i, " del arreglo A:"
		Leer vectorA[i]
	FinPara
	
	Escribir "datos del segundo arreglo"
	Para i <- 1 Hasta 5 Hacer
		Escribir "Ingrese el numero para la posición ", i, " del arreglo B:"
		Leer vectorB[i]
	FinPara

	Para i <- 1 Hasta 5 Hacer
		vectorSuma[i] <- vectorA[i] + vectorB[i]
	FinPara
	
	Escribir " "
	Escribir " Suma de los 2 arays"
	Para i <- 1 Hasta 5 Hacer
		Escribir "Posicion ", i, ": ", vectorA[i], " + ", vectorB[i], " = ", vectorSuma[i]
	FinPara
	
FinAlgoritmo