CREATE TABLE [hro].[Affectation]
(
    [IdAffectation] [int] IDENTITY(1,1) NOT NULL,
    [IdSalarie] [int] NOT NULL,
    [IdStructure] [int] NOT NULL,
    [IdEntite] [int] NULL,        
    [DateEffet] [datetime] NULL,
    [DateFinEffet] [datetime] NULL,
    [DateCreation] [datetime] NOT NULL,
    [DateModification] [datetime] NOT NULL,

    PRIMARY KEY ([IdAffectation]),
    FOREIGN KEY ([IdStructure]) REFERENCES [hro].[Structure] ([IdStructure]),
    FOREIGN KEY([IdEntite]) REFERENCES [hro].[Entite] ([IdEntite]),
    FOREIGN KEY([IdSalarie]) REFERENCES [hro].[Salarie] ([IdSalarie])
)
