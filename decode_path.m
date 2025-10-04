function [decoded_path] = decode_path(path, lines, cols)
%DECODE_PATH Convert linear indices in `path` to 2D grid coordinates
%   decoded_path = DECODE_PATH(path, lines, cols) returns an N-by-2 array
%   where each row is [row, col] corresponding to the linear index in
%   `path`. The `path` vector is expected to contain linear indices into
%   a grid with `lines` rows and `cols` columns. The function ignores the
%   final element of `path` when producing coordinates (keeps same as
%   original behavior).

  % Preallocate output: one coordinate row per path element (except the
  % last) and two columns: [row, column].
  decoded_path = zeros(length(path) - 1, 2);

  % Convert each linear index to (row, col). MATLAB/Octave linear indexing
  % is column-major. Given a linear index idx  1 .. lines*cols:

  for i = 1:(length(path) - 1)
    coloana = mod(path(i) - 1, cols) + 1;  % column number
    linie = ceil(path(i) / cols);          % row number
    decoded_path(i, :) = [linie, coloana];
  end

end
