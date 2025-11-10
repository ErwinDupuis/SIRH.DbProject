CREATE TABLE [hro].[Vehicule]
(
    [IdVehicule] [int] IDENTITY(1,1) NOT NULL,
    [IdSalarie] [int] NOT NULL,
    [Immatriculation] [nvarchar](15) NOT NULL,
    [Categorie] [nvarchar](50) NULL,
    [DateAffectation] [datetime] NULL,
    [Energie] [nvarchar](250) NULL,
    [Etablissement] [nvarchar](250) NULL,
    [Marque] [nvarchar](250) NULL,
    [Modele] [nvarchar](250) NULL,
    [NbPlace] [int] NULL,
    [Redevance] [decimal](18, 2) NULL,
    [Societe] [nvarchar](250) NULL,
    [Transmission] [nvarchar](250) NULL,
    [DateCreation] [datetime] NOT NULL,
    [DateModification] [datetime] NOT NULL,

    PRIMARY KEY ([IdVehicule]),
    FOREIGN KEY([IdSalarie]) REFERENCES [hro].[Salarie] ([IdSalarie])
)
