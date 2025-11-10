CREATE TABLE [dbo].[ImportArbre]
(
	[IdImportArbre] [int] IDENTITY(1,1) NOT NULL,
    [IdImport] [int] NOT NULL,
    [Structure] [nvarchar](450) NOT NULL,
    [CodeEntite] [nvarchar](450) NOT NULL,
    [LibelleStructure] [nvarchar](max) NOT NULL,
    [CodeEntiteMere] [nvarchar](max) NULL,
    [MatriculeResponsable] [nvarchar](max) NULL,
    [CodeGroupeValideur] [nvarchar](max) NULL,
    [DateEffet] [datetime] NOT NULL,
    [DateFinEffet] [datetime] NULL,

    PRIMARY KEY ([IdImportArbre]),
    FOREIGN KEY ([IdImport]) REFERENCES [dbo].[Import]([IdImport])
)
