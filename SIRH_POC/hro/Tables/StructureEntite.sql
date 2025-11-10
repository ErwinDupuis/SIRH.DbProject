CREATE TABLE [hro].[StructureEntite]
(
    [IdStructureEntite] [int] IDENTITY(1,1) NOT NULL,
    [IdStructure] [int] NOT NULL,
    [IdEntite] [int] NOT NULL,
    [IdEntiteMere] [int] NULL,
    [IdGroupeValideurRh] [int] NULL,
    [IdSalarieResponsable] [int] NULL,
    [DateEffet] [datetime] NULL,
    [DateFinEffet] [datetime] NULL,
    [DateCreation] [datetime] NOT NULL,
    [DateModification] [datetime] NOT NULL,

    PRIMARY KEY ([IdStructureEntite]), 
    FOREIGN KEY([IdStructure]) REFERENCES [hro].[Structure] ([IdStructure]),
    FOREIGN KEY([IdEntite]) REFERENCES [hro].[Entite] ([IdEntite]),
    FOREIGN KEY([IdEntiteMere]) REFERENCES [hro].[Entite] ([IdEntite]),
    FOREIGN KEY([IdGroupeValideurRh]) REFERENCES [hro].[GroupeValideurRh] ([IdGroupeValideurRh]),
    FOREIGN KEY([IdSalarieResponsable]) REFERENCES [hro].[Salarie] ([IdSalarie])
) 
