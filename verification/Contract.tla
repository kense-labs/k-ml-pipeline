---- MODULE Contract ----
\* sync: 06c48901d523e52e6d2f300e541e154238022d32
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@06c4890
\* anchor accepted: verification/model.k:5@06c4890
\* anchor post: verification/model.k:5@06c4890
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,6}
Observed == {3,6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@06c4890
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
