function path = heuristic_greedy(start_position, probabilities, Adj)
%HEURISTIC_GREEDY Greedy path selection using given node probabilities
%   path = HEURISTIC_GREEDY(start_position, probabilities, Adj)
%   builds a path starting from `start_position`. At each step it selects
%   the reachable neighbor with the highest `probabilities` value. The
%   adjacency matrix `Adj` is expected to include two trailing special
%   nodes; the function treats the node index size(Adj,1)-1 as the goal.

  path = start_position;

  % Nested helper: check whether node `v` has the goal as a neighbor.
  function status = win_lose(v)
    status = 0;
    neigh = find(Adj(v, :));
    % If the last neighbor equals the goal index (size(Adj,1)-1), we
    % consider the goal reachable from v.
    if ~isempty(neigh) && neigh(end) == size(Adj, 1) - 1
      status = 1;
    end
  end

  % If starting position already reaches goal, return immediately.
  if win_lose(path)
    return;
  end

  % Greedy iteration: while the current node cannot reach the goal
  while ~win_lose(path(end))
    % Consider only real nodes (exclude the last two special nodes)
    numNodes = length(Adj(:, 1));
    tmp = Adj(path(end), 1:(numNodes - 2));
    reachable = find(tmp);

    % Choose the reachable neighbor with maximum probability
    pmax = -Inf;
    next = path(end);  
    for k = 1:length(reachable)
      nidx = reachable(k);
      if probabilities(nidx) > pmax
        pmax = probabilities(nidx);
        next = nidx;
      end
    end

    % Append chosen node to path
    path(end + 1) = next; %#ok<AGROW>
  end

  % Finally append the goal node index (convention in this codebase)
  path(end + 1) = length(Adj(:, 1)) - 1;

end
