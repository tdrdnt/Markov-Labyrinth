function [G, c] = get_Jacobi_parameters(Link)
%GET_JACOBI_PARAMETERS Extract G and c for iterative solver
%   [G, c] = GET_JACOBI_PARAMETERS(Link) expects `Link` to be a square
%   matrix augmented with special rows/columns (as produced by
%   get_link_matrix). The function extracts the submatrix G and the
%   vector c suitable for the fixed-point iteration x_{k+1} = G*x_k + c.

  [m, ~] = size(Link);

  % G is the top-left (m-2) x (m-2) block. c is the first (m-2) entries
  % of the (m-1)-th column (keeps the original behavior).
  G = Link(1:m-2, 1:m-2);
  c = Link(1:m-2, m-1);

end
