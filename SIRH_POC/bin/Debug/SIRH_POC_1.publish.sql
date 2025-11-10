/*
Script de déploiement pour SIRH_POC

Ce code a été généré par un outil.
Les modifications apportées à ce fichier peuvent entraîner un comportement incorrect et seront perdues si
le code est régénéré.
*/

GO
SET ANSI_NULLS, ANSI_PADDING, ANSI_WARNINGS, ARITHABORT, CONCAT_NULL_YIELDS_NULL, QUOTED_IDENTIFIER ON;

SET NUMERIC_ROUNDABORT OFF;


GO
:setvar DatabaseName "SIRH_POC"
:setvar DefaultFilePrefix "SIRH_POC"
:setvar DefaultDataPath "C:\Users\erwin\AppData\Local\Microsoft\Microsoft SQL Server Local DB\Instances\PocInstance\"
:setvar DefaultLogPath "C:\Users\erwin\AppData\Local\Microsoft\Microsoft SQL Server Local DB\Instances\PocInstance\"

GO
:on error exit
GO
/*
Détectez le mode SQLCMD et désactivez l’exécution de script si le mode SQLCMD n’est pas pris en charge.
Pour réactiver le script après l’activation du mode SQLCMD, exécutez ce qui suit : 
SET NOEXEC OFF; 
*/
:setvar __IsSqlCmdEnabled "True"
GO
IF N'$(__IsSqlCmdEnabled)' NOT LIKE N'True'
    BEGIN
        PRINT N'Le mode SQLCMD doit être activé de manière à pouvoir exécuter ce script.';
        SET NOEXEC ON;
    END


GO
USE [master];


GO

IF (DB_ID(N'$(DatabaseName)') IS NOT NULL) 
BEGIN
    ALTER DATABASE [$(DatabaseName)]
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE [$(DatabaseName)];
END

GO
PRINT N'Création de la base de données $(DatabaseName)...'
GO
CREATE DATABASE [$(DatabaseName)]
    ON 
    PRIMARY(NAME = [$(DatabaseName)], FILENAME = N'$(DefaultDataPath)$(DefaultFilePrefix)_Primary.mdf')
    LOG ON (NAME = [$(DatabaseName)_log], FILENAME = N'$(DefaultLogPath)$(DefaultFilePrefix)_Primary.ldf') COLLATE SQL_Latin1_General_CP1_CI_AS
GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET AUTO_CLOSE OFF 
            WITH ROLLBACK IMMEDIATE;
    END


GO
USE [$(DatabaseName)];


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET ANSI_NULLS ON,
                ANSI_PADDING ON,
                ANSI_WARNINGS ON,
                ARITHABORT ON,
                CONCAT_NULL_YIELDS_NULL ON,
                NUMERIC_ROUNDABORT OFF,
                QUOTED_IDENTIFIER ON,
                ANSI_NULL_DEFAULT ON,
                CURSOR_DEFAULT LOCAL,
                CURSOR_CLOSE_ON_COMMIT OFF,
                AUTO_CREATE_STATISTICS ON,
                AUTO_SHRINK OFF,
                AUTO_UPDATE_STATISTICS ON,
                RECURSIVE_TRIGGERS OFF 
            WITH ROLLBACK IMMEDIATE;
    END


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET ALLOW_SNAPSHOT_ISOLATION OFF;
    END


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET READ_COMMITTED_SNAPSHOT OFF 
            WITH ROLLBACK IMMEDIATE;
    END


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET AUTO_UPDATE_STATISTICS_ASYNC OFF,
                PAGE_VERIFY NONE,
                DATE_CORRELATION_OPTIMIZATION OFF,
                DISABLE_BROKER,
                PARAMETERIZATION SIMPLE,
                SUPPLEMENTAL_LOGGING OFF 
            WITH ROLLBACK IMMEDIATE;
    END


GO
IF IS_SRVROLEMEMBER(N'sysadmin') = 1
    BEGIN
        IF EXISTS (SELECT 1
                   FROM   [master].[dbo].[sysdatabases]
                   WHERE  [name] = N'$(DatabaseName)')
            BEGIN
                EXECUTE sp_executesql N'ALTER DATABASE [$(DatabaseName)]
    SET TRUSTWORTHY OFF,
        DB_CHAINING OFF 
    WITH ROLLBACK IMMEDIATE';
            END
    END
ELSE
    BEGIN
        PRINT N'Impossible de modifier les paramètres de base de données. Vous devez être administrateur système pour appliquer ces paramètres.';
    END


