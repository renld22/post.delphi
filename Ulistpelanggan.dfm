object Flistpelanggan: TFlistpelanggan
  Left = 0
  Top = 0
  Caption = 'Pelanggan'
  ClientHeight = 420
  ClientWidth = 729
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poDesktopCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 729
    Height = 41
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 725
    object Splitter1: TSplitter
      Left = 75
      Top = 0
      Height = 41
      ExplicitLeft = 84
    end
    object Splitter2: TSplitter
      Left = 153
      Top = 0
      Height = 41
      ExplicitLeft = 224
      ExplicitTop = 8
      ExplicitHeight = 100
    end
    object Splitter3: TSplitter
      Left = 231
      Top = 0
      Height = 41
      ExplicitLeft = 272
      ExplicitTop = 32
      ExplicitHeight = 100
    end
    object bttambah: TBitBtn
      Left = 0
      Top = 0
      Width = 75
      Height = 41
      Align = alLeft
      Caption = 'Tambah'
      TabOrder = 0
      OnClick = bttambahClick
    end
    object btedit: TBitBtn
      Left = 78
      Top = 0
      Width = 75
      Height = 41
      Align = alLeft
      Caption = 'Edit'
      TabOrder = 1
      OnClick = bteditClick
    end
    object bthapus: TBitBtn
      Left = 156
      Top = 0
      Width = 75
      Height = 41
      Align = alLeft
      Caption = 'Hapus'
      TabOrder = 2
      OnClick = bthapusClick
    end
    object btrefresh: TBitBtn
      Left = 234
      Top = 0
      Width = 75
      Height = 41
      Align = alLeft
      Caption = 'Refresh'
      TabOrder = 3
      OnClick = btrefreshClick
    end
    object BitBtn1: TBitBtn
      Left = 304
      Top = 0
      Width = 75
      Height = 41
      Caption = 'Report'
      TabOrder = 4
      OnClick = BitBtn1Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 729
    Height = 20
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitWidth = 725
    object Label1: TLabel
      Left = 3
      Top = 0
      Width = 19
      Height = 20
      Align = alLeft
      BiDiMode = bdLeftToRight
      Caption = 'Cari'
      ParentBiDiMode = False
      ExplicitHeight = 13
    end
    object Splitter4: TSplitter
      Left = 0
      Top = 0
      Height = 20
      ExplicitLeft = 96
      ExplicitTop = 8
      ExplicitHeight = 100
    end
    object Splitter5: TSplitter
      Left = 22
      Top = 0
      Height = 20
      ExplicitLeft = 120
      ExplicitTop = 8
      ExplicitHeight = 100
    end
    object Edcari: TEdit
      Left = 25
      Top = 0
      Width = 234
      Height = 20
      Align = alLeft
      TabOrder = 0
      OnChange = EdcariChange
      ExplicitHeight = 21
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 61
    Width = 729
    Height = 359
    Align = alClient
    DataSource = DSpelanggan
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'id'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'kode_pelanggan'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nama_pelanggan'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'alamat'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'no_telp'
        Visible = True
      end>
  end
  object Qpelanggan: TUniQuery
    Connection = DM.UniConnection1
    SQL.Strings = (
      'SELECT * FROM tpelanggan'
      '&WHERE'
      '&ORDERBY')
    Active = True
    Left = 144
    Top = 96
    MacroData = <
      item
        Name = 'WHERE'
      end
      item
        Name = 'ORDERBY'
      end>
    object Qpelangganid: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id'
    end
    object Qpelanggankode_pelanggan: TStringField
      FieldName = 'kode_pelanggan'
      Required = True
    end
    object Qpelanggannama_pelanggan: TStringField
      FieldName = 'nama_pelanggan'
      Required = True
      Size = 60
    end
    object Qpelangganalamat: TMemoField
      FieldName = 'alamat'
      Required = True
      OnGetText = QpelangganalamatGetText
      BlobType = ftMemo
    end
    object Qpelangganno_telp: TStringField
      FieldName = 'no_telp'
      Required = True
      Size = 13
    end
  end
  object DSpelanggan: TUniDataSource
    DataSet = Qpelanggan
    Left = 256
    Top = 120
  end
  object frxReport1: TfrxReport
    Version = '6.9.14'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45508.866768738400000000
    ReportOptions.LastChange = 45508.870891574100000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 112
    Top = 256
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 52.677180000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 64.460838500000000000
          Top = 1.389765000000000000
          Width = 159.488250000000000000
          Height = 25.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Data Pelanggan ')
          ParentFont = False
        end
        object Picture1: TfrxPictureView
          AllowVectorExport = True
          Left = 23.000000000000000000
          Top = 2.102350000000000000
          Width = 46.488250000000000000
          Height = 44.897650000000000000
          Frame.Typ = []
          Picture.Data = {
            0A54504E474F626A65637489504E470D0A1A0A0000000D494844520000009A00
            00009408030000005C2BC05500000150504C54451ABC9C16A0852C3E50FAD6B5
            FF0000FFFFFF53C8AD0EBB9A5BC9B053B29D99000015A38719BF9E2C384D2C3C
            4FFFD7B63349582D354C18B394229B86238574E9C4A030445418C4A117AC8FEF
            CBA8FADBB9FBC3A59400002D304A253A4E002C48207D72F321211C4154248579
            2863652E27460F314A52565D6160622A505AAFCBABD7CDADFF241F074154FF36
            2EFBCCADED0E129A2A37FBBA9DE64947E83737ABA6A7EB3030F1F5F5EF0000A3
            0000C58D8DF7EDEDE1E3E3D6D6D6493848AC505092090C3E3B4CE0C2C27F0000
            C4C6C8001D3C24736D7F766FB49C87D0B19498887B716B69424B56B1B098C8CE
            AD6DC3A270B1949DC9A884C6A58BB89A44A78BB9BA98D7483C4891798C8A728B
            7B65447D70447067C81D25813241A82A33AB1C246737478C2E3CB76366DA141A
            811F2869293675212BBD767688171DD3A8A85F061D3F082016173366767C8D94
            9B546371C71E707800000B014944415478DAED9CFD7313C719C7F774B264738B
            64CB8ECED43238460E2FA23631B621E6C5616A1C024D09D3699326A199C9E487
            247F50DB1F329D699350CA346D28643A01D2408B31D8604C0836298608BF0CB6
            6C64D99C5E2C4BBEDE8B74777AB9DBBD3D8B7AA6BE1FACBDD3EEDDC7DF679FE7
            D9DBDB13E5A016C16ADC9C14B586B686B686B686B686B686B686B686B686F67F
            8106B3056E75A141669AF2548234A0E779BE0C4CAF163408B8EAAAD905488B3B
            29CAB6616639B902DA5947834CE8505F6584CAC2400EBAB9F65ECA329B6534E8
            68BB46CFE71F75CF775FB52A9C4534C86DB6CDA68B3040BA366407206A81CF1A
            1AE4B64DA5752ECE4437023AC2974549E12CA141E7121FD5FF56700B583E635F
            4E92C1594163534B687B4996250A2616D060793A8DA30774D3C1678BC6862066
            8080B43B4EA01B311A842188DB87206D5B34DFDFC855F34F47B1EB429BCDBC2F
            90A2B1303C6FA2BABB7AD4F42508D1205CC4720165AB9BA80A3F23B4CE3E7C73
            8A9BBBBDD75C035234C8D3263310ACBB074CEA4686C6B60C98E969221A278099
            63233468D303B32DDCEE999839362234210F68448395D2C74441AD5AAD5732EC
            E3180055266208996AFE907A055FF3E826607FC03FAE05092D9E0F6C7FA86183
            B62501CD8C6E4468B555930A9AAFA2F18630304B8136E1A6E00E702640841346
            E4B092DA467DA56DE44E8A682674234183CE65D59EFEC6DB2004BC221CB0A7DA
            A8877C537F027047469F1F0A35C53432D6C564C1B0752342633599A03EA65CCA
            9BC1033CA0C00D10867B473516AD8B2562C08C6E2468EC7A357DC2F2BCC4ED4D
            D953E2A73D0480A74A8B168FCB68B8BA11A179D4AEE66FBAA53FDE817B7E50D9
            A4E8014CE84684E69854CAFEC60B06357B6E962BBD4D8386A71B515FDBA0045C
            5F45D8F02AAFA8BD4D8B86A51B51F05073816F47AFE135BCAE7856B61C341C36
            12344FB58A1647984635692E1A069B35D5EA03BD880B785BB229C1ED99D2A2A1
            D92CA1F9D63D41F667EF8B99EEA6068F2C1BA22D9187BA3268FECDE7D1B53DAD
            720451422EAE6E44687C423AA7DF7F2B8451DDDB7A5F64AB2B189A2074230BB9
            136236C031A7ACDBEE6F05ACBA70ACE01B43DD88E25AA734C6ADD985614E49B6
            966161345237568866A81B119A3492F4FB51DEA9CAE6894FC8434933BA910D8A
            9214E74BF0D8A342B86764222FAC61E846143C3CEC24E7F77F85DF40C8578C33
            5E144D5F37B27B835AC1333B2FE037E8191E77D17AF2E8E94684C6C270FAC075
            1377473DC373DEC731BD6F757423530DAE5FAC303389D133BCA0D3D50CD8086F
            913D69DB7D3368A947933183EF8BB291A1397B2E1DB8656236EFD048F339C30A
            C5D8C8D07EF6253864C20B84CA6CDB5963B6C29E4B82E63C7CCE5C03697BED8C
            315B816E446847FE697EFA13D68D185728602342DB3C590234C072B9675D3DAA
            096C5396D1C0B14B046807CF20EBE4EA46E8A197CDB2C1AEB318B57274234273
            2E0626CC3CC886C2B87318ABA65637C290BB788CE6FF8E5D7DCBB634DA9A1936
            5537D2E7064EB0F823EC74B06CE2C4AA6EE44F5B9CFE09CC475498C6CC67B380
            7618D34F717C33876DCA2A1A003466BDE39F9B3B6F46370B689849012F6CE4B2
            4D59453B8A67A8D7FF6AFAD4926E969EBD07EE6154DA6ACA09B26C53D6D09C47
            BF465B14769B170D48BA595B4C1140C70FF631D9A9D9294B6818431042D144B6
            394BAA21C32EF4056398E72A648B584243855DB3E136672BB7B4A60811DB30C6
            8F254333F60493D97385D19C8BB4C1720FB3296A45D180936FD2D38DEDB44466
            194D604B17D50D72D6345B013450FC560176392C92AD085A91F066D103560EED
            95BEFC290BCFCB7F59256803296007D98708E2D364FBBED5827699F3A63407EC
            A1556350A9AF7995FDD02AEA6BFEC23125D108B20468A9C263A4E3B415462B7A
            6F554E3C1A5A39340892E922878FFF035884B38CC6EEB781CFD9FC490676FAE7
            803A678DCD221A640E066F80EDD44C2E1BFB1C3F0CDA9EFFC6D28B0796D02033
            FDD669B1B0FD6E8E6EEC744072D0374EAEB3209C0534C8D5368F948D49E5AD73
            BCCAC652557234D938573D1726A62346135F81B846CF075A4E49BB1A9B4AD614
            B7376FDF65A28D9138A13F10A2B1D3D5DEA914C58186BD7F02B9BA299A815FF5
            0605FFE57D334F8894234113BA58CD735C445E8EB56FE13BF9E8F627121B4B55
            6712C10ED715B93A5D1B7F4400670A2DF34292A3EA0746599ADED0790A687453
            35036F5E0D2AEDB8EE9B09A96882101F0D3251F8B45C28ECCA79992560BF932D
            6E754C81DAB9F1ECEE8F5377D5C674EAA507E202683E818D87890681833A3CF8
            D831CB8028C8B91768D8F46FA5BC750E54A9997EFFA3A0F60C1CE429AE06246B
            F848028B0E0F8D4DED1A01114A5CA009404D7241FB5D80FE4E29B780DB4A7947
            FAAEB69ACB312B0102C60EAA23710C361C34C8F5F4D9D5E5E8B03CB9ACD12DF0
            E2C96CB1BE06CC2AF67C7B508BE67224D4360CE57D80F60B0C34C8334B39EBE4
            0536ED857EFD69A6B0931A023BF9A1CCDE3BFF0AEA3400E28B565509141B1A0D
            C2443A6FD5BB78A95965AFABF10F19CD6C83A0757949B66F7DFD15A586D005F2
            EF55199A46B1A1D13CCBE922EBF15D2A5BA0F533F1A335A3D74E6A50FC50ED29
            FC230B85276068D40A77241A5B919E2C765C659313422B6F939004DDA4FE76E2
            72305B132C143B81FBC817C6B2A1D0F45F2D50AF181801A06DCB83EB99DDDD9B
            BFBF21A476852CAF9B29670665C62645A2D5CCEB09AFB00929BE8D1AEFF92473
            FCC4F97AFEC6BBFD770D351336E6A55E4B68E2FA21BDEFB201AEA1EB93F6F1B0
            67E340ABB033D83E16F6D40F64EDA9E99305FFB5CDB8B721D060D46FF0D68310
            C6A4CF7D4B62A4F56CA228C0F38FC4498696B22B991A09FDE9B7BAF8130B686C
            C53CCEAB22EF8951B7A3572C7694F50B7FDF3A8DF190C8DD6E6851149ABCF810
            B135FCE433050DEC15D1DEFE3A886E567C2520361A3F0B30B67D0FC339689EC6
            2B18AD2057418E061D29AC67EC0D1B059E5F9C54D03AC6304413C387D14A3304
            1A8CE9A1B9B431A1A1FBCE6DB045CE503BBE17F2E7C5A05ED59CD31B4636049A
            33A9D7D5728746A28FB65F958A9D038A7F66C874E30774C44B81969B19616B7F
            16EDC429D031A8915A2F1B940E2D6FD8F6FEA79EA3BF97D1CE87DFF958AD65D3
            272B199A1A7185ADE1C069211B48C5F7BE0CFFF28F2A3F3070F1D2A169637D17
            3F9A416B1FF353975565170CDA97104DF0BDEC10B1A1E7DC6B1F67D07E7A3EA8
            56306A5E4A34D5FB048BBE2BA3BD7FF6552515189395164D0D215DF75F90EFFA
            F6FFA7296B4F836147E9D1346C07F90C1AF50D265989D15417FCE0CE35196DEB
            EF32D44603A26780A66AF3E150BFF4B9A7F9B7797AFECFD0B26C1F0DC93707BB
            77FE0693CC22DABA79F4C843F6C3FA4CEFEFBA3FAE1E3426A3697234F12D72E4
            2F2964E2AAEF98DCC73E3833010C33A7B231ACE12BCDC83BAAF28A08CAA6321B
            AC941FB06CC02463EC46ABE931D000BBE47982FA650039D3FB5E102DDA35362A
            E674D4E018F2BE7BEBACDD224BBF0F93440A27060ADFEBA26B7EF8C50446D860
            2AB721D7B7634D6241388DEA71829BFA8E5F1B04AD1D672690CE0979760E3951
            8437F50741798A425855C8F4951BAF83DD63110E953969BE7206635E1277C294
            EBB9E836BE23752DD47B87C0CED0B8B10B403EDA7D016B3E1C7B9A99A59AFBEC
            46703549D742147CF4B705433286DA73136D4B7368825561731FD0EF73829BB6
            5F022F0F180DB879CA3B8737C76C0A4D56AE7FBD6E7A803617EB1E0B2DEB7EEF
            7EDA81AB986934718EDE965A1FD193AEE60DF0E759BD9642E77F8AAD987934F1
            1A0CB7779CE38AF73ABDC934C65EBB3457F6D4DCC320826754E2E38D5D17DDD8
            3F1E23F86463843725988CF65F65ABE9B4BF83EFDF0000000049454E44AE4260
            82}
          HightQuality = False
          Transparent = False
          TransparentColor = clWhite
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 51.677180000000000000
        Top = 94.488250000000000000
        Width = 740.409927000000000000
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 15.000000000000000000
          Top = 14.511750000000000000
          Width = 37.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 77.000000000000000000
          Top = 14.511750000000000000
          Width = 153.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Kode pelanggan ')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 243.000000000000000000
          Top = 15.511750000000000000
          Width = 153.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Nama pelanggan ')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 411.000000000000000000
          Top = 15.511750000000000000
          Width = 145.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Alamat ')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 574.000000000000000000
          Top = 15.511750000000000000
          Width = 145.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'No telpon')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 110.677180000000000000
        Top = 207.874150000000000000
        Width = 740.409927000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 11.000000000000000000
          Top = 37.125850000000000000
          Width = 48.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[Line]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 77.000000000000000000
          Top = 39.125850000000000000
          Width = 153.488250000000000000
          Height = 18.897650000000000000
          DataField = 'kode_pelanggan'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."kode_pelanggan"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 239.000000000000000000
          Top = 38.125850000000000000
          Width = 153.488250000000000000
          Height = 18.897650000000000000
          DataField = 'nama_pelanggan'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."nama_pelanggan"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          AllowVectorExport = True
          Left = 407.000000000000000000
          Top = 38.125850000000000000
          Width = 145.488250000000000000
          Height = 18.897650000000000000
          DataField = 'alamat'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."alamat"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          AllowVectorExport = True
          Left = 570.000000000000000000
          Top = 38.125850000000000000
          Width = 145.488250000000000000
          Height = 18.897650000000000000
          DataField = 'no_telp'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDataset1."no_telp"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = DSpelanggan
    BCDToCurrency = False
    Left = 192
    Top = 240
  end
end
