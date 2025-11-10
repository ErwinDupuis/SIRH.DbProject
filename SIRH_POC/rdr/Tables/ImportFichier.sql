CREATE TABLE [rdr].[ImportFichier]
(
    [IdImportFichier] [int] IDENTITY(1,1) NOT NULL,
    [NomFichier] [nvarchar](500) NOT NULL,
    [Resultat] [nvarchar](250) NOT NULL,
    [DateImport] [datetime] NOT NULL,

    PRIMARY KEY ([IdImportFichier]) 
)
