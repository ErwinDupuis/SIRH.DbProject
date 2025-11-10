CREATE TABLE [rdr].[Campagne]
(
    [IdCampagne] [int] IDENTITY(1,1) NOT NULL,
    [NomCampagne] [nvarchar](250) NOT NULL,
    [Annee] [int] NOT NULL,
    [DateDebut] [date] NOT NULL,
    [DateFin] [date] NULL,
    [DateCreation] [datetime] NOT NULL,
    [CreePar] [nvarchar](100) NOT NULL,
    [DateModification] [datetime] NOT NULL,
    [ModifiePar] [nvarchar](100) NOT NULL,

    PRIMARY KEY ([IdCampagne]) 
)
