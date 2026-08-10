object frmPrincipal: TfrmPrincipal
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Simula'#231#227'o da Minhoca'
  ClientHeight = 481
  ClientWidth = 364
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnlMain: TPanel
    Left = 0
    Top = 0
    Width = 364
    Height = 481
    Align = alClient
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 0
    ExplicitLeft = 392
    ExplicitTop = 296
    ExplicitWidth = 185
    ExplicitHeight = 41
    object btnIniciar: TButton
      Left = 88
      Top = 208
      Width = 185
      Height = 25
      Caption = 'Iniciar simula'#231#227'o'
      TabOrder = 0
      OnClick = btnIniciarClick
    end
    object gbDados: TGroupBox
      Left = 8
      Top = 17
      Width = 337
      Height = 160
      Caption = 'Dados da Simula'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object lblProfundidade: TLabel
        Left = 46
        Top = 56
        Width = 132
        Height = 15
        Caption = 'Profundidade do buraco:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblSubida: TLabel
        Left = 69
        Top = 85
        Width = 109
        Height = 15
        Caption = 'Subida por tentativa:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblQueda: TLabel
        Left = 74
        Top = 114
        Width = 104
        Height = 15
        Caption = 'Queda ap'#243's subida:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 219
        Top = 56
        Width = 17
        Height = 15
        Caption = 'cm'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 219
        Top = 85
        Width = 17
        Height = 15
        Caption = 'cm'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 219
        Top = 114
        Width = 17
        Height = 15
        Caption = 'cm'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object nbProfundidade: TNumberBox
        Left = 185
        Top = 53
        Width = 29
        Height = 23
        Alignment = taCenter
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Value = 20.000000000000000000
      end
      object nbSubida: TNumberBox
        Left = 185
        Top = 82
        Width = 29
        Height = 23
        Alignment = taCenter
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Value = 5.000000000000000000
      end
      object nbQueda: TNumberBox
        Left = 185
        Top = 111
        Width = 29
        Height = 23
        Alignment = taCenter
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Value = 3.000000000000000000
      end
    end
    object gbResultado: TGroupBox
      Left = 8
      Top = 256
      Width = 337
      Height = 209
      Caption = 'Acompanhamento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      object lblPosicao: TLabel
        Left = 80
        Top = 39
        Width = 102
        Height = 15
        Caption = 'Posi'#231#227'o atual: 0 cm'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object lblQuantidadeSubidas: TLabel
        Left = 29
        Top = 60
        Width = 133
        Height = 15
        Caption = 'Quantidade de subidas: 0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object pnlStatus: TPanel
        Left = 11
        Top = 100
        Width = 313
        Height = 98
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Caption = 'Aguardando in'#237'cio'
        Color = clWhite
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 0
      end
    end
  end
  object tmrSimulacao: TTimer
    Enabled = False
    OnTimer = tmrSimulacaoTimer
    Left = 288
    Top = 192
  end
end
