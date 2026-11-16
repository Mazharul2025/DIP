
% ==========================================
% STUDENT ENROLLMENT MANAGEMENT SYSTEM
% Using Dynamic Database
% ==========================================

% Declare dynamic database
:- dynamic student/4.

% ==========================================
% PART A: ADD A NEW STUDENT
% ==========================================

add_student(ID, Name, Course, Year) :-
    (   student(ID, _, _, _)
    ->  write('Error: Student ID already exists!'), nl
    ;   assertz(student(ID, Name, Course, Year)),
        write('Student added successfully!'), nl
    ).

% ==========================================
% PART B: REMOVE STUDENT BY ID
% ==========================================

remove_student(ID) :-
    (   retract(student(ID, _, _, _))
    ->  write('Student removed successfully!'), nl
    ;   write('Error: Student not found!'), nl
    ).

% ==========================================
% PART C: DISPLAY ALL STUDENTS
% ==========================================

display_students :-
    (   student(_, _, _, _)
    ->  forall(
            student(ID, Name, Course, Year),
            format('ID: ~w | Name: ~w | Course: ~w | Year: ~w~n',
                   [ID, Name, Course, Year])
        )
    ;   write('No student records found!'), nl
    ).

% ==========================================
% PART D: SEARCH STUDENTS BY COURSE
% ==========================================

search_by_course(Course) :-
    (   student(_, _, Course, _)
    ->  forall(
            student(ID, Name, Course, Year),
            format('ID: ~w | Name: ~w | Course: ~w | Year: ~w~n',
                   [ID, Name, Course, Year])
        )
    ;   write('No students found in this course!'), nl
    ).

% ==========================================
% PART E: UPDATE STUDENT COURSE BY ID
% ==========================================

update_course(ID, NewCourse) :-
    (   retract(student(ID, Name, _, Year))
    ->  assertz(student(ID, Name, NewCourse, Year)),
        write('Student course updated successfully!'), nl
    ;   write('Error: Student not found!'), nl
    ).

% ==========================================
% END OF PROGRAM
% ==========================================
