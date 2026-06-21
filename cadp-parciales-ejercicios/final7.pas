program untitled;
type
	rango=1..5;
	
	participante=record
		dni:integer;
		nomYApe:string;
		categoria:rango;
		fecha:string; //suelen poner 16/7/99 por lo tanto string
	end;
	
	vector=array[1..5000]of participante;//se dispone
	
	vectorC=array[rango]of integer;
	
	lista=^nodo;
	nodo=record
		dato:participante;
		sig:lista;
	end;
	
	
	
procedure inicializarContador(var c:vectorC);
var
	i:integer;
begin
	for i:= 1 to 5 do begin
		v[i]:=0;
	end;	
end;


procedure inicializarVector(var v:vector);//se dispone
begin
end;

procedure cargarVector(var v:vector);//se dispone
begin
end;

procedure agregarAdelante(var l:lista;p:participante);
var
	nue:lista;
begin
	new(nue);
	nue^.dato:=participante;
	nue^.sig:=l;
	l:=nue;
end;


procedure cargarDatos(var l:lista;var vc:vectorC;v:vector);
var
	i:integer;
begin
	for i:=1 to 5000 do begin
		vc[v[i].categoria]:=vc[v[i].categoria] + 1;
	end;
	for i:=1 to 5000 do begin
		if( vc[v[i].categoria] > 50)then
			agregarAdelante(l,v[i]);
	end;
end;



var
	l:lista;
	vc:vectorC;
	v:vector;
BEGIN
	l:=nil;
	inicializarContador(vc);
	inicializarVector(v);
	cargarVector(v);
	cargarDatos(l,vc,v);
END.

