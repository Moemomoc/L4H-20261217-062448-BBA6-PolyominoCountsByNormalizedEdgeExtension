import Mathlib.Data.Finset.Union
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max

abbrev Cell37 := ℤ × ℤ
abbrev Shape37 := Finset Cell37

def near37 (p : Cell37) : Shape37 :=
  {(p.1+1,p.2), (p.1-1,p.2), (p.1,p.2+1), (p.1,p.2-1)}

def linked37 (r : Cell37) (S : Shape37) : Prop :=
  r ∈ S ∧ ∀ U : Shape37, r ∈ U → (∃ z ∈ S, z ∉ U) →
    ∃ x ∈ S, x ∈ U ∧ ∃ y ∈ S, y ∉ U ∧ y ∈ near37 x

def step37 (S : Shape37) : Finset Shape37 :=
  ((S.biUnion near37).filter (fun y => y ∉ S)).image (fun y => insert y S)

def move37 (d p : Cell37) : Cell37 := (p.1 + d.1, p.2 + d.2)

def translate37 (d : Cell37) (s : Shape37) := s.image (move37 d)

def low37 (f : Cell37 → ℤ) (s : Shape37) : ℤ :=
  if h : s.Nonempty then (s.image f).min' (h.image f) else 0

def offset37 (s : Shape37) : Cell37 := (-low37 Prod.fst s, -low37 Prod.snd s)

def norm37 (s : Shape37) := translate37 (offset37 s) s

def fixed37 : ℕ → Finset Shape37
  | 0 => {{(0,0)}}
  | k+1 => (fixed37 k).biUnion (fun s => (step37 s).image norm37)

def turn37 (p : Cell37) : Cell37 := (-p.2,p.1)
def reflect37 (p : Cell37) : Cell37 := (-p.1,p.2)
def R37 (s : Shape37) := s.image turn37
def F37 (s : Shape37) := s.image reflect37

def spins37 (s : Shape37) : Finset Shape37 :=
  {norm37 s,norm37 (R37 s),norm37 (R37 (R37 s)),norm37 (R37 (R37 (R37 s)))}

def full37 (s : Shape37) : Finset Shape37 := spins37 s ∪ spins37 (F37 s)

def oneRelation37 (s t : Shape37) : Prop :=
  ∃ d, translate37 d s = t ∨ translate37 d (R37 s) = t ∨
    translate37 d (R37 (R37 s)) = t ∨ translate37 d (R37 (R37 (R37 s))) = t

def counts37 (k : ℕ) :=
  ((fixed37 k).card, ((fixed37 k).image spins37).card, ((fixed37 k).image full37).card)

def exact37 {A : Type} (k n : ℕ) (code : Shape37 → A)
    (rel : Shape37 → Shape37 → Prop) : Prop :=
  ∃ C : Finset A, C.card = n ∧
    (∀ c, c ∈ C ↔ ∃ s : Shape37, s.card = k+1 ∧ (∃ r, linked37 r s) ∧ code s = c) ∧
    ∀ s t, code s = code t ↔ rel s t

def wishpool_target_prop : Prop :=
  ∀ k : ℕ,
    exact37 k (counts37 k).1 norm37 (fun s t => ∃ d, translate37 d s = t) ∧
    exact37 k (counts37 k).2.1 spins37 oneRelation37 ∧
    exact37 k (counts37 k).2.2 full37 (fun s t => oneRelation37 s t ∨ oneRelation37 (F37 s) t)