Algoritmo ConjuntoResidencial
	
	definir habitantes como entero
	definir torre, piso, apto como entero
	definir opcion como entero
	definir total, cont, suma como entero
	definir prom como real
	
	dimension habitantes[3,5,4]
	
	para torre <- 1 hasta 3 hacer
		para piso <- 1 hasta 5 hacer
			para apto <- 1 hasta 4 hacer
				habitantes[torre,piso,apto] <- 0
			finpara
		finpara
	finpara
	
	mientras opcion <> 6 hacer
		escribir "1. agregar habitantes"
		escribir "2. consultar apartamento"
		escribir "3. total habitantes"
		escribir "4. promedio por piso de cada torre"
		escribir "5. promedio por torre"
		escribir "6. salir"
		leer opcion
		
		segun opcion hacer
			
			1:
				para torre <- 1 hasta 3 hacer
					para piso <- 1 hasta 5 hacer
						para apto <- 1 hasta 4 hacer
							habitantes[torre,piso,apto] <- azar(5) + 1
						finpara
					finpara
				finpara
				escribir "habitantes cargados"
			2:
				escribir "ingrese torre (1-3)"
				leer torre
				escribir "ingrese piso (1-5)"
				leer piso
				escribir "ingrese apartamento (1-4)"
				leer apto
				escribir "habitantes: ", habitantes[torre,piso,apto]
			3:
				total <- 0
				para torre <- 1 hasta 3 hacer
					para piso <- 1 hasta 5 hacer
						para apto <- 1 hasta 4 hacer
							total <- total + habitantes[torre,piso,apto]
						finpara
					finpara
				finpara
				escribir "total habitantes: ", total
			4:
				para torre <- 1 hasta 3 hacer
					escribir "torre ", torre
					para piso <- 1 hasta 5 hacer
						suma <- 0
						para apto <- 1 hasta 4 hacer
							suma <- suma + habitantes[torre,piso,apto]
						finpara
						prom <- suma / 4
						escribir "piso ", piso, ": ", prom
					finpara
				finpara
			5:
				para torre <- 1 hasta 3 hacer
					suma <- 0
					cont <- 0
					para piso <- 1 hasta 5 hacer
						para apto <- 1 hasta 4 hacer
							suma <- suma + habitantes[torre,piso,apto]
							cont <- cont + 1
						finpara
					finpara
					prom <- suma / cont
					escribir "promedio torre ", torre, ": ", prom
				finpara
				
			6:
				escribir "saliendo"
				
			de otro modo:
				escribir "opcion no valida"
				
		finsegun
		
	finmientras
	
FinAlgoritmo

