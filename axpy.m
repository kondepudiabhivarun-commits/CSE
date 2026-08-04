function[y_out] = axpy(alpha,x,y)
[m_x,n_x] = size(x);
[m_y,n_y] = size(y);
if ~isequal(size(x),size(y))
  printf("FAILED , both vectors should either n*1 or 1*n size")
  return
end

y_out = zeros(size(x))
try
  if m_x == 1
    for i = 1:n_x
      y_out(i) = y_out(i) + alpha*x(i) + y(i)
    endfor
  elseif n_x == 1
    for i = 1:m_x
      y_out(i) = y_out(i) + alpha*x(i) + y(i)
    endfor
  end

catch
  printf("Error check your input , both vectors should have n*1 or 1*n size,this program is limited to it")

end

