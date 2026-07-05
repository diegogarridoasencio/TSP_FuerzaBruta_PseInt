Algoritmo TSP_ProgramacionDinamica
	Definir n Como Entero
	// n: Número total de ciudades
    // dist: Matriz de distancias
    // memo: Matriz de almacenamiento de tamaño [2^n, n]
	n <- 5 
	Dimension dist[5, 5]
	Dimension memo[32, 5] 
	
	// Inicializar memo con -1
	Para i <- 0 Hasta 31 Hacer
		Para j <- 0 Hasta 4 Hacer
			memo[i, j] <- -1
		FinPara
	FinPara
	
	Escribir "Resultado: ", ResolverTSP(1, 0, n, dist, memo)
FinAlgoritmo

Funcion costoOptimo <- ResolverTSP(mascara, ciudadActual, n, dist, memo Por Referencia)
	Definir costoOptimo, minimoTotal, proximaCiudad, nuevaMascara, costoCamino Como Real
	Definir bitEncendido Como Entero
	
	// Caso Base: Si la máscara tiene todos sus bits en 1 (2^n - 1)
	Si mascara == (2^n - 1) Entonces
		costoOptimo <- dist[ciudadActual, 0]
	Sino
		// Si el subproblema ya fue calculado, retornar valor guardado
		Si memo[mascara, ciudadActual] <> -1 Entonces
			costoOptimo <- memo[mascara, ciudadActual]
		Sino
			minimoTotal <- 999999
			
			Para proximaCiudad <- 0 Hasta n - 1 Hacer
				// VERIFICACIÓN DE BIT CORREGIDA:
				// Usamos TRUNC y MOD para verificar si el bit 'proximaCiudad' está en 0
				bitEncendido <- TRUNC(mascara / (2^proximaCiudad)) MOD 2
				
				Si bitEncendido == 0 Entonces
					// Encender el bit: suma de potencias
					nuevaMascara <- mascara + (2^proximaCiudad)
					
					costoCamino <- dist[ciudadActual, proximaCiudad] + ResolverTSP(nuevaMascara, proximaCiudad, n, dist, memo)
					
					Si costoCamino < minimoTotal Entonces
						minimoTotal <- costoCamino
					FinSi
				FinSi
			FinPara
			
			// Guardar en la tabla de memoización
			memo[mascara, ciudadActual] <- minimoTotal
			costoOptimo <- minimoTotal
		FinSi
	FinSi
FinFuncion
