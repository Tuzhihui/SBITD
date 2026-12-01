function omega = observation_indices(Omega, slices, caller)
% Validate explicit cell masks before any initialization or iteration.
n3 = numel(slices);
if ~iscell(Omega)
    error([caller ':OmegaType'], '%s: Omega must be a 1-by-%d cell array.', caller, n3);
end
if ~isequal(size(Omega), [1 n3])
    error([caller ':OmegaShape'], '%s: Omega must be a 1-by-%d cell array (one mask per slice).', caller, n3);
end
omega = cell(1, n3);
for k = 1:n3
    if ~islogical(Omega{k}) || ~ismatrix(Omega{k})
        error([caller ':OmegaSliceType'], '%s: Omega{%d} must be a logical matrix.', caller, k);
    end
    if ~isequal(size(Omega{k}), size(slices{k}))
        error([caller ':OmegaSliceSize'], '%s: Omega{%d} must match input slice %d in size.', caller, k, k);
    end
    omega{k} = find(Omega{k});
end
end

