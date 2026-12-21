---- MODULE Contract ----
\* sync: b99f40b897c85da6d5029abe557a4e804a3d783d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b99f40b
\* anchor accepted: verification/model.k:5@b99f40b
\* anchor post: verification/model.k:5@b99f40b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {10,11,12,13,14}
Observed == {10,11,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b99f40b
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
