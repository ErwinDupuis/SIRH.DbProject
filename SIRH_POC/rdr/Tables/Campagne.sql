CREATE TABLE [rdr].[Campagne]
(
    [IdCampagne] [int] IDENTITY(1,1) NOT NULL,
    [NomCampagne] [nvarchar](250) NOT NULL,
    [Annee] [int] NOT NULL,
    [DateDebut] [date] NOT NULL,
    [DateFin] [date] NULL,

    PRIMARY KEY ([IdCampagne]) 
)
