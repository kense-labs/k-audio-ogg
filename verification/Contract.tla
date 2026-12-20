---- MODULE Contract ----
\* sync: 950f6f5e0e9704a75d60c0c6ca3297b892dbe986
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@950f6f5
\* anchor accepted: verification/model.k:5@950f6f5
\* anchor post: verification/model.k:5@950f6f5
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,3}
Observed == {1,3}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@950f6f5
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
