CREATE TABLE [ref].[Categorie]
(
    [IdCategorie] [int] IDENTITY(1,1) NOT NULL,
    [Code] [nvarchar](250) NOT NULL,
    [Libelle] [nvarchar](250) NOT NULL,
    [Groupe] [nvarchar](250) NULL,

    PRIMARY KEY ([IdCategorie]) 
)
