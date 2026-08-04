function y_out = copy(x, y)
  [m_x,n_x] = size(x);
    y_out = zeros(m_x,1);
    for i = 1:3
        y_out(i) = x(i);
    end
end

