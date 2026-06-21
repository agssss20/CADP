program untitled;



procedure agregarAdelante(var l:lista ; r:registro);
var
	nue:lista;
begin
	new(nue);
	nue^.dato:=r;
	nue^.sig:=l;
	l:=nue;
end;

procedure agregarAtras(var l,ult:lista ; r:registro);
var
	nue:lista;
begin
	new(nue);
	nue^.dato:=r;
	nue^.sig:=nil;
	if(l=nil)then
		l:=nue;
	else
		ult^.sig:=nue
	ult:=nue;
end;

procedure insertarOrdenado(var l:lista ; r:registro);
var
	nue,act,ant:lista;
begin
	new(nue);
	nue^.dato:=r;
	act:=l;
	ant:=l;
	while(act<>nil)and(r.dato < act^.dato)do begin
		ant:=act;
		act:=act^.sig;
	end;
	if(act=ant)then
		l:=nue;
	else
		act^.sig:=nue;
	nue^.sig:=act;
end;


procedure eliminarUnaVezDesordenado(var l:lista ; v:valor);
var
	ant,act:lista;
begin
	 act:=l;
	 while(act<>nil)and(act^.dato <> valor)do begin
		ant:=act;
		act:=act^.sig;
	 end;
	 if(act <> nil)then begin
		if(act=l)then
			l:=l^.sig;;
		else
			ant^.sig:=act^.sig;
		dispose(act);
	end;
end;

procedure eliminarOrdenadoUnaVez(var l:lista ; r:registro);
var
	act,ant:lista
begin
	act:=l;
	ant:=nil;
	while(act<>nil)and(act^.dato < valor)do begin
		ant:=act;
		act:=act^.sig;
	end;
	if(act<>nil)and(act^.dato=valor)then begin
		if(act=l)then
			l:=l^.sig;
		else
			ant^.sig:=act^.sig;
		dispose(act);
	end;
		
end;


procedure agregarVector(var v:vector ; var diml:integer ; v:valor:integer ; var ok:boolean)
var
	i:integer;
begin
	ok:=false;
	if((diml+1)<= dimf)then begin
		ok:=true;
		diml:=diml+1;
		v[diml]:=valor;
	end;
end;

procedure insertarVector(var v:vector ; var diml:integer ; var pude:boolean; pos:integer);
var
	i:integer;
begin
	pude:=false;
	if((diml+1)and(pos >= 1)and(pos<=diml))then begin
		for i := diml downto pos do begin
			v[i+1]:=v[i];
		end; 
		pude:=true;
		v[pos]:=valor;
		diml:=diml+1;
	end;
end;


procedure eliminarVector(var v:vector ; var diml:integer; var ok:boolean ; pos:integer);
var
	i:integer;
begin
	ok:=false;
	if(pos>=1)and(pos<=diml)then begin
		for i := pos to diml do
			v[i]:=v[i+1];
		pude:=true;
		diml:=diml-1;
	end;
end;

BEGIN
	
	
END.

