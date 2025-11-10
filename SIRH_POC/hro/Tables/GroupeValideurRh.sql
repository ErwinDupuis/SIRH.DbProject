CREATE TABLE [hro].[GroupeValideurRh]
(
    [IdGroupeValideurRh] [int] IDENTITY(1,1) NOT NULL,
    [Code] [nvarchar](250) NOT NULL,
    [Libelle] [nvarchar](250) NOT NULL,
    [DateCreation] [datetime] NOT NULL,
    [DateModification] [datetime] NULL

    PRIMARY KEY ([IdGroupeValideurRh]) 
)