GO
IF IS_SRVROLEMEMBER(N'sysadmin') = 1
    BEGIN
        IF EXISTS (SELECT 1
                   FROM   [master].[dbo].[sysdatabases]
                   WHERE  [name] = N'$(DatabaseName)')
            BEGIN
                EXECUTE sp_executesql N'ALTER DATABASE [$(DatabaseName)]
    SET HONOR_BROKER_PRIORITY OFF 
    WITH ROLLBACK IMMEDIATE';
            END
    END
ELSE
    BEGIN
        PRINT N'Impossible de modifier les paramètres de base de données. Vous devez être administrateur système pour appliquer ces paramètres.';
    END


GO
ALTER DATABASE [$(DatabaseName)]
    SET TARGET_RECOVERY_TIME = 0 SECONDS 
    WITH ROLLBACK IMMEDIATE;


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET FILESTREAM(NON_TRANSACTED_ACCESS = OFF),
                CONTAINMENT = NONE 
            WITH ROLLBACK IMMEDIATE;
    END


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET AUTO_CREATE_STATISTICS ON(INCREMENTAL = OFF),
                MEMORY_OPTIMIZED_ELEVATE_TO_SNAPSHOT = OFF,
                DELAYED_DURABILITY = DISABLED 
            WITH ROLLBACK IMMEDIATE;
    END


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET QUERY_STORE (QUERY_CAPTURE_MODE = ALL, DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_PLANS_PER_QUERY = 200, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 367), MAX_STORAGE_SIZE_MB = 100) 
            WITH ROLLBACK IMMEDIATE;
    END


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET QUERY_STORE = OFF 
            WITH ROLLBACK IMMEDIATE;
    END


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE SCOPED CONFIGURATION SET MAXDOP = 0;
        ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET MAXDOP = PRIMARY;
        ALTER DATABASE SCOPED CONFIGURATION SET LEGACY_CARDINALITY_ESTIMATION = OFF;
        ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET LEGACY_CARDINALITY_ESTIMATION = PRIMARY;
        ALTER DATABASE SCOPED CONFIGURATION SET PARAMETER_SNIFFING = ON;
        ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET PARAMETER_SNIFFING = PRIMARY;
        ALTER DATABASE SCOPED CONFIGURATION SET QUERY_OPTIMIZER_HOTFIXES = OFF;
        ALTER DATABASE SCOPED CONFIGURATION FOR SECONDARY SET QUERY_OPTIMIZER_HOTFIXES = PRIMARY;
    END


GO
IF EXISTS (SELECT 1
           FROM   [master].[dbo].[sysdatabases]
           WHERE  [name] = N'$(DatabaseName)')
    BEGIN
        ALTER DATABASE [$(DatabaseName)]
            SET TEMPORAL_HISTORY_RETENTION ON 
            WITH ROLLBACK IMMEDIATE;
    END


GO
IF fulltextserviceproperty(N'IsFulltextInstalled') = 1
    EXECUTE sp_fulltext_database 'enable';


GO
PRINT N'Création de Schéma [hro]...';


GO
CREATE SCHEMA [hro]
    AUTHORIZATION [dbo];


GO
PRINT N'Création de Schéma [rdr]...';


GO
CREATE SCHEMA [rdr]
    AUTHORIZATION [dbo];


GO
PRINT N'Création de Schéma [ref]...';


GO
CREATE SCHEMA [ref]
    AUTHORIZATION [dbo];


GO
PRINT N'Création de Table [hro].[Vehicule]...';


GO
CREATE TABLE [hro].[Vehicule] (
    [IdVehicule]       INT             IDENTITY (1, 1) NOT NULL,
    [IdSalarie]        INT             NOT NULL,
    [Immatriculation]  NVARCHAR (15)   NOT NULL,
    [Categorie]        NVARCHAR (50)   NULL,
    [DateAffectation]  DATETIME        NULL,
    [Energie]          NVARCHAR (250)  NULL,
    [Etablissement]    NVARCHAR (250)  NULL,
    [Marque]           NVARCHAR (250)  NULL,
    [Modele]           NVARCHAR (250)  NULL,
    [NbPlace]          INT             NULL,
    [Redevance]        DECIMAL (18, 2) NULL,
    [Societe]          NVARCHAR (250)  NULL,
    [Transmission]     NVARCHAR (250)  NULL,
    [DateModification] DATETIME        NOT NULL,
    PRIMARY KEY CLUSTERED ([IdVehicule] ASC)
);


GO
PRINT N'Création de Table [hro].[StructureEntite]...';


