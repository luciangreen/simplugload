%% simplugload - Plugin loader by capability fixpoint
%% Based on: simplug (LucianOS suite)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(host(Caps, Plugins), Loaded) :- fix(Plugins, Caps, [], L), sort(L, Loaded).

fix(Ps, Caps, Done, Loaded) :-
    (   member(p(N, Req, Prov), Ps), \+ memberchk(N, Done), subset_of(Req, Caps)
    ->  append(Caps, Prov, Caps1), fix(Ps, Caps1, [N|Done], Loaded)
    ;   Loaded = Done
    ).

subset_of(Xs, Ys) :- forall(member(X, Xs), memberchk(X, Ys)).
