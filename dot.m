function[output] = dot(x,y)

if ~isequal(size(x),size(y))
  printf("FAILED");
  output =[]
  return

else
  output = 0
  [m,n] = size(x);
  if m==1
    for i = 1:n
      output = output + x(i)*y(i);
    endfor
  endif
  if n==1
    for i =1:m
      output = output + x(i)*y(i);
    endfor
  endif
end
