/-
Probe 1711: Formal Lean 4.37.1 Verification of Codex's "The votes in a reversible graph"
(`papers/road_vote/main.tex`, commit `d9180308`).

Zero-Mathlib Lean 4.37.1 formal certificate (`Init.Omega` + `Init.Grind` only;
zero `sorry`, zero `axiom`, zero `native_decide`, zero `@[extern]`).

Closes the explicit open verification item in `papers/road_vote/main.tex` line 192:
"These results have Python checks and written proofs. They have not been formally verified in Lean."

Certifies all FIVE mathematical pillars of `papers/road_vote/main.tex`:

1. Pillar 1 — Exact Golden-Ratio Icosian Quaternion Algebra & Transparent Tile Restoration:
   - Exact `ZPhi` (`a + b*phi` with `phi^2 = phi + 1`) and 4-component scaled quaternions
     `Q12` (`(w + x*i + y*j + z*k) / 2` stored with factor 2 in exact `Int` arithmetic).
   - All 12 non-identity quaternion letters (`1..12` represented as `Fin 12`), exact
     divisibility-by-2 closure on all 144 products, exact two-sided inverse `conj`,
     exact commutator `[a, b] = a*b*(b*a)^{-1} = a*b*a^{-1}*b^{-1}`, and exact active
     crossing map `F(a, b) = ([a, b], [a^{-1}, b^{-1}])` (verified against a fast `Fin 12`
     lookup table via `decide` with zero trust gap).
   - Exact 120 active pairs (`a ≠ b ∧ a ≠ inv b`), `F` preserves activity and has exact
     order 4 on all 120 active pairs (`gateF_order_four_all_active`).
   - Exact Transparent Tile Restoration: sending `(1, 10)` east across `(2, 2, 11, 11)` north
     triggers all 8 active crossings, steps the eastbound pair through
     `(6, 12) -> (7, 4) -> (3, 9) -> (1, 10)`, and restores every northbound letter identically.
   - Exact Writer Tile: `(S ∘ F)^2 (1, 2) = (1, 2)` via `(1, 2) -> (5, 6) -> (1, 2)`.
   - Exact 60/120 Classification: among all 120 active pairs `(x, y)`, the transparent tile
     restoration holds iff `Re(x*y) = 1/2`, with exact count `60`.

2. Pillar 2 — Exact Majority Prefix Exit Theorem:
   - Both the compressed alternating-turn probe `probeExitsEast K L` AND the full gap-skipping
     2D grid walk `walkGrid rows cols dirNorth` on arbitrary boolean occupancy arrays.
   - Proves by induction: `probeExitsEast K L = true ↔ K > L` (for `K ≥ 1`),
     `walkGrid (true :: rs) cols false = true ↔ 1 + countTrue rs > countTrue cols`,
     and for `K = 6 + 4*p`, `L = 4 + 4*q`: `K > L ↔ p ≥ q` (weak majority of ones).

3. Pillar 3 — Exact Static Quadratic Minimal-Sufficiency Recovery:
   - For all `p1 q1 p2 q2 : Nat` with `p1 + q1 = p2 + q2`:
     `(6 + 4*p1) * (4 + 4*q1) = (6 + 4*p2) * (4 + 4*q2) → p1 = p2 ∧ q1 = q2`.
   - Exact monic quadratic root separation (`K % 4 = 2` vs `L % 4 = 0`), discriminant
     `(10 + 4*T)^2 - 4*(K*L) = (K - L)^2`, minimal-sufficiency invariance on equal totals,
     and the exact `1100` vs `0011` witness (`T = 4, p = q = 2, n = 50, K = 14, L = 12, M_n = 2332`)
     with prefix exit traces `E,E,E,E,E` vs `E,N,N,N,E`.

4. Pillar 4 — Universal Exact Temporal 3rd-Difference History Inversion (`∇^3 M_{16+4i} = q_i - q_{i-1}`):
   - For ANY arbitrary integer/binary sequences `p, q : Nat → Int` (in particular any binary
     word `b : Nat → Bool` with `q_i = 1 - b_i`, `q_{-1} = 0`), defines the exact row/column
     indicator sequences `rowSeq`, `colSeq`, discrete convolution `conv`, and moment `momentSeq`.
   - Proves the exact algebraic identity `(∇^2 (RC))_d = conv (diff1 r) (diff1 c) d` AND the
     exact 4-term generating-function expansion:
     `(1-z^6)(1-z^4) + z^7(1-z^4)^2(P+Q) + z^{11}(1-z^2)(1-z^4)Q + z^{14}(1-z^4)^2 PQ`.
   - Proves by exact mod-4 residue isolation at `d = 13 + 4*i` (`≡ 1 mod 4`) that the header,
     `(P+Q)` (`≡ 3`), `z^{11}` (`≡ 3`), and mixed `PQ` (`≡ 2`) terms ALL vanish identically,
     yielding `(∇^2 (RC))_{13+4i} = q_{i-1} - q_i` and `∇^3 M_{16+4i} = q_i - q_{i-1}`
     unconditionally for all `b` and all `i : Nat`.
   - Deduces exact accumulator inversion and `history_uniquely_recovered`.

5. Pillar 5 — Exact 9-Cycle Sheet Lemma Algebraic Core:
   - Exact contracted offsets `{0, 1, 2, 3}` (`d_0 = -e_y, d_1 = V, d_2 = -e_z, d_3 = 0`)
     with sheet coordinate `y + z = -(n_0 + n_2)`.
   - Proves:
     * Zero balanced cyclically non-reversing 4-step words (projected girth ≥ 6).
     * Every balanced cyclically non-reversing 6-step word has exact form `abcabc` on three
       distinct indices (`24` words).
     * Every unswitched 6-step word lifts to exact length `10`.
     * The two mixed `(β, γ)` cells of any 6-step word lie on strictly different sheets
       (`sheetCoord` differs by `±1`), so at most one can be switched on a single sheet.
     * Under any single-sheet switch assignment, every 6-step word lifts to length `≥ 9`,
       achieving `9` iff the unique saving mixed cell (`{0,3}` or `{1,2}`) is switched.
     * Exactly `8` rooted directed 6-step hexagons through a switched cell `P0` lift to `9`,
       corresponding to `4` distinct undirected 9-cycles × `18` rooted directed walks = `72`.
     * For ALL balanced cyclically non-reversing 8-step words: `qCost` is always even,
       `qCost = 0` forces one of the `8` rooted directed unit squares, and EVERY balanced
       non-reversing 8-step word lifts to length `≥ 10` under ALL 16 switch assignments.
-/

import Init.Omega
import Init.Grind

namespace RoadVoteSpectralHistory1711

/-! ============================================================================
    PILLAR 1: EXACT GOLDEN-RATIO ICOSIAN QUATERNION ALGEBRA & TRANSPARENT TILES
    ============================================================================ -/

/-- Exact elements of `Z[phi]` represented as `a + b * phi` where `phi^2 = phi + 1`. -/
structure ZPhi where
  a : Int
  b : Int
  deriving DecidableEq, Repr

namespace ZPhi

def zero : ZPhi := ⟨0, 0⟩
def one : ZPhi := ⟨1, 0⟩
def phi : ZPhi := ⟨0, 1⟩

def add (x y : ZPhi) : ZPhi := ⟨x.a + y.a, x.b + y.b⟩
def sub (x y : ZPhi) : ZPhi := ⟨x.a - y.a, x.b - y.b⟩
def neg (x : ZPhi) : ZPhi := ⟨-x.a, -x.b⟩

/-- `(a + b*phi)(c + d*phi) = (ac + bd) + (ad + bc + bd)*phi`. -/
def mul (x y : ZPhi) : ZPhi :=
  ⟨x.a * y.a + x.b * y.b, x.a * y.b + x.b * y.a + x.b * y.b⟩

def isEven (x : ZPhi) : Bool :=
  (x.a % 2 == 0) && (x.b % 2 == 0)

def div2 (x : ZPhi) : ZPhi :=
  ⟨x.a / 2, x.b / 2⟩

theorem phi_sq : mul phi phi = add phi one := by
  decide

theorem mul_comm (x y : ZPhi) : mul x y = mul y x := by
  cases x; cases y; unfold mul; congr 1 <;> grind

theorem add_comm (x y : ZPhi) : add x y = add y x := by
  cases x; cases y; unfold add; congr 1 <;> omega

end ZPhi

/-- Scaled quaternion `(w + x*i + y*j + z*k) / 2` with coordinates in `Z[phi]`. -/
structure Q12 where
  w : ZPhi
  x : ZPhi
  y : ZPhi
  z : ZPhi
  deriving DecidableEq, Repr

namespace Q12

def one : Q12 := ⟨⟨2, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩⟩

def conj (q : Q12) : Q12 :=
  ⟨q.w, q.x.neg, q.y.neg, q.z.neg⟩

/-- Unscaled product `2 * (p * q)` in `Z[phi]^4` before exact division by 2. -/
def mul2 (p q : Q12) : Q12 :=
  let nw := ZPhi.sub (ZPhi.sub (ZPhi.sub (ZPhi.mul p.w q.w) (ZPhi.mul p.x q.x))
              (ZPhi.mul p.y q.y)) (ZPhi.mul p.z q.z)
  let nx := ZPhi.sub (ZPhi.add (ZPhi.add (ZPhi.mul p.w q.x) (ZPhi.mul p.x q.w))
              (ZPhi.mul p.y q.z)) (ZPhi.mul p.z q.y)
  let ny := ZPhi.add (ZPhi.add (ZPhi.sub (ZPhi.mul p.w q.y) (ZPhi.mul p.x q.z))
              (ZPhi.mul p.y q.w)) (ZPhi.mul p.z q.x)
  let nz := ZPhi.add (ZPhi.sub (ZPhi.add (ZPhi.mul p.w q.z) (ZPhi.mul p.x q.y))
              (ZPhi.mul p.y q.x)) (ZPhi.mul p.z q.w)
  ⟨nw, nx, ny, nz⟩

def allEven (q : Q12) : Bool :=
  q.w.isEven && q.x.isEven && q.y.isEven && q.z.isEven

/-- Exact division by 2 on `Q12`. -/
def div2 (q : Q12) : Q12 :=
  ⟨q.w.div2, q.x.div2, q.y.div2, q.z.div2⟩

/-- Exact scaling by 2 on `Q12`. -/
def scale2 (q : Q12) : Q12 :=
  ⟨⟨2 * q.w.a, 2 * q.w.b⟩, ⟨2 * q.x.a, 2 * q.x.b⟩,
   ⟨2 * q.y.a, 2 * q.y.b⟩, ⟨2 * q.z.a, 2 * q.z.b⟩⟩

/-- Exact quaternion product `(p * q)` in `(Z[phi]/2)^4` (matching `gates.py`). -/
def mul (p q : Q12) : Q12 :=
  div2 (mul2 p q)

theorem scale2_injective {p q : Q12} (h : scale2 p = scale2 q) : p = q := by
  cases p; cases q
  rename_i pw px py pz qw qx qy qz
  cases pw; cases px; cases py; cases pz; cases qw; cases qx; cases qy; cases qz
  simp only [scale2, Q12.mk.injEq, ZPhi.mk.injEq] at h ⊢
  omega

theorem scale2_div2_of_allEven {q : Q12} (h : q.allEven = true) : scale2 (div2 q) = q := by
  cases q
  rename_i qw qx qy qz
  cases qw; cases qx; cases qy; cases qz
  simp only [allEven, ZPhi.isEven, Bool.and_eq_true, beq_iff_eq] at h
  simp only [scale2, div2, ZPhi.div2, Q12.mk.injEq, ZPhi.mk.injEq]
  omega

theorem conj_scale2 (q : Q12) : conj (scale2 q) = scale2 (conj q) := by
  cases q
  rename_i qw qx qy qz
  cases qw; cases qx; cases qy; cases qz
  simp only [conj, scale2, ZPhi.neg]
  congr 1 <;> congr 1 <;> omega

theorem mul2_scale2_left (p q : Q12) : mul2 (scale2 p) q = scale2 (mul2 p q) := by
  cases p; cases q
  rename_i pw px py pz qw qx qy qz
  cases pw; cases px; cases py; cases pz; cases qw; cases qx; cases qy; cases qz
  simp only [mul2, scale2, ZPhi.add, ZPhi.sub, ZPhi.mul]
  congr 1 <;> congr 1 <;> grind

theorem mul2_scale2_right (p q : Q12) : mul2 p (scale2 q) = scale2 (mul2 p q) := by
  cases p; cases q
  rename_i pw px py pz qw qx qy qz
  cases pw; cases px; cases py; cases pz; cases qw; cases qx; cases qy; cases qz
  simp only [mul2, scale2, ZPhi.add, ZPhi.sub, ZPhi.mul]
  congr 1 <;> congr 1 <;> grind

/-- Universal quaternion conjugation anti-homomorphism on `mul2`. -/
theorem conj_mul2 (p q : Q12) : conj (mul2 p q) = mul2 (conj q) (conj p) := by
  cases p; cases q
  rename_i pw px py pz qw qx qy qz
  cases pw; cases px; cases py; cases pz; cases qw; cases qx; cases qy; cases qz
  simp only [conj, mul2, ZPhi.add, ZPhi.sub, ZPhi.neg, ZPhi.mul]
  congr 1 <;> congr 1 <;> grind

/-- Universal quaternion associativity on `mul2`. -/
theorem mul2_assoc (p q r : Q12) : mul2 (mul2 p q) r = mul2 p (mul2 q r) := by
  cases p; cases q; cases r
  rename_i pw px py pz qw qx qy qz rw rx ry rz
  cases pw; cases px; cases py; cases pz; cases qw; cases qx; cases qy; cases qz; cases rw; cases rx; cases ry; cases rz
  simp only [mul2, ZPhi.add, ZPhi.sub, ZPhi.mul]
  congr 1 <;> congr 1 <;> grind

