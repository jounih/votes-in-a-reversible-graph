"""Growing majority and ordered archive, in the original 1448 dynamics."""

from time import perf_counter
from math import isqrt
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import connected_components
from numba import njit
from papers.clock_wake.run import U, V, site, crystal, advance, rewind, same
from papers.road_logic.run import load

E = (1, 10, 1, 10)
N = (2, 2, 11, 11)


def trains(bits):
    if not set(bits) <= set((0, 1)):
        raise ValueError
    w = 7 + 4 * len(bits)
    a = np.zeros(w, np.int32)
    b = np.zeros_like(a)
    a[:6] = E + E[:2]
    b[:4] = N
    for i, bit in enumerate(bits):
        j = 7 + 4 * i
        if bit:
            a[j : j + 4] = E
        else:
            b[j : j + 4] = N
    return a, b


def decode(a, b, c):
    """Only three involutions on an anonymous vertex set. Return the ordered samples."""
    v = np.arange(len(a), dtype=np.int32)
    w = c[b]
    cell = np.minimum(v, a)
    z = cell[w[w]]
    other = cell[w[a[w]]]
    direct = (z == z[a]) | (z == other[a])
    crossed = (other == z[a]) | (other == other[a])
    tag = np.empty(len(a), bool)
    tag[w] = direct
    graph = csr_matrix((np.ones(2 * len(a), np.int8), (np.tile(v, 2), np.r_[a, w])))
    count, comp = connected_components(graph, directed=False)
    bad = (direct == crossed) | (tag != tag[a])
    ok = (np.bincount(comp[bad], minlength=count) == 0) & (
        np.bincount(comp[tag], minlength=count) > 0
    )
    if ok.sum() != 1:
        raise ValueError("sheet ambiguity")
    root = np.flatnonzero(ok[comp] & ~tag)
    if not len(root):
        raise ValueError("no archive")

    def axis(p):
        word = []
        start = p
        while True:
            word.append(int(not tag[p]))
            p = w[a[p] if tag[p] else p]
            if p == start:
                break
            if len(word) > len(v):
                raise ValueError
        # Unique long blank arc, followed by a nonempty preamble.
        line = np.array(word)
        marks = np.flatnonzero(line)
        gaps = np.diff(np.r_[marks, marks[0] + len(line)])
        if gaps.max() <= len(line) // 2:
            raise ValueError("no seam")
        return np.roll(line, -marks[(gaps.argmax() + 1) % len(marks)])

    x, y = axis(root[0]), axis(a[root[0]])
    if x[4]:
        x, y = y, x
    if x[:7].tolist() != [1] * 4 + [0] * 3 or y[:7].tolist() != [1] * 6 + [0]:
        raise ValueError("header")
    if len(root) != 2 * x.sum() * y.sum():
        raise ValueError("area")
    end = max(np.flatnonzero(x)[-1], np.flatnonzero(y)[-1]) + 1
    end = max(end, 7)
    if (end - 7) % 4 or not np.all(x[7:end] + y[7:end] == 1):
        raise ValueError("incomplete slots")
    code = y[7:end].reshape(-1, 4)
    if not np.all(code == code[:, :1]):
        raise ValueError("split block")
    return tuple(map(int, code[:, 0]))


def full(bits, seed=31, movie=True):
    a, b = trains(bits)
    width = len(a)
    slack = 1
    n = 2 * width + slack + 3
    x = np.zeros(4 * n**3, np.int32)
    z = site(n, np.arange(n)[:, None] * (V - U) - slack * U)
    x[z], x[z + 1] = 1, 2
    for axis, line in enumerate((a, b)):
        for i in np.flatnonzero(line):
            load(x, n, slack, 1, axis, i, line[i])
    load(x, n, slack, 2, 0, 0, 1)
    start = st = x, *crystal(n)
    # Observe the single probe as it leaves each growing square.
    answers = []
    moments = []
    rng = np.random.default_rng(seed)
    for step in range(1, n + 1):
        st = advance(st)
        if movie and 13 <= step <= 12 + 4 * len(bits):
            # Fresh unrelated names every frame. No orientations or colours.
            p = rng.permutation(len(x)).astype(np.int32)
            bare = np.empty((len(x), 3), np.int32)
            for col, (m, _) in enumerate(st[1:]):
                bare[p, col] = p[m]
            bare.sort(axis=1)
            moments.append(ninth(bare))
        d = step - slack - 2
        if d >= 7 and len(answers) <= len(bits):
            i = np.arange(d + 1)
            j = d - i
            ports = site(n, i[:, None] * U + j[:, None] * V)
            loc, port = np.where(st[0][ports[:, None] + np.arange(2)] != 0)
            assert len(loc) == 1
            if max(loc[0], d - loc[0]) == 7 + 4 * len(answers):
                answers.append(1 - int(port[0]))
    # Check transmitted data letters after every tile, before any wrap.
    d = n - slack - 1
    for axis, line in enumerate((a, b)):
        j = np.arange(width)
        i = d - j
        cells = (
            i[:, None] * U + j[:, None] * V
            if axis == 0
            else j[:, None] * U + i[:, None] * V
        )
        assert np.array_equal(st[0][site(n, cells) + axis], line)
    perm = np.random.default_rng(seed).permutation(len(x)).astype(np.int32)
    inv = np.argsort(perm)
    roads = [perm[m[inv]] for m, _ in st[1:]]
    archive = decode(*roads)
    count = read_count(np.sort(np.stack(roads, axis=1), axis=1))
    for _ in range(n):
        st = rewind(st)
    assert same(st, start)
    return answers, archive, count, recover(moments) if movie else None


def recover(moments):
    """Frames 13..12+4T only. No size or graph is passed to the reader."""
    a = np.asarray(moments, np.int64).reshape(-1, 4)
    delta = a @ np.array([-1, 3, -3, 1], np.int64)
    if np.any(delta % 72):
        raise ValueError("inconsistent moment")
    bits = 1 - np.cumsum(delta // 72)
    if not np.isin(bits, [0, 1]).all():
        raise ValueError("invalid stream")
    return tuple(map(int, bits))


@njit
def ninth(neighbors):
    """Meet four and five unrestricted steps. Exact for cubic graphs, including short cycles."""
    hist = np.zeros(len(neighbors), np.int32)
    buf = np.empty(364, np.int32)
    total = 0
    for v in range(len(neighbors)):
        buf[0] = v
        for i in range(121):
            for j in range(3):
                buf[3 * i + 1 + j] = neighbors[buf[i], j]
        for i in range(40, 121):
            hist[buf[i]] += 1
        for i in range(121, 364):
            total += hist[buf[i]]
        for i in range(40, 121):
            hist[buf[i]] = 0
    return total


def read_count(neighbors):
    n = round((len(neighbors) / 4) ** (1 / 3))
    assert 4 * n**3 == len(neighbors) and (n - 18) % 8 == 0
    length = (n - 18) // 8
    walks = ninth(neighbors)
    assert walks % 72 == 0
    area = n * n - walks // 72
    total = 10 + 4 * length
    disc = total**2 - 4 * area
    d = isqrt(disc)
    assert d * d == disc
    k, m = sorted(
        ((total - d) // 2, (total + d) // 2), key=lambda a: a % 4, reverse=True
    )
    assert k % 4 == 2 and m % 4 == 0
    return (k - 6) // 4, (m - 4) // 4


if __name__ == "__main__":
    for bits in [(0,), (0, 1, 0, 1)]:
        t0 = perf_counter()
        print(bits, full(bits), perf_counter() - t0, flush=True)
