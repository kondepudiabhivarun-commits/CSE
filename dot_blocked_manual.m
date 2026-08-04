function [total_dot] = dot_blocked_manual(X, Y, chunk_size)
    % Print limitations on the very first line of execution
    fprintf('LIMITATIONS: 1. Vector lengths must be identical. 2. Must fit in RAM. 3. Chunk size must be >= 1.\n');

    % Automatically flattens row or column inputs to column vectors
    X_col = X(:);
    Y_col = Y(:);

    vector_size = size(X_col, 1);
    total_dot = 0;

    % Slicing and dicing loop
    for start_idx = 1 : chunk_size : vector_size
        end_idx = min(start_idx + chunk_size - 1, vector_size);

        X_slice = X_col(start_idx : end_idx);
        Y_slice = Y_col(start_idx : end_idx);

        % Multiply slices directly
        total_dot = total_dot + (X_slice' * Y_slice);
    end
end

