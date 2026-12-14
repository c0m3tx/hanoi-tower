inductive Tower where
  | A
  | B
  | C

def hanoi (n : Nat) (a : Tower) (b : Tower) (c : Tower) : Nat :=
  if n = 0 then 0
  else (hanoi (n - 1) a c b) + 1 + (hanoi (n - 1) b a c)

#eval hanoi 32 Tower.A Tower.B Tower.C

