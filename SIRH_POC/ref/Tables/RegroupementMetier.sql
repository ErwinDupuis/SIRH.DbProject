CREATE TABLE [ref].[RegroupementMetier]
(
    [IdRegroupementMetier] [int] IDENTITY(1,1) NOT NULL,
    [Code] [nvarchar](250) NOT NULL,
    [Libelle] [nvarchar](250) NOT NULL,

    PRIMARY KEY ([IdRegroupementMetier]) 
)
