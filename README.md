# Indecomposable-Solutions
Code related to preprint "Indecomposable solutions with permutation brace of size p^3 and permutation braces of small sizes"


 # Data
Every file IndSols-n.g in folder Sols contains involutive indecomposable cycle sets with the permutation brace of size n.

 # Script 
 Script IndSols.g contains functions useful to read the data. Function SmallIndSol(n, k) returns all solutions with the permutation brace SmallBrace(n, k), SmallIndSolOrd(n) gives all solutions with the permutation brace of size n, NrIndSolsOrd(n) computes the number of such solutions. 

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
