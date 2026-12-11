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
    Series7: TLineSeries;
    Chart2: TChart;
    Series3: TBarSeries;
    Chart3: TChart;
    Series6: TBarSeries;
    Chart4: TChart;
    Series4: TLineSeries;
    Series8: TLineSeries;
    Chart5: TChart;
    Series5: TBarSeries;
    Button9: TButton;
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
    procedure Button9Click(Sender: TObject);
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  Randomize; // seed the RNG for the Gaussian white noise u1, u2
  Chart4.Legend.Visible := False; // MAV/Fourier legend only on the Filter tab
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  i, k, M, N: Integer;                  // i = n (sample index), k = harmonic index, M = highest harmonic, N = number of samples
  A, f, sigma, fs, u1, u2, x: Double;   // A = amplitude, f = signal frequency (Hz), sigma = WN std dev, fs = sampling frequency (Hz), u1/u2 = uniform randoms, x = x[n]
begin
  A := StrToFloat(Edit1.Text);
  f := StrToFloat(Edit2.Text);
  sigma := StrToFloat(Edit3.Text);
  fs := StrToFloat(Edit4.Text);
  N := StrToInt(Edit5.Text);

  Series1.Clear;
  Series2.Clear;
  // x(t) = (4A/pi) * ( sin(2*pi*f*t) + (1/3)sin(6*pi*f*t) + (1/5)sin(10*pi*f*t) + ... )
  M := Trunc(fs / (2 * f)); // highest odd harmonic below Nyquist
  if M > 15 then M := 15;   // finite truncation (edges stay rounded)
  if M < 1 then M := 1;

  // sum odd harmonics k = 1, 3, 5, ... with coefficient 1/k, then scale by 4A/pi
  for i := 0 to N - 1 do
  begin
    x := 0;
    k := 1;
    while k <= M do
    begin
      x := x + Sin(2 * Pi * k * f * i / fs) / k;
      k := k + 2;
    end;
    x := x * 4 * A / Pi;

    if CheckBox1.Checked then
    begin
      // w[n] via Box-Muller: w = sigma * sqrt(-2*ln(u1)) * cos(2*pi*u2)
      u1 := 1 - Random;
      u2 := Random;
      x := x + sigma * Sqrt(-2 * Ln(u1)) * Cos(2 * Pi * u2);
    end;

    Series1.AddXY(i, x);
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  k, i, N: Integer;          // k = frequency bin, i = n (sample index), N = number of samples
  fs, Re, Im, Mag: Double;   // fs = sampling frequency (Hz), Re/Im = real/imag of X[k], Mag = scaled |X[k]|
begin
  N := Series1.Count;
  fs := StrToFloat(Edit4.Text);

  Series3.Clear;
  // DFT: X[k] = sum_{i=0}^{N-1} x[n] * e^(-j*2*pi*k*i/N),  k = 0..N div 2
  for k := 0 to N div 2 do
  begin
    Re := 0;
    Im := 0;
    for i := 0 to N - 1 do
    begin
      Re := Re + Series1.YValue[i] * Cos(2 * Pi * k * i / N);
      Im := Im - Series1.YValue[i] * Sin(2 * Pi * k * i / N);
    end;

    // |X[k]| / N at DC and Nyquist, |X[k]| / (N/2) otherwise
    if (k = 0) or (k = (N div 2)) then
      Mag := Sqrt(Sqr(Re) + Sqr(Im)) / N
    else
      Mag := Sqrt(Sqr(Re) + Sqr(Im)) / (N / 2);

    Series3.AddXY(k * fs / N, Mag);
  end;
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin
  Edit1.Text := IntToStr(TrackBar1.Position); // slider -> A (amplitude)
end;

procedure TForm1.TrackBar2Change(Sender: TObject);
begin
  Edit2.Text := IntToStr(TrackBar2.Position); // slider -> f (signal frequency)
end;

procedure TForm1.TrackBar3Change(Sender: TObject);
begin
  Edit3.Text := IntToStr(TrackBar3.Position); // slider -> sigma (WN std dev)
end;

procedure TForm1.Edit1Change(Sender: TObject);
begin
  TrackBar1.Position := StrToIntDef(Edit1.Text, TrackBar1.Position); // A -> slider
end;

procedure TForm1.Edit2Change(Sender: TObject);
begin
  TrackBar2.Position := StrToIntDef(Edit2.Text, TrackBar2.Position); // f -> slider
end;