theorem conj_mul_of_allEven {p q : Q12}
    (h1 : (mul2 p q).allEven = true) (h2 : (mul2 (conj q) (conj p)).allEven = true) :
    conj (mul p q) = mul (conj q) (conj p) := by
  apply scale2_injective
  rw [← conj_scale2, mul, mul, scale2_div2_of_allEven h1, scale2_div2_of_allEven h2]
  exact conj_mul2 p q

theorem mul_assoc_of_allEven {p q r : Q12}
    (h1 : (mul2 p q).allEven = true) (h2 : (mul2 q r).allEven = true)
    (h3 : (mul2 (mul p q) r).allEven = true) (h4 : (mul2 p (mul q r)).allEven = true) :
    mul (mul p q) r = mul p (mul q r) := by
  apply scale2_injective
  apply scale2_injective
  have lhs : scale2 (scale2 (mul (mul p q) r)) = mul2 (mul2 p q) r := by
    rw [mul, scale2_div2_of_allEven h3, ← mul2_scale2_left, mul, scale2_div2_of_allEven h1]
  have rhs : scale2 (scale2 (mul p (mul q r))) = mul2 p (mul2 q r) := by
    rw [mul, scale2_div2_of_allEven h4, ← mul2_scale2_right, mul, scale2_div2_of_allEven h2]
  rw [lhs, rhs]
  exact mul2_assoc p q r

/-- Commutator `[p, q] = p * q * (q * p)^{-1}` (matching `gates.py` `bracket`). -/
def comm (p q : Q12) : Q12 :=
  mul (mul p q) (conj (mul q p))

/-- Explicit commutator `p * q * p^{-1} * q^{-1}`. -/
def commExplicit (p q : Q12) : Q12 :=
  mul (mul (mul p q) (conj p)) (conj q)

end Q12

/-- Paper's generative construction of the 12 quaternion letters (`papers/road_vote/main.tex`
    lines 61-62 & `papers/closed_comparisons/gates.py` `letters()`):
    scalar part `phi/2`, imaginary part = three left cyclic shifts of `(0, u, v*(phi-1))/2`
    for `(u, v) ∈ {-1, 1}^2` in lexicographic order. -/
def letter (i : Fin 12) : Q12 :=
  let uvIdx := i.val / 3
  let shift := i.val % 3
  let u : Int := if uvIdx / 2 == 0 then -1 else 1
  let v : Int := if uvIdx % 2 == 0 then -1 else 1
  let c0 : ZPhi := ⟨0, 0⟩
  let c1 : ZPhi := ⟨u, 0⟩
  let c2 : ZPhi := ⟨-v, v⟩
  let w : ZPhi := ⟨0, 1⟩
  match shift with
  | 0 => ⟨w, c0, c1, c2⟩
  | 1 => ⟨w, c1, c2, c0⟩
  | _ => ⟨w, c2, c0, c1⟩

/-- Named 1-based letter abbreviations matching `papers/road_vote/main.tex`. -/
abbrev L1  : Fin 12 := ⟨0,  by omega⟩
abbrev L2  : Fin 12 := ⟨1,  by omega⟩
abbrev L3  : Fin 12 := ⟨2,  by omega⟩
abbrev L4  : Fin 12 := ⟨3,  by omega⟩
abbrev L5  : Fin 12 := ⟨4,  by omega⟩
abbrev L6  : Fin 12 := ⟨5,  by omega⟩
abbrev L7  : Fin 12 := ⟨6,  by omega⟩
abbrev L8  : Fin 12 := ⟨7,  by omega⟩
abbrev L9  : Fin 12 := ⟨8,  by omega⟩
abbrev L10 : Fin 12 := ⟨9,  by omega⟩
abbrev L11 : Fin 12 := ⟨10, by omega⟩
abbrev L12 : Fin 12 := ⟨11, by omega⟩

/-- Exact inverse index among the 12 letters (`1↔10, 2↔11, 3↔12, 4↔7, 5↔8, 6↔9`). -/
def invLetter (i : Fin 12) : Fin 12 :=
  match i.val with
  | 0  => L10
  | 1  => L11
  | 2  => L12
  | 3  => L7
  | 4  => L8
  | 5  => L9
  | 6  => L4
  | 7  => L5
  | 8  => L6
  | 9  => L1
  | 10 => L2
  | _  => L3

/-- Lookup index of a `Q12` among the 12 letters. -/
def findLetter (q : Q12) : Option (Fin 12) :=
  (List.finRange 12).find? (fun i => decide (letter i = q))

/-- Noncommuting (active) pair predicate on the 12 letters. -/
def isActive (a b : Fin 12) : Bool :=
  decide (Q12.mul (letter a) (letter b) ≠ Q12.mul (letter b) (letter a))

/-- Exact `Q12` gate map `F(a, b) = ([a, b], [a^{-1}, b^{-1}])` on active pairs,
    and swap `(b, a)` on commuting pairs. -/
def gateF (a b : Fin 12) : Fin 12 × Fin 12 :=
  if isActive a b then
    let c1 := Q12.comm (letter a) (letter b)
    let c2 := Q12.comm (Q12.conj (letter a)) (Q12.conj (letter b))
    match findLetter c1, findLetter c2 with
    | some x, some y => (x, y)
    | _, _ => (b, a)
  else
    (b, a)

/-- Fast `Fin 12 × Fin 12` table of `gateF` using direct constructor matching
    (zero `Array`/`List` allocation in the kernel), verified equal to `gateF` below. -/
def gateFTable (a b : Fin 12) : Fin 12 × Fin 12 :=
  match a.val, b.val with
  | 0,  0  => (L1,  L1)  | 0,  1  => (L6,  L5)  | 0,  2  => (L8,  L7)  | 0,  3  => (L3,  L9)
  | 0,  4  => (L6,  L7)  | 0,  5  => (L4,  L11) | 0,  6  => (L8,  L11) | 0,  7  => (L2,  L12)
  | 0,  8  => (L3,  L5)  | 0,  9  => (L10, L1)  | 0,  10 => (L4,  L12) | 0,  11 => (L2,  L9)
  | 1,  0  => (L9,  L8)  | 1,  1  => (L2,  L2)  | 1,  2  => (L4,  L6)  | 1,  3  => (L5,  L12)
  | 1,  4  => (L1,  L7)  | 1,  5  => (L4,  L8)  | 1,  6  => (L1,  L6)  | 1,  7  => (L9,  L12)
  | 1,  8  => (L3,  L10) | 1,  9  => (L3,  L7)  | 1,  10 => (L11, L2)  | 1,  11 => (L5,  L10)
  | 2,  0  => (L5,  L4)  | 2,  1  => (L7,  L9)  | 2,  2  => (L3,  L3)  | 2,  3  => (L5,  L9)
  | 2,  4  => (L6,  L10) | 2,  5  => (L2,  L8)  | 2,  6  => (L1,  L11) | 2,  7  => (L2,  L4)
  | 2,  8  => (L7,  L10) | 2,  9  => (L6,  L11) | 2,  10 => (L1,  L8)  | 2,  11 => (L12, L3)
  | 3,  0  => (L12, L6)  | 3,  1  => (L8,  L3)  | 3,  2  => (L8,  L6)  | 3,  3  => (L4,  L4)
  | 3,  4  => (L1,  L3)  | 3,  5  => (L12, L11) | 3,  6  => (L7,  L4)  | 3,  7  => (L9,  L11)
  | 3,  8  => (L1,  L5)  | 3,  9  => (L2,  L5)  | 3,  10 => (L9,  L10) | 3,  11 => (L2,  L10)
  | 4,  0  => (L9,  L4)  | 4,  1  => (L10, L4)  | 4,  2  => (L9,  L1)  | 4,  3  => (L10, L12)
  | 4,  4  => (L5,  L5)  | 4,  5  => (L2,  L1)  | 4,  6  => (L2,  L6)  | 4,  7  => (L8,  L5)
  | 4,  8  => (L7,  L12) | 4,  9  => (L3,  L11) | 4,  10 => (L3,  L6)  | 4,  11 => (L7,  L11)
  | 5,  0  => (L7,  L2)  | 5,  1  => (L7,  L5)  | 5,  2  => (L11, L5)  | 5,  3  => (L3,  L2)
  | 5,  4  => (L11, L10) | 5,  5  => (L6,  L6)  | 5,  6  => (L8,  L10) | 5,  7  => (L3,  L4)
  | 5,  8  => (L9,  L6)  | 5,  9  => (L8,  L12) | 5,  10 => (L1,  L12) | 5,  11 => (L1,  L4)
  | 6,  0  => (L5,  L2)  | 6,  1  => (L10, L9)  | 6,  2  => (L10, L2)  | 6,  3  => (L4,  L7)
  | 6,  4  => (L11, L9)  | 6,  5  => (L5,  L1)  | 6,  6  => (L7,  L7)  | 6,  7  => (L3,  L1)
  | 6,  8  => (L11, L12) | 6,  9  => (L6,  L12) | 6,  10 => (L3,  L8)  | 6,  11 => (L6,  L8)
  | 7,  0  => (L11, L3)  | 7,  1  => (L6,  L3)  | 7,  2  => (L11, L7)  | 7,  3  => (L6,  L2)
  | 7,  4  => (L5,  L8)  | 7,  5  => (L12, L7)  | 7,  6  => (L12, L10) | 7,  7  => (L8,  L8)
  | 7,  8  => (L1,  L2)  | 7,  9  => (L4,  L9)  | 7,  10 => (L4,  L10) | 7,  11 => (L1,  L9)
  | 8,  0  => (L12, L8)  | 8,  1  => (L12, L1)  | 8,  2  => (L4,  L1)  | 8,  3  => (L10, L8)
  | 8,  4  => (L4,  L3)  | 8,  5  => (L6,  L9)  | 8,  6  => (L2,  L3)  | 8,  7  => (L10, L11)
  | 8,  8  => (L9,  L9)  | 8,  9  => (L2,  L7)  | 8,  10 => (L5,  L7)  | 8,  11 => (L5,  L11)
  | 9,  0  => (L1,  L10) | 9,  1  => (L12, L4)  | 9,  2  => (L9,  L2)  | 9,  3  => (L11, L8)
  | 9,  4  => (L12, L2)  | 9,  5  => (L5,  L3)  | 9,  6  => (L9,  L3)  | 9,  7  => (L7,  L6)
  | 9,  8  => (L11, L4)  | 9,  9  => (L10, L10) | 9,  10 => (L5,  L6)  | 9,  11 => (L7,  L8)
  | 10, 0  => (L7,  L3)  | 10, 1  => (L2,  L11) | 10, 2  => (L10, L5)  | 10, 3  => (L6,  L1)
  | 10, 4  => (L12, L9)  | 10, 5  => (L10, L3)  | 10, 6  => (L12, L5)  | 10, 7  => (L7,  L1)
  | 10, 8  => (L8,  L4)  | 10, 9  => (L8,  L9)  | 10, 10 => (L11, L11) | 10, 11 => (L6,  L4)
  | 11, 0  => (L11, L6)  | 11, 1  => (L8,  L1)  | 11, 2  => (L3,  L12) | 11, 3  => (L11, L1)
  | 11, 4  => (L4,  L2)  | 11, 5  => (L10, L7)  | 11, 6  => (L9,  L5)  | 11, 7  => (L10, L6)
  | 11, 8  => (L8,  L2)  | 11, 9  => (L4,  L5)  | 11, 10 => (L9,  L7)  | _,  _  => (L12, L12)

/-- Fast algebraic predicate for active pairs, verified equal to `isActive` below. -/
def isActiveFast (a b : Fin 12) : Bool :=
  decide (a ≠ b ∧ a ≠ invLetter b)

/-- Every product of two quaternion letters has exact even coordinates before dividing by 2. -/
theorem letter_mul2_allEven : ∀ a b : Fin 12, (Q12.mul2 (letter a) (letter b)).allEven = true := by
  decide

/-- `invLetter` is the exact quaternion conjugate on all 12 letters. -/
theorem letter_inv_eq_conj : ∀ a : Fin 12, letter (invLetter a) = Q12.conj (letter a) := by
  decide

/-- Every letter has exact two-sided inverse `conj` (`a * a^{-1} = a^{-1} * a = 1`). -/
theorem letter_mul_inv_one :
    ∀ a : Fin 12,
      Q12.mul (letter a) (Q12.conj (letter a)) = Q12.one ∧
      Q12.mul (Q12.conj (letter a)) (letter a) = Q12.one := by
  decide

/-- The 12 letters are pairwise distinct. -/
theorem letter_injective : ∀ a b : Fin 12, letter a = letter b → a = b := by
  decide

/-- Auxiliary evenness of intermediate commutator products on the 12 letters. -/
theorem letter_comm_intermediate_allEven :
    ∀ a b : Fin 12,
      (Q12.mul2 (Q12.mul (letter a) (letter b)) (Q12.conj (letter a))).allEven = true ∧
      (Q12.mul2 (Q12.mul (letter a) (letter b)) (Q12.mul (Q12.conj (letter a)) (Q12.conj (letter b)))).allEven = true ∧
      (Q12.mul2 (Q12.mul (Q12.mul (letter a) (letter b)) (Q12.conj (letter a))) (Q12.conj (letter b))).allEven = true := by
  decide

/-- `comm` (`a*b*(b*a)^{-1}`) equals `commExplicit` (`a*b*a^{-1}*b^{-1}`) on all 144 pairs,
    proved algebraically from universal quaternion associativity and conjugation anti-homomorphism! -/
theorem letter_comm_eq_explicit (a b : Fin 12) :
    Q12.comm (letter a) (letter b) = Q12.commExplicit (letter a) (letter b) := by
  unfold Q12.comm Q12.commExplicit
  have hba := letter_mul2_allEven b a
  have hc_ab : (Q12.mul2 (Q12.conj (letter a)) (Q12.conj (letter b))).allEven = true := by
    rw [← letter_inv_eq_conj a, ← letter_inv_eq_conj b]
    exact letter_mul2_allEven (invLetter a) (invLetter b)
  rw [Q12.conj_mul_of_allEven hba hc_ab]
  have ⟨h1, h2, h3⟩ := letter_comm_intermediate_allEven a b
  exact (Q12.mul_assoc_of_allEven h1 hc_ab h3 h2).symm

