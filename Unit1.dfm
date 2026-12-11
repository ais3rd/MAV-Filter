object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 720
  ClientWidth = 1280
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  WindowState = wsMaximized
  OnCreate = FormCreate
  DesignSize = (
    1280
    720)
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 320
    Height = 377
    ActivePage = TabSheet1
    TabOrder = 0
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = 'Signal Char.'
      object Label4: TLabel
        Left = 8
        Top = 208
        Width = 68
        Height = 15
        Caption = 'Sample Rate:'
      end
      object Label5: TLabel
        Left = 112
        Top = 208
        Width = 78
        Height = 15
        Caption = 'Sample Count:'
      end
      object GroupBox1: TGroupBox
        Left = 8
        Top = 8
        Width = 140
        Height = 190
        Caption = 'Signal x[n]'
        TabOrder = 0
        object Label1: TLabel
          Left = 8
          Top = 20
          Width = 26
          Height = 15
          Caption = 'Amp'
        end
        object Label2: TLabel
          Left = 8
          Top = 68
          Width = 23
          Height = 15
          Caption = 'Freq'
        end
        object Edit1: TEdit
          Left = 8
          Top = 38
          Width = 80
          Height = 23
          TabOrder = 0
          Text = '10'
          OnChange = Edit1Change
        end
        object Edit2: TEdit
          Left = 8
          Top = 86
          Width = 80
          Height = 23
          TabOrder = 1
          Text = '2'
          OnChange = Edit2Change
        end
        object TrackBar1: TTrackBar
          Left = 8
          Top = 116
          Width = 120
          Height = 28
          Max = 20
          Position = 10
          TabOrder = 2
          OnChange = TrackBar1Change
        end
        object TrackBar2: TTrackBar
          Left = 8
          Top = 146
          Width = 120
          Height = 28
          Position = 2
          TabOrder = 3
          OnChange = TrackBar2Change
        end
      end
      object GroupBox2: TGroupBox
        Left = 152
        Top = 8
        Width = 140
        Height = 190
        Caption = 'Gaussian WN'
        TabOrder = 1
        object Label3: TLabel
          Left = 8
          Top = 20
          Width = 46
          Height = 15
          Caption = 'Std. Dev.'
        end
        object Edit3: TEdit
          Left = 8
          Top = 38
          Width = 64
          Height = 23
          TabOrder = 0
          Text = '1'
          OnChange = Edit3Change
        end
        object CheckBox1: TCheckBox
          Left = 8
          Top = 68
          Width = 60
          Height = 17
          Caption = 'On'
          Checked = True
          State = cbChecked
          TabOrder = 1
        end
        object TrackBar3: TTrackBar
          Left = 8
          Top = 96
          Width = 120
          Height = 28
          Position = 1
          TabOrder = 2
          OnChange = TrackBar3Change
        end
      end
      object Edit4: TEdit
        Left = 8
        Top = 224
        Width = 80
        Height = 23
        TabOrder = 2
        Text = '200'
      end
      object Edit5: TEdit
        Left = 112
        Top = 224
        Width = 80
        Height = 23
        TabOrder = 3
        Text = '200'
      end
      object Button1: TButton
        Left = 3
        Top = 271
        Width = 100
        Height = 26
        Caption = 'Plot'
        TabOrder = 4
        OnClick = Button1Click
      end
      object Button2: TButton
        Left = 109
        Top = 271
        Width = 80
        Height = 26
        Caption = 'DFT'
        TabOrder = 5
        OnClick = Button2Click
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'MAV'
      object Label6: TLabel
        Left = 8
        Top = 12
        Width = 62
        Height = 15
        Caption = 'Filter Order:'
      end
      object Edit6: TEdit
        Left = 8
        Top = 30
        Width = 80
        Height = 23
        TabOrder = 0
        Text = '5'
        OnChange = Edit6Change
      end
      object TrackBar4: TTrackBar
        Left = 8
        Top = 62
        Width = 280
        Height = 28
        Max = 40
        Position = 5
        TabOrder = 1
        OnChange = TrackBar4Change
      end
      object RadioButton1: TRadioButton
        Left = 12
        Top = 100
        Width = 80
        Height = 17
        Caption = 'Forward'
        Checked = True
        TabOrder = 2
        TabStop = True
      end
      object RadioButton2: TRadioButton
        Left = 12
        Top = 124
        Width = 80
        Height = 17
        Caption = 'Backward'
        TabOrder = 3
      end
      object Button3: TButton
        Left = 8
        Top = 156
        Width = 90
        Height = 26
        Caption = 'y[n]'
        TabOrder = 4
        OnClick = Button3Click
      end
      object Button4: TButton
        Left = 104
        Top = 156
        Width = 80
        Height = 26
        Caption = 'DFT'
        TabOrder = 5
        OnClick = Button4Click
      end
      object Button5: TButton
        Left = 190
        Top = 156
        Width = 110
        Height = 26
        Caption = 'Freq. Resp.'
        TabOrder = 6
        OnClick = Button5Click
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Filter'
      object Label7: TLabel
        Left = 128
        Top = 12
        Width = 47
        Height = 15
        Caption = 'fc 1 (Hz):'
      end
      object Label8: TLabel
        Left = 128
        Top = 58
        Width = 47
        Height = 15
        Caption = 'fc 2 (Hz):'
      end
      object Label9: TLabel
        Left = 128
        Top = 104
        Width = 51
        Height = 15
        Caption = 'Tap Filter:'
      end
      object RadioGroup1: TRadioGroup
        Left = 8
        Top = 8
        Width = 110
        Height = 120
        Caption = 'Filter Type'
        ItemIndex = 0
        Items.Strings = (
          'LPF'
          'HPF'
          'BPF'
          'BSF')
        TabOrder = 0
      end
      object Edit7: TEdit
        Left = 128
        Top = 30
        Width = 70
        Height = 23
        TabOrder = 1
        Text = '20'
      end
      object Edit8: TEdit
        Left = 128
        Top = 76
        Width = 70
        Height = 23
        TabOrder = 2
        Text = '50'
      end
      object Edit9: TEdit
        Left = 128
        Top = 122
        Width = 50
        Height = 23
        TabOrder = 3
        Text = '6'
      end
      object UpDown1: TUpDown
        Left = 178
        Top = 122
        Width = 16
        Height = 23
        Associate = Edit9
        Min = 1
        Max = 64
        Position = 6
        TabOrder = 4
      end
      object Button6: TButton
        Left = 8
        Top = 156
        Width = 90
        Height = 26
        Caption = 'y[n]'
        TabOrder = 5
        OnClick = Button6Click
      end
      object Button7: TButton
        Left = 104
        Top = 156
        Width = 80
        Height = 26
        Caption = 'DFT'
        TabOrder = 6
        OnClick = Button7Click
      end
      object Button8: TButton
        Left = 190
        Top = 156
        Width = 110
        Height = 26
        Caption = 'Freq. Resp.'
        TabOrder = 7
        OnClick = Button8Click
      end
      object Button9: TButton
        Left = 8
        Top = 216
        Width = 75
        Height = 25
        Caption = 'Plot ECG'
        TabOrder = 8
        OnClick = Button9Click
      end
    end
  end
  object Chart1: TChart
    Left = 320
    Top = 0
    Width = 641
    Height = 377
    Legend.CheckBoxes = True
    Title.Text.Strings = (
      'Signal Inf. (Rectangular + Gaussian WN)')
    BottomAxis.Title.Caption = 'Samples [n]'
    LeftAxis.Title.Caption = 'Amp. (mV)'
    View3D = False
    View3DWalls = False
    TabOrder = 1
    DefaultCanvas = 'TGDIPlusCanvas'
    PrintMargins = (
      15
      25
      15
      25)
    ColorPaletteIndex = 13
    object Series1: TLineSeries
      Title = 'Ori'
      Brush.BackColor = clDefault
      LinePen.Color = clBlue
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series2: TLineSeries
      Title = 'MAV'
      Brush.BackColor = clDefault
      LinePen.Color = clOrange
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series7: TLineSeries
      Active = False
      Title = 'Fourier'
      Brush.BackColor = clDefault
      LinePen.Color = clRed
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object Chart2: TChart
    Left = 960
    Top = 0
    Width = 320
    Height = 377
    Legend.Visible = False
    Title.Text.Strings = (
      'DFT Original Sig.')
    BottomAxis.Title.Caption = 'Freq (Hz)'
    LeftAxis.Title.Caption = 'Magnitude'
    View3D = False
    View3DWalls = False
    TabOrder = 2
    DefaultCanvas = 'TGDIPlusCanvas'
    PrintMargins = (
      15
      25
      15
      25)
    ColorPaletteIndex = 13
    object Series3: TBarSeries
      Marks.Visible = False
      Marks.OnTop = True
      Title = 'Series3'
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
  object Chart3: TChart
    Left = 0
    Top = 383
    Width = 422
    Height = 337
    Legend.Visible = False
    Title.Text.Strings = (
      'TChart')
    View3D = False
    View3DWalls = False
    TabOrder = 3
    Anchors = [akLeft, akTop, akBottom]
    ExplicitHeight = 320
    DefaultCanvas = 'TGDIPlusCanvas'
    ColorPaletteIndex = 13
    object Series6: TBarSeries
      Marks.Visible = False
      Marks.OnTop = True
      Title = 'Series6'
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
  object Chart4: TChart
    Left = 424
    Top = 383
    Width = 537
    Height = 337
    Legend.CheckBoxes = True
    Title.Text.Strings = (
      'Frequency Response H(f)')
    BottomAxis.Title.Caption = 'Freq (Hz)'
    LeftAxis.Title.Caption = 'Mag. Freq. Resp. |H(f)|'
    View3D = False
    View3DWalls = False
    TabOrder = 4
    Anchors = [akLeft, akTop, akRight, akBottom]
    ExplicitWidth = 531
    ExplicitHeight = 320
    DefaultCanvas = 'TGDIPlusCanvas'
    PrintMargins = (
      15
      25
      15
      25)
    ColorPaletteIndex = 13
    object Series8: TLineSeries
      Active = False
      Title = 'MAV'
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
    object Series4: TLineSeries
      Title = 'Fourier'
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
    end
  end
  object Chart5: TChart
    Left = 960
    Top = 383
    Width = 320
    Height = 337
    Legend.Visible = False
    Title.Text.Strings = (
      'DFT MAV Sig.')
    BottomAxis.Title.Caption = 'Freq (Hz)'
    LeftAxis.Title.Caption = 'Magnitude'
    View3D = False
    View3DWalls = False
    TabOrder = 5
    Anchors = [akTop, akRight, akBottom]
    ExplicitLeft = 954
    ExplicitHeight = 320
    DefaultCanvas = 'TGDIPlusCanvas'
    PrintMargins = (
      15
      25
      15
      25)
    ColorPaletteIndex = 13
    object Series5: TBarSeries
      Marks.Visible = False
      Marks.OnTop = True
      Title = 'Series5'
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Bar'
      YValues.Order = loNone
    end
  end
end
