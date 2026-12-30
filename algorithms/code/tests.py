"""Прогон самотестов всех реализаций. Запуск: python tests.py"""
import random
from itertools import product

import binary_search as bs
import sorting
import dsu
import heap
import dijkstra
import number_theory as nt
import graphs
import scc

results = []


def check(name, fn):
    fn()
    results.append(name)


# --- binary search ---
def t_bsearch():
    a = [1, 2, 2, 2, 5, 9]
    assert bs.lower_bound(a, 2) == 1 and bs.upper_bound(a, 2) == 4
    assert bs.lower_bound(a, 0) == 0 and bs.lower_bound(a, 10) == 6
    assert bs.first_true(0, 10, lambda x: x * x >= 30) == 6
    for _ in range(200):
        n = random.randint(0, 20)
        arr = sorted(random.randint(-5, 5) for _ in range(n))
        x = random.randint(-6, 6)
        assert bs.lower_bound(arr, x) == sum(v < x for v in arr)
        assert bs.upper_bound(arr, x) == sum(v <= x for v in arr)
        res = bs.binary_search(arr, x)
        assert (res == -1) == (x not in arr)
        assert res == -1 or arr[res] == x
    assert bs.binary_search([1, 2, 2, 2, 5, 9], 2) in (1, 2, 3)
    assert bs.binary_search([1, 2, 2, 2, 5, 9], 4) == -1 and bs.binary_search([], 1) == -1


# --- sorting ---
def t_sort():
    for _ in range(200):
        n = random.randint(0, 30)
        a = [random.randint(-10, 10) for _ in range(n)]
        assert sorting.merge_sort(a) == sorted(a)
        assert sorting.quick_sort(a) == sorted(a)
        b = [random.randint(0, 15) for _ in range(n)]
        assert sorting.counting_sort(b, 16) == sorted(b)


# --- DSU ---
def t_dsu():
    d = dsu.DSU(6)
    assert d.union(0, 1) and d.union(2, 3) and d.union(1, 3)
    assert not d.union(0, 2)
    assert d.find(0) == d.find(3) and d.components == 3


# --- heap ---
def t_heap():
    h = [5, 1, 7, 3, 9, 2]
    heap.heapify(h)
    out = [heap.heappop(h) for _ in range(len(h))]
    assert out == sorted([5, 1, 7, 3, 9, 2])
    h = []
    for x in (4, 2, 8, 1):
        heap.heappush(h, x)
    assert [heap.heappop(h) for _ in range(4)] == [1, 2, 4, 8]


# --- Dijkstra ---
def t_dijkstra():
    g = [[(1, 4), (2, 1)], [(3, 1)], [(1, 2), (3, 5)], []]
    dist, par = dijkstra.dijkstra(g, 0)
    assert dist == [0, 3, 1, 4] and par[3] == 1
    # сравнение с Флойдом на случайных графах
    for _ in range(30):
        n = 6
        INF = float("inf")
        w = [[INF] * n for _ in range(n)]
        for i in range(n):
            w[i][i] = 0
        gr = [[] for _ in range(n)]
        for i in range(n):
            for j in range(n):
                if i != j and random.random() < 0.35:
                    c = random.randint(0, 9)
                    gr[i].append((j, c))
                    w[i][j] = min(w[i][j], c)
        for k in range(n):
            for i in range(n):
                for j in range(n):
                    w[i][j] = min(w[i][j], w[i][k] + w[k][j])
        d, _ = dijkstra.dijkstra(gr, 0)
        assert d == w[0]


# --- number theory ---
def t_nt():
    assert nt.gcd(30, 18) == 6
    g, x, y = nt.egcd(30, 18)
    assert g == 6 and 30 * x + 18 * y == 6
    assert nt.mod_inv(3, 11) == 4
    assert nt.binpow(2, 10, 1000) == 24
    assert nt.sieve(30) == [2, 3, 5, 7, 11, 13, 17, 19, 23, 29]
    primes = [0] * 300
    for i in range(2, 200):
        primes[i] = nt.is_prime_trial(i)
    assert primes[97] and primes[199] and not primes[1] and primes[2]
    known = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97,
             101, 199, 997]
    for p in known:
        assert nt.is_prime_trial(p) and nt.miller_rabin(p)
    for c in (1, 4, 9, 15, 21, 25, 561, 1105, 1729, 2465, 341550071728321):
        assert not nt.miller_rabin(c)
    assert nt.miller_rabin(2**61 - 1) and nt.miller_rabin(18446744073709551557)  # наибольшее 64-битное простое
    # символы Лежандра и Якоби
    assert nt.legendre(3, 7) == -1 and nt.legendre(4, 7) == 1 and nt.legendre(7, 7) == 0
    assert nt.jacobi(1001, 9907) == -1
    assert nt.jacobi(2, 15) == 1 and nt.jacobi(3, 15) == 0
    for p in (3, 5, 7, 11, 13, 17, 29):
        for a in range(-10, 20):
            assert nt.jacobi(a, p) == nt.legendre(a, p)
    r = nt.tonelli_shanks(5, 11)
    assert r * r % 11 == 5
    assert nt.tonelli_shanks(3, 7) is None


