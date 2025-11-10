CREATE TABLE [dbo].[ImportVehicule]
(
	[IdImportVehicule] [int] IDENTITY(1,1) NOT NULL,
    [IdImport] [int] NOT NULL,
    [MatriculeGxp] [nvarchar](max) NOT NULL,
    [Immatriculation] [nvarchar](450) NOT NULL,
    [Nom] [nvarchar](max) NULL,
    [Prenom] [nvarchar](max) NULL,
    [Categorie] [nvarchar](max) NULL,
    [DateAffectation] [datetime] NULL,
    [Energie] [nvarchar](max) NULL,
    [Etablissement] [nvarchar](max) NULL,
    [Marque] [nvarchar](max) NULL,
    [Modele] [nvarchar](max) NULL,
    [NbPlace] [int] NULL,
    [Redevance] [decimal](18, 2) NULL,
    [Societe] [nvarchar](max) NULL,
    [Transmission] [nvarchar](max) NULL,

    PRIMARY KEY ([IdImportVehicule]),
    FOREIGN KEY ([IdImport]) REFERENCES [dbo].[Import]([IdImport])
)
