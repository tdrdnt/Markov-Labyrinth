function [Adj] = get_adjacency_matrix(Labyrinth)
%GET_ADJACENCY_MATRIX Build adjacency sparse matrix from labyrinth grid
%   Adj = GET_ADJACENCY_MATRIX(Labyrinth) converts a grid representation
%   `Labyrinth` into a sparse adjacency matrix. Each cell in the grid is
%   encoded using bit masks (walls). The function adds two extra nodes
%   (indices l*c+1 and l*c+2) used as special sink/exit nodes.

  [l, c] = size(Labyrinth);

  % Initialize sparse adjacency matrix for l*c grid nodes (+ will address
  % extra nodes when assigning indices referencing l*c+1 or l*c+2).
  Adj = sparse(l * c + 2, l * c + 2);

  % Iterate cells and add directed edges where there is no wall.
  for row = 1:l
    for col = 1:c
      idx = (row - 1) * c + col;    % linear index for current cell
      stare = Labyrinth(row, col);   % encoded walls for this cell

      % Check up (bit 4): if clear, link to cell above (or to special node)
      if row > 1 && bitget(stare, 4) == 0
        Adj(idx, idx - c) = 1;
      elseif row == 1 && bitget(stare, 4) == 0
        Adj(idx, l * c + 1) = 1;  % connect to special node (top exit)
      end

      % Check down (bit 3): if clear, link to cell below (or to special)
      if row < l && bitget(stare, 3) == 0
        Adj(idx, idx + c) = 1;
      elseif row == l && bitget(stare, 3) == 0
        Adj(idx, l * c + 1) = 1;  % connect bottom edge to same special
      end

      % Check left (bit 1): if clear, link to left cell (or special node)
      if col > 1 && bitget(stare, 1) == 0
        Adj(idx, idx - 1) = 1;
      elseif col == 1 && bitget(stare, 1) == 0
        Adj(idx, l * c + 2) = 1;  % connect left edge to second special
      end

      % Check right (bit 2): if clear, link to right cell (or special)
      if col < c && bitget(stare, 2) == 0
        Adj(idx, idx + 1) = 1;
      elseif col == c && bitget(stare, 2) == 0
        Adj(idx, l * c + 2) = 1;  % connect right edge to second special
      end
    end
  end

  % Ensure special nodes have self-loops so they appear in adjacency ops
  Adj(l * c + 1, l * c + 1) = 1;
  Adj(l * c + 2, l * c + 2) = 1;

  % Debug print: list non-zero adjacency entries (i, j, value)
  [ii, jj, vv] = find(Adj);
  for k = 1:length(vv)
    fprintf('%6d%6d%6g\n', ii(k), jj(k), vv(k));
  end

end
