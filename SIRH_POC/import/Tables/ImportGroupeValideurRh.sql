CREATE TABLE [dbo].[ImportGroupeValideurRh]
(
	[IdImportGroupeValideurRh] [int] IDENTITY(1,1) NOT NULL,
    [IdImport] [int] NOT NULL,
    [CodeGroupeValideur] [nvarchar](450) NOT NULL,
	[Libelle] [nvarchar](max) NOT NULL,

    PRIMARY KEY ([IdImportGroupeValideurRh]),
    FOREIGN KEY ([IdImport]) REFERENCES [dbo].[Import]([IdImport])
)
