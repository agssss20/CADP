program untitled;
type
	cliente=record
		num:integer;
		dni:integer;
		monto:real;
	end;
	
	vector=array[1..500]of cliente; //se dispone
	
procedure cargarVector(var v:vector); //se dispone

function capicua(dni:integer):boolean;
var
	aux,dig,inv:integer;
begin
	aux:=dni;
	inv:=0;
	while(aux<>0)do begin
		dig:=aux MOD 10;
		inv:=inv*10+dig;
		aux:=aux DIV 10;
	end;
	capicua:=(dni=inv);
end;


procedure cargarDatos(v:vector);
var
	i,cant:integer;
begin
	cant:=0;
	for i := 1 to 500 do begin
		if(capicua(v[i].dni))then
			cant:=cant+1;
	end;
	write(cant);
end;

var
	v:vector;
BEGIN
	cargarVector(v);
	cargarDatos(v);
END.

