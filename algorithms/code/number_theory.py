"""НОД, модульная арифметика, решето, тесты простоты, символы Лежандра и Якоби."""
import math


def gcd(a, b):
    while b:
        a, b = b, a % b
    return a


def egcd(a, b):
    """Возвращает (g, x, y): a*x + b*y = g = gcd(a, b)."""
    if b == 0:
        return a, 1, 0
    g, x, y = egcd(b, a % b)
    return g, y, x - (a // b) * y


def mod_inv(a, m):
    g, x, _ = egcd(a, m)
    if g != 1:
        raise ValueError("обратного нет")
    return x % m


def binpow(a, e, mod):
    res = 1
    a %= mod
    while e:
        if e & 1:
            res = res * a % mod
        a = a * a % mod
        e >>= 1
    return res


def sieve(n):
    """Простые числа до n включительно, решето Эратосфена O(n log log n)."""
    if n < 2:
        return []
    is_p = bytearray([1]) * (n + 1)
    is_p[0] = is_p[1] = 0
    for i in range(2, int(n ** 0.5) + 1):
        if is_p[i]:
            is_p[i * i::i] = bytearray(len(range(i * i, n + 1, i)))
    return [i for i in range(2, n + 1) if is_p[i]]


def is_prime_trial(n):
    """Пробное деление до sqrt(n): O(sqrt n)."""
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def miller_rabin(n):
    """Детерминированный тест Миллера–Рабина для n < 2^64."""
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        a %= n
        if a == 0:
            continue
        x = binpow(a, d, n)
        if x == 1 or x == n - 1:
            continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False          # a — свидетель того, что n составное
    return True


def legendre(a, p):
    """Символ Лежандра (a/p) для простого нечётного p: 0, 1 или -1."""
    a %= p
    if a == 0:
        return 0
    r = binpow(a, (p - 1) // 2, p)
    return 1 if r == 1 else -1


def jacobi(a, n):
    """Символ Якоби (a/n) для нечётного n > 0. Алгоритм O(log^2 n) без факторизации."""
    assert n > 0 and n % 2 == 1
    a %= n
    result = 1
    while a != 0:
        while a % 2 == 0:                 # (2/n) = (-1)^{(n^2-1)/8}
            a //= 2
            if n % 8 in (3, 5):
                result = -result
        a, n = n, a                       # квадратичный закон взаимности
        if a % 4 == 3 and n % 4 == 3:
            result = -result
        a %= n
    return result if n == 1 else 0


def tonelli_shanks(a, p):
    """Квадратный корень из a по простому модулю p (если существует)."""
    a %= p
    if a == 0:
        return 0
    if legendre(a, p) != 1:
        return None
    if p % 4 == 3:
        return binpow(a, (p + 1) // 4, p)
    q, s = p - 1, 0
    while q % 2 == 0:
        q //= 2
        s += 1
    z = 2
    while legendre(z, p) != -1:
        z += 1
    m, c, t, r = s, binpow(z, q, p), binpow(a, q, p), binpow(a, (q + 1) // 2, p)
    while t != 1:
        i, t2 = 1, t * t % p
        while t2 != 1:
            t2 = t2 * t2 % p
            i += 1
        b = binpow(c, 1 << (m - i - 1), p)
        m, c, t, r = i, b * b % p, t * b * b % p, r * b % p
    return r
