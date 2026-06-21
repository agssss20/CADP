program untitled;
type
	
	estudiante=record
		dni:integer;
		apellido:string;
		legajo:string;
	end;
	
	lista=^nodo;//todos los estudiantes
	nodo=record
		dato:estudiante;
		sig:lista
	end;
	
	vector = array[1..1000]of estudiante;// se dispone , estudiantes sin regularidad
	

procedure cargarLista(var l:lista);//se dispone
begin
end;

procedure inicilizarVector(var v:vector)//se dispone

procedure cargarVector(var v:vector)//se dispone



procedure eliminarDatos(var l:lista ; v:vector);
var
	i:integer;
	act,ant:lista;
begin
	act:=l;
	ant:=nil;
	for i:=1 to 1000 do begin
		while((act<>nil)and(act^.dato.dni < v[i].dni))do begin
			ant:=act;
			act:=act^.sig;
		end;
		if(act<>nil)and(act^.dato.dni=v[i].dni)then begin
			if(act=l)then
				l:=l^.sig;
			else
				ant^.sig:=act^.sig;
			dispose(act);
		end;
	end;
end;
	


var
	l:lista;
	v:vector
BEGIN
	l:=nil;
	inicializarVector(v);
	cargarVector(v);
	cargarLista(l);
	eliminarDatos(l,v)
END.

