Algoritmo SumaDiagonalPrincipal
	Definir matriz Como Entero
	Definir N, i, j, sumaDiagonal Como Entero
	
	Escribir "Ingrese el tamaño (N) de la matriz cuadrada (N x N):"
	Leer N
	Dimension matriz[N, N]
	
	sumaDiagonal <- 0

	Escribir " "
	Escribir "Llenando la matris"
	Para i <- 1 Hasta N Hacer
		Para j <- 1 Hasta N Hacer
			Escribir "Ingrese valor para la posicion [", i, "][", j, "]:"
			Leer matriz[i, j]
		FinPara
	FinPara
	Para i <- 1 Hasta N Hacer
		sumaDiagonal <- sumaDiagonal + matriz[i, i]
	FinPara
	Escribir " "
	Escribir "Matris ingresada"
	Para i <- 1 Hasta N Hacer
		Para j <- 1 Hasta N Hacer
			Escribir Sin Saltar matriz[i, j], " "
		FinPara
		Escribir "" 
	FinPara
	
	Escribir "La suma de los elementos en la diagonal principal es: ", sumaDiagonal
	
FinAlgoritmo