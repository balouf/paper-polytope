
#let lr(..args, size: 100% + 0.001pt) = math.lr(..args, size: size)

#let Np = $NN_(>0)$
#let Rp = $RR_(>0)$
#let Rnn = $RR_(⩾ 0)$

#let cA = $cal(A)$
#let cB = $cal(B)$
#let cC = $cal(C)$
#let cI = $cal(I)$
#let cQ = $cal(Q)$
#let cS = $cal(S)$
#let cT = $cal(T)$
#let cX = $cal(X)$

#let argmax = math.op("arg max", limits: true)
#let argmin = math.op("arg min", limits: true)
#let interior = math.op("int")
#let cone = math.op("cone")
#let supp = math.op("supp")
#let Var(x) = $op("Var") lr([#x])$

#let PP = $bb(P)$
#let given = $thin | thin$
#let Ex(x) = $bb(E) lr([#x])$
#let inner(a, b) = $lr(chevron.l #a, #b chevron.r)$

#let Pol = $cal(P)$
#let Gre = $cal(G)$
#let La = $Pi$
#let Lap = $Pi_(>0)$
#let Lann = $Pi_(⩾ 0)$
#let Lapol = $Pi_(cal(P))$
#let Lagre = $Pi_(cal(G))$

#let ind = $bb(I)$
#let KP = $italic("KP")$
#let Cy = $C$
#let Pa = $P$

#let one = $bb(1)$

#let tr = $⊺$

#let mles = $Phi_(E^star)$
#let ml = $upright("ML")$
#let ep = $upright("EP")$
#let mle = $Phi_epsilon.alt$
#let mlk = $Phi_k$
#let egpd = $Phi_beta$
#let egpdp = $Phi'_beta$
#let crpd = $Phi_alpha$

#let cmark = sym.checkmark
#let xmark = sym.crossmark

#let Halmos = $square$

#let fcolor = rgb(0, 0, 0)
#let ecolor = rgb(44, 160, 44)
#let kcolor = rgb(31, 119, 180)
#let egcolor = rgb(255, 127, 14)
#let gpcolor = rgb(214, 39, 40)
#let crcolor = rgb(148, 103, 189)
