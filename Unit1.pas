unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.Math, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls,
  VclTee.TeeGDIPlus, VCLTee.TeEngine, VCLTee.TeeProcs, VCLTee.Chart, VCLTee.Series,
  Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    TrackBar1: TTrackBar;
    TrackBar2: TTrackBar;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Edit3: TEdit;
    CheckBox1: TCheckBox;
    TrackBar3: TTrackBar;
    Label4: TLabel;
    Edit4: TEdit;
    Label5: TLabel;
    Edit5: TEdit;
    Button1: TButton;
    Button2: TButton;
    TabSheet2: TTabSheet;
    Label6: TLabel;
    Edit6: TEdit;
    TrackBar4: TTrackBar;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    TabSheet3: TTabSheet;
    RadioGroup1: TRadioGroup;
    Label7: TLabel;
    Edit7: TEdit;
    Label8: TLabel;
    Edit8: TEdit;
    Label9: TLabel;
    Edit9: TEdit;
    UpDown1: TUpDown;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    Chart1: TChart;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Chart2: TChart;
    Series3: TBarSeries;
    Chart3: TChart;
    Series6: TBarSeries;
    Chart4: TChart;
    Series4: TLineSeries;
    Chart5: TChart;
    Series5: TBarSeries;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure TrackBar2Change(Sender: TObject);
    procedure TrackBar3Change(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    procedure Edit3Change(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Edit6Change(Sender: TObject);
    procedure TrackBar4Change(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  Randomize;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  i, N: Integer;
  A, f, sigma, fs, u1, u2, x: Double;
begin
  A := StrToFloat(Edit1.Text);
  f := StrToFloat(Edit2.Text);
  sigma := StrToFloat(Edit3.Text);
  fs := StrToFloat(Edit4.Text);
  N := StrToInt(Edit5.Text);

  Series1.Clear;
  Series2.Clear;
  for i := 0 to N - 1 do
  begin
    x := A * Sign(Sin(2 * Pi * f * i / fs));

    if CheckBox1.Checked then
    begin
      u1 := 1 - Random;
      u2 := Random;
      x := x + sigma * Sqrt(-2 * Ln(u1)) * Cos(2 * Pi * u2);
    end;

    Series1.AddXY(i, x);
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  k, i, N: Integer;
  fs, Re_Xk, Im_Xk, Mag: Double;
begin
  N := Series1.Count;
  fs := StrToFloat(Edit4.Text);

  Series3.Clear;
  for k := 0 to N div 2 do
  begin
    Re_Xk := 0;
    Im_Xk := 0;
    for i := 0 to N - 1 do
    begin
      Re_Xk := Re_Xk + Series1.YValue[i] * Cos(2 * Pi * k * i / N);
      Im_Xk := Im_Xk - Series1.YValue[i] * Sin(2 * Pi * k * i / N);
    end;

    if (k = 0) or (k = (N div 2)) then
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / N
    else
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / (N / 2);

    Series3.AddXY(k * fs / N, Mag);
  end;
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin
  Edit1.Text := IntToStr(TrackBar1.Position);
end;

procedure TForm1.TrackBar2Change(Sender: TObject);
begin
  Edit2.Text := IntToStr(TrackBar2.Position);
end;

procedure TForm1.TrackBar3Change(Sender: TObject);
begin
  Edit3.Text := IntToStr(TrackBar3.Position);
end;

procedure TForm1.Edit1Change(Sender: TObject);
begin
  TrackBar1.Position := StrToIntDef(Edit1.Text, TrackBar1.Position);
end;

procedure TForm1.Edit2Change(Sender: TObject);
begin
  TrackBar2.Position := StrToIntDef(Edit2.Text, TrackBar2.Position);
end;

procedure TForm1.Edit3Change(Sender: TObject);
begin
  TrackBar3.Position := StrToIntDef(Edit3.Text, TrackBar3.Position);
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  i, j, M, N: Integer;
  sum: Double;
  X, Y1, Y2: TArray<Double>;
begin
  N := Series1.Count;
  M := StrToInt(Edit6.Text);

  SetLength(X, N);
  SetLength(Y1, N);
  SetLength(Y2, N);

  for i := 0 to N - 1 do
    X[i] := Series1.YValue[i];

  for i := 0 to N - 1 do
  begin
    sum := 0;
    for j := 0 to M - 1 do
      if i - j >= 0 then
        sum := sum + X[i - j];
    Y1[i] := sum / M;
  end;

  for i := 0 to N - 1 do
  begin
    sum := 0;
    for j := 0 to M - 1 do
      if i + j <= N - 1 then
        sum := sum + Y1[i + j];
    Y2[i] := sum / M;
  end;

  Series1.Clear;
  Series2.Clear;
  for i := 0 to N - 1 do
  begin
    Series1.AddXY(i, X[i]);
    if RadioButton2.Checked then
      Series2.AddXY(i, Y2[i])
    else
      Series2.AddXY(i, Y1[i]);
  end;
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  k, i, N: Integer;
  fs, Re_Xk, Im_Xk, Mag: Double;
begin
  N := Series1.Count;
  fs := StrToFloat(Edit4.Text);

  Series3.Clear;
  Series5.Clear;
  for k := 0 to N div 2 do
  begin
    Re_Xk := 0;
    Im_Xk := 0;
    for i := 0 to N - 1 do
    begin
      Re_Xk := Re_Xk + Series1.YValue[i] * Cos(2 * Pi * k * i / N);
      Im_Xk := Im_Xk - Series1.YValue[i] * Sin(2 * Pi * k * i / N);
    end;
    if (k = 0) or (k = (N div 2)) then
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / N
    else
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / (N / 2);
    Series3.AddXY(k * fs / N, Mag);

    Re_Xk := 0;
    Im_Xk := 0;
    for i := 0 to N - 1 do
    begin
      Re_Xk := Re_Xk + Series2.YValue[i] * Cos(2 * Pi * k * i / N);
      Im_Xk := Im_Xk - Series2.YValue[i] * Sin(2 * Pi * k * i / N);
    end;
    if (k = 0) or (k = (N div 2)) then
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / N
    else
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / (N / 2);
    Series5.AddXY(k * fs / N, Mag);
  end;
end;

procedure TForm1.Button5Click(Sender: TObject);
var
  k, M, N: Integer;
  fs, f, H: Double;
begin
  N := Series1.Count;
  fs := StrToFloat(Edit4.Text);
  M := StrToInt(Edit6.Text);

  Series4.Clear;
  for k := 0 to N div 2 do
  begin
    f := k * fs / N;
    if f = 0 then
      H := 1
    else
      H := Sin(Pi * f * M / fs) / (M * Sin(Pi * f / fs));
    Series4.AddXY(f, Abs(H));
  end;
end;

procedure TForm1.Edit6Change(Sender: TObject);
begin
  TrackBar4.Position := StrToIntDef(Edit6.Text, TrackBar4.Position);
end;

procedure TForm1.TrackBar4Change(Sender: TObject);
begin
  Edit6.Text := IntToStr(TrackBar4.Position);
end;

procedure TForm1.PageControl1Change(Sender: TObject);
begin
  if PageControl1.ActivePage = TabSheet3 then
  begin
    Series2.Title := 'Fourier';
    Series2.LinePen.Color := clGreen;
    Chart3.Title.Text.Text := 'h[n] (Impulse Response)';
    Chart3.BottomAxis.Title.Caption := 'Samples [n]';
    Chart3.LeftAxis.Title.Caption := 'Amplitude';
    Chart4.Title.Text.Text := 'Filter Frequency Response H(f)';
    Chart4.LeftAxis.Title.Caption := '|H(f)|';
    Chart5.Title.Text.Text := 'DFT Filtered Signal y[n]';
  end
  else if PageControl1.ActivePage = TabSheet2 then
  begin
    Series2.Title := 'MAV';
    Series2.LinePen.Color := clBlue;
    Chart3.Title.Text.Text := 'TChart';
    Chart3.BottomAxis.Title.Caption := '';
    Chart3.LeftAxis.Title.Caption := '';
    Chart4.Title.Text.Text := 'Frequency Response H(f)';
    Chart4.LeftAxis.Title.Caption := 'Mag. Freq. Resp. |H(f)|';
    Chart5.Title.Text.Text := 'DFT MAV Sig.';
  end;
end;

procedure TForm1.Button6Click(Sender: TObject);
var
  i, j, M, N, k: Integer;
  fc1, fc2, fs, Oc, O1, O2, sum: Double;
  b, X, Y: TArray<Double>;
begin
  N := Series1.Count;
  M := StrToIntDef(Edit9.Text, 6);
  fs := StrToFloat(Edit4.Text);
  fc1 := StrToFloat(Edit7.Text);
  fc2 := StrToFloat(Edit8.Text);
  Oc := 2 * Pi * fc1 / fs;
  O1 := 2 * Pi * fc1 / fs;
  O2 := 2 * Pi * fc2 / fs;

  SetLength(b, 2 * M + 1);
  for i := 0 to 2 * M do
  begin
    k := i - M;
    case RadioGroup1.ItemIndex of
      0:
        if k = 0 then
          b[i] := Oc / Pi
        else
          b[i] := Sin(Oc * k) / (Pi * k);
      1:
        if k = 0 then
          b[i] := 1 - Oc / Pi
        else
          b[i] := -Sin(Oc * k) / (Pi * k);
      2:
        if k = 0 then
          b[i] := (O2 - O1) / Pi
        else
          b[i] := (Sin(O2 * k) - Sin(O1 * k)) / (Pi * k);
      3:
        if k = 0 then
          b[i] := 1 - (O2 - O1) / Pi
        else
          b[i] := -(Sin(O2 * k) - Sin(O1 * k)) / (Pi * k);
    end;
  end;

  SetLength(X, N);
  SetLength(Y, N);
  for i := 0 to N - 1 do
    X[i] := Series1.YValue[i];

  for i := 0 to N - 1 do
  begin
    sum := 0;
    for j := 0 to 2 * M do
      if i - j >= 0 then
        sum := sum + b[j] * X[i - j];
    Y[i] := sum;
  end;

  Series1.Clear;
  Series2.Clear;
  Series6.Clear;
  for i := 0 to N - 1 do
  begin
    Series1.AddXY(i, X[i]);
    Series2.AddXY(i, Y[i]);
  end;
  for i := 0 to 2 * M do
    Series6.AddXY(i - M, b[i]);
end;

procedure TForm1.Button7Click(Sender: TObject);
var
  k, i, N: Integer;
  fs, Re_Xk, Im_Xk, Mag: Double;
begin
  N := Series2.Count;
  fs := StrToFloat(Edit4.Text);

  Series5.Clear;
  for k := 0 to N div 2 do
  begin
    Re_Xk := 0;
    Im_Xk := 0;
    for i := 0 to N - 1 do
    begin
      Re_Xk := Re_Xk + Series2.YValue[i] * Cos(2 * Pi * k * i / N);
      Im_Xk := Im_Xk - Series2.YValue[i] * Sin(2 * Pi * k * i / N);
    end;
    if (k = 0) or (k = (N div 2)) then
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / N
    else
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / (N / 2);
    Series5.AddXY(k * fs / N, Mag);
  end;
end;

procedure TForm1.Button8Click(Sender: TObject);
var
  i, j, M, N, k: Integer;
  fc1, fc2, fs, Oc, O1, O2, Om, Re_H, Im_H: Double;
  b: TArray<Double>;
begin
  N := Series1.Count;
  M := StrToIntDef(Edit9.Text, 6);
  fs := StrToFloat(Edit4.Text);
  fc1 := StrToFloat(Edit7.Text);
  fc2 := StrToFloat(Edit8.Text);
  Oc := 2 * Pi * fc1 / fs;
  O1 := 2 * Pi * fc1 / fs;
  O2 := 2 * Pi * fc2 / fs;

  SetLength(b, 2 * M + 1);
  for i := 0 to 2 * M do
  begin
    k := i - M;
    case RadioGroup1.ItemIndex of
      0:
        if k = 0 then
          b[i] := Oc / Pi
        else
          b[i] := Sin(Oc * k) / (Pi * k);
      1:
        if k = 0 then
          b[i] := 1 - Oc / Pi
        else
          b[i] := -Sin(Oc * k) / (Pi * k);
      2:
        if k = 0 then
          b[i] := (O2 - O1) / Pi
        else
          b[i] := (Sin(O2 * k) - Sin(O1 * k)) / (Pi * k);
      3:
        if k = 0 then
          b[i] := 1 - (O2 - O1) / Pi
        else
          b[i] := -(Sin(O2 * k) - Sin(O1 * k)) / (Pi * k);
    end;
  end;

  Series4.Clear;
  for j := 0 to N div 2 do
  begin
    Om := 2 * Pi * j / N;
    Re_H := 0;
    Im_H := 0;
    for i := 0 to 2 * M do
    begin
      Re_H := Re_H + b[i] * Cos(Om * i);
      Im_H := Im_H - b[i] * Sin(Om * i);
    end;
    Series4.AddXY(j * fs / N, Sqrt(Sqr(Re_H) + Sqr(Im_H)));
  end;
end;

end.