GO
CREATE TABLE [hro].[StructureEntite] (
    [IdStructureEntite]    INT      IDENTITY (1, 1) NOT NULL,
    [IdStructure]          INT      NOT NULL,
    [IdEntite]             INT      NOT NULL,
    [IdEntiteMere]         INT      NULL,
    [IdGroupeValideurRh]   INT      NULL,
    [IdSalarieResponsable] INT      NULL,
    [DateEffet]            DATETIME NULL,
    [DateFinEffet]         DATETIME NULL,
    [DateCreation]         DATETIME NOT NULL,
    [DateModification]     DATETIME NOT NULL,
    PRIMARY KEY CLUSTERED ([IdStructureEntite] ASC)
);


GO
PRINT N'Création de Table [hro].[Structure]...';


GO
CREATE TABLE [hro].[Structure] (
    [IdStructure]      INT            IDENTITY (1, 1) NOT NULL,
    [Libelle]          NVARCHAR (100) NOT NULL,
    [DateCreation]     DATETIME       NOT NULL,
    [DateModification] DATETIME       NOT NULL,
    PRIMARY KEY CLUSTERED ([IdStructure] ASC)
);


GO
PRINT N'Création de Table [hro].[SalarieResponsableGroupeRh]...';


GO
CREATE TABLE [hro].[SalarieResponsableGroupeRh] (
    [IdSalarieResponsableGroupeRh] INT      IDENTITY (1, 1) NOT NULL,
    [IdSalarieResponsable]         INT      NOT NULL,
    [IdGroupeValideur]             INT      NOT NULL,
    [DateAffectation]              DATETIME NOT NULL,
    PRIMARY KEY CLUSTERED ([IdSalarieResponsableGroupeRh] ASC)
);


GO
PRINT N'Création de Table [hro].[Salarie]...';


GO
CREATE TABLE [hro].[Salarie] (
    [IdSalarie]                 INT             IDENTITY (1, 1) NOT NULL,
    [IdNatureContrat]           INT             NULL,
    [IdRegroupementMetier]      INT             NULL,
    [IdEntitePaie]              INT             NULL,
    [Matricule]                 NVARCHAR (10)   NOT NULL,
    [NumSecuriteSociale]        NVARCHAR (15)   NULL,
    [NumSecuriteSocialeCle]     NVARCHAR (5)    NULL,
    [Nom]                       NVARCHAR (250)  NULL,
    [NomJeuneFille]             NVARCHAR (250)  NULL,
    [Prenom1]                   NVARCHAR (250)  NULL,
    [Prenom2]                   NVARCHAR (250)  NULL,
    [PrenomUsuel]               NVARCHAR (250)  NULL,
    [DateNaissance]             DATETIME        NULL,
    [NaissanceCommune]          NVARCHAR (250)  NULL,
    [NaissanceCodeDepartement]  NVARCHAR (250)  NULL,
    [NaissanceCodeIso2Pays]     NVARCHAR (5)    NULL,
    [AdresseRue1]               NVARCHAR (MAX)  NULL,
    [AdresseRue2]               NVARCHAR (MAX)  NULL,
    [AdresseCodePostal]         NVARCHAR (10)   NULL,
    [AdresseCommune]            NVARCHAR (250)  NULL,
    [AdresseCodeIso2Pays]       NVARCHAR (5)    NULL,
    [NationaliteCodeIso2Pays]   NVARCHAR (5)    NULL,
    [SituationFamiliale]        NVARCHAR (100)  NULL,
    [NbPersonneACharge]         INT             NULL,
    [NbEnfants]                 INT             NULL,
    [CarteSejourNum]            NVARCHAR (20)   NULL,
    [CarteSejourDateExpiration] DATETIME        NULL,
    [CarteSejourDelivreePar]    NVARCHAR (250)  NULL,
    [TravailleurHandicape]      BIT             NULL,
    [DateDebutCotorep]          DATETIME        NULL,
    [DateFinCotorep]            DATETIME        NULL,
    [TauxInvalidite]            NVARCHAR (5)    NULL,
    [HandiSuiteAccident]        NVARCHAR (5)    NULL,
    [DateAnciennete]            DATETIME        NULL,
    [DateDepart]                DATETIME        NULL,
    [DateEmbauche]              DATETIME        NULL,
    [DateEntreePoste]           DATETIME        NULL,
    [DateEntreeEtab]            DATETIME        NULL,
    [DateSortieEtab]            DATETIME        NULL,
    [TauxActivite]              NVARCHAR (15)   NULL,
    [CodeSocodot]               NVARCHAR (10)   NULL,
    [SalaireBase]               DECIMAL (18, 2) NULL,
    [TelPersonnel]              NVARCHAR (15)   NULL,
    [EmailPersonnel]            NVARCHAR (250)  NULL,
    [NomAprevenir]              NVARCHAR (250)  NULL,
    [PrenomAprevenir]           NVARCHAR (250)  NULL,
    [TelAprevenir]              NVARCHAR (15)   NULL,
    [MailAprevenir]             NVARCHAR (15)   NULL,
    [Gta]                       NVARCHAR (10)   NULL,
    [MotifSuspension]           NVARCHAR (MAX)  NULL,
    [DateDebuSuspension]        DATETIME        NULL,
    [DateFinSuspension]         DATETIME        NULL,
    [EmailPro]                  NVARCHAR (250)  NULL,
    [Upn]                       NVARCHAR (250)  NULL,
    [CodeAnalytique]            NVARCHAR (50)   NULL,
    [CodeAnalytiquePap]         NVARCHAR (50)   NULL,
    [LibelleAnalytique]         NVARCHAR (250)  NULL,
    [DateCreation]              DATETIME        NOT NULL,
    [DateModification]          DATETIME        NOT NULL,
    PRIMARY KEY CLUSTERED ([IdSalarie] ASC)
);


