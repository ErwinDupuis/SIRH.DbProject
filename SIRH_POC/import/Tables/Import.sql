CREATE TABLE [dbo].[Import]
(
	[IdImport] [int] IDENTITY(1,1) NOT NULL,
    [NomFichier] [nvarchar](100) NOT NULL,
    [DateImport] [datetime] NOT NULL,
    [EstTraite] [bit] NULL,
    [Erreur] [nvarchar](max) NULL,
    PRIMARY KEY ([IdImport])
)
