#const root_name="ROOT".

#const size = 4.

% main window
elem(w, window, root).
attr(w, child_layout, "grid").

% title
elem(menu_bar, menu_bar, w).
attr(menu_bar, title, "Gale Shapley").
attr(menu_bar, child_layout, "grid").

elem(size_field, textfield, w).
attr(size_field, width, 230).
attr(size_field, placeholder, "Size").
attr(size_field, grid_column, 2).
attr(size_field, grid_row, 0).
when(size_field, input, context, (size_content, _value)).
elem(size_b, button, w).
attr(size_b, width, 230).
attr(size_b, grid_column, 2).
attr(size_b, grid_row, 1).
attr(size_b, label, "Confirm").
when(size_b, click, call, set_constant("size", _context_value(size_content, int))).

elem(proposer(P), textfield, w) :- p(P).
attr(proposer(P), width, 250) :- p(P).
attr(proposer(P), grid_column, 1) :- p(P).
attr(proposer(P), grid_row, P+1) :- p(P).
attr(proposer(P), placeholder, @concat("", "Proposer ", P)) :- p(P).

elem(recipient(R), textfield, w) :- r(R).
attr(recipient(R), width, 250) :- r(R).
attr(recipient(R), grid_column, 3) :- r(R).
attr(recipient(R), grid_row, R+1) :- r(R).
attr(recipient(R), placeholder, @concat("", "Recipient ", R)) :- r(R).

elem(pairs, container, w).
attr(pairs, grid_row, 6).
attr(pairs, grid_column, 2).
elem(pair(R, P), label, pairs) :- accept(R, P).
attr(pair(R, P), width, 230) :- accept(R, P).
attr(pair(R, P), label, @concat("", R, " & ", P)) :- accept(R, P).
