function [Link] = get_link_matrix(Labyrinth)
%GET_LINK_MATRIX Build stochastic link matrix from labyrinth grid
%   Link = GET_LINK_MATRIX(Labyrinth) constructs a row-stochastic sparse
%   matrix from the grid `Labyrinth`. It first builds an adjacency matrix
%   (like `get_adjacency_matrix`) and then normalizes each row so outgoing
%   links from a node sum to 1 (equal probability among available moves).

  [l, c] = size(Labyrinth);

  % Build adjacency as in get_adjacency_matrix. Include space for two
  % special nodes at indices l*c+1 and l*c+2.
  Adj = sparse(l * c + 2, l * c + 2);

  for row = 1:l
    for col = 1:c
      idx = (row - 1) * c + col;
      stare = Labyrinth(row, col);

      % up
      if row > 1 && bitget(stare, 4) == 0
        Adj(idx, idx - c) = 1;
      elseif row == 1 && bitget(stare, 4) == 0
        Adj(idx, l * c + 1) = 1;
      end

      % down
      if row < l && bitget(stare, 3) == 0
        Adj(idx, idx + c) = 1;
      elseif row == l && bitget(stare, 3) == 0
        Adj(idx, l * c + 1) = 1;
      end

      % left
      if col > 1 && bitget(stare, 1) == 0
        Adj(idx, idx - 1) = 1;
      elseif col == 1 && bitget(stare, 1) == 0
        Adj(idx, l * c + 2) = 1;
      end

      % right
      if col < c && bitget(stare, 2) == 0
        Adj(idx, idx + 1) = 1;
      elseif col == c && bitget(stare, 2) == 0
        Adj(idx, l * c + 2) = 1;
      end
    end
  end

  % Ensure the special nodes have self-links
  Adj(l * c + 1, l * c + 1) = 1;
  Adj(l * c + 2, l * c + 2) = 1;

  % Convert adjacency to a row-stochastic Link matrix: each outgoing edge
  % gets equal probability (1 / number_of_outgoing_links)
  [nrows, ncols] = size(Adj);
  Link = sparse(nrows, ncols);

  for r = 1:nrows
    cols = find(Adj(r, :));
    if ~isempty(cols)
      Link(r, cols) = 1 / length(cols);
    end
  end

end
