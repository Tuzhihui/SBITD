function X_cell = my_pickout(X_rag, Xtrue)
% MY_PICKOUT extracts original slices from a padded 3D tensor
% -------------------------------------------------------------------------
% Inputs:
%   X_rag : padded 3D tensor [max_rows, max_cols, n3] (output of my_padding)
%   Xtrue : original cell array of irregular slices (used for sizes)
% Outputs:
%   X_cell: cell array of extracted slices, same sizes as Xtrue
% -------------------------------------------------------------------------

n3 = length(Xtrue);           % number of slices
X_cell = cell(1, n3);         % preallocate cell array

% loop through slices
for i = 1:n3
    n1k = size(Xtrue{i},1);
    n2k = size(Xtrue{i},2);
    X_cell{i} = X_rag(1:n1k, 1:n2k, i);
end

end

