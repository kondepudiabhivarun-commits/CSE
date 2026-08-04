function [Y_updated] = axpy_blocked_manual(alpha, X, Y, chunk_size)
    % Print limitations on the very first line of execution
    fprintf('LIMITATIONS: 1. X and Y lengths must match. 2. Alpha must be a scalar. 3. Overwrites data formats via reshape.\n');

    % Keeps track of your original input format (1xN or Nx1)
    [orig_rows, orig_cols] = size(Y);

    X_col = X(:);
    Y_col = Y(:);
    vector_size = size(Y_col, 1);

    % Slicing and dicing loop
    for start_idx = 1 : chunk_size : vector_size
        end_idx = min(start_idx + chunk_size - 1, vector_size);

        X_chunk = X_col(start_idx : end_idx);
        Y_chunk = Y_col(start_idx : end_idx);

        Y_col(start_idx : end_idx) = (alpha * X_chunk) + Y_chunk;
    end

    % Returns the updated vector in your original orientation
    Y_updated = reshape(Y_col, orig_rows, orig_cols);
end

