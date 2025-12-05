Algoritmo GastoSemanal

	Definir gastos Como Real
	Definir i Como Entero
	Definir totalGasto, promedio Como Real

	Dimension gastos[7]

	totalGasto <- 0
	
	Escribir "Ingrese los gastos diarios de la semana"
	Para i <- 1 Hasta 7 Hacer
		Escribir "Gasto del dia ", i, ":"
		Leer gastos[i]
		totalGasto <- totalGasto + gastos[i]
	FinPara
	promedio <- totalGasto / 7

	Escribir "Reporte semanal"
	Escribir "Gasto Total de la Semana: ", totalGasto
	Escribir "Numero de dias analizados: 7"
	Escribir " "
	Escribir "El promedio de gasto semanal es: ", promedio
	
FinAlgoritmo