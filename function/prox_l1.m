function x = prox_l1(b, lambda)
%PROX_L1 Entrywise soft-thresholding operator.
%   x = PROX_L1(b, lambda) solves min_x lambda*||x||_1 + 0.5*||x - b||_F^2.
x = sign(b) .* max(abs(b) - lambda, 0);
end
