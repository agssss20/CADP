program untitled;
type
	factura=record
		num:integer;
		codC:integer;
		codS:integer;
		monto:real;
	end;
	
	vector=array[1..2000]of factura;//se dispone
	

procedure inicializarVector(var v:vector);// se dispone
begin
end;
	
procedure cargarVector(var v:vector);// se dispone
begin
end;

procedure maxSucursal(var maxC:integer;var max:integer;cant:integer;codSu:integer);
begin
	if(max<cant)then begin
		max:=cant;
		maxC:=codSu;
	end;
end;

procedure cargarDatos(v:vector;var maxC:integer;var max:integer);
var i:integer;codSucu:integer;cant:integer;
begin
	i:=1;
	while(i<=2000)do begin
		cant:=0;
		codSucu:=v[i].codS;
		while(codSucu=v[i].codS)do begin
			cant:=cant+1;
			i:=i+1;
		end;
		maxSucursal(maxC,max,cant,v[i].codS);
	end;
end;

var
	v:vector;
	max,maxC:integer;
BEGIN
	maxC:=-1//me devuelve -1 si no hay sucursal
	max:=-1;
	inicializarVector(v);
	cargarVector(v);
	cargarDatos(v,maxC,max);
	writeln(maxC)
END.

