CREATE TABLE [rdr].[Prime]
(
    [IdPrime] [int] IDENTITY(1,1) NOT NULL,
    [IdSalarie] [int] NOT NULL,
    [IdEntite] [int] NOT NULL,
    [IdRubrique] [int] NOT NULL,
    [Mois] [int] NOT NULL,
    [Annee] [int] NOT NULL,
    [Nombre] [decimal](18, 2) NULL,
    [Montant] [decimal](18, 2) NULL,
    [DateCreation] [datetime] NOT NULL,
    [DateModification] [datetime] NOT NULL,

    PRIMARY KEY ([IdPrime]),
    FOREIGN KEY([IdSalarie]) REFERENCES [hro].[Salarie] ([IdSalarie]),
    FOREIGN KEY([IdEntite]) REFERENCES [hro].[Entite] ([IdEntite]),
    FOREIGN KEY([IdRubrique]) REFERENCES [rdr].[Rubrique] ([IdRubrique])
)
