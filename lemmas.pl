% Machine-checked lemmas for simplugload: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(loaded_are_satisfied).
lemma_name(fixpoint_reached).
lemma_name(monotone_in_caps).

lemma(loaded_are_satisfied, host(C, Ps), L) :- caps_of(C, Ps, L, All), forall((member(N, L), memberchk(p(N, Req, _), Ps)), subset_of(Req, All)).
lemma(fixpoint_reached, host(C, Ps), L) :- caps_of(C, Ps, L, All), forall((member(p(N, Req, _), Ps), \+ memberchk(N, L)), \+ subset_of(Req, All)).
lemma(monotone_in_caps, host(C, Ps), L) :- run(host([fs, net, gui, audio, db, json|C], Ps), L2), subset_of(L, L2).
caps_of(C, Ps, L, All) :- findall(X, (member(N, L), memberchk(p(N, _, Pr), Ps), member(X, Pr)), Xs), append(C, Xs, All).
