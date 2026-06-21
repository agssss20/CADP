program untitled;
type
	venta=record
		cod:integer;
		dni:integer;
		fecha:string;
		cantidad:real;//lo pongo real asi no da error a la hora de calcular el monto
		precio:real;
	end;
	
	venta2=record
		dni:integer;
		monto:real;
	end;
	
	lista=^nodo;
	nodo=record
		dato:venta;
		sig:lista;
	end;
	
	lista2=^nodo2;
	nodo2=record
		dato:venta2;
		sig:lista2;
	end;
	
procedure cargarLista(var l:lista);//se dispone

procedure agregarAdelante(var l2:lista2 ; v2:venta2);
var
	nue:lista2;
begin
	new(nue);
	nue^.dato:=v2;
	nue^.sig:=l2;
	l2:=nue;
end;


procedure convertirRegistro(var v2:venta2 ; l:lista );
begin
	v2.dni:=l^.dato.dni;
	v2.monto:=l^.dato.cantidad * l^.dato.precio;
end;


procedure cargarLista2(l:lista ; var l2:lista2);
var
	v2:venta2;
begin
	while(l <> nil)do begin
		convertirRegistro(v2,l);
		agregarAdelante(l2,v2);
		l:=l^.sig;
	end;
end;


	
var
	l:lista;
	l2:lista2;
BEGIN
	l:=nil;
	l2:=nil;
	cargarLista(l);
	cargarLista2(l,l2);
END.

