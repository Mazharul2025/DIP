% =====================================================
% Lab 7 - Library Book Management System
% Dynamic database in Prolog (SWI-Prolog)
%
% Run:   ?- [library].
%        ?- main.
% Input: every answer is read with read/1, so end each
%        entry with a full stop, e.g.  1.   machine_learning.
% =====================================================

:- dynamic book/3.

% book(Title, Author, Status)  -- Status is available or borrowed
book(prolog_basics, john, available).
book(artificial_intelligence, peter, available).
book(data_structures, david, borrowed).

% ---------- Entry point and menu loop ----------

main :-
    menu_loop.

menu_loop :-
    nl,
    write('===== LIBRARY BOOK MANAGEMENT SYSTEM ====='), nl,
    write('1. Add New Book'), nl,
    write('2. Update Book Status'), nl,
    write('3. Remove Book'), nl,
    write('4. Show All Books'), nl,
    write('5. Search Book'), nl,
    write('6. Exit'), nl,
    write('Enter your choice (1-6): '),
    read(Choice),
    handle(Choice).

handle(6) :-
    !,
    write('Thank you for using the Library Management System!'), nl.
handle(Choice) :-
    (   memberchk(Choice, [1, 2, 3, 4, 5])
    ->  action(Choice)
    ;   write('Invalid choice. Please enter a number from 1 to 6.'), nl
    ),
    menu_loop.

action(1) :- add_book.
action(2) :- update_status.
action(3) :- remove_book.
action(4) :- show_books.
action(5) :- search_book.

% ---------- 1. Add a new book ----------

add_book :-
    write('Enter book title: '), read(Title),
    (   book(Title, _, _)
    ->  write('Error: a book with this title already exists.'), nl
    ;   write('Enter author name: '), read(Author),
        write('Enter book status (available/borrowed): '), read(Status),
        (   valid_status(Status)
        ->  assertz(book(Title, Author, Status)),
            write('Book added successfully.'), nl
        ;   write('Error: status must be available or borrowed.'), nl
        )
    ).

% ---------- 2. Update book status (retract + assertz) ----------

update_status :-
    write('Enter book title: '), read(Title),
    (   book(Title, Author, _)
    ->  write('Enter new status (available/borrowed): '), read(NewStatus),
        (   valid_status(NewStatus)
        ->  retract(book(Title, Author, _)),
            assertz(book(Title, Author, NewStatus)),
            write('Book status updated successfully.'), nl
        ;   write('Error: status must be available or borrowed.'), nl
        )
    ;   write('Book not found.'), nl
    ).

% ---------- 3. Remove a book (retract) ----------

remove_book :-
    write('Enter book title: '), read(Title),
    (   retract(book(Title, _, _))
    ->  write('Book removed successfully.'), nl
    ;   write('Book not found.'), nl
    ).

% ---------- 4. Show all books ----------

show_books :-
    (   book(_, _, _)
    ->  write('Library Book Records:'), nl,
        forall(book(T, A, S), print_record(T, A, S))
    ;   write('The library has no books.'), nl
    ).

print_record(T, A, S) :-
    write('Title: '),  write(T),
    write('  Author: '), write(A),
    write('  Status: '), write(S), nl.

% ---------- 5. Search a book by title ----------

search_book :-
    write('Enter book title: '), read(Title),
    (   book(Title, Author, Status)
    ->  write('Book Found!'), nl,
        write('Title: '),  write(Title),  nl,
        write('Author: '), write(Author), nl,
        write('Status: '), write(Status), nl
    ;   write('Book not found.'), nl
    ).

% ---------- Helper ----------

valid_status(available).
valid_status(borrowed).