CREATE TABLE [rdr].[TypeCampagne]
(
    [IdTypeCampagne] [int] IDENTITY(1,1) NOT NULL,
    [College] [nvarchar](450) NOT NULL,        
    [PartPfaGroupe] [decimal](18, 2) NOT NULL,
    [Pourcentage] [decimal](18, 2) NOT NULL,
    [SalaireDebutTranche] [decimal](18, 2) NOT NULL,
    [SalaireFinTranche] [decimal](18, 2) NOT NULL,

    PRIMARY KEY ([IdTypeCampagne]) 
)
