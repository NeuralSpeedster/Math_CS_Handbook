"""Дейкстра с двоичной кучей: O((V + E) log V), неотрицательные веса."""
import heapq


def dijkstra(graph, s):
    """graph: список смежности, graph[v] = [(u, w), ...]. Возвращает dist, parent."""
    n = len(graph)
    INF = float("inf")
    dist = [INF] * n
    parent = [-1] * n
    dist[s] = 0
    pq = [(0, s)]
    while pq:
        d, v = heapq.heappop(pq)
        if d > dist[v]:          # устаревшая запись в куче
            continue
        for u, w in graph[v]:
            nd = d + w
            if nd < dist[u]:
                dist[u] = nd
                parent[u] = v
                heapq.heappush(pq, (nd, u))
    return dist, parent
