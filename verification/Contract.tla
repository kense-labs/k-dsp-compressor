---- MODULE Contract ----
\* sync: 1ee59ceb5346c804c82b9092b4e9d3c16c41d358
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1ee59ce
\* anchor accepted: verification/model.k:5@1ee59ce
\* anchor post: verification/model.k:5@1ee59ce
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6}
Observed == {2,4,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1ee59ce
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
