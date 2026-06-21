program untitled;
type
	rango=1..12;
  publicacion = record
    titulo : string;
    nombre : string;
    dni : integer;
    tipo : rango;
  end;
  

  vector = array [rango] of integer;
  
procedure inicializarVector(var v:vector);
var
	i:integer;
begin
	for i := 1 to 10 do begin
		v[i]:=0;
	end;
end;

procedure leerDatos(var p:publicacion);
begin
	read(p.dni);
	if(p.dni<>0)then begin
		read(p.nombre);
		read(p.titulo);
		read(p.tipo);
	end;
end;


procedure cargarDatos(var v:vector);
var
	p:publicacion;dni:integer;cant:integer;nombre:string;
begin
	leerDatos(p);
	while(p.dni<>0)do begin
		dni:=p.dni;
		cant:=1;
		nombre:=p.nombre;
		while(p.dni=dni)do begin
			v[p.tipo]:=v[p.tipo]+1;
			cant:=cant + 1;
			leerDatos(p);
		end;
		writeln(nombre,cant);
	end;
end;

procedure informarMaximoVector(v:vector);
var
	i,max,maxT:integer;
begin
	max:=-1;
	for i:=1 to 12 do begin
		if(max < v[i])then begin
			max:=v[i];
			maxT:=i;
		end;
	end;
	writeln(max,maxT);
end;



var
	v:vector;
BEGIN
	inicializarVector(v);
	cargarDatos(v);
END.

