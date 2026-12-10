unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, System.Math, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls,
  VclTee.TeeGDIPlus, VCLTee.TeEngine, VCLTee.TeeProcs, VCLTee.Chart, VCLTee.Series;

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
    Chart1: TChart;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Chart2: TChart;
    Series3: TLineSeries;
    Chart3: TChart;
    Chart4: TChart;
    Series4: TLineSeries;
    Chart5: TChart;
    Series5: TLineSeries;
    TabSheet2: TTabSheet;
    Label6: TLabel;
    Edit6: TEdit;
    TrackBar4: TTrackBar;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Chart6: TChart;
    Series6: TLineSeries;
    Series7: TLineSeries;
    Chart7: TChart;
    Series8: TLineSeries;
    Chart8: TChart;
    Chart9: TChart;
    Series9: TLineSeries;
    Chart10: TChart;
    Series10: TLineSeries;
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
    Chart11: TChart;
    Series11: TLineSeries;
    Series12: TLineSeries;
    Series13: TLineSeries;
    Chart12: TChart;
    Series14: TLineSeries;
    Chart13: TChart;
    Series15: TBarSeries;
    Chart14: TChart;
    Series16: TLineSeries;
    Series17: TLineSeries;
    Chart15: TChart;
    Series18: TLineSeries;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure TrackBar2Change(Sender: TObject);
    procedure TrackBar3Change(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    procedure Edit3Change(Sender: TObject);
  private
    FSignal: TArray<Double>;
    FSampleRate: Double;
    FSampleCount: Integer;
    function GenerateSignal: Boolean;
    procedure PlotSignal;
    procedure PlotDFT;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  Randomize;
end;

function TForm1.GenerateSignal: Boolean;
var
  n: Integer;
  A, f, sigma, u1, u2: Double;
begin
  Result := False;

  A := StrToFloat(Edit1.Text);
  f := StrToFloat(Edit2.Text);
  sigma := StrToFloat(Edit3.Text);
  FSampleRate := StrToFloat(Edit4.Text);
  FSampleCount := StrToInt(Edit5.Text);

  if FSampleRate <= 0 then
  begin
    ShowMessage('Sample rate must be greater than 0.');
    Exit;
  end;

  if FSampleCount < 2 then
  begin
    ShowMessage('Sample count must be at least 2.');
    Exit;
  end;

  if f <= 0 then
  begin
    ShowMessage('Frequency must be greater than 0.');
    Exit;
  end;

  if sigma < 0 then
  begin
    ShowMessage('Standard deviation must not be negative.');
    Exit;
  end;

  SetLength(FSignal, FSampleCount);
  for n := 0 to FSampleCount - 1 do
  begin
    FSignal[n] := A * Sign(Sin(2 * Pi * f * n / FSampleRate));

    if CheckBox1.Checked then
    begin
      u1 := 1 - Random;
      u2 := Random;
      FSignal[n] := FSignal[n] + sigma * Sqrt(-2 * Ln(u1)) * Cos(2 * Pi * u2);
    end;
  end;

  Result := True;
end;

procedure TForm1.PlotSignal;
var
  n: Integer;
begin
  Series1.Clear;
  for n := 0 to FSampleCount - 1 do
    Series1.AddXY(n, FSignal[n]);
end;

procedure TForm1.PlotDFT;
var
  k, n: Integer;
  Re_Xk, Im_Xk, Mag: Double;
begin
  Series3.Clear;

  for k := 0 to FSampleCount div 2 do
  begin
    Re_Xk := 0;
    Im_Xk := 0;

    for n := 0 to FSampleCount - 1 do
    begin
      Re_Xk := Re_Xk + FSignal[n] * Cos(2 * Pi * k * n / FSampleCount);
      Im_Xk := Im_Xk - FSignal[n] * Sin(2 * Pi * k * n / FSampleCount);
    end;

    if (k = 0) or (k = (FSampleCount div 2)) then
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / FSampleCount
    else
      Mag := Sqrt(Sqr(Re_Xk) + Sqr(Im_Xk)) / (FSampleCount / 2);

    Series3.AddXY(k * FSampleRate / FSampleCount, Mag);
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  if GenerateSignal then
    PlotSignal;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  if GenerateSignal then
    PlotDFT;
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

end.
