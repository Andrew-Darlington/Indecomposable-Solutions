LoadPackage("yang");

if IsBound(INDECOMPSOLS) then
	Unbind(INDECOMPSOLS);
	INDECOMPSOLS := [];
else
	INDECOMPSOLS := [];
fi;

SmallIndSols := function(n,k)
	local file, L, ksols, kisol;
	file := Concatenation("results/IndSols-",String(n),".g");
	Read(file);
	ksols := INDECOMPSOLS[n][k];
	L := [];
	for kisol in ksols do
	   Add(L,CycleSet2YB(CycleSet(kisol)));
	od;
	return L;
end;

SmallIndSol := function(n,k,i)
	return SmallIndSols(n,k)[i];
end;

AllSmallIndSols := function(n)
   local file, L, sols, ksols, kisol;
   file := Concatenation("results/IndSols-",String(n),".g");
   Read(file);
   sols := INDECOMPSOLS[n];
   L := [];
   for ksols in sols do
      for kisol in ksols do
         Add(L,CycleSet2YB(CycleSet(kisol)));
      od;
   od;
   return L;
end;

NrSmallIndSols := function(n,k)
   local file, ksols, kisol, i;
   file := Concatenation("results/IndSols-",String(n),".g");
   Read(file);
   ksols := INDECOMPSOLS[n][k];
   i:=0;
   for kisol in ksols do
     i:=i+1;
   od;
   return i;
end;

NrAllSmallIndSols := function(n)
   local file, sols, kisol, ksols, i;
   file := Concatenation("results/IndSols-",String(n),".g");
   Read(file);
   sols := INDECOMPSOLS[n];
   i:=0;
   for ksols in sols do
      for kisol in ksols do
         i:=i+1;
      od;
   od;
   return i;
end;
