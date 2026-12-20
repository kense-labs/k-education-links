---- MODULE Contract ----
\* sync: f9bc5cf3cf94ec041e34d2b30859a885901283e2
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f9bc5cf
\* anchor accepted: verification/model.k:5@f9bc5cf
\* anchor post: verification/model.k:5@f9bc5cf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,4,5,6,8}
Observed == {1,2,4,5,6,8}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f9bc5cf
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
