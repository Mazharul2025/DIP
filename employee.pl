% Declare employee/4 as a dynamic predicate so facts can be added/removed at runtime
:- dynamic employee/4.

% ---------------------------------------------------------
% Part A: Add a New Employee
% ---------------------------------------------------------
add_employee(ID, Name, Department, Salary) :-
    \+ employee(ID, _, _, _), % Ensure ID is unique before adding
    assertz(employee(ID, Name, Department, Salary)),
    format('Employee ~w (ID: ~w) added successfully.~n', [Name, ID]).

add_employee(ID, _, _, _) :-
    employee(ID, _, _, _),
    format('Error: Employee with ID ~w already exists.~n', [ID]).

% ---------------------------------------------------------
% Part B: Delete an Employee (removes record for a given ID)
% ---------------------------------------------------------
delete_employee(ID) :-
    retract(employee(ID, Name, _, _)), !,
    format('Employee ~w (ID: ~w) deleted successfully.~n', [Name, ID]).

delete_employee(ID) :-
    format('Error: No employee found with ID ~w.~n', [ID]).

% ---------------------------------------------------------
% Part C: Display All Employees
% ---------------------------------------------------------
display_all :-
    employee(ID, Name, Department, Salary),
    format('ID: ~w | Name: ~w | Dept: ~w | Salary: ~w~n', [ID, Name, Department, Salary]),
    fail. % Force backtracking to print all matching records

display_all :-
    writeln('--- End of Employee List ---').

% ---------------------------------------------------------
% Part D: Search by Department
% ---------------------------------------------------------
search_by_department(Department) :-
    employee(ID, Name, Department, Salary),
    format('ID: ~w | Name: ~w | Salary: ~w~n', [ID, Name, Salary]),
    fail. % Force backtracking to find all employees in that department

search_by_department(Department) :-
    format('--- End of search for department: ~w ---~n', [Department]).

% ---------------------------------------------------------
% Part E: Update Employee Salary, by ID
% ---------------------------------------------------------
update_salary(ID, NewSalary) :-
    retract(employee(ID, Name, Department, _)), !,
    assertz(employee(ID, Name, Department, NewSalary)),
    format('Salary updated for ~w (ID: ~w) to ~w.~n', [Name, ID, NewSalary]).

update_salary(ID, _) :-
    format('Error: Employee with ID ~w not found.~n', [ID]).