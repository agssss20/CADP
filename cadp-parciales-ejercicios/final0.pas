program untitled;
type
	rango:1..100;
	empleado= record
		dni:integer;
		apeYNom:string;
		cod:rango;
		fecha:string;	//se pone 20/09/2019 ejemplo
		presente:boolean;
	end;
	
	lista=^nodo;
	nodo=record
		dato:empleado;
		sig:lista;
	end;
	
	vector =array [rango]of integer;//tiene los departamentos

procedure cargarLista(var l:lista);// se dispone 

procedure inicializarVector(var v:vector);
var
	i:integer;
begin
	for i:=1 to 100 do begin
		v[i]:=0;
	end;
end;

procedure cargarDatos(l:lista;var v:vector);
var
	cod:integer;
begin
	while(l<>nil)do begin
		cod:=l^.dato.cod;
		while(l<>nil)and(cod = l^.dato.cod)do begin
			if(l^.dato.presente = True)then
				v[cod]:=v[cod]+1;
			l:=l^.sig;
		end;
	end;
end;

procedure maxCod(v:vector);
var
	i,max,maxC:integer;
begin
	max:=-1;
	for i:=1 to 100 do begin
		if(v[i] > max)then begin
			max:=v[i];
			maxC:=i;
		end;
	end;
	writeln(maxC);
end;
	
var
	l:lista;
	max,maxC:integer;
BEGIN
	l:=nil;
	max:=-1;
	inicializarVector(v);
	cargarDatos(l,v);
	maxCod(v)
END.

