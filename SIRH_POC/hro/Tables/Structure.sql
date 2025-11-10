CREATE TABLE [hro].[Structure]
(
    [IdStructure] [int] IDENTITY(1,1) NOT NULL,
    [Libelle] [nvarchar](100) NOT NULL,
    [DateCreation] [datetime] NOT NULL,
    [DateModification] [datetime] NOT NULL,

    PRIMARY KEY ([IdStructure]) 
)
