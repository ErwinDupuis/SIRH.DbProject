CREATE TABLE [dbo].[ImportAffectation]
(
	[IdImportAffectation] [int] IDENTITY(1,1) NOT NULL,
    [IdImport] [int] NOT NULL,
    [Matricule] [nvarchar](450) NOT NULL,
    [Structure] [nvarchar](450) NOT NULL,
    [CodeEntite] [nvarchar](450) NOT NULL,
    [DateEffet] [datetime] NOT NULL,
    [DateFinEffet] [datetime] NULL,

    PRIMARY KEY ([IdImportAffectation]),
    FOREIGN KEY ([IdImport]) REFERENCES [dbo].[Import]([IdImport])
)
