---- MODULE Contract ----
\* sync: 6b2383acebf72b451fb68c8d7776b6bc09ca4f0e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6b2383a
\* anchor accepted: verification/model.k:5@6b2383a
\* anchor post: verification/model.k:5@6b2383a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,9,10,11,12,14,15,16,17,18,20,21,22,23,24,26,27,28,29,30}
Observed == {8,9,10,11,12,14,15,16,17,18,20,21,22,23,24,26,27,28,29,30}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6b2383a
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
