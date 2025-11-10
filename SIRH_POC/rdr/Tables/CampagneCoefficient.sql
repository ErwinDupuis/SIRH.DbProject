CREATE TABLE [rdr].[CampagneCoefficientPfa]
(
    [IdCampagneCoefficient] [int] IDENTITY(1,1) NOT NULL,
    [IdCampagne] [int] NOT NULL,
    [IdCoefficient] [int] NOT NULL,
    [TauxPfa] [decimal](18, 2) NOT NULL,

    PRIMARY KEY ([IdCampagneCoefficient]),
    FOREIGN KEY([IdCampagne]) REFERENCES [rdr].[Campagne] ([IdCampagne]),
    FOREIGN KEY([IdCoefficient]) REFERENCES [ref].[Coefficient] ([IdCoefficient])
) 
