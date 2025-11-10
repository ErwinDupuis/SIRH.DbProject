CREATE TABLE [ref].[NatureContrat]
(
    [IdNatureContrat] [int] IDENTITY(1,1) NOT NULL,
    [Code] [nvarchar](250) NOT NULL,
    [Libelle] [nvarchar](250) NOT NULL,
    [CodeContrat] [nvarchar](250) NOT NULL,

    PRIMARY KEY ([IdNatureContrat]) 
)
