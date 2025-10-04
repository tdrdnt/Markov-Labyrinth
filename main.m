function main(file_path, start_position, out_path, tol, max_iter)
%main Example entry point that runs the full labyrinth pipeline
%   main(file_path, start_position, out_path, tol, max_iter)
%   - file_path: path to input labyrinth text file (required)
%   - start_position: linear index of starting cell (default: 2)
%   - out_path: output filename to write decoded path (default: 'path_out.txt')
%   - tol: tolerance for iterative solver (default: 1e-10)
%   - max_iter: maximum iterations for solver (default: 200)
%
% Example:
%   main('labyrinth.txt', 2, 'decoded_path.txt')

	if nargin < 1 || isempty(file_path)
		error('file_path is required. Provide the path to the labyrinth file.');
	end
	if nargin < 2 || isempty(start_position)
		start_position = 2; % sensible default used in original code
	end
	if nargin < 3 || isempty(out_path)
		out_path = 'path_out.txt';
	end
	if nargin < 4 || isempty(tol)
		tol = 1e-10;
	end
	if nargin < 5 || isempty(max_iter)
		max_iter = 200;
	end

	% Parse labyrinth file into integer matrix
	Labyrinth = parse_labyrinth(file_path);
	[rows, cols] = size(Labyrinth);

	% Build adjacency and link (stochastic) matrices
	Adj = get_adjacency_matrix(Labyrinth);
	Link = get_link_matrix(Labyrinth);

	% Extract Jacobi-like parameters for fixed-point iteration
	[G, c] = get_Jacobi_parameters(Link);

	% Initial guess for probabilities is zeros (same length as c)
	x0 = zeros(size(c));
	[probs_core, err, steps] = perform_iterative(G, c, x0, tol, max_iter);

	% Append the two special nodes probabilities (convention in code)
	probs = [probs_core; 1; 0];

	% Build greedy path starting at provided start_position
	path = heuristic_greedy(start_position, probs, Adj);

	% Decode path to [row, col] pairs (ignore final path sentinel as before)
	decoded_path = decode_path(path, rows, cols);

	% Write decoded path to output file (one row per line)
	fout = fopen(out_path, 'w');
	if fout == -1
		error('Could not open output file for writing: %s', out_path);
	end
	for k = 1:size(decoded_path, 1)
		fprintf(fout, '%d %d\n', decoded_path(k, 1), decoded_path(k, 2));
	end
	fclose(fout);

	% Print summary to console
	fprintf('Wrote decoded path (%d steps) to %s\n', size(decoded_path, 1), out_path);
	fprintf('Iterative solver finished in %d steps with err = %g\n', steps, err);

end