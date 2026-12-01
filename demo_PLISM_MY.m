clear; close all; clc;
rng(2025);

%% Paths and data
demo_dir = fileparts(mfilename('fullpath'));
addpath(fullfile(demo_dir, 'function'));
data_file = fullfile(demo_dir, 'PLISM_MY.mat');
assert(isfile(data_file), 'Cannot find the PLISM-MY data file: %s', data_file);

fprintf('Loading PLISM_MY.mat...\n');
data = load(data_file, 'Xtrue');
Xtrue = data.Xtrue;
n3 = numel(Xtrue);
for i = 1:n3
    Xtrue{i}(isnan(Xtrue{i})) = 0;
end

%% Generate observed entries
fprintf('Generating the PLISM-MY observations...\n');
SR = 0.1;
padding_value = -1;

XT_rag = my_padding(Xtrue, padding_value);
[X_valid, valid_indices, total_valid] = Irunfold(XT_rag, 1, padding_value);
sample_num = round(SR * total_valid);
global_sample_idx = sort(randsample(total_valid, sample_num));

mask_vector = false(size(X_valid));
mask_vector(global_sample_idx) = true;
Omega = Irfold(mask_vector, XT_rag, 1, padding_value, valid_indices);
Omega = logical(Omega);

Y = zeros(size(X_valid));
Y(global_sample_idx) = X_valid(global_sample_idx);
X_after_sampling = Irfold(Y, XT_rag, 1, padding_value, valid_indices);
Xb = my_pickout(X_after_sampling, Xtrue);
Omega_cell = my_pickout(Omega, Xtrue);

[observed_error, observed_psnr] = my_metrics(Xb, Xtrue);
fprintf('Observed data: RelErr = %.4f, MPSNR = %.2f dB\n', ...
    observed_error, observed_psnr);

%% SBITD pre-initialization stage
opts_pre = struct();
opts_pre.prosize_w1 = 85;
opts_pre.prosize_w2 = 85;
opts_pre.tau = 0.01;
opts_pre.gamma = 0.01;
opts_pre.mu = 1;
opts_pre.rho = 0.01;
opts_pre.r1 = 15;
opts_pre.r2 = 15;
opts_pre.r3 = 3;
opts_pre.MaxIt1 = 3000;
opts_pre.Tol1 = 1e-4;
opts_pre.tol = 1e-8;
opts_pre.max_gamma = 1;
opts_pre.max_mu = 100;
opts_pre.max_rho = 200;
opts_pre.start_iter1 = 3000;
opts_pre.start_iter2 = 3000;
opts_pre.start_iterX = 0;
opts_pre.ini_trans = 1; % 1: DCT, 2: SVD, 3: random, 4: zero
opts_pre.L_update_type = 'orthogonal';
opts_pre.R_update_type = 'orthogonal';
opts_pre.fast_latent = true;
opts_pre.record_metrics = false;

fprintf('\n----- SBITD pre-initialization -----\n');
tic;
[X_rec_pre, ~, Iter_pre, ~, Out_pre] = ...
    SBITD(Xb, Xb, opts_pre, Xtrue, Omega_cell);
Time_pre = toc;
[res_pre, PSNR_pre] = my_metrics(X_rec_pre, Xtrue);
fprintf('RelErr = %.4f, MPSNR = %.2f dB, time = %.2f s, iterations = %d\n', ...
    res_pre, PSNR_pre, Time_pre, Iter_pre);

%% SBITD main stage
opts = opts_pre;
opts.start_iter1 = 3;
opts.start_iter2 = 5;
opts.start_iterX = 0;
opts.MaxIt1 = 1000;

fprintf('\n----- SBITD main stage -----\n');
tic;
[X_rec, ~, Iter, Fac, Out] = ...
    SBITD(Xb, X_rec_pre, opts, Xtrue, Omega_cell);
Time = toc;
Time_total = Time_pre + Time;
[res, PSNR] = my_metrics(X_rec, Xtrue);

fprintf('RelErr = %.4f, MPSNR = %.2f dB\n', res, PSNR);
fprintf('Total time = %.2f s, main-stage iterations = %d\n', Time_total, Iter);

result_file = fullfile(demo_dir, sprintf( ...
    'PLISM_MY_SR_%g_SBITD_RelErr_%.4f_MPSNR_%.2f.mat', SR, res, PSNR));
save(result_file, 'X_rec', 'X_rec_pre', 'Xb', 'Xtrue', 'Omega_cell', ...
    'SR', 'res', 'PSNR', 'Time', 'Time_pre', 'Time_total', ...
    'opts', 'opts_pre', 'Iter', 'Iter_pre', 'Fac', 'Out', 'Out_pre');
fprintf('Result saved to:\n%s\n', result_file);

