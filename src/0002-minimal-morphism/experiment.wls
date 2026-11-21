f = Morphism[fname, A, B];



Print[f];
Print[FullForm[f]];
Print[Head[f]];
Print[List @@ f];

source[Morphism[_, from_, _]] := from;
target[Morphism[_, _, to_]] := to;


g = Morphism[gName, B, C];
h_h = Morphism[gName, C, D];


compose[
    Morphism[fName_, fSource_, fTarget_],
    Morphism[iSource_]
] /; fSource === iSource :=
	Morphism[fName, fSource, fTarget];


compose[
	Morphism[iTarget_],
	Morphism[fName_, fSource_, fTarget_]

] /; fTarget === iTarget :=
	Morphism[fName, fSource, fTarget];



compose[
    Morphism[gName_, gSource_, gTarget_],
    Morphism[iName_, iSource_, iTarget_]
] /; iTarget === iSource :=
	Morphism[gName, gSource, gTarget];




compose[
    Morphism[gName_, gSource_, gTarget_],
    Morphism[fName_, fSource_, fTarget_]
] /; fTarget === gSource :=
    Morphism[Composite[gName, fName], fSource, gTarget];





h = compose[g, f];
p



Print["Now we are  experimenting with the wrong one the output must not resolve the compose just outputs it as it is"]

nf = Morphism[nfName, A, B]
ng = Morphism[ngName, C, D]

k = compose[ng,nf]

Print[k];



Print["Morphism Identity"]

idA= Morphism[A]
idB =Morphism[B]
Print[idA]


a  = Morphism[aName, A,B]

Print[a]


idAba = compose[ a, idA]
Print["Compose  A -> B (after) idA "]
Print[idAba]

abIdB =compose[idB, a]

Print["Compose idB (after) A -> B "]
Print[abIdB]



ff = Morphism[fname, A, B];
gg = Morphism[gName, B, C];
hh = Morphism[hName, C, D];




Print["Associativity f g h_h, A->B,  B ->C, C->D"]

lassoc = compose[compose[hh, gg],ff]

Print[lassoc]
