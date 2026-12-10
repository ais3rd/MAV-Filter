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
  TextHeight = 15
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1280
    Height = 720
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'Signal Char.'
      DesignSize = (
        1272
        690)
      object Label4: TLabel
        Left = 8
        Top = 208
        Width = 68
        Height = 15
        Caption = 'Sample Rate:'
      end
      object Label5: TLabel
        Left = 8
        Top = 252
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
          Height = 25
          TabOrder = 0
          Text = '10'
          OnChange = Edit1Change
        end
        object Edit2: TEdit
          Left = 8
          Top = 86
          Width = 80
          Height = 25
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
          Height = 25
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
        Height = 25
        TabOrder = 2
        Text = '500'
      end
      object Edit5: TEdit
        Left = 8
        Top = 268
        Width = 80
        Height = 25
        TabOrder = 3
        Text = '1000'
      end
      object Button1: TButton
        Left = 8
        Top = 304
        Width = 100
        Height = 26
        Caption = 'Plot'
        TabOrder = 4
        OnClick = Button1Click
      end
      object Button2: TButton
        Left = 112
        Top = 304
        Width = 80
        Height = 26
        Caption = 'DFT'
        TabOrder = 5
        OnClick = Button2Click
      end
      object Chart1: TChart
        Left = 310
        Top = 8
        Width = 640
        Height = 300
        Legend.CheckBoxes = True
        Title.Text.Strings = (
          'Signal Inf. (Rectangular + Gaussian WN)')
        BottomAxis.Title.Caption = 'Samples [n]'
        LeftAxis.Title.Caption = 'Amp. (mV)'
        View3D = False
        View3DWalls = False
        TabOrder = 6
        Anchors = [akLeft, akTop, akRight]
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
          LinePen.Color = clBlue
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart2: TChart
        Left = 958
        Top = 8
        Width = 312
        Height = 300
        Legend.Visible = False
        Title.Text.Strings = (
          'DFT Original Sig.')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Magnitude'
        View3D = False
        View3DWalls = False
        TabOrder = 7
        Anchors = [akTop, akRight]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series3: TLineSeries
          Title = 'Ori'
          Brush.BackColor = clDefault
          LinePen.Color = clMaroon
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart3: TChart
        Left = 10
        Top = 336
        Width = 420
        Height = 350
        Legend.Visible = False
        Title.Text.Strings = (
          'TChart')
        View3D = False
        View3DWalls = False
        TabOrder = 8
        Anchors = [akLeft, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
      end
      object Chart4: TChart
        Left = 438
        Top = 336
        Width = 420
        Height = 350
        Legend.Visible = False
        Title.Text.Strings = (
          'Frequency Response H(f)')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Mag. Freq. Resp. |H(f)|'
        View3D = False
        View3DWalls = False
        TabOrder = 9
        Anchors = [akLeft, akRight, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series4: TLineSeries
          Title = 'MAV'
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
        Left = 866
        Top = 336
        Width = 404
        Height = 350
        Legend.Visible = False
        Title.Text.Strings = (
          'DFT MAV Sig.')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Magnitude'
        View3D = False
        View3DWalls = False
        TabOrder = 10
        Anchors = [akRight, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series5: TLineSeries
          Title = 'MAV'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'MAV'
      DesignSize = (
        1272
        690)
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
        Height = 25
        TabOrder = 0
        Text = '5'
      end
      object TrackBar4: TTrackBar
        Left = 8
        Top = 62
        Width = 280
        Height = 28
        Max = 40
        Position = 5
        TabOrder = 1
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
      end
      object Button4: TButton
        Left = 104
        Top = 156
        Width = 80
        Height = 26
        Caption = 'DFT'
        TabOrder = 5
      end
      object Button5: TButton
        Left = 190
        Top = 156
        Width = 110
        Height = 26
        Caption = 'Freq. Resp.'
        TabOrder = 6
      end
      object Chart6: TChart
        Left = 310
        Top = 8
        Width = 640
        Height = 300
        Legend.CheckBoxes = True
        Title.Text.Strings = (
          'Signal Inf. (Rectangular + Gaussian WN)')
        BottomAxis.Title.Caption = 'Samples [n]'
        LeftAxis.Title.Caption = 'Amp. (mV)'
        View3D = False
        View3DWalls = False
        TabOrder = 7
        Anchors = [akLeft, akTop, akRight]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series6: TLineSeries
          Title = 'Ori'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series7: TLineSeries
          Title = 'MAV'
          Brush.BackColor = clDefault
          LinePen.Color = clBlue
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart7: TChart
        Left = 958
        Top = 8
        Width = 312
        Height = 300
        Legend.Visible = False
        Title.Text.Strings = (
          'DFT Original Sig.')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Magnitude'
        View3D = False
        View3DWalls = False
        TabOrder = 8
        Anchors = [akTop, akRight]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series8: TLineSeries
          Title = 'Ori'
          Brush.BackColor = clDefault
          LinePen.Color = clMaroon
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart8: TChart
        Left = 10
        Top = 336
        Width = 420
        Height = 350
        Legend.Visible = False
        Title.Text.Strings = (
          'TChart')
        View3D = False
        View3DWalls = False
        TabOrder = 9
        Anchors = [akLeft, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
      end
      object Chart9: TChart
        Left = 438
        Top = 336
        Width = 420
        Height = 350
        Legend.Visible = False
        Title.Text.Strings = (
          'Frequency Response H(f)')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Mag. Freq. Resp. |H(f)|'
        View3D = False
        View3DWalls = False
        TabOrder = 10
        Anchors = [akLeft, akRight, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series9: TLineSeries
          Title = 'MAV'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart10: TChart
        Left = 866
        Top = 336
        Width = 404
        Height = 350
        Legend.Visible = False
        Title.Text.Strings = (
          'DFT MAV Sig.')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Magnitude'
        View3D = False
        View3DWalls = False
        TabOrder = 11
        Anchors = [akRight, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series10: TLineSeries
          Title = 'MAV'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = 'Filter'
      DesignSize = (
        1272
        690)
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
        Height = 25
        TabOrder = 1
        Text = '20'
      end
      object Edit8: TEdit
        Left = 128
        Top = 76
        Width = 70
        Height = 25
        TabOrder = 2
        Text = '50'
      end
      object Edit9: TEdit
        Left = 128
        Top = 122
        Width = 50
        Height = 25
        TabOrder = 3
        Text = '6'
      end
      object UpDown1: TUpDown
        Left = 178
        Top = 122
        Width = 16
        Height = 24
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
      end
      object Button7: TButton
        Left = 104
        Top = 156
        Width = 80
        Height = 26
        Caption = 'DFT'
        TabOrder = 6
      end
      object Button8: TButton
        Left = 190
        Top = 156
        Width = 110
        Height = 26
        Caption = 'Freq. Resp.'
        TabOrder = 7
      end
      object Chart11: TChart
        Left = 310
        Top = 8
        Width = 640
        Height = 300
        Legend.CheckBoxes = True
        Title.Text.Strings = (
          'Signal Inf. (Rectangular + Gaussian WN)')
        BottomAxis.Title.Caption = 'Samples [n]'
        LeftAxis.Title.Caption = 'Amp. (mV)'
        View3D = False
        View3DWalls = False
        TabOrder = 8
        Anchors = [akLeft, akTop, akRight]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series11: TLineSeries
          Title = 'Ori'
          Brush.BackColor = clDefault
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series12: TLineSeries
          Title = 'MAV'
          Brush.BackColor = clDefault
          LinePen.Color = clBlue
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series13: TLineSeries
          Title = 'Fourier'
          Brush.BackColor = clDefault
          LinePen.Color = clGreen
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart12: TChart
        Left = 958
        Top = 8
        Width = 312
        Height = 300
        Legend.Visible = False
        Title.Text.Strings = (
          'DFT Original Sig.')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Magnitude'
        View3D = False
        View3DWalls = False
        TabOrder = 9
        Anchors = [akTop, akRight]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series14: TLineSeries
          Title = 'Ori'
          Brush.BackColor = clDefault
          LinePen.Color = clMaroon
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart13: TChart
        Left = 10
        Top = 336
        Width = 420
        Height = 350
        Legend.Visible = False
        Title.Text.Strings = (
          'h[n]')
        View3D = False
        View3DWalls = False
        TabOrder = 10
        Anchors = [akLeft, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series15: TBarSeries
          Marks.Visible = False
          Marks.OnTop = True
          Title = 'h[n]'
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Bar'
          YValues.Order = loNone
        end
      end
      object Chart14: TChart
        Left = 438
        Top = 336
        Width = 420
        Height = 350
        Legend.CheckBoxes = True
        Title.Text.Strings = (
          'Frequency Response H(f)')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Mag. Freq. Resp. |H(f)|'
        View3D = False
        View3DWalls = False
        TabOrder = 11
        Anchors = [akLeft, akRight, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series16: TLineSeries
          Title = 'MAV'
          Brush.BackColor = clDefault
          LinePen.Color = clBlue
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
        object Series17: TLineSeries
          Title = 'Fourier'
          Brush.BackColor = clDefault
          LinePen.Color = clGreen
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
      object Chart15: TChart
        Left = 866
        Top = 336
        Width = 404
        Height = 350
        Legend.Visible = False
        Title.Text.Strings = (
          'DFT Filter')
        BottomAxis.Title.Caption = 'Freq (Hz)'
        LeftAxis.Title.Caption = 'Magnitude'
        View3D = False
        View3DWalls = False
        TabOrder = 12
        Anchors = [akRight, akBottom]
        DefaultCanvas = 'TGDIPlusCanvas'
        PrintMargins = (
          15
          25
          15
          25)
        ColorPaletteIndex = 13
        object Series18: TLineSeries
          Title = 'MAV'
          Brush.BackColor = clDefault
          LinePen.Color = clMaroon
          Pointer.InflateMargins = True
          Pointer.Style = psRectangle
          XValues.Name = 'X'
          XValues.Order = loAscending
          YValues.Name = 'Y'
          YValues.Order = loNone
        end
      end
    end
  end
end
