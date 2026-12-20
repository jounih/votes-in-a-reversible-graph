"""Exhaust the tile and the sheet, independently of graph-level verification."""

import numpy as np
from numba import njit
from time import perf_counter
from .run import E, N
from papers.clock_wake.run import F, active
from papers.closed_comparisons.gates import letters, inv, mul


def tiles():
    moves = [None] + list(letters())
    good = 0
    for x, y in zip(*np.where(active)):
        a, b = moves[x], moves[y]
        u = [x, moves.index(inv(a))]
        v = moves.index(inv(b))
        start = u.copy()
        ok = True
        for m in (y, y, v, v):
            z = m
            for i, index in enumerate(u):
                ok &= bool(active[index, z])
                u[i], z = F[index, z]
            ok &= z == m
        works = ok and u == start
        good += int(works)
        assert works == (mul(a, b)[:2] == mul(moves[1], moves[2])[:2])
    return good, mul(moves[1], moves[2])[:2]


@njit
def census(size, gate, fire):
    w = 7 + 4 * size
    road = np.empty((w, w), np.bool_)
    east = np.empty(w, np.int32)
    north = np.empty(w, np.int32)
    for word in range(1 << size):
        east[:] = 0
        north[:] = 0
        for j in range(6):
            east[j] = E[j % 4]
        for j in range(4):
            north[j] = N[j]
        for j in range(size):
            for k in range(4):
                if word >> j & 1:
                    east[7 + 4 * j + k] = E[k]
                else:
                    north[7 + 4 * j + k] = N[k]
        u = east.copy()
        for i in range(w):
            y = north[i]
            for j in range(w):
                x = u[j]
                h = 1 - int(fire[x, y])
                road[i, j] = h
                assert h == int(x == 0 or y == 0)
                u[j], y = gate[x, y, h], gate[x, y, 1 - h]
            assert y == north[i]
        assert (u == east).all()
        i = j = direction = 0
        score = 0
        for k in range(size + 1):
            edge = 7 + 4 * k
            while max(i, j) < edge:
                direction ^= int(not road[i, j])
                i += 1 - direction
                j += direction
            assert (i == edge) == (score >= 0)
            score += 2 * ((word >> k) & 1) - 1
    return (size + 1) * (1 << size)


if __name__ == "__main__":
    print(tiles())
    for size in (4, 4, 16):
        start = perf_counter()
        print(size, census(size, F, active), perf_counter() - start)
