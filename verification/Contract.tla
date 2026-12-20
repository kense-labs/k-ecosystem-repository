---- MODULE Contract ----
\* sync: 3577cfba646c59c306a4c65a48c31d01a792d28d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3577cfb
\* anchor accepted: verification/model.k:5@3577cfb
\* anchor post: verification/model.k:5@3577cfb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,7,8}
Observed == {5,6,7,8}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3577cfb
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
