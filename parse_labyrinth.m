function [Labyrinth] = parse_labyrinth(file_path)
%PARSE_LABYRINTH Read labyrinth grid from a text file
%   Labyrinth = PARSE_LABYRINTH(file_path) opens the file, reads the
%   first two integers as number of rows and columns, then reads the
%   grid values (assumed integer codes) and returns them as a matrix
%   of size [rows x cols].

  fid = fopen(file_path, 'r');
  if fid == -1
    error('Could not open file: %s', file_path);
  end

  % Read first two integers: number of lines (rows) and columns
  dim = fscanf(fid, '%d %d', 2);
  lin = dim(1);
  col = dim(2);

  % Read the rest of the file as integers arranged in column-major
  % blocks: fscanf reads into a matrix with `col` rows and `lin`
  % columns when using [col, lin], so transpose to get [lin x col].
  Labyrinth = fscanf(fid, '%d', [col, lin])';

  fclose(fid);
end
