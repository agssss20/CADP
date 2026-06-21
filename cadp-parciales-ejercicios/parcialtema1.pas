program parcialTema1;
const
 dimF=12;
type
 sub:1..dimF;
 subAnio:2014..2024;
 compra=record
  cod:integer;
  mes:sub;
  anio:subAnio;
  monto:real;
  dni:integer;
 end;
 lista=^nodo;
 nodo=record
  dato:compra;
  sig:lista;
 end;
 vector=array[sub] of real;
 
procedure cargarLista(var pri:lista);//se dispone

procedure insertarOrdenado(var L:lista;c:compra);
var
 nue,act,ant:lista; 
begin
 new(nue);
 nue^.dato:=c;
 ant:=L;
 act:=L;
 while(act<>nil)and(act^.dato.dni<c.dni)do
 begin
  ant:=act;
  act:=act^.sig;
 end;
 if(act=ant)then
  L:=nue;
 else
  ant^.sig:=nue;
 nue^.sig:=act;
end;

procedure recorrerLista(pri:lista;var LN:lista; a:subAnio);
begin
 while(pri<>nil)do
 begin
  if(pri^.dato.anio=a)then
   insertarOrdenado(LN,pri^.dato);
  pri:=pri^.sig; 
 end;
end;
procedure inicializarCont(var v:vector);
var
 i:integer;
begin
 for i:=1 to dimF do
  v[i]:=0;
end;
procedure recorrerNueva(L:lista;var vc:vector);
var
 montototal:real;
 dniaux,cantcompras:integer;
begin
 inicializarCont(vc);
 cantcompras:=0;
 while(L<>nil)do
 begin
  dniaux:=L^.dato.dni;
  montototal:=0;
  while(L<>nil)and(dniaux=L^.dato.dni)do
  begin
   if(L^.dato.cod mod 10=0)then
    cantcompras:=cantcompras+1;
   montototal:=montotal + L^.dato.monto;
   vc[L^.dato.mes]:=vc[L^.dato.mes]+L^.dato.monto;
   L:=L^.sig;
  end;
  writeln('el monto total del cliente con dni: ',dniaux,'es: ',montototal);
 end;
 writeln('cantidad de compras que el codigo es multiplo de 10 es: ',cantcompras);
end;

procedure encontrarMinimo(vc:vector);
var
 min1,min2:real;
 posmin1,posmin2,i:integer;
begin
 min1:=999;
 min2:=999;
 for i:=1 to dimF do
  if(vc[i]<min1)then
  begin
   min2:=min1;
   posmin2:=posmin1;
   min1:=vc[i];
   posmin1:=i;
  end
  else
   if(vc[i]<min2)then
   begin
    min2:=vc[i];
    posmin2:=i;
   end;
 writeln(posmin1,posmin2);  
end;

var
 pri,listaNueva:lista;
 cont:vector;
 anio:subAnio;
BEGIN
 pri:=nil;
 listaNueva:=nil;
 cargarLista(pri);//se dispone
 readln(anio);
 recorrerLista(pri,listaNueva,anio); //incisoA  	
 recorrerNueva(listaNueva,cont);
 encontrarMinimo(cont);	
END.

