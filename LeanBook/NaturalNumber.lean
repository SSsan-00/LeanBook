/-- 自前で実装した自然数 -/
inductive MyNat where
  /-- ゼロ -/
  | zero
  /-- 後者関数(nに対してn + 1を返す関数) -/
  | succ (n : MyNat)

#check MyNat.zero
#check MyNat.succ

/-- 自前で定義した1 -/
def MyNat.one := MyNat.succ .zero

/-- 自前で定義した2 -/
def MyNat.two := MyNat.succ .one

/-- MyNat同士の足し算 -/
def MyNat.add(m n : MyNat) : MyNat :=
  match n with
  | .zero => m
  | .succ n => MyNat.succ (MyNat.add m n)

set_option pp.fieldNotation.generalized true in

#check MyNat.add .one .one = .two

#reduce MyNat.add .one .one
#reduce MyNat.two

/-- 1 + 1 = 2のMyNatにおける証明 -/
example : MyNat.add .one .one = .two := by
  rfl
