"""Independent short-cycle enumeration on the contracted diamond graph."""

from itertools import product, combinations
from fractions import Fraction
from collections import Counter


def poly():
    out = Counter()
    for r in [3, 4]:
        for w in product(range(4), repeat=2 * r):
            if any(a == b for a, b in zip(w, w[1:] + w[:1])) or sorted(
                w[::2]
            ) != sorted(w[1::2]):
                continue
            z = [0] * 4
            p = []
            for i in range(0, 2 * r, 2):
                p.append(tuple(z))
                z[w[i]] += 1
                z[w[i + 1]] -= 1
            for s in set(a[0] + a[2] for a in p):
                active = [j for j, a in enumerate(p) if a[0] + a[2] == s]
                for bits in product([0, 1], repeat=len(active)):
                    h = dict(zip(active, bits))
                    q = sum((a ^ b) & 1 for a, b in zip(w[::2], w[1::2]))

                    def f(j, a):
                        return a % 2 ^ (h.get(j, 0) if a < 2 else 0)

                    k = (
                        2 * r
                        + q
                        + sum(f(j, w[2 * j - 1]) ^ f(j, w[2 * j]) for j in range(r))
                    )
                    if k > 9:
                        continue
                    a = [p[j] for j in active if h[j]]
                    b = [p[j] for j in active if not h[j]]
                    for index in range(len(b) + 1):
                        for c in combinations(b, index):
                            g = sorted(a + list(c))
                            key = tuple((x[0] - g[0][0], x[1] - g[0][1]) for x in g)
                            out[k, key] += Fraction((-1) ** index, 2 * r)
    return {k: v for k, v in out.items() if v}


if __name__ == "__main__":
    print(poly())
