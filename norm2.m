function[out] = norm2(x)
[m,n] = size(x);
out = 0;
if m==1 || n==1
  if m==1
    for i = 1:n
      out = out + x(i)*x(i);
    endfor
  endif
  if n==1
    for i=1:m
      out = out + x(i)*x(i);
    endfor
  endif
  out = sqrt(out);
else
  printf("Enter only n*1 or 1*n vector")
end


% aliasing - different names for to call the same function

magnitude = @norm2;
