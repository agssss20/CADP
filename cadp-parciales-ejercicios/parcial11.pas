program untitled;


procedure insertarAdelante(var l:lista ; e:elemento);
var
	nue:lista;
begin
	new(nue);
	nue^.dato:=e;
	nue^.sig:=l;
	l:=nue;
end;

procedure insertarAtras(var ult,l:lista ; e:elemento);
var
	nue:lista;
begin
	new(nue);
	nue^.dato:=e;
	nue^.sig:=nil;
	if(l=nil)then
		l:=nue;
	else
		ult^.sig:=nue;
	ult:=nue;
end;

procedure insertarOrdenado(var l:lista ; e:elemento);
var
	ant,act,nue:lista;
begin
	new(nue);
	nue^.dato:=e;
	act:=l;
	ant:=l;
	while(act <> nil)and(e.num < act^.dato.num)do begin
		ant:=act;
		act:=act^.sig;
	end;
	if(act=ant)then
		l:=nue;
	else
		ant^.sig:=nue;
	nue^.sig:=act;
end;

procedure eliminarUnaVezDesordenado(var l:lista ; valor:integer);
var
	ant,act:lista;
begin
	act:=l;
	while(act <> nil)and(act^.dato.valor <> valor)do begin
		ant:=act;
		act:=act^.sig;
	end;
	if(act <> nil)then begin
		if(act = l)then
			l:=l^.sig;
		else
			ant^.sig:=act^.sig;
		dispose(act);
	end;
end;


procedure eliminarOrdenadoUnaVez(var l:lista ; valor:integer);
var
	ant,act:lista;
begin
	act:=l;
	ant:=nil;
	while(act <> nil)and(act^.dato.num < valor)do begin//forma ascendente
		ant:=act;
		act:=act^.sig;
	end;
	if(act<>nil)and(act^.dato.num = valor)then begin
		if(act=l)then
			l:=l^.sig;
		else
			ant^.sig:=act^.sig;
		dispose(act);
	end;
end;


procedure eliminarOrdenadoFinalEJemplo(var l:lista ; valor:integer);
var
	ant,act:lista;
begin
	act:=l;
	ant:=nil;
	while(act <> nil) do begin
		if(act^.dato.num <= valor)then begin//forma ascendente
			ant:=act;
			act:=act^.sig;
		end;
		else begin
			if(act=l)then
				l:=l^.sig;
			else
				ant^.sig:=act^.sig;
			dispose(act);
			act:=ant^.sig;
		end;
	end;
end;


procedure eliminarDelVector(var v:vector ; var diml:integer ; valor:integer);
var 
	i,cantAEliminar:integer;
begin
	while(diml <> 0)and(valor <> 0)do begin
		cantAEliminar:=0;
		i:=1;
		while(i<=diml)do begin
			if(v[i].dni > valor)then
				cantAEliminar := cantAEliminar + 1;
			i:=i+1;
		end;
		diml := diml - cantAEliminar;
		readln(valor);
	end;
end;

function capicua(dni:integer):boolean;
var
	dig,inv,aux:integer;
begin
	aux:=dni;
	inv:=0
	while(aux <> 0)do begin
		dig:=aux MOD 10;
		inv:=inv*10+dig;
		aux:=aux DIV 10;
	end;
	capicua:=(dni = inv);
end;



BEGIN
	
END.

