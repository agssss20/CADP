program untitled;
type
	cliente=record
		dni:integer;
		fecha:string;
		monto:real;
	end;
	
	cliente2=record
		dni:integer;
		cant:integer;
		montoT:real;
	end;
	
	lista=^nodo;
	nodo=record
		dato:cliente;
		sig:lista;
	end;
	
	lista2=^nodo
	nodo=record
		dato:cliente2;
		sig:lista2
	end;


procedure cargarLista(var l:lista);//se dispone
begin
end;

procedure agregarAdelante(var l:lista2 ; cli:cliente2);
begin
	new(nue);
	nue^.dato:=cli;
	nue^.sig:=l;
	l:=nue;
end;

procedure cargarDatos(l:lista; var l2:lista2);
var cant:integer;dniAux:integer;cli:cliente2;montoTotal:real;
begin
	while(l<>nil)do begin
		cant:=0;
		montoTotal:=0;
		dniAux:=l^.dato.dni;
		while(l<>nil)and(dniAux = l^.dato.dni)do begin
			cant:=cant+1;
			montoTotal:=montoTotal + l^.dato.monto;
			l:=l^.sig;
		end;
		if(cant > 5)then begin
			cli.dni:=dniAux;
			cli.cant:=cant;
			cli.montoT:=montoTotal;
			agregarAdelante(l2,cli);
		end;
	end;
end;


var
	l:lista;
	l2:lista2;
BEGIN
	l:=nil;
	l2:=nil;
	cargarLista(l);
	cargarDatos(l,l2);
END.