GO
PRINT N'Création de Table [hro].[GroupeValideurRh]...';


GO
CREATE TABLE [hro].[GroupeValideurRh] (
    [IdGroupeValideurRh] INT            IDENTITY (1, 1) NOT NULL,
    [Code]               NVARCHAR (250) NOT NULL,
    [Libelle]            NVARCHAR (250) NOT NULL,
    [DateCreation]       DATETIME       NOT NULL,
    PRIMARY KEY CLUSTERED ([IdGroupeValideurRh] ASC)
);


GO
PRINT N'Création de Table [hro].[Entite]...';


GO
CREATE TABLE [hro].[Entite] (
    [IdEntite]                 INT            IDENTITY (1, 1) NOT NULL,
    [IdSalarieResponsable]     INT            NULL,
    [CodeEntite]               NVARCHAR (50)  NOT NULL,
    [Grs]                      NVARCHAR (MAX) NULL,
    [Libelle]                  NVARCHAR (250) NULL,
    [TypeEntite]               NVARCHAR (100) NULL,
    [DateOuverture]            DATETIME       NULL,
    [DateFermeture]            DATETIME       NULL,
    [NumVoie]                  NVARCHAR (50)  NULL,
    [BisTer]                   NVARCHAR (50)  NULL,
    [TypeVoie]                 NVARCHAR (250) NULL,
    [NomVoie]                  NVARCHAR (MAX) NULL,
    [ComplementAdresse]        NVARCHAR (MAX) NULL,
    [CodePostal]               NVARCHAR (10)  NULL,
    [CodeInsee]                NVARCHAR (10)  NULL,
    [CodePays]                 NVARCHAR (10)  NULL,
    [AdresseInter]             NVARCHAR (MAX) NULL,
    [AdresseInterSuite]        NVARCHAR (MAX) NULL,
    [AdresseInterSuite2]       NVARCHAR (MAX) NULL,
    [AdresseInterSuite3]       NVARCHAR (MAX) NULL,
    [CodeDistributionEtranger] NVARCHAR (50)  NULL,
    [IdentiteDestinataire]     NVARCHAR (100) NULL,
    [NumTel]                   NVARCHAR (15)  NULL,
    [NumFax]                   NVARCHAR (15)  NULL,
    [AdresseEmail]             NVARCHAR (500) NULL,
    [Contact]                  NVARCHAR (100) NULL,
    [NbMoisPaie]               INT            NULL,
    [DateEffet]                DATETIME       NULL,
    [DateCreation]             DATETIME       NOT NULL,
    [DateModification]         DATETIME       NOT NULL,
    PRIMARY KEY CLUSTERED ([IdEntite] ASC)
);


GO
PRINT N'Création de Table [hro].[Affectation]...';


GO
CREATE TABLE [hro].[Affectation] (
    [IdAffectation]    INT      IDENTITY (1, 1) NOT NULL,
    [IdStructure]      INT      NOT NULL,
    [IdEntite]         INT      NULL,
    [IdSalarie]        INT      NOT NULL,
    [DateCreation]     DATETIME NOT NULL,
    [DateEffet]        DATETIME NULL,
    [DateFinEffet]     DATETIME NULL,
    [DateModification] DATETIME NOT NULL,
    PRIMARY KEY CLUSTERED ([IdAffectation] ASC)
);


