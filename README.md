# Indecomposable-Solutions
Code related to preprint "Indecomposable solutions with permutation brace of size p^3 and permutation braces of small sizes"


 # Example:

In this example, we compute the number of multipermutation indecomposable solutions with the permutation brace of size n. 


```
LoadPackage("YangBaxter");
Read("IndSols.g");

NumberOfMultipermutation := function(n)
    local count, brace, sol;
    count := 0;
    for brace in SmallIndSolOrd(n) do
        for sol in brace do 
            if IsMultipermutation(CycleSet(sol)) then 
                count := count +1; 
            fi;
        od; 
    od;
    return count;
end;

NumberOfMultipermutation(16);
```
