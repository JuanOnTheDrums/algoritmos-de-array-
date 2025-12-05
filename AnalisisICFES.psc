Algoritmo AnalisisICFES
	Definir nombres Como Caracter
	Definir puntajes, i, puntajeMax, puntajeMin, indiceMax, indiceMin Como Entero
	Definir sumaPuntajes, promedio Como Real
	
	Dimension nombres[10]
	Dimension puntajes[10]

	sumaPuntajes <- 0
	puntajeMax <- -1 
	puntajeMin <- 401 
	indiceMax <- 0
	indiceMin <- 0

	Escribir "ingrese 10 estudiantes"
	Para i <- 1 Hasta 10 Hacer
		Escribir "Estudiante ", i, ":"
		Escribir "Ingrese el nombre del estudiante:"
		Leer nombres[i]
		Repetir
			Escribir "Ingrese el puntaje ICFES (1 a 400):"
			Leer puntajes[i]
			Si puntajes[i] < 1 O puntajes[i] > 400 Entonces
				Escribir "Error: El puntaje debe estar entre 1 y 400. Intente de nuevo."
			FinSi
		Hasta Que puntajes[i] >= 1 Y puntajes[i] <= 400
		sumaPuntajes <- sumaPuntajes + puntajes[i]
		Si puntajes[i] > puntajeMax Entonces
			puntajeMax <- puntajes[i]
			indiceMax <- i
		FinSi
		Si puntajes[i] < puntajeMin Entonces
			puntajeMin <- puntajes[i]
			indiceMin <- i 
		FinSi
		
	FinPara
	promedio <- sumaPuntajes / 10
	Escribir "analisis de puntajes de ICFES"
	Escribir "resultados individuales"
	Escribir "Estudiante con el mayor puntaje ("  puntajeMax "):"
	Escribir "Nombre: ", nombres[indiceMax]
	Escribir "Estudiante con el menor puntaje ("  puntajeMin "):"
	Escribir "Nombre: ", nombres[indiceMin]
	Escribir "Resultado grupal"
	Escribir "Puntaje Promedio del grupo: ", promedio
FinAlgoritmo