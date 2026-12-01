function psnr = PSNR(Xfull, Xrecover, maxP)
%PSNR Peak signal-to-noise ratio of one slice after clipping to [0, maxP].
Xrecover = min(max(Xrecover, 0), maxP);
MSE = norm(Xfull(:) - Xrecover(:))^2 / numel(Xrecover);
psnr = 10*log10(maxP^2 / MSE);
end
