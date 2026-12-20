---- MODULE Contract ----
\* sync: 1066216ecce0cc93dadefe402c66f7d81a8db5e5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1066216
\* anchor accepted: verification/model.k:5@1066216
\* anchor post: verification/model.k:5@1066216
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,6}
Observed == {3,6}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1066216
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
