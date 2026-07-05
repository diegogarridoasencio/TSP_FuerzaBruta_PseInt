def tsp_bitmask_dp(mascara, ciudad_actual, n, dist, memo):
    # Caso base: todos los bits en 1 (todas las ciudades visitadas)
    if mascara == (1 << n) - 1:
        return dist[ciudad_actual][0]
    
    # Retornar valor guardado si ya fue calculado
    if memo[mascara][ciudad_actual] != -1:
        return memo[mascara][ciudad_actual]
    
    minimo_total = float('inf')
    
    for proxima_ciudad in range(n):
        # Verifica si la ciudad 'proxima_ciudad' no ha sido visitada
        if not (mascara & (1 << proxima_ciudad)):
            nueva_mascara = mascara | (1 << proxima_ciudad)
            costo_camino = dist[ciudad_actual][proxima_ciudad] + \
                           tsp_bitmask_dp(nueva_mascara, proxima_ciudad, n, dist, memo)
            minimo_total = min(minimo_total, costo_camino)
            
    memo[mascara][ciudad_actual] = minimo_total
    return minimo_total

# Inicio para 5 ciudades
n = 5
# Definir matriz de distancias 5x5 aquí...
dist = [[0, 10, 15, 20, 25], [10, 0, 35, 25, 30], [15, 35, 0, 30, 20], [20, 25, 30, 0, 15], [25, 30, 20, 15, 0]]
memo = [[-1 for _ in range(n)] for _ in range(1 << n)]
print(f"Costo mínimo (Bitmask DP): {tsp_bitmask_dp(1, 0, n, dist, memo)}")