LoadPackage("yang");

if IsBound(INDECOMPSOLS) then
	Unbind(INDECOMPSOLS);
	INDECOMPSOLS := [];
else
	INDECOMPSOLS := [];
fi;

SmallIndSols := function(n,k)
	local file, L, ksols, kisol;
	file := Concatenation("Sols/IndSols-",String(n),".g");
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
   local file, L, Lk, sols, ksols, kisol;
   file := Concatenation("Sols/IndSols-",String(n),".g");
   Read(file);
   sols := INDECOMPSOLS[n];
   L := [];
   for ksols in sols do
      Lk := [];
      for kisol in ksols do
         Add(Lk,CycleSet2YB(CycleSet(kisol)));
      od;
      Add(L,Lk);
   od;
   return L;
end;

NrSmallIndSols := function(n,k)
   return Size(SmallIndSols(n,k));
end;

NrAllSmallIndSols := function(n)
local s,k,L;
   s := 0;
   L := AllSmallIndSols(n);
   for k in [1..NrSmallBraces(n)] do
      s := s + Size(L[k]);
   od;
   return s;
end;
