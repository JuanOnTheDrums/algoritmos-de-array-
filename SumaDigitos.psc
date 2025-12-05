Algoritmo SumaDigitos
	Definir numerosEntrada, numerosSalida Como Entero
	Definir i, decena, unidad Como Entero
	Dimension numerosEntrada[10]
	Dimension numerosSalida[10]
	Escribir "ingrese 10 numeros de 2 digitos"
	Para i <- 1 Hasta 10 Hacer
		Repetir
			Escribir "Ingrese numero ", i, " (entre 10 y 99):"
			Leer numerosEntrada[i]
			Si numerosEntrada[i] < 10 O numerosEntrada[i] > 99 Entonces
				Escribir "Error: El numero debe ser de dos digitos."
			FinSi
		Hasta Que numerosEntrada[i] >= 10 Y numerosEntrada[i] <= 99
	FinPara
	Para i <- 1 Hasta 10 Hacer	
		decena <- trunc(numerosEntrada[i] / 10) 
		unidad <- numerosEntrada[i] MOD 10      
		numerosSalida[i] <- decena + unidad
	FinPara
	Escribir "resultados"
	Escribir "Entrada -> Suma Digitos"

	Para i <- 1 Hasta 10 Hacer
		Escribir "   ", numerosEntrada[i], "    ->      ", numerosSalida[i]
	FinPara

FinAlgoritmo