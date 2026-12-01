function [error, mpsnr] = my_metrics(X_rec, Xtrue)
    n3 = length(Xtrue);
    rec = zeros(1, n3);
    
    X_rec_vec = [];
    X_true_vec = [];
    for i = 1:n3
        X_rec_vec = [X_rec_vec; X_rec{i}(:)];
        X_true_vec = [X_true_vec; Xtrue{i}(:)];
    end
    error = norm(X_rec_vec - X_true_vec) / norm(X_true_vec);
    
    for i = 1:n3
        rec(i) = PSNR(X_rec{i}, Xtrue{i}, max(Xtrue{i}(:)));
    end
    mpsnr = mean(rec);
end


