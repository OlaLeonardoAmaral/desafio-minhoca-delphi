unit Uprincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.NumberBox;

type
  TfrmPrincipal = class(TForm)
    pnlMain: TPanel;
    btnIniciar: TButton;
    gbDados: TGroupBox;
    lblProfundidade: TLabel;
    lblSubida: TLabel;
    lblQueda: TLabel;
    gbResultado: TGroupBox;
    lblPosicao: TLabel;
    lblQuantidadeSubidas: TLabel;
    tmrSimulacao: TTimer;
    pnlStatus: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    nbProfundidade: TNumberBox;
    nbSubida: TNumberBox;
    nbQueda: TNumberBox;
    procedure btnIniciarClick(Sender: TObject);
    procedure tmrSimulacaoTimer(Sender: TObject);
  private
    FProfundidade: Integer;
    FDistanciaSubida: Integer;
    FDistanciaQueda: Integer;
    FPosicao: Integer;
    FQuantidadeSubidas: Integer;
    procedure ExecutarCiclo;
    procedure AtualizarTela;
    procedure FinalizarSimulacao;
  public
    { Public declarations }
  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

{$R *.dfm}

{ TfrmPrincipal }

procedure TfrmPrincipal.AtualizarTela;
begin
  lblPosicao.Caption :=
    Format(
      'Posição atual: %d / %d cm',
      [FPosicao, FProfundidade]
    );

  lblQuantidadeSubidas.Caption :=
    Format(
      'Quantidade de subidas: %d',
      [FQuantidadeSubidas]
    );
end;

procedure TfrmPrincipal.btnIniciarClick(Sender: TObject);
begin
  FProfundidade := Trunc(nbProfundidade.Value);
  FDistanciaSubida := Trunc(nbSubida.Value);
  FDistanciaQueda := Trunc(nbQueda.Value);

  if FDistanciaSubida <= FDistanciaQueda then
  begin
    ShowMessage('A distância de subida deve ser maior que a distância de queda.');
    nbSubida.SetFocus;
    Exit;
  end;

  FPosicao := 0;
  FQuantidadeSubidas := 0;

  pnlStatus.Color := clBtnFace;
  pnlStatus.Caption := 'Em andamento...';

  btnIniciar.Enabled := False;
  nbProfundidade.Enabled := False;
  nbSubida.Enabled := False;
  nbQueda.Enabled := False;

  AtualizarTela;

  ExecutarCiclo;

  if FPosicao < FProfundidade then
    tmrSimulacao.Enabled := True;
end;

procedure TfrmPrincipal.ExecutarCiclo;
begin
  Inc(FPosicao, FDistanciaSubida);
  Inc(FQuantidadeSubidas);

  AtualizarTela;

  if FPosicao >= FProfundidade then
  begin
    FinalizarSimulacao;
    Exit;
  end;

  if FPosicao >= (FProfundidade div 2) then
  begin
    pnlStatus.Color := clYellow;
    pnlStatus.Caption := 'Metade do caminho!';
  end
  else
  begin
    pnlStatus.Caption := 'Em andamento...';
  end;

  Dec(FPosicao, FDistanciaQueda);

  if FPosicao < 0 then
    FPosicao := 0;

  AtualizarTela;
end;

procedure TfrmPrincipal.FinalizarSimulacao;
begin
  tmrSimulacao.Enabled := False;

  pnlStatus.Color := clGreen;
  pnlStatus.Caption := 'Saiu do buraco!';

  AtualizarTela;

  btnIniciar.Enabled := True;
  nbProfundidade.Enabled := True;
  nbSubida.Enabled := True;
  nbQueda.Enabled := True;
end;

procedure TfrmPrincipal.tmrSimulacaoTimer(Sender: TObject);
begin
  ExecutarCiclo;
end;

end.
