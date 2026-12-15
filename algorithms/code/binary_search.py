"""Бинарный поиск: точный поиск, границы и поиск по ответу. Сложность O(log n)."""


def binary_search(a, x):
    """Индекс i с a[i] == x (массив отсортирован) или -1.

    Инвариант: если ответ есть, то он лежит в [l, r]; при a[m] == x
    возвращаем m; при a[m] < x ответ правее, иначе левее.
    """
    l, r = 0, len(a) - 1
    while l <= r:
        m = (l + r) // 2
        if a[m] == x:
            return m
        if a[m] < x:
            l = m + 1
        else:
            r = m - 1
    return -1


def lower_bound(a, x):
    """Первый индекс i с a[i] >= x (на отсортированном массиве)."""
    l, r = 0, len(a)
    while l < r:
        m = (l + r) // 2
        if a[m] < x:
            l = m + 1
        else:
            r = m
    return l


def upper_bound(a, x):
    """Первый индекс i с a[i] > x."""
    l, r = 0, len(a)
    while l < r:
        m = (l + r) // 2
        if a[m] <= x:
            l = m + 1
        else:
            r = m
    return l


def first_true(lo, hi, ok):
    """Наименьшее x in [lo, hi] с ok(x) = True; ok монотонен (False...False True...True)."""
    while lo < hi:
        mid = (lo + hi) // 2
        if ok(mid):
            hi = mid
        else:
            lo = mid + 1
    return lo
