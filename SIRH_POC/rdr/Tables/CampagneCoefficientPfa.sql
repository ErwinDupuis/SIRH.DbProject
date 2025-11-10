CREATE TABLE [rdr].[CampagneCoefficientPfa]
(
    [IdCampagneCoefficientPfa] [int] IDENTITY(1,1) NOT NULL,
    [IdCampagne] [int] NOT NULL,
    [IdCoefficient] [int] NOT NULL,
    [TauxPfa] [decimal](18, 2) NOT NULL,
    [DateCreation] [datetime] NOT NULL,
    [CreePar] [nvarchar](100) NOT NULL,
    [DateModification] [datetime] NOT NULL,
    [ModifiePar] [nvarchar](100) NOT NULL,

    PRIMARY KEY ([IdCampagneCoefficientPfa]),
    FOREIGN KEY([IdCampagne]) REFERENCES [rdr].[Campagne] ([IdCampagne]),
    FOREIGN KEY([IdCoefficient]) REFERENCES [ref].[Coefficient] ([IdCoefficient])
) 
