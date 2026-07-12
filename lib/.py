def f(n,m):
    if n>4 and m<7:
        return f(n+1,m+1)
    return n+mprint(f(5,6))