# --- graphs ---
def t_graphs():
    n = 7
    edges = [(0, 1), (0, 2), (1, 3), (2, 3), (2, 4), (3, 5), (4, 5), (5, 6), (1, 4)]
    g = graphs.to_adjacency(n, edges)
    assert graphs.to_matrix(3, [(0, 1), (1, 2)]) == [[0, 1, 0], [1, 0, 1], [0, 1, 0]]
    assert graphs.dfs_order(g, 0) == [0, 1, 3, 2, 4, 5, 6]
    assert graphs.components(g) == [list(range(7))]
    assert graphs.components(graphs.to_adjacency(4, [(0, 1), (2, 3)])) == [[0, 1], [2, 3]]
    assert graphs.bfs_dist(g, 0)[0] == [0, 1, 1, 2, 2, 3, 4]
    assert graphs.bfs_layers(g, 0) == [[0], [1, 2], [3, 4], [5], [6]]
    ok, col = graphs.is_bipartite(g)
    assert ok and all(col[u] != col[v] for u, v in edges)
    assert graphs.has_cycle_undirected(g)
    assert not graphs.has_cycle_undirected(graphs.to_adjacency(7, [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6)]))
    dag_edges = [(0, 1), (0, 2), (1, 3), (2, 3), (2, 4), (3, 5), (4, 5)]
    dag = graphs.to_adjacency(6, dag_edges, directed=True)
    for order in (graphs.toposort_kahn(dag), graphs.toposort_dfs(dag)):
        assert order is not None and sorted(order) == list(range(6))
        assert all(order.index(u) < order.index(v) for u, v in dag_edges)
    cyc = graphs.to_adjacency(4, [(0, 1), (1, 2), (2, 0), (2, 3)], directed=True)
    assert graphs.has_cycle_directed(cyc)
    assert not graphs.has_cycle_directed(dag)
    assert graphs.toposort_kahn(cyc) is None and graphs.toposort_dfs(cyc) is None
    assert not graphs.is_bipartite(graphs.to_adjacency(3, [(0, 1), (1, 2), (2, 0)]))[0]
    # случайные DAG: ребра только из ранней вершины в более позднюю по случайной перестановке
    for _ in range(40):
        nn = random.randint(1, 8)
        perm = list(range(nn))
        random.shuffle(perm)
        de = [(perm[i], perm[j]) for i in range(nn) for j in range(i + 1, nn) if random.random() < 0.3]
        dg = graphs.to_adjacency(nn, de, directed=True)
        order = graphs.toposort_kahn(dg)
        assert order is not None and all(order.index(u) < order.index(v) for u, v in de)
        assert not graphs.has_cycle_directed(dg)
        assert set(graphs.toposort_dfs(dg)) == set(range(nn))


# --- SCC ---
def t_scc():
    tri = graphs.to_adjacency(3, [(0, 1), (1, 2), (2, 0)], directed=True)
    chain = graphs.to_adjacency(3, [(0, 1), (1, 2)], directed=True)
    two = graphs.to_adjacency(6, [(0, 1), (1, 0), (1, 2), (2, 3), (3, 4), (4, 3), (4, 5)], directed=True)
    for alg in (scc.scc_tarjan, scc.scc_kosaraju):
        assert len(set(alg(tri))) == 1
        assert len(set(alg(chain))) == 3
        c = alg(two)
        assert c[0] == c[1] and c[2] != c[0] and c[3] == c[4] and c[5] != c[3]
    # сравнение с определением: u и v в одной КСС <=> достижимы друг из друга
    for _ in range(60):
        n = random.randint(1, 8)
        ed = [(u, v) for u in range(n) for v in range(n) if u != v and random.random() < 0.25]
        g = graphs.to_adjacency(n, ed, directed=True)
        reach = [[False] * n for _ in range(n)]
        for v in range(n):
            reach[v][v] = True
        for u, v in ed:
            reach[u][v] = True
        for k in range(n):
            for i in range(n):
                for j in range(n):
                    reach[i][j] = reach[i][j] or (reach[i][k] and reach[k][j])
        ref = [[u == v or (reach[u][v] and reach[v][u]) for v in range(n)] for u in range(n)]
        for alg in (scc.scc_tarjan, scc.scc_kosaraju):
            c = alg(g)
            for u in range(n):
                for v in range(n):
                    assert (c[u] == c[v]) == ref[u][v]
        # Косарайю нумерует компоненты в топологическом порядке конденсации
        ck = scc.scc_kosaraju(g)
        assert all(ck[u] < ck[v] for u, v in ed if ck[u] != ck[v])
        # конденсация ациклична при любой нумерации
        for alg in (scc.scc_tarjan, scc.scc_kosaraju):
            c = alg(g)
            dag = [[] for _ in range(max(c) + 1)]
            for u, v in ed:
                if c[u] != c[v]:
                    dag[c[u]].append(c[v])
            assert graphs.toposort_kahn(dag) is not None


check("binsearch: lower/upper bound + binary search on answer", t_bsearch)
check("sorting: merge / quick / counting", t_sort)
check("dsu: union + path compression", t_dsu)
check("heap: build + push + pop", t_heap)
check("dijkstra: vs Floyd (random graphs)", t_dijkstra)
check("number_theory: gcd/egcd/sieve", t_nt)
check("graphs: dfs/bfs/components/bipartite/cycles/toposort", t_graphs)
check("scc: tarjan/kosaraju vs reachability (random digraphs)", t_scc)

with open("test_report.txt", "w", encoding="utf-8") as f:
    for r in results:
        print("PASS", r)
        f.write(f"PASS  {r}\n")
    line = f"{len(results)}/{len(results)} tests passed"
    print(line)
    f.write(line + "\n")
