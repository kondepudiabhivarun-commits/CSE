function [x_out] = scale(alpha, x)
  [m, n] = size(x);

  if m == 1 && n ~= 1
    for i = 1:n
      x_out(i) = alpha * x(i);
    end

  elseif n == 1 && m ~= 1
    for i = 1:m
      x_out(i) = alpha * x(i);
    end

  else
    printf("Error: Enter only row or column matrices like n*1 or 1*n matrices\n");
    x_out = []; % Initialize empty output so Octave doesn't crash on exit
  end
end

