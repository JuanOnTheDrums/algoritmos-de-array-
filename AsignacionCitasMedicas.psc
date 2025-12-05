Algoritmo AsignacionCitasMedicas
		Definir Citas Como Caracter 
		Definir N_CITAS Como Entero
		Definir i, j, opcion Como Entero
		Definir cedulaIngresada Como Caracter
		Definir encontrado Como Logico
		
		N_CITAS <- 8
		Dimension Citas[N_CITAS,2] 
		Citas[1,1] <- "08:00" ; Citas[1,2] <- "0"
		Citas[2,1] <- "09:00" ; Citas[2,2] <- "0"
		Citas[3,1] <- "10:00" ; Citas[3,2] <- "0"
		Citas[4,1] <- "11:00" ; Citas[4,2] <- "0"
		Citas[5,1] <- "1:00" ; Citas[5,2] <- "0" 
		Citas[6,1] <- "2:00" ; Citas[6,2] <- "0"
		Citas[7,1] <- "3:00" ; Citas[7,2] <- "0"
		Citas[8,1] <- "4:00" ; Citas[8,2] <- "0"
		Escribir "Sistema"
		Mientras opcion <> 4 Hacer
			Escribir "1. Asignar Nueva Cita"
			Escribir "2. Consultar Todas las Citas Asignadas"
			Escribir "3. Consultar Cita por Número de Documento"
			Escribir "4. Salir"
			Escribir "recorda que solo atendemos de las 8 a 11 y de 1 a 4 porque a las 12 comemos jejeje"
			Escribir "Seleccione una opción:"
			Leer opcion
			
			Segun opcion Hacer
				1: 
					Escribir "Asignacion de citas"
					i <- 1
					encontrado <- Falso
					Mientras i <= N_CITAS Y encontrado = Falso Hacer
						Si Citas[i, 2] = "0" Entonces
							encontrado <- Verdadero
						SiNo
							i <- i + 1
						FinSi
					FinMientras
					
					Si encontrado Entonces
						Escribir "Se encontró espacio libre a las ", Citas[i, 1]
						Escribir "Ingrese su numero de Cedula:"
						Leer cedulaIngresada
						j <- 1
						encontrado <- Falso
						Mientras j <= N_CITAS Y encontrado = Falso Hacer
							Si Citas[j, 2] = cedulaIngresada Entonces
								encontrado <- Verdadero
							FinSi
							j <- j + 1
						FinMientras
						
						Si encontrado Entonces
							Escribir "El documento ya tiene una cita asignada a las ", Citas[j - 1, 1]
						SiNo
							
							Citas[i, 2] <- cedulaIngresada
							Escribir "Cita asignada exitosamente a las ", Citas[i, 1]
						FinSi
					SiNo
						Escribir "no hay citas disponibles hoy."
					FinSi
					
				2: 
					Escribir "Reporte de citas asignadas"
					Escribir "Hora | Documento"
					encontrado <- Falso
					Para i <- 1 Hasta N_CITAS Hacer
						Si Citas[i, 2] <> "0" Entonces
							Escribir Citas[i, 1], "  | ", Citas[i, 2]
							encontrado <- Verdadero
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "Aún no hay citas asignadas."
					FinSi
					
				3: 
					Escribir "consulta por documento"
					Escribir "Ingrese el número de Cédula a buscar:"
					Leer cedulaIngresada
					
					encontrado <- Falso
					Para i <- 1 Hasta N_CITAS Hacer
						Si Citas[i, 2] = cedulaIngresada Entonces
							Escribir "Cita encontrada: Hora ", Citas[i, 1], " con Cédula ", Citas[i, 2]
							encontrado <- Verdadero
						FinSi
					FinPara
					
					Si encontrado = Falso Entonces
						Escribir "No se encontró ninguna cita para ese documento."
					FinSi
					
				4: 
					Escribir "Saliendo del sistema."
					
				De Otro Modo:
					Escribir "Opción no válida. Por favor, ingrese 1, 2, 3 o 4."
			FinSegun
		FinMientras
FinAlgoritmo