procedure TForm1.Edit3Change(Sender: TObject);
begin
  TrackBar3.Position := StrToIntDef(Edit3.Text, TrackBar3.Position); // sigma -> slider
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  i, j, M, N: Integer;            // i = n (sample index), j = summation index, M = window length, N = number of samples
  sum: Double;                    // sum = summation accumulator (Sigma)
  x, y1, y2: TArray<Double>;      // x[n] = input, y1[n] = forward MAV, y2[n] = backward MAV
begin
  N := Series1.Count;
  M := StrToInt(Edit6.Text);

  SetLength(x, N);
  SetLength(y1, N);
  SetLength(y2, N);

  for i := 0 to N - 1 do
    x[i] := Series1.YValue[i];

  // Forward MAV: y1[n] = (1/M) * sum_{j=0}^{M-1} x[n-j]
  for i := 0 to N - 1 do
  begin
    sum := 0;
    for j := 0 to M - 1 do
      if i - j >= 0 then
        sum := sum + x[i - j];
    y1[i] := sum / M;
  end;

  // Backward MAV: y2[n] = (1/M) * sum_{j=0}^{M-1} y1[n+j]
  for i := 0 to N - 1 do
  begin
    sum := 0;
    for j := 0 to M - 1 do
      if i + j <= N - 1 then
        sum := sum + y1[i + j];
    y2[i] := sum / M;
  end;

  Series1.Clear;
  Series2.Clear;
  for i := 0 to N - 1 do
  begin
    Series1.AddXY(i, x[i]);
    if RadioButton2.Checked then
      Series2.AddXY(i, y2[i])
    else
      Series2.AddXY(i, y1[i]);
  end;
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  k, i, N: Integer;          // k = frequency bin, i = n (sample index), N = number of samples
  fs, Re, Im, Mag: Double;   // fs = sampling frequency (Hz), Re/Im = real/imag of X[k], Mag = scaled |X[k]|
begin
  N := Series1.Count;
  fs := StrToFloat(Edit4.Text);

  Series3.Clear;
  Series5.Clear;
  for k := 0 to N div 2 do
  begin
    // X[k] of the original signal x[n] -> Series3
    Re := 0;
    Im := 0;
    for i := 0 to N - 1 do
    begin
      Re := Re + Series1.YValue[i] * Cos(2 * Pi * k * i / N);
      Im := Im - Series1.YValue[i] * Sin(2 * Pi * k * i / N);
    end;
    if (k = 0) or (k = (N div 2)) then
      Mag := Sqrt(Sqr(Re) + Sqr(Im)) / N
    else
      Mag := Sqrt(Sqr(Re) + Sqr(Im)) / (N / 2);
    Series3.AddXY(k * fs / N, Mag);

    // X[k] of the MAV signal y[n] (Series2) -> Series5
    Re := 0;
    Im := 0;
    for i := 0 to N - 1 do
    begin
      Re := Re + Series2.YValue[i] * Cos(2 * Pi * k * i / N);
      Im := Im - Series2.YValue[i] * Sin(2 * Pi * k * i / N);
    end;
    if (k = 0) or (k = (N div 2)) then
      Mag := Sqrt(Sqr(Re) + Sqr(Im)) / N
    else
      Mag := Sqrt(Sqr(Re) + Sqr(Im)) / (N / 2);
    Series5.AddXY(k * fs / N, Mag);
  end;
end;

procedure TForm1.Button5Click(Sender: TObject);
var
  k, M, N: Integer;     // k = frequency bin, M = window length, N = number of samples
  fs, f, H: Double;      // fs = sampling frequency (Hz), f = bin frequency (Hz), H = |H(f)|
begin
  N := Series1.Count;
  fs := StrToFloat(Edit4.Text);
  M := StrToInt(Edit6.Text);

  Series8.Active := True; // MAV curve (blue) on the shared frequency-response chart
  Series8.Clear;
  // H(f) = sin(pi*f*M/fs) / (M*sin(pi*f/fs)),  with H(0) = 1
  for k := 0 to N div 2 do
  begin
    f := k * fs / N;
    if f = 0 then
      H := 1
    else
      H := Sin(Pi * f * M / fs) / (M * Sin(Pi * f / fs));
    Series8.AddXY(f, Abs(H));
  end;
end;

procedure TForm1.Edit6Change(Sender: TObject);
begin
  TrackBar4.Position := StrToIntDef(Edit6.Text, TrackBar4.Position); // M (window length) -> slider
end;

procedure TForm1.TrackBar4Change(Sender: TObject);
begin
  Edit6.Text := IntToStr(TrackBar4.Position); // slider -> M (window length)
end;

