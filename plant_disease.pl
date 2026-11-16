% Dynamic knowledge base to store user responses
:- dynamic response/2.

% --------------------------------
% 1. Disease Knowledge Base
% --------------------------------

disease(fungal_infection,
        [white_patches, leaf_wilting, yellow_spots]).

disease(root_rot,
        [soft_roots, bad_smell, yellowing_leaves]).

disease(leaf_blight,
        [brown_spots, premature_leaf_drop]).

disease(healthy_plant,
        [no_yellow_spots, no_brown_spots,
         no_white_patches]).

% --------------------------------
% 2. Questions about Symptoms
% --------------------------------

question(white_patches,
        'Are there white patches on leaves?').

question(leaf_wilting,
        'Are the leaves wilting?').

question(yellow_spots,
        'Are there yellow spots on leaves?').

question(soft_roots,
        'Are the roots soft or mushy?').

question(bad_smell,
        'Are the roots emitting a bad smell?').

question(yellowing_leaves,
        'Are the leaves turning yellow?').

question(brown_spots,
        'Are there brown spots on leaves?').

question(premature_leaf_drop,
        'Are the leaves falling prematurely?').

question(no_yellow_spots,
        'Are there no yellow spots?').

question(no_brown_spots,
        'Are there no brown spots?').

question(no_white_patches,
        'Are there no white patches?').

% --------------------------------
% 3. Ask Questions and Store Answers
% --------------------------------

ask_question(Symptom) :-
    question(Symptom, Q),
    format('~w (y/n): ', [Q]),
    read(Answer),
    ( Answer == y ->
        assertz(response(Symptom, yes))
    ;
        assertz(response(Symptom, no))
    ).

% --------------------------------
% 4. Ask All Questions
% --------------------------------

ask_all_questions :-
    findall(S, question(S, _), Symptoms),
    ask_list(Symptoms).

ask_list([]).

ask_list([H|T]) :-
    ask_question(H),
    ask_list(T).

% --------------------------------
% 5. Calculate Matching Symptoms
% --------------------------------

count_matches([], 0).

count_matches([H|T], Count) :-
    response(H, yes),
    count_matches(T, N),
    Count is N + 1.

count_matches([H|T], Count) :-
    response(H, no),
    count_matches(T, Count).

% --------------------------------
% 6. Find Most Probable Disease
% --------------------------------

best_diagnosis(Disease, Score) :-
    findall(S-D,
        (disease(D, Symptoms),
         count_matches(Symptoms, S)),
        Results),
    keysort(Results, Sorted),
    last(Sorted, Score-Disease).

% --------------------------------
% 7. Display Diagnosis
% --------------------------------

diagnose :-
    best_diagnosis(Disease, Score),
    !,
    format('~nMost probable diagnosis: ~w~n',
           [Disease]),
    format('Matching symptoms: ~w~n', [Score]).

% --------------------------------
% 8. Start Diagnosis
% --------------------------------

start :-
    retractall(response(_, _)),
    write('--- Plant Disease Expert System ---'),
    nl,
    ask_all_questions,
    diagnose.

% --------------------------------
% 9. Clear Stored Responses
% --------------------------------

clear :-
    retractall(response(_, _)),
    write('All stored responses cleared.'),
    nl.