GO
PRINT N'Création de Table [rdr].[TypeCampagne]...';


GO
CREATE TABLE [rdr].[TypeCampagne] (
    [IdTypeCampagne]      INT             IDENTITY (1, 1) NOT NULL,
    [College]             NVARCHAR (450)  NOT NULL,
    [PartPfaGroupe]       DECIMAL (18, 2) NOT NULL,
    [Pourcentage]         DECIMAL (18, 2) NOT NULL,
    [SalaireDebutTranche] DECIMAL (18, 2) NOT NULL,
    [SalaireFinTranche]   DECIMAL (18, 2) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdTypeCampagne] ASC)
);


GO
PRINT N'Création de Table [rdr].[Rubrique]...';


GO
CREATE TABLE [rdr].[Rubrique] (
    [IdRubrique]   INT            IDENTITY (1, 1) NOT NULL,
    [CodeRubrique] NVARCHAR (250) NOT NULL,
    [CodeElement]  NVARCHAR (250) NOT NULL,
    [Intitule]     NVARCHAR (250) NOT NULL,
    [Ordre]        INT            NULL,
    PRIMARY KEY CLUSTERED ([IdRubrique] ASC)
);


GO
PRINT N'Création de Table [rdr].[Proposition]...';


GO
CREATE TABLE [rdr].[Proposition] (
    [IdProposition]              INT             IDENTITY (1, 1) NOT NULL,
    [IdCampagne]                 INT             NOT NULL,
    [IdSalarie]                  INT             NOT NULL,
    [IdVehicule]                 INT             NULL,
    [IdCoefficient]              INT             NULL,
    [IdNiveau]                   INT             NULL,
    [IdEchelon]                  INT             NULL,
    [IdEmploi]                   INT             NULL,
    [IdCategorie]                INT             NULL,
    [StatusDirecteur]            NVARCHAR (150)  NOT NULL,
    [StatusRh]                   NVARCHAR (150)  NULL,
    [Salaire]                    DECIMAL (18, 2) NOT NULL,
    [SalaireBrutPropose]         DECIMAL (18, 2) NULL,
    [PourcentageAug]             DECIMAL (18, 2) NOT NULL,
    [PartPfaSalarie]             DECIMAL (18, 2) NOT NULL,
    [EstMontantPfaLibre]         BIT             NOT NULL,
    [MontantPfa]                 DECIMAL (18, 2) NOT NULL,
    [MontantAug]                 DECIMAL (18, 2) NOT NULL,
    [ChangementContrat]          BIT             NOT NULL,
    [Promotion]                  BIT             NOT NULL,
    [PrimeExceptionnellePropose] DECIMAL (18, 2) NOT NULL,
    [RevueCarriere]              NVARCHAR (MAX)  NULL,
    [MontantRedevance]           DECIMAL (18, 2) NULL,
    [NbMoisPfa]                  DECIMAL (18, 2) NULL,
    [PartPfaAgence]              DECIMAL (18, 2) NULL,
    [PartPfaGroupe]              DECIMAL (18, 2) NULL,
    [TauxPresence]               DECIMAL (18, 2) NULL,
    [Commentaire]                NVARCHAR (MAX)  NULL,
    [UpnEditeur]                 NVARCHAR (450)  NOT NULL,
    [TypeUserEditeur]            INT             NOT NULL,
    [DateOperation]              DATETIME        NOT NULL,
    [NomEditeur]                 NVARCHAR (250)  NULL,
    PRIMARY KEY CLUSTERED ([IdProposition] ASC)
);


GO
PRINT N'Création de Table [rdr].[Prime]...';


GO
CREATE TABLE [rdr].[Prime] (
    [IdPrime]              INT             IDENTITY (1, 1) NOT NULL,
    [IdImportFichier]      INT             NOT NULL,
    [IdSalarie]            INT             NOT NULL,
    [IdEntiteCampagne]     INT             NOT NULL,
    [IdCategorie]          INT             NOT NULL,
    [IdRubrique]           INT             NOT NULL,
    [Mois]                 INT             NOT NULL,
    [Annee]                INT             NOT NULL,
    [CodeGxpEtablissement] NVARCHAR (100)  NOT NULL,
    [TauxActivite]         DECIMAL (18, 2) NULL,
    [Nombre]               DECIMAL (18, 2) NULL,
    [Montant]              DECIMAL (18, 2) NULL,
    PRIMARY KEY CLUSTERED ([IdPrime] ASC)
);