procedure TForm1.PageControl1Change(Sender: TObject);
begin
  // Chart1: MAV only on the MAV tab, Fourier only on the Filter tab
  Series2.Active := PageControl1.ActivePage = TabSheet2;
  Series7.Active := PageControl1.ActivePage = TabSheet3;
  // Chart4: show the MAV/Fourier legend only on the Filter tab
  Chart4.Legend.Visible := PageControl1.ActivePage = TabSheet3;
  if PageControl1.ActivePage = TabSheet3 then
  begin
    Chart3.Title.Text.Text := 'h[n]';
    Chart3.BottomAxis.Title.Caption := '';
    Chart3.LeftAxis.Title.Caption := '';
    Chart4.Title.Text.Text := 'Frequency Response H(f)';
    Chart4.LeftAxis.Title.Caption := 'Mag. Freq. Resp. |H(f)|';
    Chart5.Title.Text.Text := 'DFT Filter';
  end
  else if PageControl1.ActivePage = TabSheet2 then
  begin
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
  i, j, M, N, k: Integer;                                  // i = coefficient index 0..2M, j = convolution index, M = half filter length (order 2M+1), N = number of samples, k = i-M (h index -M..M)
  fs, fc1, fc2, OmegaC, OmegaL, OmegaH, sum: Double;      // fs = sampling freq (Hz), fc = cutoff freq (Hz), Omega = normalized cutoff (rad), sum = Sigma accumulator
  b, x, y: TArray<Double>;                                 // b[i] = causal coeff b_i = h(i-M), x[n] = input, y[n] = output
begin
  N := Series1.Count;
  M := StrToIntDef(Edit9.Text, 6);
  fs := StrToFloat(Edit4.Text);
  fc1 := StrToFloat(Edit7.Text);
  fc2 := StrToFloat(Edit8.Text);
  OmegaC := 2 * Pi * fc1 / fs; // OmegaC = 2*pi*fc1/fs
  OmegaL := 2 * Pi * fc1 / fs; // OmegaL = 2*pi*fc1/fs
  OmegaH := 2 * Pi * fc2 / fs; // OmegaH = 2*pi*fc2/fs

  // Step 2: ideal h(k) for k = -M..M, stored causally as b[i] = h(i-M)
  SetLength(b, 2 * M + 1);
  for i := 0 to 2 * M do
  begin
    k := i - M;
    case RadioGroup1.ItemIndex of
      0: // LPF: h(0)=OmegaC/pi, h(k)=sin(OmegaC*k)/(pi*k)
        if k = 0 then
          b[i] := OmegaC / Pi
        else
          b[i] := Sin(OmegaC * k) / (Pi * k);
      1: // HPF: h(0)=1-OmegaC/pi, h(k)=-sin(OmegaC*k)/(pi*k)
        if k = 0 then
          b[i] := 1 - OmegaC / Pi
        else
          b[i] := -Sin(OmegaC * k) / (Pi * k);
      2: // BPF: h(0)=(OmegaH-OmegaL)/pi, h(k)=(sin(OmegaH*k)-sin(OmegaL*k))/(pi*k)
        if k = 0 then
          b[i] := (OmegaH - OmegaL) / Pi
        else
          b[i] := (Sin(OmegaH * k) - Sin(OmegaL * k)) / (Pi * k);
      3: // BSF: h(0)=1-(OmegaH-OmegaL)/pi, h(k)=-(sin(OmegaH*k)-sin(OmegaL*k))/(pi*k)
        if k = 0 then
          b[i] := 1 - (OmegaH - OmegaL) / Pi
        else
          b[i] := -(Sin(OmegaH * k) - Sin(OmegaL * k)) / (Pi * k);
    end;
  end;

  SetLength(x, N);
  SetLength(y, N);
  for i := 0 to N - 1 do
    x[i] := Series1.YValue[i];

  // Step 4: y[n] = sum_{i=0}^{2M} b_i * x[n-i]  (x[n-i]=0 when n-i<0)
  for i := 0 to N - 1 do
  begin
    sum := 0;
    for j := 0 to 2 * M do
      if i - j >= 0 then
        sum := sum + b[j] * x[i - j];
    y[i] := sum;
  end;

  Series1.Clear;
  Series7.Clear;
  Series6.Clear;
  for i := 0 to N - 1 do
  begin
    Series1.AddXY(i, x[i]);
    Series7.AddXY(i, y[i]);
  end;
  // h[n] chart: x = i-M, y = b[i] = h(i-M)
  for i := 0 to 2 * M do
    Series6.AddXY(i - M, b[i]);
end;

procedure TForm1.Button7Click(Sender: TObject);
var
  k, i, N: Integer;          // k = frequency bin, i = n (sample index), N = number of samples
  fs, Re, Im, Mag: Double;   // fs = sampling frequency (Hz), Re/Im = real/imag of X[k], Mag = scaled |X[k]|
