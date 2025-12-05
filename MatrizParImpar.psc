Algoritmo MatrizParImpar
	
	definir m, n como entero
	definir i, j como entero
	definir num como entero
	definir matriz como entero
	definir matrizpi como caracter
	
	escribir "ingrese numero de filas"
	leer m
	escribir "ingrese numero de columnas"
	leer n
	
	dimension matriz[m,n]
	dimension matrizpi[m,n]
	
	para i <- 1 hasta m hacer
		para j <- 1 hasta n hacer
			escribir "ingrese numero [", i, ",", j, "]"
			leer num
			matriz[i,j] <- num
			
			si num % 2 = 0 entonces
				matrizpi[i,j] <- "p"
			sino
				matrizpi[i,j] <- "i"
			finsi
		finpara
	finpara
	
	escribir "matris original:"
	para i <- 1 hasta m hacer
		para j <- 1 hasta n hacer
			escribir sin saltar matriz[i,j], " "
		finpara
		escribir " "
	finpara
	
	escribir "matriz p/i:"
	para i <- 1 hasta m hacer
		para j <- 1 hasta n hacer
			escribir sin saltar matrizpi[i,j], " "
		finpara
		escribir " "
	finpara
	
FinAlgoritmo