GO
PRINT N'Création de Table [rdr].[ImportFichier]...';


GO
CREATE TABLE [rdr].[ImportFichier] (
    [IdImportFichier] INT            IDENTITY (1, 1) NOT NULL,
    [NomFichier]      NVARCHAR (500) NOT NULL,
    [Resultat]        NVARCHAR (250) NOT NULL,
    [DateImport]      DATETIME       NOT NULL,
    PRIMARY KEY CLUSTERED ([IdImportFichier] ASC)
);


GO
PRINT N'Création de Table [rdr].[EntiteCampagne]...';


GO
CREATE TABLE [rdr].[EntiteCampagne] (
    [IdEntiteCampagne] INT IDENTITY (1, 1) NOT NULL,
    [IdEntite]         INT NOT NULL,
    [IdCampagne]       INT NOT NULL,
    [IdTypeCampagne]   INT NOT NULL,
    PRIMARY KEY CLUSTERED ([IdEntiteCampagne] ASC)
);


GO
PRINT N'Création de Table [rdr].[CampagneTypeCampagne]...';


GO
CREATE TABLE [rdr].[CampagneTypeCampagne] (
    [IdCampagneTypeCampagne] INT IDENTITY (1, 1) NOT NULL,
    [IdCampagne]             INT NOT NULL,
    [IdTypeCampagne]         INT NOT NULL,
    PRIMARY KEY CLUSTERED ([IdCampagneTypeCampagne] ASC)
);


GO
PRINT N'Création de Table [rdr].[CampagneCoefficientPfa]...';


GO
CREATE TABLE [rdr].[CampagneCoefficientPfa] (
    [IdCampagneCoefficient] INT             IDENTITY (1, 1) NOT NULL,
    [IdCampagne]            INT             NOT NULL,
    [IdCoefficient]         INT             NOT NULL,
    [TauxPfa]               DECIMAL (18, 2) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdCampagneCoefficient] ASC)
);


GO
PRINT N'Création de Table [rdr].[Campagne]...';


GO
CREATE TABLE [rdr].[Campagne] (
    [IdCampagne]  INT            IDENTITY (1, 1) NOT NULL,
    [NomCampagne] NVARCHAR (250) NOT NULL,
    [Annee]       INT            NOT NULL,
    [DateDebut]   DATE           NOT NULL,
    [DateFin]     DATE           NULL,
    PRIMARY KEY CLUSTERED ([IdCampagne] ASC)
);


GO
PRINT N'Création de Table [ref].[NatureContrat]...';


GO
CREATE TABLE [ref].[NatureContrat] (
    [IdNatureContrat] INT            IDENTITY (1, 1) NOT NULL,
    [Code]            NVARCHAR (250) NOT NULL,
    [Libelle]         NVARCHAR (250) NOT NULL,
    [CodeContrat]     NVARCHAR (250) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdNatureContrat] ASC)
);


GO
PRINT N'Création de Table [ref].[Emploi]...';


GO
CREATE TABLE [ref].[Emploi] (
    [IdEmploi] INT            IDENTITY (1, 1) NOT NULL,
    [Code]     NVARCHAR (250) NOT NULL,
    [Libelle]  NVARCHAR (250) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdEmploi] ASC)
);


GO
PRINT N'Création de Table [ref].[Echelon]...';


GO
CREATE TABLE [ref].[Echelon] (
    [IdEchelon] INT            IDENTITY (1, 1) NOT NULL,
    [Code]      NVARCHAR (250) NOT NULL,
    [Libelle]   NVARCHAR (250) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdEchelon] ASC)
);


GO
PRINT N'Création de Table [ref].[Coefficient]...';


GO
CREATE TABLE [ref].[Coefficient] (
    [IdCoefficient] INT            IDENTITY (1, 1) NOT NULL,
    [Code]          NVARCHAR (250) NOT NULL,
    [Libelle]       NVARCHAR (250) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdCoefficient] ASC)
);


GO
PRINT N'Création de Table [ref].[Categorie]...';


GO
CREATE TABLE [ref].[Categorie] (
    [IdCategorie] INT            IDENTITY (1, 1) NOT NULL,
    [Code]        NVARCHAR (250) NOT NULL,
    [Libelle]     NVARCHAR (250) NOT NULL,
    [Groupe]      NVARCHAR (250) NULL,
    PRIMARY KEY CLUSTERED ([IdCategorie] ASC)
);


GO
PRINT N'Création de Table [ref].[RegroupementMetier]...';


