
% ==========================================
% HOSPITAL PATIENT MANAGEMENT SYSTEM
% Using Dynamic Database
% ==========================================

% Declare dynamic database
:- dynamic patient/5.

% Database structure:
% patient(ID, Name, Age, Doctor, Diagnosis).

% ==========================================
% PART A: ADD A NEW PATIENT
% ==========================================

add_patient(ID, Name, Age, Doctor, Diagnosis) :-
    (   patient(ID, _, _, _, _)
    ->  write('Error: Patient ID already exists!'), nl
    ;   assertz(patient(ID, Name, Age, Doctor, Diagnosis)),
        write('Patient added successfully!'), nl
    ).

% ==========================================
% PART B: REMOVE A PATIENT BY ID
% ==========================================

remove_patient(ID) :-
    (   retract(patient(ID, _, _, _, _))
    ->  write('Patient removed successfully!'), nl
    ;   write('Error: Patient not found!'), nl
    ).

% ==========================================
% PART C: DISPLAY ALL PATIENTS
% ==========================================

display_patients :-
    (   patient(_, _, _, _, _)
    ->  forall(
            patient(ID, Name, Age, Doctor, Diagnosis),
            format('ID: ~w | Name: ~w | Age: ~w | Doctor: ~w | Diagnosis: ~w~n',
                   [ID, Name, Age, Doctor, Diagnosis])
        )
    ;   write('No patient records found!'), nl
    ).

% ==========================================
% PART D: SEARCH PATIENTS BY DOCTOR
% ==========================================

search_by_doctor(Doctor) :-
    (   patient(_, _, _, Doctor, _)
    ->  forall(
            patient(ID, Name, Age, Doctor, Diagnosis),
            format('ID: ~w | Name: ~w | Age: ~w | Doctor: ~w | Diagnosis: ~w~n',
                   [ID, Name, Age, Doctor, Diagnosis])
        )
    ;   write('No patients found for this doctor!'), nl
    ).

% ==========================================
% PART E: UPDATE PATIENT DIAGNOSIS BY ID
% ==========================================

update_diagnosis(ID, NewDiagnosis) :-
    (   retract(patient(ID, Name, Age, Doctor, _))
    ->  assertz(patient(ID, Name, Age, Doctor, NewDiagnosis)),
        write('Patient diagnosis updated successfully!'), nl
    ;   write('Error: Patient not found!'), nl
    ).

% ==========================================
% END OF PROGRAM
% ==========================================
