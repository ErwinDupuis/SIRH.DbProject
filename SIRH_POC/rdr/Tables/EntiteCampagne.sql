CREATE TABLE [rdr].[EntiteCampagne]
(
    [IdEntiteCampagne] [int] IDENTITY(1,1) NOT NULL,
    [IdEntite] [int] NOT NULL,
    [IdCampagneTypeCampagne] [int] NOT NULL,
    [DateCreation] [datetime] NOT NULL,
    [CreePar] [nvarchar](100) NOT NULL,
    [DateModification] [datetime] NOT NULL,
    [ModifiePar] [nvarchar](100) NOT NULL,

    PRIMARY KEY ([IdEntiteCampagne]),
    FOREIGN KEY([IdEntite]) REFERENCES [hro].[Entite] ([IdEntite]),
    FOREIGN KEY([IdCampagneTypeCampagne]) REFERENCES [rdr].[CampagneTypeCampagne] ([IdCampagneTypeCampagne])
)
