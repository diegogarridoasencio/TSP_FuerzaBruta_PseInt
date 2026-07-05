import sys

def tsp_fuerza_bruta(ciudad_actual, ciudades_visitadas, costo_actual, n, dist, visitado):
    # Caso base: se visitaron todas las ciudades, regresar al origen
    if ciudades_visitadas == n:
        return costo_actual + dist[ciudad_actual][0]
    
    minimo_total = sys.maxsize
    
    for proxima_ciudad in range(n):
        if not visitado[proxima_ciudad]:
            # Marcar como visitada
            visitado[proxima_ciudad] = True
            
            costo_camino = tsp_fuerza_bruta(proxima_ciudad, ciudades_visitadas + 1, 
            costo_actual + dist[ciudad_actual][proxima_ciudad], 
            n, dist, visitado)
            
            minimo_total = min(minimo_total, costo_camino)
            
            # Desmarcar para evaluar otras rutas (Backtracking)
            visitado[proxima_ciudad] = False
            
    return minimo_total

# Ejemplo de uso: Matriz de distancias 4x4
n = 4
dist = [
    [0, 10, 15, 20],
    [10, 0, 35, 25],
    [15, 35, 0, 30],
    [20, 25, 30, 0]
]
visitado = [False] * n
visitado[0] = True
print(f"Costo mínimo (Fuerza Bruta): {tsp_fuerza_bruta(0, 1, 0, n, dist, visitado)}")