CREATE TABLE [rdr].[CampagneTypeCampagne]
(
    [IdCampagneTypeCampagne] [int] IDENTITY(1,1) NOT NULL,
    [IdCampagne] [int] NOT NULL,
    [IdTypeCampagne] [int] NOT NULL,
    [DateCreation] [datetime] NOT NULL,
    [CreePar] [nvarchar](100) NOT NULL,
    [DateModification] [datetime] NOT NULL,
    [ModifiePar] [nvarchar](100) NOT NULL,

    PRIMARY KEY ([IdCampagneTypeCampagne]),
    FOREIGN KEY([IdCampagne]) REFERENCES [rdr].[Campagne] ([IdCampagne]),
    FOREIGN KEY([IdTypeCampagne]) REFERENCES [rdr].[TypeCampagne] ([IdTypeCampagne])
)
