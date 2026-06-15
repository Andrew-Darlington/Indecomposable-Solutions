if IsBound(INDECOMPSOLS) then
	Unbind(INDECOMPSOLS);
	INDECOMPSOLS := [];
else
	INDECOMPSOLS := [];
fi;

SmallIndSol := function(n,k)
	local file;
	file := Concatenation("Sols/IndSols-",String(n),".g");
	Read(file);
	return INDECOMPSOLS[n][k];
end;

SmallIndSolOrd := function(n)
   local file;
   file := Concatenation("Sols/IndSols-",String(n),".g");
   Read(file);
   return INDECOMPSOLS[n];
end;

NrIndSols := function(n,k)
   return Size(SmallIndSol(n,k));
end;

NrIndSolsOrd := function(n)
local s,k,L;
   s := 0;
   L := SmallIndSolOrd(n);
   for k in [1..NrSmallBraces(n)] do
      s := s + Size(L[k]);
   od;
   return s;
end;
