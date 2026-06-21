program untitled;
type
	rango=1..5;
	factura=record
		num:integer;
		codC:integer;
		codS:rango;
		monto:real;
	end;
	
	lista=^nodo;
	nodo=record
		dato:factura;
		sig:lista;
	end;
	
procedure cargarLista(var l:lista);//se dispone
begin
end;

//la lista esta desordenada y suponemos que existen mas de 1 factura con el mismo codigo de sucursal
procedure eliminarDatos(var l:lista;var cant:integer;valor:integer);
var
	ant,act:lista;
begin
	act:=nil;
	while(act<>nil)do begin
		if(act^.dato.codS <> valor)then begin
			ant:=act;
			act:=act^.sig;
		end;
		else begin
			if(act = l)then
				l:=l^.sig;
			else
				ant^.sig:=act^.sig;
			dispose(act);
			cant:=cant+1;
			act:=ant^.sig;
		end;
	end;
end,



var
	l:lista;
	cant:integer;
	valor:integer;
BEGIN
	cant:=0;//devuelve la cant de facturas eliminadas
	l:=nil;
	cargarLista(l);//se dispone
	read(valor);
	eliminarDatos(l,cant,valor);
	writeln(cant);
END.

