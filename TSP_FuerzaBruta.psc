Algoritmo TSP_FuerzaBruta
	// n: Número total de ciudades (nodos)
    // dist: Matriz bidimensional con las distancias entre ciudades
    // visitado: Arreglo lógico para marcar las ciudades ya incluidas en la ruta actual
    n <- 4 
    Dimension dist[4, 4]
    Dimension visitado[4]
    
    Para i <- 0 Hasta n - 1 Hacer
        visitado[i] <- Falso
    FinPara
    
    visitado[0] <- Verdadero
    Escribir "El costo mínimo es: ", BuscarPermutaciones(0, 1, 0, n, dist, visitado)
FinAlgoritmo

Funcion costoOptimo <- BuscarPermutaciones(ciudadActual, ciudadesVisitadas, costoActual, n, dist, visitado)
    Definir costoOptimo, minimoTotal, proximaCiudad, costoCamino Como Entero
    
    Si ciudadesVisitadas = n Entonces
		// Caso base: Se visitaron todos los puntos. Regresa a la sede central (ciudad 0)
        costoOptimo <- costoActual + dist[ciudadActual, 0]
    Sino
        minimoTotal <- 999999
        Para proximaCiudad <- 0 Hasta n - 1 Hacer
            Si visitado[proximaCiudad] = Falso Entonces
				// Marcar como visitada (Backtracking)
                visitado[proximaCiudad] <- Verdadero
                
                costoCamino <- BuscarPermutaciones(proximaCiudad, ciudadesVisitadas + 1, costoActual + dist[ciudadActual, proximaCiudad], n, dist, visitado)
                
                Si costoCamino < minimoTotal Entonces
                    minimoTotal <- costoCamino
                FinSi
                // Desmarcar para evaluar otras rutas alternativas
                visitado[proximaCiudad] <- Falso
            FinSi
        FinPara
        costoOptimo <- minimoTotal
    FinSi
FinFuncion