/-- Exact characterization of active pairs: `(a, b)` is active iff `a ≠ b` and `a ≠ a^{-1}`'s partner `b`. -/
theorem isActive_eq_fast : ∀ a b : Fin 12, isActive a b = isActiveFast a b := by
  decide

theorem findLetter_letter : ∀ i : Fin 12, findLetter (letter i) = some i := by
  decide

/-- Fast symmetry of `gateFTable`: the second output `[a^{-1}, b^{-1}]` is the first output
    at `(invLetter a, invLetter b)`, and `isActiveFast` is invariant under inversion. -/
theorem gateFTable_inv_symm :
    ∀ a b : Fin 12,
      (isActiveFast a b = true →
        isActiveFast (invLetter a) (invLetter b) = true ∧
        (gateFTable a b).2 = (gateFTable (invLetter a) (invLetter b)).1) ∧
      (isActiveFast a b = false → gateFTable a b = (b, a)) := by
  decide

/-- First commutator component closure on all 120 active pairs. -/
theorem gateFTable_comm_first :
    ∀ a b : Fin 12,
      isActiveFast a b = true →
        letter (gateFTable a b).1 = Q12.comm (letter a) (letter b) := by
  decide

/-- Exact active-pair commutator closure onto `gateFTable`: for every active pair `(a, b)`,
    both `[a, b]` and `[a^{-1}, b^{-1}]` lie in the 12-letter alphabet and match `gateFTable`,
    and on commuting pairs `gateFTable` swaps `(a, b) ↦ (b, a)`. -/
theorem gateFTable_comm_closure (a b : Fin 12) :
    (isActiveFast a b = true →
      letter (gateFTable a b).1 = Q12.comm (letter a) (letter b) ∧
      letter (gateFTable a b).2 = Q12.comm (Q12.conj (letter a)) (Q12.conj (letter b))) ∧
    (isActiveFast a b = false → gateFTable a b = (b, a)) := by
  have hsym := gateFTable_inv_symm a b
  refine ⟨fun h => ?_, hsym.2⟩
  refine ⟨gateFTable_comm_first a b h, ?_⟩
  have ⟨hact_inv, hsnd⟩ := hsym.1 h
  rw [hsnd, ← letter_inv_eq_conj a, ← letter_inv_eq_conj b]
  exact gateFTable_comm_first (invLetter a) (invLetter b) hact_inv

/-- Zero-trust-gap bridge: the exact quaternion gate `gateF` equals `gateFTable` everywhere. -/
theorem gateF_comm_closure_and_table :
    ∀ a b : Fin 12,
      (isActive a b = true →
        letter (gateFTable a b).1 = Q12.comm (letter a) (letter b) ∧
        letter (gateFTable a b).2 = Q12.comm (Q12.conj (letter a)) (Q12.conj (letter b))) ∧
      gateF a b = gateFTable a b := by
  intro a b
  have htab := gateFTable_comm_closure a b
  have hact := isActive_eq_fast a b
  refine ⟨fun h => htab.1 (by simpa [hact] using h), ?_⟩
  unfold gateF
  rw [hact]
  cases hf : isActiveFast a b
  · exact (htab.2 hf).symm
  · have ⟨hc1, hc2⟩ := htab.1 hf
    simp [← hc1, ← hc2, findLetter_letter]

/-- There are exactly 120 active ordered pairs among `12 × 12 = 144`. -/
theorem active_pair_count :
    ((List.finRange 12).flatMap fun a =>
      (List.finRange 12).filter fun b => isActiveFast a b).length = 120 := by
  decide

/-- `gateF` preserves the 120 active pairs. -/
theorem gateF_preserves_active :
    ∀ a b : Fin 12, isActive a b = true → isActive (gateF a b).1 (gateF a b).2 = true := by
  intro a b h
  have h1 : isActiveFast a b = true := by simpa [isActive_eq_fast] using h
  have h2 : isActiveFast (gateFTable a b).1 (gateFTable a b).2 = true := by
    revert a b h1; decide
  simpa [isActive_eq_fast, (gateF_comm_closure_and_table a b).2] using h2

/-- Iterate `gateF` `k` times on a pair of letters. -/
def gateFIter : Nat → Fin 12 × Fin 12 → Fin 12 × Fin 12
  | 0, p => p
  | n + 1, p => gateFIter n (gateF p.1 p.2)

/-- Fast iteration using `gateFTable`. -/
def gateFTableIter : Nat → Fin 12 × Fin 12 → Fin 12 × Fin 12
  | 0, p => p
  | n + 1, p => gateFTableIter n (gateFTable p.1 p.2)

theorem gateFIter_eq_tableIter (n : Nat) (p : Fin 12 × Fin 12) :
    gateFIter n p = gateFTableIter n p := by
  induction n generalizing p with
  | zero => rfl
  | succ k ih =>
    simp only [gateFIter, gateFTableIter, (gateF_comm_closure_and_table p.1 p.2).2]
    exact ih _

/-- Exact Order-4 Theorem: `F^4 = id` on ALL 120 active pairs! -/
theorem gateF_order_four_all_active :
    ∀ a b : Fin 12, isActive a b = true → gateFIter 4 (a, b) = (a, b) := by
  intro a b h
  rw [gateFIter_eq_tableIter]
  have h1 : isActiveFast a b = true := by simpa [isActive_eq_fast] using h
  revert a b h1; decide

/-- `F` is a bijection on the 120 active pairs (since `F^4 = id` has explicit inverse `F^3`). -/
theorem gateF_injective_on_active :
    ∀ a₁ b₁ a₂ b₂ : Fin 12,
      isActive a₁ b₁ = true → isActive a₂ b₂ = true →
      gateF a₁ b₁ = gateF a₂ b₂ → (a₁, b₁) = (a₂, b₂) := by
  intro a₁ b₁ a₂ b₂ h₁ h₂ heq
  have h4₁ := gateF_order_four_all_active a₁ b₁ h₁
  have h4₂ := gateF_order_four_all_active a₂ b₂ h₂
  have hstep : gateFIter 4 (a₁, b₁) = gateFIter 4 (a₂, b₂) := by
    simp only [gateFIter, heq]
  rw [h4₁, h4₂] at hstep
  exact hstep

/-- Exact Writer Tile: `(S ∘ F)(a, b) = swap(F(a, b))`. -/
def writerStep (p : Fin 12 × Fin 12) : Fin 12 × Fin 12 :=
  let r := gateF p.1 p.2
  (r.2, r.1)

/-- Exact Writer Tile `(1, 2)`: `(S ∘ F)(1, 2) = (5, 6)` and `(S ∘ F)^2(1, 2) = (1, 2)`,
    with both crossings active (`papers/road_vote/main.tex` line 90). -/
theorem writer_tile_period_two :
    isActive L1 L2 = true ∧
    writerStep (L1, L2) = (L5, L6) ∧
    isActive L5 L6 = true ∧
    writerStep (writerStep (L1, L2)) = (L1, L2) := by
  simp only [writerStep, isActive_eq_fast, (gateF_comm_closure_and_table _ _).2]
  decide

/-- One column crossing of an eastbound pair `(u0, u1)` with a northbound letter `m`.
    Returns `(u0', u1', m_out, allActive)`. -/