GO
CREATE TABLE [ref].[RegroupementMetier] (
    [IdRegroupementMetier] INT            IDENTITY (1, 1) NOT NULL,
    [Code]                 NVARCHAR (250) NOT NULL,
    [Libelle]              NVARCHAR (250) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdRegroupementMetier] ASC)
);


GO
PRINT N'Création de Table [ref].[Niveau]...';


GO
CREATE TABLE [ref].[Niveau] (
    [IdNiveau] INT            IDENTITY (1, 1) NOT NULL,
    [Code]     NVARCHAR (250) NOT NULL,
    [Libelle]  NVARCHAR (250) NOT NULL,
    PRIMARY KEY CLUSTERED ([IdNiveau] ASC)
);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[Vehicule]...';


GO
ALTER TABLE [hro].[Vehicule]
    ADD FOREIGN KEY ([IdSalarie]) REFERENCES [hro].[Salarie] ([IdSalarie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[StructureEntite]...';


GO
ALTER TABLE [hro].[StructureEntite]
    ADD FOREIGN KEY ([IdStructure]) REFERENCES [hro].[Structure] ([IdStructure]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[StructureEntite]...';


GO
ALTER TABLE [hro].[StructureEntite]
    ADD FOREIGN KEY ([IdEntite]) REFERENCES [hro].[Entite] ([IdEntite]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[StructureEntite]...';


GO
ALTER TABLE [hro].[StructureEntite]
    ADD FOREIGN KEY ([IdEntiteMere]) REFERENCES [hro].[Entite] ([IdEntite]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[StructureEntite]...';


GO
ALTER TABLE [hro].[StructureEntite]
    ADD FOREIGN KEY ([IdGroupeValideurRh]) REFERENCES [hro].[GroupeValideurRh] ([IdGroupeValideurRh]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[StructureEntite]...';


GO
ALTER TABLE [hro].[StructureEntite]
    ADD FOREIGN KEY ([IdSalarieResponsable]) REFERENCES [hro].[Salarie] ([IdSalarie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[SalarieResponsableGroupeRh]...';


GO
ALTER TABLE [hro].[SalarieResponsableGroupeRh]
    ADD FOREIGN KEY ([IdGroupeValideur]) REFERENCES [hro].[GroupeValideurRh] ([IdGroupeValideurRh]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[SalarieResponsableGroupeRh]...';


GO
ALTER TABLE [hro].[SalarieResponsableGroupeRh]
    ADD FOREIGN KEY ([IdSalarieResponsable]) REFERENCES [hro].[Salarie] ([IdSalarie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[Salarie]...';


GO
ALTER TABLE [hro].[Salarie]
    ADD FOREIGN KEY ([IdNatureContrat]) REFERENCES [ref].[NatureContrat] ([IdNatureContrat]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[Salarie]...';


GO
ALTER TABLE [hro].[Salarie]
    ADD FOREIGN KEY ([IdRegroupementMetier]) REFERENCES [ref].[RegroupementMetier] ([IdRegroupementMetier]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[Salarie]...';


GO
ALTER TABLE [hro].[Salarie]
    ADD FOREIGN KEY ([IdEntitePaie]) REFERENCES [hro].[Entite] ([IdEntite]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[Entite]...';


GO
ALTER TABLE [hro].[Entite]
    ADD FOREIGN KEY ([IdSalarieResponsable]) REFERENCES [hro].[Salarie] ([IdSalarie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[Affectation]...';


GO
ALTER TABLE [hro].[Affectation]
    ADD FOREIGN KEY ([IdStructure]) REFERENCES [hro].[Structure] ([IdStructure]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[Affectation]...';


GO
ALTER TABLE [hro].[Affectation]
    ADD FOREIGN KEY ([IdEntite]) REFERENCES [hro].[Entite] ([IdEntite]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [hro].[Affectation]...';


GO
ALTER TABLE [hro].[Affectation]
    ADD FOREIGN KEY ([IdSalarie]) REFERENCES [hro].[Salarie] ([IdSalarie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Proposition]...';


GO
ALTER TABLE [rdr].[Proposition]
    ADD FOREIGN KEY ([IdCampagne]) REFERENCES [rdr].[Campagne] ([IdCampagne]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Proposition]...';


GO
ALTER TABLE [rdr].[Proposition]
    ADD FOREIGN KEY ([IdSalarie]) REFERENCES [hro].[Salarie] ([IdSalarie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Proposition]...';


GO
ALTER TABLE [rdr].[Proposition]
    ADD FOREIGN KEY ([IdVehicule]) REFERENCES [hro].[Vehicule] ([IdVehicule]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Proposition]...';


GO
ALTER TABLE [rdr].[Proposition]
    ADD FOREIGN KEY ([IdCoefficient]) REFERENCES [ref].[Coefficient] ([IdCoefficient]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Proposition]...';


GO
ALTER TABLE [rdr].[Proposition]
    ADD FOREIGN KEY ([IdNiveau]) REFERENCES [ref].[Niveau] ([IdNiveau]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Proposition]...';


GO
ALTER TABLE [rdr].[Proposition]
    ADD FOREIGN KEY ([IdEchelon]) REFERENCES [ref].[Echelon] ([IdEchelon]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Proposition]...';


GO
ALTER TABLE [rdr].[Proposition]
    ADD FOREIGN KEY ([IdEmploi]) REFERENCES [ref].[Emploi] ([IdEmploi]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Proposition]...';


GO
ALTER TABLE [rdr].[Proposition]
    ADD FOREIGN KEY ([IdCategorie]) REFERENCES [ref].[Categorie] ([IdCategorie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Prime]...';


GO
ALTER TABLE [rdr].[Prime]
    ADD FOREIGN KEY ([IdImportFichier]) REFERENCES [rdr].[ImportFichier] ([IdImportFichier]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Prime]...';


GO
ALTER TABLE [rdr].[Prime]
    ADD FOREIGN KEY ([IdSalarie]) REFERENCES [hro].[Salarie] ([IdSalarie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Prime]...';


GO
ALTER TABLE [rdr].[Prime]
    ADD FOREIGN KEY ([IdEntiteCampagne]) REFERENCES [rdr].[EntiteCampagne] ([IdEntiteCampagne]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Prime]...';


GO
ALTER TABLE [rdr].[Prime]
    ADD FOREIGN KEY ([IdCategorie]) REFERENCES [ref].[Categorie] ([IdCategorie]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[Prime]...';


GO
ALTER TABLE [rdr].[Prime]
    ADD FOREIGN KEY ([IdRubrique]) REFERENCES [rdr].[Rubrique] ([IdRubrique]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[EntiteCampagne]...';


GO
ALTER TABLE [rdr].[EntiteCampagne]
    ADD FOREIGN KEY ([IdEntite]) REFERENCES [hro].[Entite] ([IdEntite]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[EntiteCampagne]...';


GO
ALTER TABLE [rdr].[EntiteCampagne]
    ADD FOREIGN KEY ([IdCampagne]) REFERENCES [rdr].[Campagne] ([IdCampagne]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[EntiteCampagne]...';


GO
ALTER TABLE [rdr].[EntiteCampagne]
    ADD FOREIGN KEY ([IdTypeCampagne]) REFERENCES [rdr].[TypeCampagne] ([IdTypeCampagne]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[CampagneTypeCampagne]...';


GO
ALTER TABLE [rdr].[CampagneTypeCampagne]
    ADD FOREIGN KEY ([IdCampagne]) REFERENCES [rdr].[Campagne] ([IdCampagne]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[CampagneTypeCampagne]...';


GO
ALTER TABLE [rdr].[CampagneTypeCampagne]
    ADD FOREIGN KEY ([IdTypeCampagne]) REFERENCES [rdr].[TypeCampagne] ([IdTypeCampagne]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[CampagneCoefficientPfa]...';


GO
ALTER TABLE [rdr].[CampagneCoefficientPfa]
    ADD FOREIGN KEY ([IdCampagne]) REFERENCES [rdr].[Campagne] ([IdCampagne]);


GO
PRINT N'Création de Clé étrangère contrainte sans nom sur [rdr].[CampagneCoefficientPfa]...';


GO
ALTER TABLE [rdr].[CampagneCoefficientPfa]
    ADD FOREIGN KEY ([IdCoefficient]) REFERENCES [ref].[Coefficient] ([IdCoefficient]);


GO
DECLARE @VarDecimalSupported AS BIT;

SELECT @VarDecimalSupported = 0;

IF ((ServerProperty(N'EngineEdition') = 3)
    AND (((@@microsoftversion / power(2, 24) = 9)
          AND (@@microsoftversion & 0xffff >= 3024))
         OR ((@@microsoftversion / power(2, 24) = 10)
             AND (@@microsoftversion & 0xffff >= 1600))))
    SELECT @VarDecimalSupported = 1;

IF (@VarDecimalSupported > 0)
    BEGIN
        EXECUTE sp_db_vardecimal_storage_format N'$(DatabaseName)', 'ON';
    END


GO
PRINT N'Mise à jour terminée.';


GO
