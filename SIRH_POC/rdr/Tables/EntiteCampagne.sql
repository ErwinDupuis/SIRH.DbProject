CREATE TABLE [rdr].[EntiteCampagne]
(
    [IdEntiteCampagne] [int] IDENTITY(1,1) NOT NULL,
    [IdEntite] [int] NOT NULL,
    [IdCampagne] [int] NOT NULL,
    [IdTypeCampagne] [int] NOT NULL,

    PRIMARY KEY ([IdEntiteCampagne]),
    FOREIGN KEY([IdEntite]) REFERENCES [hro].[Entite] ([IdEntite]),
    FOREIGN KEY([IdCampagne]) REFERENCES [rdr].[Campagne] ([IdCampagne]),
    FOREIGN KEY([IdTypeCampagne]) REFERENCES [rdr].[TypeCampagne] ([IdTypeCampagne])
)
