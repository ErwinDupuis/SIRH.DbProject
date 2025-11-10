CREATE TABLE [hro].[SalarieResponsableGroupeRh]
(
    [IdSalarieResponsableGroupeRh] [int] IDENTITY(1,1) NOT NULL,
    [IdSalarieResponsable] [int] NOT NULL,
    [IdGroupeValideur] [int] NOT NULL,
    [DateAffectation] [datetime] NOT NULL,
    [DateCreation] [datetime] NOT NULL,
    [DateModification] [datetime] NULL,

    PRIMARY KEY ([IdSalarieResponsableGroupeRh]),
    FOREIGN KEY([IdGroupeValideur]) REFERENCES [hro].[GroupeValideurRh] ([IdGroupeValideurRh]),
    FOREIGN KEY([IdSalarieResponsable]) REFERENCES [hro].[Salarie] ([IdSalarie])
)
