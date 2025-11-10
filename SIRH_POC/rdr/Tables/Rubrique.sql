CREATE TABLE [rdr].[Rubrique]
(
    [IdRubrique] [int] IDENTITY(1,1) NOT NULL,
	[CodeRubrique] [nvarchar](250) NOT NULL,
    [CodeElement] [nvarchar](250) NOT NULL,
	[Intitule] [nvarchar](250) NOT NULL,
	[Ordre] [int] NULL,

	PRIMARY KEY ([IdRubrique]) 
)
