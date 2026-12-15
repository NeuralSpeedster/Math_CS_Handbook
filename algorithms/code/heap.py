"""Двоичная куча (min-heap) на массиве; push/pop — O(log n)."""


def sift_up(h, i):
    while i > 0 and h[(i - 1) // 2] > h[i]:
        h[i], h[(i - 1) // 2] = h[(i - 1) // 2], h[i]
        i = (i - 1) // 2


def sift_down(h, i, n):
    while 2 * i + 1 < n:
        c = 2 * i + 1
        if c + 1 < n and h[c + 1] < h[c]:
            c += 1
        if h[i] <= h[c]:
            break
        h[i], h[c] = h[c], h[i]
        i = c


def heappush(h, x):
    h.append(x)
    sift_up(h, len(h) - 1)


def heappop(h):
    top = h[0]
    last = h.pop()
    if h:
        h[0] = last
        sift_down(h, 0, len(h))
    return top


def heapify(h):
    for i in range(len(h) // 2 - 1, -1, -1):
        sift_down(h, i, len(h))
