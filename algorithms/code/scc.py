"""Компоненты сильной связности: Косарайю и Тарьян. O(V + E)."""


def scc_kosaraju(g, gr=None):
    """Косарайю: порядок выхода по g, затем DFS по обратному графу в обратном порядке.

    comp[v] — номер компоненты; компоненты нумеруются в топологическом порядке
    конденсации (источники первыми), это удобно для задач на конденсации.
    """
    n = len(g)
    if gr is None:
        gr = [[] for _ in range(n)]
        for v in range(n):
            for to in g[v]:
                gr[to].append(v)
    seen = [False] * n
    order = []
    for s in range(n):
        if seen[s]:
            continue
        seen[s] = True
        stack = [(s, 0)]
        while stack:
            v, i = stack[-1]
            if i < len(g[v]):
                stack[-1] = (v, i + 1)
                to = g[v][i]
                if not seen[to]:
                    seen[to] = True
                    stack.append((to, 0))
            else:
                order.append(v)     # вершина «почернела» — дописываем в порядок выхода
                stack.pop()
    comp = [-1] * n
    cid = 0
    for s in reversed(order):
        if comp[s] != -1:
            continue
        comp[s] = cid
        stack = [s]
        while stack:
            v = stack.pop()
            for to in gr[v]:
                if comp[to] == -1:
                    comp[to] = cid
                    stack.append(to)
        cid += 1
    return comp


def scc_tarjan(g):
    """Тарьян: один DFS с tin/low и стеком; КСС закрывается, когда low[v] == tin[v]."""
    n = len(g)
    tin = [-1] * n
    low = [0] * n
    comp = [-1] * n
    on_stack = [False] * n
    stack = []
    timer = 0
    cid = 0
    for s in range(n):
        if tin[s] != -1:
            continue
        work = [(s, 0)]
        while work:
            v, i = work[-1]
            if i == 0:
                tin[v] = low[v] = timer
                timer += 1
                stack.append(v)
                on_stack[v] = True
            if i < len(g[v]):
                work[-1] = (v, i + 1)
                to = g[v][i]
                if tin[to] == -1:
                    work.append((to, 0))
                elif on_stack[to]:
                    low[v] = min(low[v], tin[to])
            else:
                work.pop()
                if work:
                    u = work[-1][0]
                    low[u] = min(low[u], low[v])
                if low[v] == tin[v]:
                    while True:
                        u = stack.pop()
                        on_stack[u] = False
                        comp[u] = cid
                        if u == v:
                            break
                    cid += 1
    return comp
