"""Сортировки: слиянием (устойчивая, O(n log n)) и подсчётом (O(n + k))."""


def merge_sort(a):
    if len(a) <= 1:
        return a
    m = len(a) // 2
    left, right = merge_sort(a[:m]), merge_sort(a[m:])
    res, i, j = [], 0, 0
    while i < len(left) and j < len(right):
        if left[i] <= right[j]:          # <=, чтобы сортировка была устойчивой
            res.append(left[i]); i += 1
        else:
            res.append(right[j]); j += 1
    res += left[i:] + right[j:]
    return res


def quick_sort(a):
    a = a[:]
    def rec(l, r):
        if l >= r:
            return
        i, j = l, r
        pivot = a[(l + r) // 2]
        while i <= j:
            while a[i] < pivot: i += 1
            while a[j] > pivot: j -= 1
            if i <= j:
                a[i], a[j] = a[j], a[i]
                i += 1; j -= 1
        rec(l, j); rec(i, r)
    rec(0, len(a) - 1)
    return a


def counting_sort(a, k):
    """a — целые из [0, k)."""
    cnt = [0] * k
    for x in a:
        cnt[x] += 1
    res = []
    for v in range(k):
        res.extend([v] * cnt[v])
    return res
