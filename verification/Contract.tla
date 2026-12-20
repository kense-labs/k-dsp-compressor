---- MODULE Contract ----
\* sync: 68c373ed98bf9e4ba5e8a276f2340ba8b284c2e3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@68c373e
\* anchor accepted: verification/model.k:5@68c373e
\* anchor post: verification/model.k:5@68c373e
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6}
Observed == {2,4,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@68c373e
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
