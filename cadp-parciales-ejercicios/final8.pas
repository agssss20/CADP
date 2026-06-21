program untitled;
type
	estudiante=record
		dni:integer;
		apellido:string;
		legajo:string;
	end;
	
	lista=^nodo;
	nodo=record
		dato:estudiante;
		sig:lista;
	end;
	
	
	vector = array [1..1000]of integer;// se dispone
	

	
procedure inicializarVector(var v:vector);//se dispone

procedure cargarVector(var v:vector);//se dispone
	
procedure cargarLista(var l:lista);//se dispone


//asumo que la lista esta ordenada de forma ascendente(de menor a mayor)
procedure eliminarDatos(var l:lista ; v:vector);
var
	i:integer;
	ant,act:lista;
begin
	act:=l;
	ant:=nil;
	i:=1;
	while(act <> nil)and(i <= 1000)do begin
		while((act <> nil)and(act^.dato.dni < v[i]))do begin
			ant:=act;
			act:=act^.sig;
		end;
		if(act <> nil)and (act^.dato.dni = v[i])then begin
			if(act = l)then
				l:=l^.sig;
			else
				ant^.sig:=act^.sig;
			dispose(act);
		end;
		i:=i+1;
	end;
end;




var
	l:lista;
	v:vector;
BEGIN
	l:=nil;
	inicializarVector(v);
	cargarVector(v);
	cargarLista(l);
	eliminarDatos(l);
END.

