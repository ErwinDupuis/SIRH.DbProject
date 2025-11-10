CREATE TABLE [rdr].[TypeCampagne]
(
    [IdTypeCampagne] [int] IDENTITY(1,1) NOT NULL,
    [College] [nvarchar](450) NOT NULL,        
    [PartPfaGroupe] [decimal](18, 2) NOT NULL,
    [Pourcentage] [decimal](18, 2) NOT NULL,
    [SalaireDebutTranche] [decimal](18, 2) NOT NULL,
    [SalaireFinTranche] [decimal](18, 2) NOT NULL,
    [DateCreation] [datetime] NOT NULL,
    [CreePar] [nvarchar](100) NOT NULL,
    [DateModification] [datetime] NOT NULL,
    [ModifiePar] [nvarchar](100) NOT NULL,

    PRIMARY KEY ([IdTypeCampagne]) 
)
