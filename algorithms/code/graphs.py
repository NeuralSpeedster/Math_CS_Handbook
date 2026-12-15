"""Графы: представления, DFS, BFS, связность, двудольность, топосорт. O(V + E)."""
from collections import deque


def to_adjacency(n, edges, directed=False):
    """Список смежности: g[u] — соседи вершины u (рёбра (u, v) или (u, v, вес))."""
    g = [[] for _ in range(n)]
    for e in edges:
        u, v = e[0], e[1]
        g[u].append(v)
        if not directed:
            g[v].append(u)
    return g


def to_matrix(n, edges):
    """Матрица смежности неориентированного графа: m[u][v] = 1 для каждого ребра."""
    m = [[0] * n for _ in range(n)]
    for e in edges:
        m[e[0]][e[1]] = m[e[1]][e[0]] = 1
    return m


def dfs_order(g, start):
    """Порядок входа при DFS из start (рекурсивно)."""
    seen = [False] * len(g)
    order = []

    def go(v):
        seen[v] = True
        order.append(v)
        for to in g[v]:
            if not seen[to]:
                go(to)

    go(start)
    return order


def dfs_all(g):
    """Порядок обхода леса DFS: компоненты связности по порядку вершин."""
    seen = [False] * len(g)
    order = []

    def go(v):
        seen[v] = True
        order.append(v)
        for to in g[v]:
            if not seen[to]:
                go(to)

    for v in range(len(g)):
        if not seen[v]:
            go(v)
    return order


def components(g):
    """Компоненты связности неориентированного графа."""
    seen = [False] * len(g)
    comps = []
    for s in range(len(g)):
        if seen[s]:
            continue
        seen[s] = True
        stack, comp = [s], []
        while stack:
            v = stack.pop()
            comp.append(v)
            for to in g[v]:
                if not seen[to]:
                    seen[to] = True
                    stack.append(to)
        comps.append(sorted(comp))
    return comps


def bfs_dist(g, start):
    """Расстояния от start по числу рёбер и родители; недостижимые — -1."""
    n = len(g)
    dist = [-1] * n
    parent = [-1] * n
    dist[start] = 0
    q = deque([start])
    while q:
        v = q.popleft()
        for to in g[v]:
            if dist[to] == -1:
                dist[to] = dist[v] + 1
                parent[to] = v
                q.append(to)
    return dist, parent


def bfs_layers(g, start):
    """Слои BFS: список списков вершин с одинаковым расстоянием от start."""
    dist, _ = bfs_dist(g, start)
    layers = []
    for v, d in enumerate(dist):
        if d >= 0:
            while len(layers) <= d:
                layers.append([])
            layers[d].append(v)
    return layers


def is_bipartite(g):
    """Двудольность: (True, color) или (False, None) при нечётном цикле."""
    n = len(g)
    color = [-1] * n
    for s in range(n):
        if color[s] != -1:
            continue
        color[s] = 0
        q = deque([s])
        while q:
            v = q.popleft()
            for to in g[v]:
                if color[to] == -1:
                    color[to] = color[v] ^ 1
                    q.append(to)
                elif color[to] == color[v]:
                    return False, None
    return True, color


def has_cycle_undirected(g):
    """Есть ли цикл в неориентированном графе (DFS, передаём родителя)."""
    seen = [False] * len(g)

    def go(v, p):
        seen[v] = True
        for to in g[v]:
            if to == p:
                continue
            if seen[to] or go(to, v):
                return True
        return False

    for v in range(len(g)):
        if not seen[v] and go(v, -1):
            return True
    return False


def has_cycle_directed(g):
    """Есть ли цикл в ориентированном графе (DFS с цветами 0/1/2)."""
    n = len(g)
    color = [0] * n

    def go(v):
        color[v] = 1
        for to in g[v]:
            if color[to] == 1:
                return True
            if color[to] == 0 and go(to):
                return True
        color[v] = 2
        return False

    return any(color[v] == 0 and go(v) for v in range(n))


def toposort_kahn(g):
    """Топологическая сортировка (алгоритм Кана); None, если есть цикл."""
    n = len(g)
    indeg = [0] * n
    for v in range(n):
        for to in g[v]:
            indeg[to] += 1
    q = deque(v for v in range(n) if indeg[v] == 0)
    order = []
    while q:
        v = q.popleft()
        order.append(v)
        for to in g[v]:
            indeg[to] -= 1
            if indeg[to] == 0:
                q.append(to)
    return order if len(order) == n else None


def toposort_dfs(g):
    """Топологическая сортировка: обратный порядок выхода DFS."""
    n = len(g)
    color = [0] * n
    order = []

    def go(v):
        color[v] = 1
        for to in g[v]:
            if color[to] == 1:
                return False
            if color[to] == 0 and not go(to):
                return False
        color[v] = 2
        order.append(v)
        return True

    for v in range(n):
        if color[v] == 0 and not go(v):
            return None
    return order[::-1]
