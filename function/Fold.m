function [X] = Fold(X, dim, i)
% Retain singleton modes: shiftdim wraps using ndims after reshape, which
% loses e.g. the core shape [1 1 r3] when r3 > 1.
order = [i:numel(dim), 1:i-1];
X = ipermute(reshape(X, dim(order)), order);