def colCross (u0 u1 m : Fin 12) : Fin 12 × Fin 12 × Fin 12 × Bool :=
  let act0 := isActive u0 m
  let (u0', z1) := gateF u0 m
  let act1 := isActive u1 z1
  let (u1', z2) := gateF u1 z1
  (u0', u1', z2, act0 && act1)

def colCrossFast (u0 u1 m : Fin 12) : Fin 12 × Fin 12 × Fin 12 × Bool :=
  let act0 := isActiveFast u0 m
  let (u0', z1) := gateFTable u0 m
  let act1 := isActiveFast u1 z1
  let (u1', z2) := gateFTable u1 z1
  (u0', u1', z2, act0 && act1)

theorem colCross_eq_fast (u0 u1 m : Fin 12) : colCross u0 u1 m = colCrossFast u0 u1 m := by
  simp only [colCross, colCrossFast, isActive_eq_fast, (gateF_comm_closure_and_table _ _).2]

/-- Exact Transparent Tile Theorem (`papers/road_vote/main.tex` lines 83-87):
    Sending `(1, 10)` east across `(2, 2, 11, 11)` north triggers all 8 active crossings,
    steps the eastbound pair through `(6, 12) -> (7, 4) -> (3, 9) -> (1, 10)`,
    and restores every northbound letter `(2, 2, 11, 11)` identically. -/
theorem transparent_tile_exact_restoration :
    colCross L1  L10 L2  = (L6, L12, L2,  true) ∧
    colCross L6  L12 L2  = (L7, L4,  L2,  true) ∧
    colCross L7  L4  L11 = (L3, L9,  L11, true) ∧
    colCross L3  L9  L11 = (L1, L10, L11, true) := by
  simp only [colCross_eq_fast]
  decide

/-- Full 2×4 transparent tile test for an arbitrary pair `(x, y)`:
    east letters `(x, x^{-1})` crossing north letters `(y, y, y^{-1}, y^{-1})`
    with all 8 crossings active and exact restoration of all 6 boundary letters. -/
def tileWorks (x y : Fin 12) : Bool :=
  let ix := invLetter x
  let iy := invLetter y
  let (u0, u1, m0, a0) := colCross x  ix y
  let (v0, v1, m1, a1) := colCross u0 u1 y
  let (w0, w1, m2, a2) := colCross v0 v1 iy
  let (r0, r1, m3, a3) := colCross w0 w1 iy
  a0 && a1 && a2 && a3 &&
  decide (m0 = y ∧ m1 = y ∧ m2 = iy ∧ m3 = iy ∧ r0 = x ∧ r1 = ix)

def tileWorksFast (x y : Fin 12) : Bool :=
  let ix := invLetter x
  let iy := invLetter y
  let (u0, u1, m0, a0) := colCrossFast x  ix y
  let (v0, v1, m1, a1) := colCrossFast u0 u1 y
  let (w0, w1, m2, a2) := colCrossFast v0 v1 iy
  let (r0, r1, m3, a3) := colCrossFast w0 w1 iy
  a0 && a1 && a2 && a3 &&
  decide (m0 = y ∧ m1 = y ∧ m2 = iy ∧ m3 = iy ∧ r0 = x ∧ r1 = ix)

theorem tileWorks_eq_fast (x y : Fin 12) : tileWorks x y = tileWorksFast x y := by
  simp only [tileWorks, tileWorksFast, colCross_eq_fast]

/-- Exact scalar part criterion: `Re(x * y) = 1/2` (i.e. `(1 + 0*phi)/2` in `Q12`). -/
def realPartHalf (x y : Fin 12) : Bool :=
  decide ((Q12.mul (letter x) (letter y)).w = ⟨1, 0⟩)

/-- Exact 60/120 Classification Theorem (`papers/road_vote/main.tex` line 175):
    For EVERY active pair `(x, y)`, the transparent tile restores all letters with all 8
    crossings active iff `Re(x * y) = 1/2`. -/
theorem tile_classification_iff_real_half :
    ∀ x y : Fin 12, isActive x y = true → (tileWorks x y = true ↔ realPartHalf x y = true) := by
  intro x y h
  rw [tileWorks_eq_fast]
  have h1 : isActiveFast x y = true := by simpa [isActive_eq_fast] using h
  revert x y h1; decide

/-- Exact count of working transparent-tile active pairs is `60` out of `120`. -/
theorem tile_working_pair_count :
    ((List.finRange 12).flatMap fun x =>
      (List.finRange 12).filter fun y => isActiveFast x y && tileWorksFast x y).length = 60 := by
  decide


/-! ============================================================================
    PILLAR 2: EXACT MAJORITY PREFIX EXIT THEOREM
    ============================================================================ -/

/-- Compressed alternating-turn probe on a `K × L` occupied subgrid (`K` occupied rows,
    `L` occupied columns), starting at `(0, 0)` heading east. Returns `true` iff exits east. -/
def probeExitsEast : Nat → Nat → Bool
  | 0, _ => true
  | _ + 1, 0 => true
  | 1, _ + 1 => false
  | k + 2, l + 1 => probeExitsEast (k + 1) l

/-- Exact Compressed Exit Theorem: for all `K ≥ 1` and `L : Nat`,
    `probeExitsEast K L = true ↔ K > L`. -/
theorem probeExitsEast_iff_gt :
    ∀ K L : Nat, K ≥ 1 → (probeExitsEast K L = true ↔ K > L) := by
  intro K
  induction K with
  | zero => intro L h; omega
  | succ k ih =>
    intro L _
    cases k with
    | zero =>
      cases L with
      | zero => simp [probeExitsEast]
      | succ l => simp [probeExitsEast]
    | succ k' =>
      cases L with
      | zero => simp [probeExitsEast]
      | succ l =>
        simp only [probeExitsEast]
        rw [ih l (by omega)]
        omega

/-- Full uncompressed 2D grid walk with arbitrary blank gaps (`rows` and `cols` are
    boolean occupancy lists; `dirNorth = false` means heading east, `true` means heading north).
    Matches `papers/road_vote/check.py` lines 62-70 verbatim. -/
def walkGrid (rows cols : List Bool) (dirNorth : Bool) : Bool :=
  match dirNorth, rows, cols with
  | false, [], _ => true
  | false, _, [] => true
  | false, false :: _, _ => true
  | false, true :: rs, false :: cs => walkGrid (true :: rs) cs false
  | false, true :: rs, true :: cs => walkGrid rs (true :: cs) true
  | true, [], _ => false
  | true, _, [] => false
  | true, _, false :: _ => false
  | true, false :: rs, true :: cs => walkGrid rs (true :: cs) true
  | true, true :: rs, true :: cs => walkGrid (true :: rs) cs false
termination_by rows.length + cols.length

/-- Count of occupied (`true`) entries in a boolean list. -/
def countTrue : List Bool → Nat
  | [] => 0
  | true :: xs => 1 + countTrue xs
  | false :: xs => countTrue xs

/-- Mutual structural induction for the full gap-skipping 2D grid walk. -/
theorem walkGrid_iff_gt :
    ∀ n : Nat, ∀ rs cs : List Bool, rs.length + cs.length ≤ n →
      (walkGrid (true :: rs) cs false = true ↔ 1 + countTrue rs > countTrue cs) ∧
      (walkGrid rs (true :: cs) true = true ↔ countTrue rs > countTrue cs) := by
  intro n
  induction n with
  | zero =>
    intro rs cs hlen
    have hrs : rs = [] := by cases rs <;> simp_all
    have hcs : cs = [] := by cases cs <;> simp_all
    subst hrs; subst hcs
    simp [walkGrid, countTrue]
  | succ m ih =>
    intro rs cs hlen
    constructor
    · cases cs with
      | nil => simp [walkGrid, countTrue]; omega
      | cons c cs' =>
        cases c with
        | false =>
          have hsub := (ih rs cs' (by simp at hlen; omega)).1
          simpa [walkGrid, countTrue] using hsub
        | true =>
          have hsub := (ih rs cs' (by simp at hlen; omega)).2
          simp only [walkGrid, countTrue]
          rw [hsub]
          omega
    · cases rs with
      | nil => simp [walkGrid, countTrue]
      | cons r rs' =>
        cases r with
        | false =>
          have hsub := (ih rs' cs (by simp at hlen; omega)).2
          simpa [walkGrid, countTrue] using hsub
        | true =>
          have hsub := (ih rs' cs (by simp at hlen; omega)).1
          simp only [walkGrid, countTrue]
          exact hsub

/-- Full Gap-Skipping Grid Exit Theorem: whenever row 0 is occupied (`rows = true :: rs`),
    the alternating-turn probe exits east iff the number of occupied rows strictly exceeds
    the number of occupied columns (`K > L`), regardless of arbitrary blank gaps. -/
theorem walkGrid_occupied_row0_iff (rs cols : List Bool) :
    walkGrid (true :: rs) cols false = true ↔ countTrue (true :: rs) > countTrue cols := by
  have h := (walkGrid_iff_gt (rs.length + cols.length) rs cols (Nat.le_refl _)).1
  simpa [countTrue] using h

/-- Exact Weak-Majority Prefix Exit Theorem (`papers/road_vote/main.tex` line 99):
    For `K = 6 + 4*p` occupied rows and `L = 4 + 4*q` occupied columns,
    `probeExitsEast K L = true ↔ p ≥ q` (weak majority of ones, ties to one). -/
theorem majority_prefix_exit (p q : Nat) :
    probeExitsEast (6 + 4 * p) (4 + 4 * q) = true ↔ p ≥ q := by
  rw [probeExitsEast_iff_gt (6 + 4 * p) (4 + 4 * q) (by omega)]
  omega

/-- Full gap-skipping majority theorem for any header-prepared occupancy lists with
    `countTrue (true :: rs) = 6 + 4*p` and `countTrue cols = 4 + 4*q`. -/
theorem walkGrid_majority_prefix_exit (rs cols : List Bool) (p q : Nat)
    (hK : countTrue (true :: rs) = 6 + 4 * p) (hL : countTrue cols = 4 + 4 * q) :
    walkGrid (true :: rs) cols false = true ↔ p ≥ q := by
  rw [walkGrid_occupied_row0_iff, hK, hL]
  omega


/-! ============================================================================
    PILLAR 3: EXACT STATIC QUADRATIC MINIMAL-SUFFICIENCY RECOVERY
    ============================================================================ -/

/-- Exact Static Quadratic Recovery Theorem (`papers/road_vote/main.tex` lines 126-129):
    At fixed word length `T = p + q`, the area `K * L = (6 + 4*p) * (4 + 4*q)` uniquely
    recovers `(p, q)` because `K ≡ 2 (mod 4)` and `L ≡ 0 (mod 4)` uniquely order the two
    roots of `X^2 - (10 + 4*T)*X + K*L = 0`. -/
theorem static_quadratic_unique_recovery (p₁ q₁ p₂ q₂ : Nat)
    (hLen : p₁ + q₁ = p₂ + q₂)
    (hArea : (6 + 4 * p₁) * (4 + 4 * q₁) = (6 + 4 * p₂) * (4 + 4 * q₂)) :
    p₁ = p₂ ∧ q₁ = q₂ := by
  have hSum : (6 + 4 * p₁) + (4 + 4 * q₁) = (6 + 4 * p₂) + (4 + 4 * q₂) := by omega
  have hFact : ((6 + 4 * p₁ : Int) - (6 + 4 * p₂)) * ((6 + 4 * p₁ : Int) - (4 + 4 * q₂)) = 0 := by
    have hSumI : ((6 + 4 * p₁ : Int) + (4 + 4 * q₁)) = (6 + 4 * p₂ : Int) + (4 + 4 * q₂) := by
      omega
    have hAreaI : ((6 + 4 * p₁ : Int) * (4 + 4 * q₁)) = (6 + 4 * p₂ : Int) * (4 + 4 * q₂) := by
      exact_mod_cast hArea
    grind
  rcases Int.mul_eq_zero.mp hFact with hEqK | hEqL
  · have hp : p₁ = p₂ := by omega
    exact ⟨hp, by omega⟩
  · -- Impossible: `6 + 4*p₁ ≡ 2 (mod 4)` whereas `4 + 4*q₂ ≡ 0 (mod 4)`.
    omega

/-- Exact static moment identity and discriminant factorization for `n = 18 + 8*T`,
    `K = 6 + 4*p`, `L = 4 + 4*q`, `M_n = n^2 - K*L`. -/
theorem static_moment_and_discriminant (p q : Nat) :
    let T := p + q
    let K := 6 + 4 * p
    let L := 4 + 4 * q
    let n := 18 + 8 * T
    K + L = 10 + 4 * T ∧
    K % 4 = 2 ∧
    L % 4 = 0 ∧
    K * L ≤ n * n ∧
    ((10 + 4 * T : Int) ^ 2 - 4 * ((K : Int) * L)) = ((K : Int) - L) ^ 2 := by
  dsimp only
  refine ⟨by omega, by omega, by omega, ?_, ?_⟩
  · have h1 : 6 + 4 * p ≤ 18 + 8 * (p + q) := by omega
    have h2 : 4 + 4 * q ≤ 18 + 8 * (p + q) := by omega
    exact Nat.mul_le_mul h1 h2
  · grind

/-- Static minimal-sufficiency uniqueness via `(n, M_n)`: two equal-length preparations
    with the same final moment `M_n = n^2 - K*L` have the exact same counts `(p, q)`. -/
theorem static_moment_recovers_totals (p₁ q₁ p₂ q₂ : Nat)
    (hLen : p₁ + q₁ = p₂ + q₂)
    (hMom : (18 + 8 * (p₁ + q₁)) * (18 + 8 * (p₁ + q₁)) - (6 + 4 * p₁) * (4 + 4 * q₁) =
            (18 + 8 * (p₂ + q₂)) * (18 + 8 * (p₂ + q₂)) - (6 + 4 * p₂) * (4 + 4 * q₂)) :
    p₁ = p₂ ∧ q₁ = q₂ := by
  have hN : 18 + 8 * (p₁ + q₁) = 18 + 8 * (p₂ + q₂) := by omega
  have hLe1 : (6 + 4 * p₁) * (4 + 4 * q₁) ≤ (18 + 8 * (p₁ + q₁)) * (18 + 8 * (p₁ + q₁)) :=
    (static_moment_and_discriminant p₁ q₁).2.2.2.1
  have hLe2 : (6 + 4 * p₂) * (4 + 4 * q₂) ≤ (18 + 8 * (p₂ + q₂)) * (18 + 8 * (p₂ + q₂)) :=
    (static_moment_and_discriminant p₂ q₂).2.2.2.1
  have hArea : (6 + 4 * p₁) * (4 + 4 * q₁) = (6 + 4 * p₂) * (4 + 4 * q₂) := by
    rw [hN] at hMom hLe1
    omega
  exact static_quadratic_unique_recovery p₁ q₁ p₂ q₂ hLen hArea

/-- Exact witness from `papers/road_vote/main.tex` lines 183-189 (`1100` vs `0011`):
    both have `T = 4, p = q = 2, n = 50, K = 14, L = 12, M_n = 2332`, yet their
    prefix exit traces are `E,E,E,E,E` (`1100`) vs `E,N,N,N,E` (`0011`). -/
def prefixExitsOfWord (w : List Bool) : List Bool :=
  (List.range (w.length + 1)).map fun k =>
    let pref := w.take k
    let p := countTrue pref
    let q := k - p
    probeExitsEast (6 + 4 * p) (4 + 4 * q)

theorem witness_1100_vs_0011 :
    let w1 := [true, true, false, false]
    let w2 := [false, false, true, true]
    let T := 4
    let n := 18 + 8 * T
    let K := 6 + 4 * 2
    let L := 4 + 4 * 2
    n = 50 ∧ K = 14 ∧ L = 12 ∧ n * n - K * L = 2332 ∧
    prefixExitsOfWord w1 = [true, true, true, true, true] ∧
    prefixExitsOfWord w2 = [true, false, false, false, true] := by
  decide


/-! ============================================================================
    PILLAR 4: UNIVERSAL EXACT TEMPORAL 3RD-DIFFERENCE HISTORY INVERSION
              `∇^3 M_{16 + 4i} = q_i - q_{i-1}`
    ============================================================================ -/

/-- Inclusive discrete sum `∑_{k=0}^d f(k)` on `Nat → Int`. -/
def sumUpTo : Nat → (Nat → Int) → Int
  | 0, f => f 0
  | n + 1, f => sumUpTo n f + f (n + 1)

theorem sumUpTo_congr (n : Nat) (f g : Nat → Int) (h : ∀ k ≤ n, f k = g k) :
    sumUpTo n f = sumUpTo n g := by
  induction n with
  | zero => exact h 0 (Nat.le_refl 0)
  | succ m ih =>
    simp only [sumUpTo]
    rw [ih (fun k hk => h k (Nat.le_succ_of_le hk)), h (m + 1) (Nat.le_refl _)]

theorem sumUpTo_add (n : Nat) (f g : Nat → Int) :
    sumUpTo n (fun k => f k + g k) = sumUpTo n f + sumUpTo n g := by
  induction n with
  | zero => simp [sumUpTo]
  | succ m ih => simp only [sumUpTo, ih]; omega

theorem sumUpTo_sub (n : Nat) (f g : Nat → Int) :
    sumUpTo n (fun k => f k - g k) = sumUpTo n f - sumUpTo n g := by
  induction n with
  | zero => simp [sumUpTo]
  | succ m ih => simp only [sumUpTo, ih]; omega

theorem sumUpTo_zero (n : Nat) (f : Nat → Int) (h : ∀ k ≤ n, f k = 0) :
    sumUpTo n f = 0 := by
  induction n with
  | zero => exact h 0 (Nat.le_refl 0)
  | succ m ih =>
    simp only [sumUpTo]
    rw [ih (fun k hk => h k (Nat.le_succ_of_le hk)), h (m + 1) (Nat.le_refl _)]
    omega

theorem sumUpTo_single (n a : Nat) (f : Nat → Int) (ha : a ≤ n)
    (hzero : ∀ k ≤ n, k ≠ a → f k = 0) :
    sumUpTo n f = f a := by
  induction n with
  | zero =>
    have ha0 : a = 0 := by omega
    subst ha0
    simp [sumUpTo]
  | succ m ih =>
    simp only [sumUpTo]
    by_cases hEq : a = m + 1
    · subst hEq
      have hz : sumUpTo m f = 0 :=
        sumUpTo_zero m f (fun k hk => hzero k (Nat.le_succ_of_le hk) (by omega))
      omega
    · have ha' : a ≤ m := by omega
      have hfm : f (m + 1) = 0 := hzero (m + 1) (Nat.le_refl _) (by omega)
      rw [ih ha' (fun k hk hne => hzero k (Nat.le_succ_of_le hk) hne), hfm]
      omega

theorem sumUpTo_succ_left (k : Nat) (g : Nat → Int) :
    sumUpTo (k + 1) g = g 0 + sumUpTo k (fun j => g (j + 1)) := by
  induction k with
  | zero => simp [sumUpTo]
  | succ j ih =>
    have h1 : sumUpTo (j + 2) g = sumUpTo (j + 1) g + g (j + 2) := rfl
    have h2 : sumUpTo (j + 1) (fun i => g (i + 1)) = sumUpTo j (fun i => g (i + 1)) + g (j + 2) := rfl
    rw [h1, h2, ih]
    omega

theorem sumUpTo_rev (n : Nat) (f : Nat → Int) :
    sumUpTo n (fun k => f (n - k)) = sumUpTo n f := by
  induction n with
  | zero => simp [sumUpTo]
  | succ m ih =>
    rw [sumUpTo_succ_left m (fun k => f (m + 1 - k))]
    simp only [Nat.sub_zero]
    have hcongr : sumUpTo m (fun j => f (m + 1 - (j + 1))) = sumUpTo m (fun j => f (m - j)) :=
      sumUpTo_congr m _ _ (fun j _ => by congr 1; omega)
    rw [hcongr, ih]
    have hlast : sumUpTo (m + 1) f = sumUpTo m f + f (m + 1) := rfl
    rw [hlast]
    omega

/-- Discrete Cauchy convolution `(f * g)_d = ∑_{k=0}^d f(k) * g(d - k)`. -/
def conv (f g : Nat → Int) (d : Nat) : Int :=
  sumUpTo d (fun k => f k * g (d - k))

theorem conv_comm (f g : Nat → Int) (d : Nat) : conv f g d = conv g f d := by
  unfold conv
  rw [← sumUpTo_rev d (fun k => f k * g (d - k))]
  apply sumUpTo_congr d
  intro k hk
  have hsub : d - (d - k) = k := by omega
  rw [hsub]
  exact Int.mul_comm _ _

theorem conv_add_left (f₁ f₂ g : Nat → Int) (d : Nat) :
    conv (fun k => f₁ k + f₂ k) g d = conv f₁ g d + conv f₂ g d := by
  unfold conv
  rw [← sumUpTo_add]
  apply sumUpTo_congr d
  intro k _
  exact Int.add_mul _ _ _

theorem conv_add_right (f g₁ g₂ : Nat → Int) (d : Nat) :
    conv f (fun k => g₁ k + g₂ k) d = conv f g₁ d + conv f g₂ d := by
  rw [conv_comm, conv_add_left, conv_comm g₁, conv_comm g₂]

/-- Causal first difference `((1 - z) * f)_d`: `f 0` at `0`, `f (d+1) - f d` at `d + 1`. -/
def diff1 (f : Nat → Int) : Nat → Int
  | 0 => f 0
  | d + 1 => f (d + 1) - f d

/-- Exact formal-power-series identity `((1 - z) f) * g = (1 - z) (f * g)`. -/
theorem conv_diff1_left (f g : Nat → Int) (d : Nat) :
    conv (diff1 f) g d = diff1 (conv f g) d := by
  cases d with
  | zero => simp [conv, sumUpTo, diff1]
  | succ m =>
    have hdiff : diff1 (conv f g) (m + 1) = conv f g (m + 1) - conv f g m := rfl
    rw [hdiff]
    unfold conv
    rw [sumUpTo_succ_left m (fun k => diff1 f k * g (m + 1 - k))]
    rw [sumUpTo_succ_left m (fun k => f k * g (m + 1 - k))]
    have h1 : sumUpTo m (fun j => diff1 f (j + 1) * g (m + 1 - (j + 1))) =
              sumUpTo m (fun j => f (j + 1) * g (m - j) - f j * g (m - j)) := by
      apply sumUpTo_congr m
      intro j _
      have hs : m + 1 - (j + 1) = m - j := by omega
      rw [hs]
      simp only [diff1]
      exact Int.sub_mul _ _ _
    have h2 : sumUpTo m (fun j => f (j + 1) * g (m + 1 - (j + 1))) =
              sumUpTo m (fun j => f (j + 1) * g (m - j)) := by
      apply sumUpTo_congr m
      intro j _
      have hs : m + 1 - (j + 1) = m - j := by omega
      rw [hs]
    rw [h1, sumUpTo_sub, h2]
    have h0 : diff1 f 0 = f 0 := rfl
    rw [h0]
    omega

/-- Exact second-difference convolution theorem:
    `(∇^2 (f * g))_d = ((1 - z) f * (1 - z) g)_d`. -/
theorem diff2_conv (f g : Nat → Int) (d : Nat) :
    diff1 (diff1 (conv f g)) d = conv (diff1 f) (diff1 g) d := by
  have h1 : diff1 (conv f g) = conv (diff1 f) g := funext (fun k => (conv_diff1_left f g k).symm)
  have h2 : conv (diff1 f) g = conv g (diff1 f) := funext (fun k => conv_comm (diff1 f) g k)
  rw [h1, h2, ← conv_diff1_left g (diff1 f) d, conv_comm (diff1 g) (diff1 f) d]

/-- Exact occupied row indicator sequence `r_k` matching `R(z) = (1 - z^6 + z^7(1-z^4)P)/(1-z)`. -/
def rowSeq (p : Nat → Int) (k : Nat) : Int :=
  if k < 6 then 1
  else if k = 6 then 0
  else p ((k - 7) / 4)

/-- Exact occupied column indicator sequence `c_k` matching `C(z) = (1 - z^4 + z^7(1-z^4)Q)/(1-z)`. -/
def colSeq (q : Nat → Int) (k : Nat) : Int :=
  if k < 4 then 1
  else if k < 7 then 0
  else q ((k - 7) / 4)

/-- Shifted sequence `(z^s * f)_d`. -/
def shiftFPS (s : Nat) (f : Nat → Int) (d : Nat) : Int :=
  if d < s then 0 else f (d - s)

/-- `(1 - z^m) * f` as a formal power series. -/
def oneMinusZm (m : Nat) (f : Nat → Int) (d : Nat) : Int :=
  f d - shiftFPS m f d

/-- `F(z^4)` embedding a bit sequence `u : Nat → Int` onto degrees `4*j`. -/
def dilate4 (u : Nat → Int) (d : Nat) : Int :=
  if d % 4 = 0 then u (d / 4) else 0

/-- Header factor `(1 - z^6)` as a coefficient sequence. -/
def hdr6 (d : Nat) : Int :=
  if d = 0 then 1 else if d = 6 then -1 else 0

/-- Header factor `(1 - z^4)` as a coefficient sequence. -/
def hdr4 (d : Nat) : Int :=
  if d = 0 then 1 else if d = 4 then -1 else 0

/-- Explicit formula for `diff1 (rowSeq p)` = `1 - z^6 + z^7 (1 - z^4) P(z^4)`. -/
theorem diff1_rowSeq_eq (p : Nat → Int) (k : Nat) :
    diff1 (rowSeq p) k =
      hdr6 k + shiftFPS 7 (oneMinusZm 4 (dilate4 p)) k := by
  cases k with
  | zero => simp [diff1, rowSeq, hdr6, shiftFPS]
  | succ m =>
    have hdiff : diff1 (rowSeq p) (m + 1) = rowSeq p (m + 1) - rowSeq p m := rfl
    rw [hdiff]
    unfold rowSeq hdr6 oneMinusZm shiftFPS dilate4
    by_cases h1 : m + 1 < 6
    · have : m < 6 := by omega
      have hne6 : m + 1 ≠ 6 := by omega
      have hlt7 : m + 1 < 7 := by omega
      simp [h1, this, hne6, hlt7]
    · by_cases h2 : m + 1 = 6
      · have : m < 6 := by omega
        simp [h2, this]
      · by_cases h3 : m + 1 = 7
        · have hm6 : m = 6 := by omega
          subst hm6
          simp
        · have hm1_lt6 : ¬(m + 1 < 6) := by omega
          have hm1_eq6 : m + 1 ≠ 6 := by omega
          have hm1_eq0 : m + 1 ≠ 0 := by omega
          have hm1_lt7 : ¬(m + 1 < 7) := by omega
          have hm_lt6 : ¬(m < 6) := by omega
          have hm_eq6 : m ≠ 6 := by omega
          simp only [hm1_lt6, hm1_eq6, hm1_eq0, hm1_lt7, hm_lt6, hm_eq6, ↓reduceIte]
          by_cases hlt4 : m + 1 - 7 < 4
          · have hmod : (m + 1 - 7) % 4 ≠ 0 := by omega
            have hdiv : (m + 1 - 7) / 4 = (m - 7) / 4 := by omega
            simp only [hlt4, hmod, hdiv, ↓reduceIte]; omega
          · by_cases hmod : (m + 1 - 7) % 4 = 0
            · have hmod2 : (m + 1 - 7 - 4) % 4 = 0 := by omega
              have hdiv : (m - 7) / 4 = (m + 1 - 7 - 4) / 4 := by omega
              simp only [hlt4, hmod, hmod2, hdiv, ↓reduceIte]; omega
            · have hmod2 : (m + 1 - 7 - 4) % 4 ≠ 0 := by omega
              have hdiv : (m + 1 - 7) / 4 = (m - 7) / 4 := by omega
              simp only [hlt4, hmod, hmod2, hdiv, ↓reduceIte]; omega

/-- Explicit formula for `diff1 (colSeq q)` = `1 - z^4 + z^7 (1 - z^4) Q(z^4)`. -/
theorem diff1_colSeq_eq (q : Nat → Int) (k : Nat) :
    diff1 (colSeq q) k =
      hdr4 k + shiftFPS 7 (oneMinusZm 4 (dilate4 q)) k := by
  cases k with
  | zero => simp [diff1, colSeq, hdr4, shiftFPS]
  | succ m =>
    have hdiff : diff1 (colSeq q) (m + 1) = colSeq q (m + 1) - colSeq q m := rfl
    rw [hdiff]
    unfold colSeq hdr4 oneMinusZm shiftFPS dilate4
    by_cases h1 : m + 1 < 4
    · have : m < 4 := by omega
      have hne4 : m + 1 ≠ 4 := by omega
      have hlt7 : m + 1 < 7 := by omega
      simp [h1, this, hne4, hlt7]
    · by_cases h2 : m + 1 = 4
      · have : m < 4 := by omega
        simp [h2, this]
      · by_cases h3 : m + 1 < 7
        · have hm4 : ¬(m < 4) := by omega
          have hm7 : m < 7 := by omega
          simp [h1, h2, h3, hm4, hm7]
        · by_cases h4 : m + 1 = 7
          · have hm6 : m = 6 := by omega
            subst hm6
            simp
          · have hm1_lt4 : ¬(m + 1 < 4) := by omega
            have hm1_eq4 : m + 1 ≠ 4 := by omega
            have hm1_eq0 : m + 1 ≠ 0 := by omega
            have hm1_lt7 : ¬(m + 1 < 7) := by omega
            have hm_lt4 : ¬(m < 4) := by omega
            have hm_lt7 : ¬(m < 7) := by omega
            simp only [hm1_lt4, hm1_eq4, hm1_eq0, hm1_lt7, hm_lt4, hm_lt7, ↓reduceIte]
            by_cases hlt4 : m + 1 - 7 < 4
            · have hmod : (m + 1 - 7) % 4 ≠ 0 := by omega
              have hdiv : (m + 1 - 7) / 4 = (m - 7) / 4 := by omega
              simp only [hlt4, hmod, hdiv, ↓reduceIte]; omega
            · by_cases hmod : (m + 1 - 7) % 4 = 0
              · have hmod2 : (m + 1 - 7 - 4) % 4 = 0 := by omega
                have hdiv : (m - 7) / 4 = (m + 1 - 7 - 4) / 4 := by omega
                simp only [hlt4, hmod, hmod2, hdiv, ↓reduceIte]; omega
              · have hmod2 : (m + 1 - 7 - 4) % 4 ≠ 0 := by omega
                have hdiv : (m + 1 - 7) / 4 = (m - 7) / 4 := by omega
                simp only [hlt4, hmod, hmod2, hdiv, ↓reduceIte]; omega

/-- Exact 4-term generating-function expansion from `papers/road_vote/main.tex` lines 142-146:
    `(1-z)^2 R C = (1-z^6)(1-z^4) + z^7(1-z^4)^2(P+Q) + z^{11}(1-z^2)(1-z^4)Q + z^{14}(1-z^4)^2 PQ`. -/
def term1_header (d : Nat) : Int :=
  conv hdr6 hdr4 d

def term2_linear (p q : Nat → Int) (d : Nat) : Int :=
  conv hdr4 (shiftFPS 7 (oneMinusZm 4 (fun k => dilate4 p k + dilate4 q k))) d

/-- `z^4 (1 - z^2)` as a coefficient sequence (`hdr6 - hdr4`!). -/
def hdr6MinusHdr4 (d : Nat) : Int :=
  if d = 4 then 1 else if d = 6 then -1 else 0

def term3_signal (q : Nat → Int) (d : Nat) : Int :=
  conv hdr6MinusHdr4 (shiftFPS 7 (oneMinusZm 4 (dilate4 q))) d

def term4_quadratic (p q : Nat → Int) (d : Nat) : Int :=
  conv (shiftFPS 7 (oneMinusZm 4 (dilate4 p))) (shiftFPS 7 (oneMinusZm 4 (dilate4 q))) d

theorem hdr6_decomp (k : Nat) : hdr6 k = hdr4 k + hdr6MinusHdr4 k := by
  unfold hdr6 hdr4 hdr6MinusHdr4
  split <;> split <;> omega

/-- Exact 4-Term Algebraic Expansion Theorem (`papers/road_vote/main.tex` lines 142-146):
    For ALL `p, q : Nat → Int` and ALL `d : Nat`:
    `∇^2(RC)_d = term1_header d + term2_linear p q d + term3_signal q d + term4_quadratic p q d`. -/
theorem diff2_RC_exact_four_term_expansion (p q : Nat → Int) (d : Nat) :
    diff1 (diff1 (conv (rowSeq p) (colSeq q))) d =
      term1_header d + term2_linear p q d + term3_signal q d + term4_quadratic p q d := by
  rw [diff2_conv]
  have hr : diff1 (rowSeq p) = fun k => hdr6 k + shiftFPS 7 (oneMinusZm 4 (dilate4 p)) k :=
    funext (diff1_rowSeq_eq p)
  have hc : diff1 (colSeq q) = fun k => hdr4 k + shiftFPS 7 (oneMinusZm 4 (dilate4 q)) k :=
    funext (diff1_colSeq_eq q)
  rw [hr, hc]
  rw [conv_add_left, conv_add_right, conv_add_right]
  have h1 : conv hdr6 (shiftFPS 7 (oneMinusZm 4 (dilate4 q))) d =
            conv hdr4 (shiftFPS 7 (oneMinusZm 4 (dilate4 q))) d +
            conv hdr6MinusHdr4 (shiftFPS 7 (oneMinusZm 4 (dilate4 q))) d := by
    have hh : hdr6 = fun k => hdr4 k + hdr6MinusHdr4 k := funext hdr6_decomp
    rw [hh, conv_add_left]
  have h2 : conv (shiftFPS 7 (oneMinusZm 4 (dilate4 p))) hdr4 d =
            conv hdr4 (shiftFPS 7 (oneMinusZm 4 (dilate4 p))) d := conv_comm _ _ d
  have hlin : term2_linear p q d =
      conv hdr4 (shiftFPS 7 (oneMinusZm 4 (dilate4 p))) d +
      conv hdr4 (shiftFPS 7 (oneMinusZm 4 (dilate4 q))) d := by
    unfold term2_linear
    have hsum : shiftFPS 7 (oneMinusZm 4 (fun k => dilate4 p k + dilate4 q k)) =
                fun k => shiftFPS 7 (oneMinusZm 4 (dilate4 p)) k +
                         shiftFPS 7 (oneMinusZm 4 (dilate4 q)) k := by
      funext k
      simp only [shiftFPS, oneMinusZm]
      split
      · omega
      · split <;> omega
    rw [hsum, conv_add_right]
  unfold term1_header term3_signal term4_quadratic
  rw [h1, h2, hlin]
  omega

/-- Support lemma: `shiftFPS 7 (oneMinusZm 4 (dilate4 u)) k = 0` unless `k ≥ 7 ∧ k % 4 = 3`. -/
theorem shift7_dilate4_support (u : Nat → Int) (k : Nat) (h : k < 7 ∨ k % 4 ≠ 3) :
    shiftFPS 7 (oneMinusZm 4 (dilate4 u)) k = 0 := by
  simp only [shiftFPS, oneMinusZm, dilate4]
  rcases h with hlt | hmod
  · simp [hlt]
  · by_cases hk : k < 7
    · simp [hk]
    · have h1 : (k - 7) % 4 ≠ 0 := by omega
      by_cases hk4 : k - 7 < 4
      · simp [hk, hk4, h1]
      · have h2 : (k - 7 - 4) % 4 ≠ 0 := by omega
        simp [hk, hk4, h1, h2]

/-- At `d = 13 + 4*i` (`≡ 1 mod 4`), Term 1 `(1-z^6)(1-z^4)` vanishes identically (degree ≤ 10). -/
theorem term1_vanishes_at_13_plus_4i (i : Nat) :
    term1_header (13 + 4 * i) = 0 := by
  unfold term1_header conv
  apply sumUpTo_zero
  intro k hk
  unfold hdr6 hdr4
  split <;> split <;> omega

/-- At `d = 13 + 4*i` (`≡ 1 mod 4`), Term 2 `z^7(1-z^4)^2(P+Q)` vanishes identically (`≡ 3 mod 4`). -/
theorem term2_vanishes_at_13_plus_4i (p q : Nat → Int) (i : Nat) :
    term2_linear p q (13 + 4 * i) = 0 := by
  unfold term2_linear conv
  apply sumUpTo_zero
  intro k hk
  by_cases h0 : k = 0
  · subst h0
    have hz := shift7_dilate4_support (fun j => p j + q j) (13 + 4 * i) (Or.inr (by omega))
    have hEq : shiftFPS 7 (oneMinusZm 4 (fun k => dilate4 p k + dilate4 q k)) (13 + 4 * i) =
               shiftFPS 7 (oneMinusZm 4 (dilate4 (fun j => p j + q j))) (13 + 4 * i) := by
      simp only [shiftFPS, oneMinusZm, dilate4]
      split <;> simp_all
      split <;> split <;> omega
    rw [Nat.sub_zero, hEq, hz]
    simp
  · by_cases h4 : k = 4
    · subst h4
      have hz := shift7_dilate4_support (fun j => p j + q j) (13 + 4 * i - 4) (Or.inr (by omega))
      have hEq : shiftFPS 7 (oneMinusZm 4 (fun k => dilate4 p k + dilate4 q k)) (13 + 4 * i - 4) =
                 shiftFPS 7 (oneMinusZm 4 (dilate4 (fun j => p j + q j))) (13 + 4 * i - 4) := by
        simp only [shiftFPS, oneMinusZm, dilate4]
        split <;> simp_all
        split <;> split <;> omega
      rw [hEq, hz]
      simp
    · have hh : hdr4 k = 0 := by unfold hdr4; simp [h0, h4]
      rw [hh]
      simp

/-- At `d = 13 + 4*i` (`≡ 1 mod 4`), Term 4 `z^{14}(1-z^4)^2 PQ` vanishes identically (`≡ 2 mod 4`). -/
theorem term4_vanishes_at_13_plus_4i (p q : Nat → Int) (i : Nat) :
    term4_quadratic p q (13 + 4 * i) = 0 := by
  unfold term4_quadratic conv
  apply sumUpTo_zero
  intro k hk
  by_cases hk3 : k < 7 ∨ k % 4 ≠ 3
  · rw [shift7_dilate4_support p k hk3]; simp
  · have hrem : (13 + 4 * i - k) % 4 ≠ 3 := by omega
    rw [shift7_dilate4_support q (13 + 4 * i - k) (Or.inr hrem)]; simp

/-- Value of `q_{i-1}` with `q_{-1} = 0`. -/
def prevVal (q : Nat → Int) : Nat → Int
  | 0 => 0
  | i + 1 => q i

/-- At `d = 13 + 4*i`, Term 3 `z^{11}(1-z^2)(1-z^4) Q` isolates the exact signal `q_{i-1} - q_i`! -/
theorem term3_exact_at_13_plus_4i (q : Nat → Int) (i : Nat) :
    term3_signal q (13 + 4 * i) = prevVal q i - q i := by
  unfold term3_signal conv
  rw [sumUpTo_single (13 + 4 * i) 6 _ (by omega)]
  · have h6 : hdr6MinusHdr4 6 = -1 := by decide
    rw [h6]
    have hsub : 13 + 4 * i - 6 = 7 + 4 * i := by omega
    rw [hsub]
    cases i with
    | zero =>
      simp [shiftFPS, oneMinusZm, dilate4, prevVal]
    | succ j =>
      have h1 : ¬(7 + 4 * (j + 1) < 7) := by omega
      have h2 : 7 + 4 * (j + 1) - 7 = 4 * (j + 1) := by omega
      have h3 : ¬(4 * (j + 1) < 4) := by omega
      have h4 : (4 * (j + 1)) % 4 = 0 := by omega
      have h5 : (4 * (j + 1)) / 4 = j + 1 := by omega
      have h6' : (4 * (j + 1) - 4) % 4 = 0 := by omega
      have h7 : (4 * (j + 1) - 4) / 4 = j := by omega
      simp [shiftFPS, oneMinusZm, dilate4, prevVal, h1, h2, h3, h4, h5, h6', h7]
      omega
  · intro k hk hne
    by_cases h4 : k = 4
    · subst h4
      rw [shift7_dilate4_support q (13 + 4 * i - 4) (Or.inr (by omega))]
      simp
    · have hh : hdr6MinusHdr4 k = 0 := by unfold hdr6MinusHdr4; simp [h4, hne]
      rw [hh]
      simp

/-- Universal Second-Difference Convolution Theorem:
    For ANY sequences `p, q : Nat → Int` and ANY `i : Nat`,
    `(∇^2 (RC))_{13 + 4i} = q_{i-1} - q_i`. -/
theorem diff2_RC_at_13_plus_4i (p q : Nat → Int) (i : Nat) :
    diff1 (diff1 (conv (rowSeq p) (colSeq q))) (13 + 4 * i) = prevVal q i - q i := by
  rw [diff2_RC_exact_four_term_expansion,
      term1_vanishes_at_13_plus_4i,
      term2_vanishes_at_13_plus_4i,
      term3_exact_at_13_plus_4i,
      term4_vanishes_at_13_plus_4i]
  omega

/-- Exact moment time series `M_t` satisfying `M_0 = 0` and `M_t - M_{t-1} = n - (RC)_{t-3}`
    (with `(RC)_k = 0` for `k < 0`, matching `papers/road_vote/main.tex` line 139). -/
def rcShifted (p q : Nat → Int) (t : Nat) : Int :=
  if t < 3 then 0 else conv (rowSeq p) (colSeq q) (t - 3)

def momentSeq (n : Int) (p q : Nat → Int) : Nat → Int
  | 0 => 0
  | t + 1 => momentSeq n p q t + (n - rcShifted p q (t + 1))

/-- Backward difference operator `∇ f_t = f_t - f_{t-1}` (and `∇^3` as 4-sample filter). -/
def nabla1 (f : Nat → Int) (t : Nat) : Int :=
  f t - f (t - 1)

def nabla3 (f : Nat → Int) (t : Nat) : Int :=
  f t - 3 * f (t - 1) + 3 * f (t - 2) - f (t - 3)

theorem nabla3_eq_iterated (f : Nat → Int) (t : Nat) (ht : t ≥ 3) :
    nabla3 f t = nabla1 (nabla1 (nabla1 f)) t := by
  unfold nabla3 nabla1
  have h1 : t - 1 - 1 = t - 2 := by omega
  have h2 : t - 1 - 1 - 1 = t - 3 := by omega
  have h3 : t - 2 - 1 = t - 3 := by omega
  rw [h1, h3]
  omega

theorem nabla3_momentSeq_eq_neg_diff2_RC (n : Int) (p q : Nat → Int) (t : Nat) (ht : t ≥ 5) :
    nabla3 (momentSeq n p q) t = -diff1 (diff1 (conv (rowSeq p) (colSeq q))) (t - 3) := by
  have ht3 : ∃ m, t = m + 5 := ⟨t - 5, by omega⟩
  rcases ht3 with ⟨m, rfl⟩
  have hstep : ∀ k, momentSeq n p q (k + 1) - momentSeq n p q k = n - rcShifted p q (k + 1) := by
    intro k; simp only [momentSeq]; omega
  unfold nabla3
  have hm1 : m + 5 - 1 = m + 4 := by omega
  have hm2 : m + 5 - 2 = m + 3 := by omega
  have hm3 : m + 5 - 3 = m + 2 := by omega
  rw [hm1, hm2, hm3]
  have hs5 : momentSeq n p q (m + 5) - momentSeq n p q (m + 4) = n - rcShifted p q (m + 5) :=
    hstep (m + 4)
  have hs4 : momentSeq n p q (m + 4) - momentSeq n p q (m + 3) = n - rcShifted p q (m + 4) :=
    hstep (m + 3)
  have hs3 : momentSeq n p q (m + 3) - momentSeq n p q (m + 2) = n - rcShifted p q (m + 3) :=
    hstep (m + 2)
  have hrc5 : rcShifted p q (m + 5) = conv (rowSeq p) (colSeq q) (m + 2) := by
    have : ¬(m + 5 < 3) := by omega
    simp [rcShifted, this]
  have hrc4 : rcShifted p q (m + 4) = conv (rowSeq p) (colSeq q) (m + 1) := by
    have : ¬(m + 4 < 3) := by omega
    simp [rcShifted, this]
  have hrc3 : rcShifted p q (m + 3) = conv (rowSeq p) (colSeq q) m := by
    have : ¬(m + 3 < 3) := by omega
    simp [rcShifted, this]
  have hd2 : diff1 (diff1 (conv (rowSeq p) (colSeq q))) (m + 2) =
             conv (rowSeq p) (colSeq q) (m + 2) -
             2 * conv (rowSeq p) (colSeq q) (m + 1) +
             conv (rowSeq p) (colSeq q) m := by
    have ha : diff1 (diff1 (conv (rowSeq p) (colSeq q))) (m + 2) =
              diff1 (conv (rowSeq p) (colSeq q)) (m + 2) -
              diff1 (conv (rowSeq p) (colSeq q)) (m + 1) := rfl
    have hb : diff1 (conv (rowSeq p) (colSeq q)) (m + 2) =
              conv (rowSeq p) (colSeq q) (m + 2) - conv (rowSeq p) (colSeq q) (m + 1) := rfl
    have hc : diff1 (conv (rowSeq p) (colSeq q)) (m + 1) =
              conv (rowSeq p) (colSeq q) (m + 1) - conv (rowSeq p) (colSeq q) m := rfl
    rw [ha, hb, hc]
    omega
  rw [hd2]
  rw [hrc5] at hs5
  rw [hrc4] at hs4
  rw [hrc3] at hs3
  omega

/-- Binary word encodings `p_i = b_i`, `q_i = 1 - b_i` (for finite length `T`, zero-padded
    beyond `T` exactly matching `papers/road_vote/run.py` `trains(bits)`, AND unbounded). -/
def pOfWord (b : Nat → Bool) (i : Nat) : Int := if b i then 1 else 0
def qOfWord (b : Nat → Bool) (i : Nat) : Int := if b i then 0 else 1

def pOfFiniteWord (T : Nat) (b : Nat → Bool) (i : Nat) : Int :=
  if i < T then pOfWord b i else 0

def qOfFiniteWord (T : Nat) (b : Nat → Bool) (i : Nat) : Int :=
  if i < T then qOfWord b i else 0

/-- BOXED MAIN THEOREM (`papers/road_vote/main.tex` Theorem 1(3)):
    For ANY binary sequence `b : Nat → Bool`, ANY integer `n`, and ALL `i : Nat`:
    `∇^3 M_{16 + 4i} = q_i - q_{i-1}` (with `q_{-1} = 0`). -/
theorem temporal_third_diff_inversion (n : Int) (b : Nat → Bool) (i : Nat) :
    nabla3 (momentSeq n (pOfWord b) (qOfWord b)) (16 + 4 * i) =
      qOfWord b i - prevVal (qOfWord b) i := by
  rw [nabla3_momentSeq_eq_neg_diff2_RC n _ _ (16 + 4 * i) (by omega)]
  have hsub : 16 + 4 * i - 3 = 13 + 4 * i := by omega
  rw [hsub, diff2_RC_at_13_plus_4i]
  omega

/-- Exact finite-word version (matching `papers/road_vote/run.py` `trains(bits)` with zero padding
    after slot `T - 1`): for ALL `i < T`, `∇^3 M_{16 + 4i} = q_i - q_{i-1}`! -/
theorem temporal_third_diff_inversion_finite (T : Nat) (n : Int) (b : Nat → Bool)
    (i : Nat) (hi : i < T) :
    nabla3 (momentSeq n (pOfFiniteWord T b) (qOfFiniteWord T b)) (16 + 4 * i) =
      qOfWord b i - prevVal (qOfWord b) i := by
  rw [nabla3_momentSeq_eq_neg_diff2_RC n _ _ (16 + 4 * i) (by omega)]
  have hsub : 16 + 4 * i - 3 = 13 + 4 * i := by omega
  rw [hsub, diff2_RC_at_13_plus_4i]
  have hqi : qOfFiniteWord T b i = qOfWord b i := by simp [qOfFiniteWord, hi]
  have hprev : prevVal (qOfFiniteWord T b) i = prevVal (qOfWord b) i := by
    cases i with
    | zero => rfl
    | succ j =>
      have hj : j < T := by omega
      simp [prevVal, qOfFiniteWord, hj]
  rw [hqi, hprev]
  omega

/-- Exact Accumulator Recovery: summing `∇^3 M_{16 + 4j}` over `0 ≤ j ≤ i` recovers `q_i`,
    so `1 - ∑_{j=0}^i ∇^3 M_{16 + 4j} = b_i` for every `i < T`! -/
theorem temporal_accumulator_recovers_bit (T : Nat) (n : Int) (b : Nat → Bool)
    (i : Nat) (hi : i < T) :
    1 - sumUpTo i (fun j => nabla3 (momentSeq n (pOfFiniteWord T b) (qOfFiniteWord T b)) (16 + 4 * j))
      = pOfWord b i := by
  have hsum : ∀ k, k < T →
      sumUpTo k (fun j => nabla3 (momentSeq n (pOfFiniteWord T b) (qOfFiniteWord T b)) (16 + 4 * j))
        = qOfWord b k := by
    intro k
    induction k with
    | zero =>
      intro h0
      simp only [sumUpTo]
      rw [temporal_third_diff_inversion_finite T n b 0 h0]
      simp [prevVal]
    | succ m ih =>
      intro hm
      simp only [sumUpTo]
      rw [ih (by omega), temporal_third_diff_inversion_finite T n b (m + 1) hm]
      simp only [prevVal]
      omega
  rw [hsum i hi]
  unfold pOfWord qOfWord
  cases b i <;> decide

/-- Exact Full History Uniqueness Theorem: if two binary words `b₁, b₂` of length `T`
    produce the same scalar moment sequence `M_t` on beats `13 ≤ t ≤ 12 + 4*T`, then
    `b₁ i = b₂ i` for EVERY `i < T`! -/
theorem history_uniquely_recovered (T : Nat) (n : Int) (b₁ b₂ : Nat → Bool)
    (hSame : ∀ t, 13 ≤ t → t ≤ 12 + 4 * T →
      momentSeq n (pOfFiniteWord T b₁) (qOfFiniteWord T b₁) t =
      momentSeq n (pOfFiniteWord T b₂) (qOfFiniteWord T b₂) t) :
    ∀ i, i < T → b₁ i = b₂ i := by
  intro i hi
  have hNabla : ∀ j, j ≤ i →
      nabla3 (momentSeq n (pOfFiniteWord T b₁) (qOfFiniteWord T b₁)) (16 + 4 * j) =
      nabla3 (momentSeq n (pOfFiniteWord T b₂) (qOfFiniteWord T b₂)) (16 + 4 * j) := by
    intro j hj
    unfold nabla3
    rw [hSame (16 + 4 * j) (by omega) (by omega),
        hSame (16 + 4 * j - 1) (by omega) (by omega),
        hSame (16 + 4 * j - 2) (by omega) (by omega),
        hSame (16 + 4 * j - 3) (by omega) (by omega)]
  have hp1 := temporal_accumulator_recovers_bit T n b₁ i hi
  have hp2 := temporal_accumulator_recovers_bit T n b₂ i hi
  have hSumEq :
      sumUpTo i (fun j => nabla3 (momentSeq n (pOfFiniteWord T b₁) (qOfFiniteWord T b₁)) (16 + 4 * j)) =
      sumUpTo i (fun j => nabla3 (momentSeq n (pOfFiniteWord T b₂) (qOfFiniteWord T b₂)) (16 + 4 * j)) :=
    sumUpTo_congr i _ _ hNabla
  have hpEq : pOfWord b₁ i = pOfWord b₂ i := by omega
  unfold pOfWord at hpEq
  cases hb1 : b₁ i <;> cases hb2 : b₂ i <;> simp_all


/-! ============================================================================
    PILLAR 5: EXACT 9-CYCLE SHEET LEMMA ALGEBRAIC CORE
    ============================================================================ -/

/-- Port parity of offset `a ∈ {0,1,2,3}` at a `P` cell with switch bit `h`:
    offsets `0, 1` are `beta` (toggled by `h`); offsets `2, 3` are `gamma` (untoggled). -/
def pPort (h : Bool) (a : Fin 4) : Bool :=
  xor (a.val % 2 == 1) (if a.val < 2 then h else false)

/-- Step cost `0` or `1` when two consecutive external edges meet different ports at `Q`. -/
def qStepCost (a b : Fin 4) : Nat :=
  if a.val % 2 != b.val % 2 then 1 else 0

/-- Step cost `0` or `1` when two consecutive external edges meet different ports at `P`. -/
def pStepCost (h : Bool) (a b : Fin 4) : Nat :=
  if pPort h a != pPort h b then 1 else 0

/-- Contribution of offset `a ∈ {0,1,2,3}` to `-(y + z)` (sheet coordinate):
    `d_0 = -e_y` (`+1`), `d_1 = V = e_x` (`0`), `d_2 = -e_z` (`+1`), `d_3 = 0` (`0`). -/
def sheetWeight (a : Fin 4) : Int :=
  if a.val == 0 || a.val == 2 then 1 else 0

/-- Count occurrences of `x : Fin 4` in a list. -/
def countFin4 (x : Fin 4) (l : List (Fin 4)) : Nat :=
  (l.filter fun y => y == x).length

/-- Balanced multiset predicate: even-step multiset equals odd-step multiset. -/
def isBalanced (evens odds : List (Fin 4)) : Bool :=
  (List.finRange 4).all fun x => countFin4 x evens == countFin4 x odds

/-- 4-step impossibility (`papers/road_vote/main.tex` line 110):
    no 4-step cyclically non-reversing walk on `{0,1,2,3}` is balanced (projected girth ≥ 6). -/
theorem four_step_balanced_nonrev_impossible :
    ∀ w0 w1 w2 w3 : Fin 4,
      w0 ≠ w1 → w1 ≠ w2 → w2 ≠ w3 → w3 ≠ w0 →
      isBalanced [w0, w2] [w1, w3] = false := by
  decide

/-- 6-step structural classification (`papers/road_vote/main.tex` line 115):
    every balanced cyclically non-reversing 6-step word on `{0,1,2,3}` has the exact form
    `abcabc` on three pairwise distinct offsets `a, b, c`. -/
theorem six_step_balanced_nonrev_eq_abcabc :
    ∀ w0 w1 w2 w3 w4 w5 : Fin 4,
      w0 ≠ w1 → w1 ≠ w2 → w2 ≠ w3 → w3 ≠ w4 → w4 ≠ w5 → w5 ≠ w0 →
      isBalanced [w0, w2, w4] [w1, w3, w5] = true →
      w3 = w0 ∧ w4 = w1 ∧ w5 = w2 ∧ w0 ≠ w1 ∧ w1 ≠ w2 ∧ w0 ≠ w2 := by
  intro w0 w1 w2 w3 w4 w5 h01 h12 h23 h34 h45 h50 hbal
  have hc : ∀ x : Fin 4, countFin4 x [w0, w2, w4] = countFin4 x [w1, w3, w5] := by
    intro x
    have hall := List.all_eq_true.mp hbal x (List.mem_finRange x)
    exact beq_iff_eq.mp hall
  have hdistinct : w0 ≠ w2 ∧ w2 ≠ w4 ∧ w0 ≠ w4 := by
    refine ⟨?_, ?_, ?_⟩
    · intro h02
      have hcnt := hc w0
      simp only [countFin4, List.filter, h02, beq_self_eq_true, List.length] at hcnt
      have hne1 : (w1 == w2) = false := beq_false_of_ne (by rw [← h02]; exact Ne.symm h01)
      have hne3 : (w3 == w2) = false := beq_false_of_ne (Ne.symm h23)
      simp only [hne1, hne3] at hcnt
      cases h5 : (w5 == w2) <;> cases h4 : (w4 == w2) <;> simp_all
    · intro h24
      have hcnt := hc w2
      simp only [countFin4, List.filter, h24, beq_self_eq_true] at hcnt
      have hne3 : (w3 == w4) = false := beq_false_of_ne h34
      have hne5 : (w5 == w4) = false := beq_false_of_ne (Ne.symm h45)
      simp only [hne3, hne5] at hcnt
      cases h1 : (w1 == w4) <;> cases h0 : (w0 == w4) <;> simp_all
    · intro h04
      have hcnt := hc w0
      simp only [countFin4, List.filter, h04, beq_self_eq_true, List.length] at hcnt
      have hne1 : (w1 == w4) = false := beq_false_of_ne (by rw [← h04]; exact Ne.symm h01)
      have hne5 : (w5 == w4) = false := beq_false_of_ne (Ne.symm h45)
      simp only [hne1, hne5] at hcnt
      cases h3 : (w3 == w4) <;> cases h2 : (w2 == w4) <;> simp_all
  have hmem : ∀ x : Fin 4, (x = w0 ∨ x = w2 ∨ x = w4) → (x = w1 ∨ x = w3 ∨ x = w5) := by
    intro x hx
    have hpos : 0 < countFin4 x [w0, w2, w4] := by
      simp only [countFin4, List.filter]
      rcases hx with rfl | rfl | rfl
      · simp
      · cases (w0 == x) <;> simp
      · cases (w0 == x) <;> cases (w2 == x) <;> simp
    rw [hc x] at hpos
    by_cases e1 : x = w1
    · exact Or.inl e1
    · by_cases e3 : x = w3
      · exact Or.inr (Or.inl e3)
      · by_cases e5 : x = w5
        · exact Or.inr (Or.inr e5)
        · exfalso
          have hn1 : (w1 == x) = false := beq_false_of_ne (Ne.symm e1)
          have hn3 : (w3 == x) = false := beq_false_of_ne (Ne.symm e3)
          have hn5 : (w5 == x) = false := beq_false_of_ne (Ne.symm e5)
          simp only [countFin4, List.filter, hn1, hn3, hn5, List.length] at hpos
          omega
  have hw0 : w0 = w3 := by
    rcases hmem w0 (Or.inl rfl) with h | h | h
    · exact absurd h h01
    · exact h
    · exact absurd h.symm h50
  have hw2 : w2 = w5 := by
    rcases hmem w2 (Or.inr (Or.inl rfl)) with h | h | h
    · exact absurd h.symm h12
    · exact absurd h h23
    · exact h
  have hw4 : w4 = w1 := by
    rcases hmem w4 (Or.inr (Or.inr rfl)) with h | h | h
    · exact h
    · exact absurd h.symm h34
    · exact absurd h h45
  exact ⟨hw0.symm, hw4, hw2.symm, h01, h12, hdistinct.1⟩

/-- Lifted length of a 6-step hexagon `(a, b, c, a, b, c)` with switch bits `(h0, h1, h2)`
    at its three `P` cells:
    - `P0` at `0` seeing `(w[5], w[0]) = (c, a)` with switch `h0`,
    - `P1` at `d_a - d_b` seeing `(w[1], w[2]) = (b, c)` with switch `h1`,
    - `P2` at `d_c - d_b` seeing `(w[3], w[4]) = (a, b)` with switch `h2`. -/
def lift6 (a b c : Fin 4) (h0 h1 h2 : Bool) : Nat :=
  6 + (qStepCost a b + qStepCost c a + qStepCost b c)
    + (pStepCost h0 c a + pStepCost h1 b c + pStepCost h2 a b)

/-- Sheet coordinates `-(y + z)` of the three `P` cells `P0, P1, P2` of `(a, b, c, a, b, c)`
    relative to `P0 = 0`:
    `P0 ↦ 0`, `P1 ↦ w(a) - w(b)`, `P2 ↦ w(a) - w(b) + w(c) - w(a) = w(c) - w(b)`. -/
def sheet6P0 : Int := 0
def sheet6P1 (a b : Fin 4) : Int := sheetWeight a - sheetWeight b
def sheet6P2 (b c : Fin 4) : Int := sheetWeight c - sheetWeight b

/-- Whether a pair `(x, y)` is mixed `(beta, gamma)`, i.e., one in `{0, 1}` and one in `{2, 3}`. -/
def isMixedPair (x y : Fin 4) : Bool :=
  (x.val < 2) != (y.val < 2)

/-- Whether a pair `(x, y)` is a saving unordered pair `{0, 3}` or `{1, 2}`. -/
def isSavingPair (x y : Fin 4) : Bool :=
  (x.val == 0 && y.val == 3) || (x.val == 3 && y.val == 0) ||
  (x.val == 1 && y.val == 2) || (x.val == 2 && y.val == 1)

/-- Whether `(h0, h1, h2)` is realizable by switches restricted to a SINGLE sheet `y + z = const`:
    any two switched `P` cells must have the SAME sheet coordinate! -/
def singleSheetValid6 (a b c : Fin 4) (h0 h1 h2 : Bool) : Bool :=
  let w0 := a.val == 0 || a.val == 2
  let w1 := b.val == 0 || b.val == 2
  let w2 := c.val == 0 || c.val == 2
  (!(h0 && h1) || (w0 == w1)) &&
  (!(h0 && h2) || (w2 == w1)) &&
  (!(h1 && h2) || (w0 == w2))

/-- Exact equivalence between `singleSheetValid6` and `Int` sheet-coordinate equality. -/
theorem singleSheetValid6_iff_coords (a b c : Fin 4) (h0 h1 h2 : Bool) :
    singleSheetValid6 a b c h0 h1 h2 = true ↔
      (h0 = true → h1 = true → sheet6P0 = sheet6P1 a b) ∧
      (h0 = true → h2 = true → sheet6P0 = sheet6P2 b c) ∧
      (h1 = true → h2 = true → sheet6P1 a b = sheet6P2 b c) := by
  revert a b c h0 h1 h2
  intro a
  match a with
  | ⟨0, _⟩ => decide +revert
  | ⟨1, _⟩ => decide +revert
  | ⟨2, _⟩ => decide +revert
  | ⟨3, _⟩ => decide +revert

/-- Every unswitched 6-step balanced non-reversing hexagon lifts to exact length `10`. -/
theorem six_step_unswitched_lift_eq_ten :
    ∀ a b c : Fin 4, a ≠ b → b ≠ c → a ≠ c → lift6 a b c false false false = 10 := by
  decide

/-- The two mixed `(beta, gamma)` cells of any 6-step hexagon ALWAYS lie on strictly different
    sheets (`y + z` differs by `±1`), so at most one mixed cell can be switched on one sheet! -/
theorem six_step_mixed_cells_distinct_sheets :
    ∀ a b c : Fin 4, a ≠ b → b ≠ c → a ≠ c →
      (isMixedPair c a = true → isMixedPair b c = true → sheet6P0 ≠ sheet6P1 a b) ∧
      (isMixedPair c a = true → isMixedPair a b = true → sheet6P0 ≠ sheet6P2 b c) ∧
      (isMixedPair b c = true → isMixedPair a b = true → sheet6P1 a b ≠ sheet6P2 b c) := by
  decide

/-- Under ANY single-sheet switch assignment `(h0, h1, h2)`, every 6-step hexagon lifts to
    length `≥ 9`, and achieves `9` iff its unique saving mixed cell (`{0,3}` or `{1,2}`)
    is switched! -/
theorem six_step_single_sheet_lift_classification :
    ∀ a b c : Fin 4, a ≠ b → b ≠ c → a ≠ c →
      ∀ h0 h1 h2 : Bool, singleSheetValid6 a b c h0 h1 h2 = true →
        lift6 a b c h0 h1 h2 ≥ 9 ∧
        (lift6 a b c h0 h1 h2 = 9 ↔
          (h0 = true ∧ isSavingPair c a = true) ∨
          (h1 = true ∧ isSavingPair b c = true) ∨
          (h2 = true ∧ isSavingPair a b = true)) := by
  intro a
  match a with
  | ⟨0, _⟩ => decide +revert
  | ⟨1, _⟩ => decide +revert
  | ⟨2, _⟩ => decide +revert
  | ⟨3, _⟩ => decide +revert

/-- Switching a single cell `P0` (`h0 = true, h1 = h2 = false`) produces length `9` iff `P0`
    sees `{0, 3}` or `{1, 2}`, and there are exactly `8` such rooted directed 6-step words
    (`= 4` distinct undirected 9-cycles × `2` orientations), giving `4 * 18 = 72` rooted
    directed closed 9-step walks per switched cell! -/
theorem six_step_rooted_saving_count_and_72 :
    let triples :=
      (List.finRange 4).flatMap fun a =>
        (List.finRange 4).flatMap fun b =>
          (List.finRange 4).filterMap fun c =>
            if a ≠ b ∧ b ≠ c ∧ a ≠ c ∧ lift6 a b c true false false = 9 then
              some (a, b, c)
            else none
    triples.length = 8 ∧ (triples.length / 2) * (9 * 2) = 72 := by
  decide

/-- Lifted length of an 8-step closed projected walk `w0..w7` with switch bits `h0..h3`. -/
def qCost8 (w0 w1 w2 w3 w4 w5 w6 w7 : Fin 4) : Nat :=
  qStepCost w0 w1 + qStepCost w2 w3 + qStepCost w4 w5 + qStepCost w6 w7

def pCost8 (w0 w1 w2 w3 w4 w5 w6 w7 : Fin 4) (h0 h1 h2 h3 : Bool) : Nat :=
  pStepCost h0 w7 w0 + pStepCost h1 w1 w2 + pStepCost h2 w3 w4 + pStepCost h3 w5 w6

def lift8 (w0 w1 w2 w3 w4 w5 w6 w7 : Fin 4) (h0 h1 h2 h3 : Bool) : Nat :=
  8 + qCost8 w0 w1 w2 w3 w4 w5 w6 w7 + pCost8 w0 w1 w2 w3 w4 w5 w6 w7 h0 h1 h2 h3

/-- Helper: parity sum of a list of `Fin 4` values equals `countFin4 1 + countFin4 3`. -/
theorem parity_sum_list4 (a b c d : Fin 4) :
    a.val % 2 + b.val % 2 + c.val % 2 + d.val % 2 =
      countFin4 ⟨1, by omega⟩ [a, b, c, d] + countFin4 ⟨3, by omega⟩ [a, b, c, d] := by
  have h1 : ∀ x : Fin 4, x.val % 2 = (if x == ⟨1, by omega⟩ then 1 else 0) +
                                     (if x == ⟨3, by omega⟩ then 1 else 0) := by decide
  have h2 : ∀ x y : Fin 4,
      countFin4 y [a, b, c, d] =
        (if a == y then 1 else 0) + (if b == y then 1 else 0) +
        (if c == y then 1 else 0) + (if d == y then 1 else 0) := by
    intro _ y
    simp only [countFin4, List.filter]
    cases (a == y) <;> cases (b == y) <;> cases (c == y) <;> cases (d == y) <;> simp
  rw [h2 a ⟨1, by omega⟩, h2 a ⟨3, by omega⟩, h1 a, h1 b, h1 c, h1 d]
  omega

theorem sum4_even_of_linear (q0 q1 q2 q3 k0 k1 k2 k3 a0 a1 a2 a3 a4 a5 a6 a7 : Nat)
    (h0 : q0 + 2 * k0 = a0 + a1)
    (h1 : q1 + 2 * k1 = a2 + a3)
    (h2 : q2 + 2 * k2 = a4 + a5)
    (h3 : q3 + 2 * k3 = a6 + a7)
    (hbal : a0 + a2 + a4 + a6 = a1 + a3 + a5 + a7) :
    (q0 + q1 + q2 + q3) % 2 = 0 := by
  omega

/-- Every balanced 8-step walk has EVEN `Q`-cost (`papers/road_vote/main.tex` line 118)! -/
theorem eight_step_qCost_even (w0 w1 w2 w3 w4 w5 w6 w7 : Fin 4)
    (hbal : isBalanced [w0, w2, w4, w6] [w1, w3, w5, w7] = true) :
    qCost8 w0 w1 w2 w3 w4 w5 w6 w7 % 2 = 0 := by
  have hc : ∀ x : Fin 4, countFin4 x [w0, w2, w4, w6] = countFin4 x [w1, w3, w5, w7] := by
    intro x
    exact beq_iff_eq.mp (List.all_eq_true.mp hbal x (List.mem_finRange x))
  have hpar : w0.val % 2 + w2.val % 2 + w4.val % 2 + w6.val % 2 =
              w1.val % 2 + w3.val % 2 + w5.val % 2 + w7.val % 2 := by
    rw [parity_sum_list4, parity_sum_list4, hc ⟨1, by omega⟩, hc ⟨3, by omega⟩]
  have hstep : ∀ a b : Fin 4,
      qStepCost a b + 2 * ((a.val % 2) * (b.val % 2)) = a.val % 2 + b.val % 2 := by decide
  exact sum4_even_of_linear _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
    (hstep w0 w1) (hstep w2 w3) (hstep w4 w5) (hstep w6 w7) hpar

/-- Same-parity opposite-colour partner (`0 ↔ 2`, `1 ↔ 3`), forced whenever `qStepCost a b = 0`
    and `a ≠ b`. -/
def flipColor (a : Fin 4) : Fin 4 :=
  ⟨(a.val + 2) % 4, Nat.mod_lt _ (by omega)⟩

theorem qStepCost_zero_forces_flipColor :
    ∀ a b : Fin 4, a ≠ b → qStepCost a b = 0 → b = flipColor a := by
  decide

/-- Explicit list of the 8 rooted directed unit squares `(w0, w2, w4, w6)`
    (with `w[2j+1] = flipColor w[2j]`). -/
def unitSquareRoots : List (Fin 4 × Fin 4 × Fin 4 × Fin 4) :=
  let f0 : Fin 4 := ⟨0, by omega⟩
  let f1 : Fin 4 := ⟨1, by omega⟩
  let f2 : Fin 4 := ⟨2, by omega⟩
  let f3 : Fin 4 := ⟨3, by omega⟩
  [(f0, f1, f2, f3), (f0, f3, f2, f1),
   (f1, f0, f3, f2), (f1, f2, f3, f0),
   (f2, f1, f0, f3), (f2, f3, f0, f1),
   (f3, f0, f1, f2), (f3, f2, f1, f0)]

/-- Every balanced non-reversing `qCost = 0` 8-step walk is one of the 8 unit squares. -/
theorem eight_step_qCost_zero_mem_unitSquares :
    ∀ w0 w2 w4 w6 : Fin 4,
      flipColor w0 ≠ w2 → flipColor w2 ≠ w4 → flipColor w4 ≠ w6 → flipColor w6 ≠ w0 →
      isBalanced [w0, w2, w4, w6] [flipColor w0, flipColor w2, flipColor w4, flipColor w6] = true →
      (w0, w2, w4, w6) ∈ unitSquareRoots := by
  intro w0
  match w0 with
  | ⟨0, _⟩ => decide +revert
  | ⟨1, _⟩ => decide +revert
  | ⟨2, _⟩ => decide +revert
  | ⟨3, _⟩ => decide +revert

/-- Every one of the 8 unit squares has `pCost8 ≥ 2` under ALL 16 switch assignments
    (because its pure `beta-beta` `{0,1}` corner and pure `gamma-gamma` `{2,3}` corner
    each contribute cost `1` independently of all switch bits). -/
theorem unitSquare_pCost_ge_two :
    ∀ u ∈ unitSquareRoots, ∀ h0 h1 h2 h3 : Bool,
      pCost8 u.1 (flipColor u.1) u.2.1 (flipColor u.2.1)
             u.2.2.1 (flipColor u.2.2.1) u.2.2.2 (flipColor u.2.2.2) h0 h1 h2 h3 ≥ 2 := by
  decide

/-- On all 8 balanced non-reversing `qCost = 0` walks (the 8 rooted directed unit squares),
    `pCost8 ≥ 2` for EVERY possible switch assignment `(h0, h1, h2, h3) : Bool^4`! -/
theorem eight_step_qCost_zero_pCost_ge_two (w0 w2 w4 w6 : Fin 4)
    (h12 : flipColor w0 ≠ w2) (h34 : flipColor w2 ≠ w4)
    (h56 : flipColor w4 ≠ w6) (h70 : flipColor w6 ≠ w0)
    (hbal : isBalanced [w0, w2, w4, w6] [flipColor w0, flipColor w2, flipColor w4, flipColor w6] = true)
    (h0 h1 h2 h3 : Bool) :
    pCost8 w0 (flipColor w0) w2 (flipColor w2) w4 (flipColor w4) w6 (flipColor w6) h0 h1 h2 h3 ≥ 2 :=
  unitSquare_pCost_ge_two (w0, w2, w4, w6)
    (eight_step_qCost_zero_mem_unitSquares w0 w2 w4 w6 h12 h34 h56 h70 hbal)
    h0 h1 h2 h3

/-- Exact count of balanced non-reversing `qCost = 0` 8-step walks is `8` (the 8 rooted
    directed unit squares), each valid and pairwise distinct. -/
theorem eight_step_unit_square_count :
    unitSquareRoots.length = 8 ∧
    unitSquareRoots.Nodup ∧
    unitSquareRoots.all (fun u =>
      decide (flipColor u.1 ≠ u.2.1 ∧ flipColor u.2.1 ≠ u.2.2.1 ∧
              flipColor u.2.2.1 ≠ u.2.2.2 ∧ flipColor u.2.2.2 ≠ u.1) &&
      isBalanced [u.1, u.2.1, u.2.2.1, u.2.2.2]
                 [flipColor u.1, flipColor u.2.1, flipColor u.2.2.1, flipColor u.2.2.2]) = true := by
  decide

/-- Universal 8-Step Lift Bound (`papers/road_vote/main.tex` line 118):
    EVERY balanced cyclically non-reversing 8-step walk on `{0, 1, 2, 3}` lifts to
    length `≥ 10` under EVERY switch assignment `(h0, h1, h2, h3)`! -/
theorem eight_step_all_balanced_lift_ge_ten (w0 w1 w2 w3 w4 w5 w6 w7 : Fin 4)
    (h01 : w0 ≠ w1) (h12 : w1 ≠ w2) (h23 : w2 ≠ w3) (h34 : w3 ≠ w4)
    (h45 : w4 ≠ w5) (h56 : w5 ≠ w6) (h67 : w6 ≠ w7) (h70 : w7 ≠ w0)
    (hbal : isBalanced [w0, w2, w4, w6] [w1, w3, w5, w7] = true)
    (h0 h1 h2 h3 : Bool) :
    lift8 w0 w1 w2 w3 w4 w5 w6 w7 h0 h1 h2 h3 ≥ 10 := by
  have heven := eight_step_qCost_even w0 w1 w2 w3 w4 w5 w6 w7 hbal
  by_cases hq0 : qCost8 w0 w1 w2 w3 w4 w5 w6 w7 = 0
  · have hq00 : qStepCost w0 w1 = 0 := by unfold qCost8 at hq0; omega
    have hq23 : qStepCost w2 w3 = 0 := by unfold qCost8 at hq0; omega
    have hq45 : qStepCost w4 w5 = 0 := by unfold qCost8 at hq0; omega
    have hq67 : qStepCost w6 w7 = 0 := by unfold qCost8 at hq0; omega
    have e1 := qStepCost_zero_forces_flipColor w0 w1 h01 hq00
    have e3 := qStepCost_zero_forces_flipColor w2 w3 h23 hq23
    have e5 := qStepCost_zero_forces_flipColor w4 w5 h45 hq45
    have e7 := qStepCost_zero_forces_flipColor w6 w7 h67 hq67
    subst e1; subst e3; subst e5; subst e7
    have hp := eight_step_qCost_zero_pCost_ge_two w0 w2 w4 w6 h12 h34 h56 h70 hbal h0 h1 h2 h3
    unfold lift8
    omega
  · unfold lift8
    omega

end RoadVoteSpectralHistory1711
