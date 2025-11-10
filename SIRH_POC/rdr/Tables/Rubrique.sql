CREATE TABLE [rdr].[Rubrique]
(
    [IdRubrique] [int] IDENTITY(1,1) NOT NULL,
	[Code] [nvarchar](250) NOT NULL,
    [CodeElement] [nvarchar](250) NOT NULL,
	[Intitule] [nvarchar](250) NOT NULL,
	[Ordre] [int] NULL,
	[DateCreation] [datetime] NOT NULL,
	[CreePar] [nvarchar](100) NOT NULL,
	[DateModification] [datetime] NOT NULL,
	[ModifiePar] [nvarchar](100) NOT NULL,

	PRIMARY KEY ([IdRubrique]) 
)
