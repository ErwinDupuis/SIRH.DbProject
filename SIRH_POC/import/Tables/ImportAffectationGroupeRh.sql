CREATE TABLE [dbo].[ImportAffectationGroupeRh]
(
	[IdImportAffectationGroupeRh] [int] IDENTITY(1,1) NOT NULL,
    [IdImport] [int] NOT NULL,
    [Matricule] [nvarchar](450) NOT NULL,
	[CodeGroupeValideur] [nvarchar](450) NOT NULL,

    PRIMARY KEY ([IdImportAffectationGroupeRh]),
    FOREIGN KEY ([IdImport]) REFERENCES [dbo].[Import]([IdImport])
)
