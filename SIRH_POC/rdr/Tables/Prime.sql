CREATE TABLE [rdr].[Prime]
(
    [IdPrime] [int] IDENTITY(1,1) NOT NULL,
    [IdImportFichier] [int] NOT NULL,
    [IdSalarie] [int] NOT NULL,
    [IdEntiteCampagne] [int] NOT NULL,
    [IdCategorie] [int] NOT NULL,
    [IdRubrique] [int] NOT NULL,
    [Mois] [int] NOT NULL,
    [Annee] [int] NOT NULL,
    [CodeGxpEtablissement] [nvarchar](100) NOT NULL,
    [TauxActivite] [decimal](18, 2) NULL,
    [Nombre] [decimal](18, 2) NULL,
    [Montant] [decimal](18, 2) NULL,

    PRIMARY KEY ([IdPrime]),
    FOREIGN KEY([IdImportFichier]) REFERENCES [rdr].[ImportFichier] ([IdImportFichier]),
    FOREIGN KEY([IdSalarie]) REFERENCES [hro].[Salarie] ([IdSalarie]),
    FOREIGN KEY([IdEntiteCampagne]) REFERENCES [rdr].[EntiteCampagne] ([IdEntiteCampagne]),
    FOREIGN KEY([IdCategorie]) REFERENCES [ref].[Categorie] ([IdCategorie]),
    FOREIGN KEY([IdRubrique]) REFERENCES [rdr].[Rubrique] ([IdRubrique])
)