begin
  N := Series7.Count;
  fs := StrToFloat(Edit4.Text);

  Series5.Clear;
  // DFT of the filtered signal y[n] (Series7): X[k] = sum y[n]*e^(-j*2*pi*k*i/N)
  for k := 0 to N div 2 do
  begin
    Re := 0;
    Im := 0;
    for i := 0 to N - 1 do
    begin
      Re := Re + Series7.YValue[i] * Cos(2 * Pi * k * i / N);
      Im := Im - Series7.YValue[i] * Sin(2 * Pi * k * i / N);
    end;
    if (k = 0) or (k = (N div 2)) then
      Mag := Sqrt(Sqr(Re) + Sqr(Im)) / N
    else
      Mag := Sqrt(Sqr(Re) + Sqr(Im)) / (N / 2);
    Series5.AddXY(k * fs / N, Mag);
  end;
end;

procedure TForm1.Button8Click(Sender: TObject);
var
  i, j, M, N, k: Integer;                              // i = coefficient index 0..2M, j = frequency bin, M = half filter length, N = number of samples, k = i-M
  fs, fc1, fc2, OmegaC, OmegaL, OmegaH, Omega, Re, Im: Double; // fs = sampling freq (Hz), fc = cutoff (Hz), Omega = normalized cutoff (rad), Re/Im = H(e^jOmega) parts
  b: TArray<Double>;                                   // b[i] = causal coeff b_i = h(i-M)
begin
  N := Series1.Count;
  M := StrToIntDef(Edit9.Text, 6);
  fs := StrToFloat(Edit4.Text);
  fc1 := StrToFloat(Edit7.Text);
  fc2 := StrToFloat(Edit8.Text);
  OmegaC := 2 * Pi * fc1 / fs; // OmegaC = 2*pi*fc1/fs
  OmegaL := 2 * Pi * fc1 / fs; // OmegaL = 2*pi*fc1/fs
  OmegaH := 2 * Pi * fc2 / fs; // OmegaH = 2*pi*fc2/fs

  // Step 2: h(k) -> causal b_i (same coefficients used by y[n])
  SetLength(b, 2 * M + 1);
  for i := 0 to 2 * M do
  begin
    k := i - M;
    case RadioGroup1.ItemIndex of
      0: // LPF
        if k = 0 then
          b[i] := OmegaC / Pi
        else
          b[i] := Sin(OmegaC * k) / (Pi * k);
      1: // HPF
        if k = 0 then
          b[i] := 1 - OmegaC / Pi
        else
          b[i] := -Sin(OmegaC * k) / (Pi * k);
      2: // BPF
        if k = 0 then
          b[i] := (OmegaH - OmegaL) / Pi
        else
          b[i] := (Sin(OmegaH * k) - Sin(OmegaL * k)) / (Pi * k);
      3: // BSF
        if k = 0 then
          b[i] := 1 - (OmegaH - OmegaL) / Pi
        else
          b[i] := -(Sin(OmegaH * k) - Sin(OmegaL * k)) / (Pi * k);
    end;
  end;

  // Step 3: H(e^jOmega) = sum_{i=0}^{2M} b_i*e^(-j*Omega*i); |H| = sqrt(Re^2+Im^2)
  Series4.Clear;
  for j := 0 to N div 2 do
  begin
    Omega := 2 * Pi * j / N;
    Re := 0;
    Im := 0;
    for i := 0 to 2 * M do
    begin
      Re := Re + b[i] * Cos(Omega * i);
      Im := Im - b[i] * Sin(Omega * i);
    end;
    Series4.AddXY(j * fs / N, Sqrt(Sqr(Re) + Sqr(Im)));
  end;
end;

procedure TForm1.Button9Click(Sender: TObject);
var
  i, col: Integer;        // i = row index, col = 1 -> mV1, 2 -> mV2
  f: TArray<string>;      // row fields: f[0] = time, f[1] = mV1, f[2] = mV2
  lines: TStringList;     // the whole dataset3.txt
begin
  col := 1;               // 1 = mV1, 2 = mV2  <-- change this to switch lead
  lines := TStringList.Create;
  lines.LoadFromFile('D:\20-projects\Delphi\MAV-Filter\dataset3.txt'); // fixed path, no dialog
  Series1.Clear;
  for i := 0 to lines.Count - 1 do
  begin
    f := lines[i].Split([';']);
    Series1.AddXY(StrToFloat(f[0]), StrToFloat(f[col]));
  end;
  lines.Free;
end;

end.
