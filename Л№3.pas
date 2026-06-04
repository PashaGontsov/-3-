uses crt;

const
  root = -1.0; 

var
  key: char;
  UpLim, LowLim, result, NL, stepSize: real;
  i, mN: integer;
  checkSim, checkLowLim, checkUpLim, checkStep: boolean;

function PervCurve(x: real): real;
begin
  PervCurve := (2 * x * x * x) + (2 * x * x) - (2 * x);
end;

function Curve(x: real): real;
begin
  Curve := (6 * x * x) + (4 * x) - 2;
end;

function Trap(a, b, h: real): real;
var
  sum, x: real;
  n, i: integer;
begin
  n := round((b - a) / h);
  if n <= 0 then n := 1;  
  h := (b - a) / n;  
  sum := (Curve(a) + Curve(b)) / 2.0;
  for i := 1 to n - 1 do
  begin
    x := a + i * h;
    sum := sum + Curve(x);
  end;
  Trap := sum * h;
end;

procedure CheckData(var LowLim, UpLim: real; h: real);
begin
  clrscr;
  if checkLowLim and checkUpLim and checkStep then
  begin
    if (UpLim > LowLim) and (h > 0) then
    begin
      if LowLim < root then LowLim := root;
      if UpLim < root then UpLim := root;
      
      writeln('Расчет интеграла 6x^2+4x-2');
      result := Trap(LowLim, UpLim, h);
      NL := abs(PervCurve(UpLim) - PervCurve(LowLim));
      
      writeln('Метод трапеций: ', result:0:4);
      writeln('Метод Ньютона-Лейбница: ', NL:0:4);
      writeln('');
      writeln('Нажмите Enter для продолжения...');
      readln;
      clrscr;
      checkSim := true;
    end
    else
    begin
      writeln('Неверный формат данных!');
      writeln('');
      writeln('Нажмите Enter для продолжения...');
      readln;
      clrscr;
    end
  end
  else
  begin
    writeln('Введены не все данные!');
    writeln('');
    writeln('Нажмите Enter для продолжения...');
    readln;
    clrscr;
  end;
end;

procedure CalcError; 
var
  absoluteError, relativeError: real;
begin
  clrscr;
  if checkSim then
  begin
    if (UpLim > LowLim) and (stepSize > 0) then
    begin
      if LowLim < root then LowLim := root;
      if UpLim < root then UpLim := root;
      
      result := Trap(LowLim, UpLim, stepSize);
      NL := abs(PervCurve(UpLim) - PervCurve(LowLim));
      
      absoluteError := abs(NL - result);
      
      if NL <> 0 then
        relativeError := (absoluteError / NL) * 100
      else
        relativeError := 0.0;
        
      writeln('Абсолютная погрешность: ', absoluteError:0:4);
      writeln('Относительная погрешность: ', relativeError:0:2, '%');
      writeln('');
      writeln('Нажмите Enter для продолжения...');
      readln;
      clrscr;
    end
    else
    begin
      writeln('Неверный формат данных!');
      writeln('');
      writeln('Нажмите Enter для продолжения...');
      readln;
      clrscr;
    end
  end
  else
  begin
    writeln('Сначала выполните расчет интеграла!');
    writeln('');
    writeln('Нажмите Enter для продолжения...');
    readln;
    clrscr;
  end;
end;

begin
  window(1, 1, 55, 25);
  clrscr;
  
  checkSim := false;
  checkLowLim := false;
  checkUpLim := false;
  checkStep := false;
  mN := 1;
  
  LowLim := 0.0;
  UpLim := 0.0;
  stepSize := 0.0;

  while true do
  begin
    clrscr;
    for i := 1 to 6 do
    begin
      case i of
        1: begin
             if mN = i then TextColor(LightGreen) else TextColor(White);
             writeln('[1] - Ввод нижнего предела || Текущее: ', LowLim:0:4);
           end;
        2: begin
             if mN = i then TextColor(LightGreen) else TextColor(White);
             writeln('[2] - Ввод верхнего предела || Текущее: ', UpLim:0:4);
           end;
        3: begin
             if mN = i then TextColor(LightGreen) else TextColor(White);
             writeln('[3] - Ввод размера шага (h) || Текущее: ', stepSize:0:4);
           end;
        4: begin
             if mN = i then TextColor(LightGreen) else TextColor(White);
             writeln('[4] - Расчет интеграла');
           end;
        5: begin
             if mN = i then TextColor(LightGreen) else TextColor(White);
             writeln('[5] - Расчет погрешности');
           end;
        6: begin
             if mN = i then TextColor(LightGreen) else TextColor(White);
             writeln('[6] - Выход');
           end;
      end;
    end;

    writeln('');
    TextColor(LightBlue);
    writeln('Расчет интеграла 6x^2+4x-2');
    writeln('Корни уравнения = 1/3 (0.3333) и -1'); 
    TextColor(LightGreen);
    writeln('Сейчас выбрано: ', mN);
    TextColor(White);

    key := ReadKey;
    case key of
      #38:
        begin
          mN := mN - 1;
          if mN < 1 then mN := 6;
        end;
      #40:
        begin
          mN := mN + 1;
          if mN > 6 then mN := 1;
        end;
      #13:
        begin
          case mN of
            1: begin
                 clrscr;
                 write('Ввод нижнего предела: ');
                 Readln(LowLim);
                 checkLowLim := true;
                 checkSim := false;
                 clrscr;
               end;
            2: begin
                 clrscr;
                 write('Ввод верхнего предела: ');
                 Readln(UpLim);
                 checkUpLim := true;
                 checkSim := false;
                 clrscr;
               end;
            3: begin
                 clrscr;
                 write('Ввод размера шага: ');
                 Readln(stepSize);
                 checkStep := true;
                 checkSim := false;
                 clrscr;
               end;
            4: CheckData(LowLim, UpLim, stepSize);
            5: CalcError;
            6: exit;
          end;
        end;
    end;
  end;
end.