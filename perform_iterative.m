function [x, err, steps] = perform_iterative(G, c, x0, tol, max_steps)
%PERFORM_ITERATIVE Solve x = G*x + c by simple fixed-point iteration
%   [x, err, steps] = PERFORM_ITERATIVE(G, c, x0, tol, max_steps)
%   iteratively computes x_{k+1} = G*x_k + c starting from x0. Iteration
%   stops when the Euclidean norm of the difference between consecutive
%   iterates is below `tol` or when `max_steps` is exceeded. Returns the
%   final iterate `x`, the final error `err`, and the number of steps.

  x = x0;
  step = 0;
  err = tol + 1;  % initialize error larger than tolerance

  while true
    if err < tol
      break;  % convergence achieved
    end

    x_next = G * x + c;           % iteration update
    errVect = abs(x - x_next);    % element-wise difference

    if step > max_steps
      break;  % reached iteration limit
    end

    x = x_next;
    step = step + 1;
    err = norm(errVect);          % Euclidean norm as stopping metric
  end

  steps = step;

end
