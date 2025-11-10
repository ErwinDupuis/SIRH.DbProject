CREATE TABLE [dbo].[ImportPrime]
(
	[IdImportPrime] [int] IDENTITY(1,1) NOT NULL,
    [IdImport] [int] NOT NULL,
    [Mois] [int] NOT NULL,
    [Annee] [int] NOT NULL,
    [MatriculeGxp] [nvarchar](max) NOT NULL,
    [CodeGxpSociete] [nvarchar](max) NOT NULL,
    [CodeGxpEtablissement] [nvarchar](max) NOT NULL,
    [CodeCategorie] [nvarchar](max) NOT NULL,
    [TauxActivite] [decimal](18, 2) NULL,
    [CodeRubrique] [nvarchar](max) NOT NULL,
    [TypeEnregistrement] [nvarchar](max) NOT NULL,
    [Nombre] [decimal](18, 2) NULL,
    [Montant] [decimal](18, 2) NULL,

    PRIMARY KEY ([IdImportPrime]),
    FOREIGN KEY ([IdImport]) REFERENCES [dbo].[Import]([IdImport])
)
