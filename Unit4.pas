unit Unit4;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
   System.JSON, Horse, Horse.Jhonson, DataSet.Serialize,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.FMXUI.Wait, Data.DB,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet;

type
  TForm4 = class(TForm)
    QDados: TFDQuery;
    FDConn: TFDConnection;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form4: TForm4;

implementation

{$R *.fmx}



procedure TForm4.FormShow(Sender: TObject);
begin
  THorse.Use(Jhonson());

  THorse.Get('/aluno',
    procedure(req: THorseRequest; res: THorseResponse)
    var
      ArrayDados: TJSONArray;
    begin
      try
        QDados.Close;
        QDados.SQL.Text := 'select * from aluno order by nome';
        QDados.Open;

        ArrayDados := QDados.ToJSONArray;

        res.Send<TJSONArray>(ArrayDados);
      except
        on E: Exception do
          res.Status(500).Send('Erro: ' + E.Message);
      end;
    end
  );

  THorse.Listen(9000);
end;

end.
