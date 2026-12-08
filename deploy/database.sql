IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261020181249_mig1'
)
BEGIN
    CREATE TABLE [Abouts] (
        [AboutID] int NOT NULL IDENTITY,
        [NameSurname] nvarchar(max) NOT NULL,
        [JobTitle] nvarchar(max) NOT NULL,
        [Location] nvarchar(max) NOT NULL,
        [Expert] nvarchar(max) NOT NULL,
        [Email] nvarchar(max) NOT NULL,
        [Description] nvarchar(max) NOT NULL,
        [OpentoWork] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Abouts] PRIMARY KEY ([AboutID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261020181249_mig1'
)
BEGIN
    CREATE TABLE [Contacts] (
        [ContactId] int NOT NULL IDENTITY,
        [Description] nvarchar(max) NULL,
        [Email] nvarchar(max) NULL,
        [Linkedin] nvarchar(max) NULL,
        [Location] nvarchar(max) NULL,
        [Github] nvarchar(max) NULL,
        [SubDescription] nvarchar(max) NULL,
        CONSTRAINT [PK_Contacts] PRIMARY KEY ([ContactId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261020181249_mig1'
)
BEGIN
    CREATE TABLE [Educations] (
        [EducationID] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [SubTitle] nvarchar(max) NULL,
        [Description] nvarchar(max) NOT NULL,
        [Duration] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Educations] PRIMARY KEY ([EducationID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261020181249_mig1'
)
BEGIN
    CREATE TABLE [Experiences] (
        [ExperienceID] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [CompanyName] nvarchar(max) NULL,
        [Description] nvarchar(max) NOT NULL,
        [SideTitle] nvarchar(max) NOT NULL,
        [Duration] nvarchar(max) NOT NULL,
        [WorkType] nvarchar(max) NOT NULL,
        [IsActive] bit NOT NULL,
        CONSTRAINT [PK_Experiences] PRIMARY KEY ([ExperienceID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261020181249_mig1'
)
BEGIN
    CREATE TABLE [HeroSections] (
        [HeroSectionId] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [SubTitle] nvarchar(max) NOT NULL,
        [Description] nvarchar(max) NOT NULL,
        [ImageUrl] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_HeroSections] PRIMARY KEY ([HeroSectionId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261020181249_mig1'
)
BEGIN
    CREATE TABLE [Messages] (
        [MessageID] int NOT NULL IDENTITY,
        [NameSurname] nvarchar(max) NOT NULL,
        [Email] nvarchar(max) NOT NULL,
        [Subject] nvarchar(max) NOT NULL,
        [MessageDetail] nvarchar(max) NOT NULL,
        [SendDate] datetime2 NOT NULL,
        [IsRead] bit NOT NULL,
        CONSTRAINT [PK_Messages] PRIMARY KEY ([MessageID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261020181249_mig1'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261020181249_mig1', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261105183551_mig3'
)
BEGIN
    CREATE TABLE [Categories] (
        [CategoryID] int NOT NULL IDENTITY,
        [CategoryName] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Categories] PRIMARY KEY ([CategoryID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261105183551_mig3'
)
BEGIN
    CREATE TABLE [Projects] (
        [ProjectID] int NOT NULL IDENTITY,
        [ProjectName] nvarchar(max) NOT NULL,
        [ProjectDescription] nvarchar(max) NOT NULL,
        [ProjectUrl] nvarchar(max) NOT NULL,
        [ProjectImageUrl] nvarchar(max) NOT NULL,
        [CategoryID] int NOT NULL,
        CONSTRAINT [PK_Projects] PRIMARY KEY ([ProjectID]),
        CONSTRAINT [FK_Projects_Categories_CategoryID] FOREIGN KEY ([CategoryID]) REFERENCES [Categories] ([CategoryID]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261105183551_mig3'
)
BEGIN
    CREATE INDEX [IX_Projects_CategoryID] ON [Projects] ([CategoryID]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261105183551_mig3'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261105183551_mig3', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261115211449_AddGithubUrlToProject'
)
BEGIN
    ALTER TABLE [Projects] ADD [GithubUrl] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261115211449_AddGithubUrlToProject'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261115211449_AddGithubUrlToProject', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261115230050_ChangeOpentoWorkToBool'
)
BEGIN
    DECLARE @var sysname;
    SELECT @var = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Abouts]') AND [c].[name] = N'OpentoWork');
    IF @var IS NOT NULL EXEC(N'ALTER TABLE [Abouts] DROP CONSTRAINT [' + @var + '];');
    ALTER TABLE [Abouts] ALTER COLUMN [OpentoWork] bit NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261115230050_ChangeOpentoWorkToBool'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261115230050_ChangeOpentoWorkToBool', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116224453_AddCertificateTable'
)
BEGIN
    CREATE TABLE [Certificates] (
        [CertificateID] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [Issuer] nvarchar(max) NOT NULL,
        [Year] nvarchar(max) NOT NULL,
        [CertificateUrl] nvarchar(max) NULL,
        CONSTRAINT [PK_Certificates] PRIMARY KEY ([CertificateID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116224453_AddCertificateTable'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261116224453_AddCertificateTable', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116230203_AddHeroSectionDetails'
)
BEGIN
    ALTER TABLE [HeroSections] ADD [Card1SubTitle] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116230203_AddHeroSectionDetails'
)
BEGIN
    ALTER TABLE [HeroSections] ADD [Card1Title] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116230203_AddHeroSectionDetails'
)
BEGIN
    ALTER TABLE [HeroSections] ADD [Card2SubTitle] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116230203_AddHeroSectionDetails'
)
BEGIN
    ALTER TABLE [HeroSections] ADD [Card2Title] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116230203_AddHeroSectionDetails'
)
BEGIN
    ALTER TABLE [HeroSections] ADD [TypingTexts] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116230203_AddHeroSectionDetails'
)
BEGIN

                    UPDATE HeroSections SET
                        TypingTexts   = N'Modern Web Uygulamaları Geliştiriyorum.' + CHAR(10) +
                                        N'Yazılımla Problemlere Çözüm Üretiyorum.' + CHAR(10) +
                                        N'Kullanıcı Odaklı Deneyimler Tasarlıyorum.' + CHAR(10) +
                                        N'Yeni Teknolojilerle Geleceği İnşa Ediyorum.',
                        Card1Title    = N'Clean Code',
                        Card1SubTitle = N'C# & ASP.NET Core',
                        Card2Title    = N'Software Engineer',
                        Card2SubTitle = N'Full Stack Developer'
                    WHERE TypingTexts IS NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116230203_AddHeroSectionDetails'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261116230203_AddHeroSectionDetails', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var1 sysname;
    SELECT @var1 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Projects]') AND [c].[name] = N'ProjectUrl');
    IF @var1 IS NOT NULL EXEC(N'ALTER TABLE [Projects] DROP CONSTRAINT [' + @var1 + '];');
    ALTER TABLE [Projects] ALTER COLUMN [ProjectUrl] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var2 sysname;
    SELECT @var2 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Projects]') AND [c].[name] = N'ProjectName');
    IF @var2 IS NOT NULL EXEC(N'ALTER TABLE [Projects] DROP CONSTRAINT [' + @var2 + '];');
    ALTER TABLE [Projects] ALTER COLUMN [ProjectName] nvarchar(100) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var3 sysname;
    SELECT @var3 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Projects]') AND [c].[name] = N'ProjectImageUrl');
    IF @var3 IS NOT NULL EXEC(N'ALTER TABLE [Projects] DROP CONSTRAINT [' + @var3 + '];');
    ALTER TABLE [Projects] ALTER COLUMN [ProjectImageUrl] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var4 sysname;
    SELECT @var4 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Projects]') AND [c].[name] = N'GithubUrl');
    IF @var4 IS NOT NULL EXEC(N'ALTER TABLE [Projects] DROP CONSTRAINT [' + @var4 + '];');
    ALTER TABLE [Projects] ALTER COLUMN [GithubUrl] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    ALTER TABLE [Projects] ADD [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var5 sysname;
    SELECT @var5 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Messages]') AND [c].[name] = N'Subject');
    IF @var5 IS NOT NULL EXEC(N'ALTER TABLE [Messages] DROP CONSTRAINT [' + @var5 + '];');
    ALTER TABLE [Messages] ALTER COLUMN [Subject] nvarchar(150) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var6 sysname;
    SELECT @var6 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Messages]') AND [c].[name] = N'NameSurname');
    IF @var6 IS NOT NULL EXEC(N'ALTER TABLE [Messages] DROP CONSTRAINT [' + @var6 + '];');
    ALTER TABLE [Messages] ALTER COLUMN [NameSurname] nvarchar(100) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var7 sysname;
    SELECT @var7 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Messages]') AND [c].[name] = N'MessageDetail');
    IF @var7 IS NOT NULL EXEC(N'ALTER TABLE [Messages] DROP CONSTRAINT [' + @var7 + '];');
    ALTER TABLE [Messages] ALTER COLUMN [MessageDetail] nvarchar(4000) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var8 sysname;
    SELECT @var8 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Messages]') AND [c].[name] = N'Email');
    IF @var8 IS NOT NULL EXEC(N'ALTER TABLE [Messages] DROP CONSTRAINT [' + @var8 + '];');
    ALTER TABLE [Messages] ALTER COLUMN [Email] nvarchar(150) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var9 sysname;
    SELECT @var9 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Experiences]') AND [c].[name] = N'WorkType');
    IF @var9 IS NOT NULL EXEC(N'ALTER TABLE [Experiences] DROP CONSTRAINT [' + @var9 + '];');
    ALTER TABLE [Experiences] ALTER COLUMN [WorkType] nvarchar(30) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var10 sysname;
    SELECT @var10 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Experiences]') AND [c].[name] = N'Title');
    IF @var10 IS NOT NULL EXEC(N'ALTER TABLE [Experiences] DROP CONSTRAINT [' + @var10 + '];');
    ALTER TABLE [Experiences] ALTER COLUMN [Title] nvarchar(100) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var11 sysname;
    SELECT @var11 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Experiences]') AND [c].[name] = N'SideTitle');
    IF @var11 IS NOT NULL EXEC(N'ALTER TABLE [Experiences] DROP CONSTRAINT [' + @var11 + '];');
    ALTER TABLE [Experiences] ALTER COLUMN [SideTitle] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var12 sysname;
    SELECT @var12 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Experiences]') AND [c].[name] = N'Duration');
    IF @var12 IS NOT NULL EXEC(N'ALTER TABLE [Experiences] DROP CONSTRAINT [' + @var12 + '];');
    ALTER TABLE [Experiences] ALTER COLUMN [Duration] nvarchar(50) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var13 sysname;
    SELECT @var13 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Experiences]') AND [c].[name] = N'CompanyName');
    IF @var13 IS NOT NULL EXEC(N'ALTER TABLE [Experiences] DROP CONSTRAINT [' + @var13 + '];');
    ALTER TABLE [Experiences] ALTER COLUMN [CompanyName] nvarchar(100) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    ALTER TABLE [Experiences] ADD [StartYear] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var14 sysname;
    SELECT @var14 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Educations]') AND [c].[name] = N'Title');
    IF @var14 IS NOT NULL EXEC(N'ALTER TABLE [Educations] DROP CONSTRAINT [' + @var14 + '];');
    ALTER TABLE [Educations] ALTER COLUMN [Title] nvarchar(150) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var15 sysname;
    SELECT @var15 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Educations]') AND [c].[name] = N'SubTitle');
    IF @var15 IS NOT NULL EXEC(N'ALTER TABLE [Educations] DROP CONSTRAINT [' + @var15 + '];');
    ALTER TABLE [Educations] ALTER COLUMN [SubTitle] nvarchar(150) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var16 sysname;
    SELECT @var16 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Educations]') AND [c].[name] = N'Duration');
    IF @var16 IS NOT NULL EXEC(N'ALTER TABLE [Educations] DROP CONSTRAINT [' + @var16 + '];');
    ALTER TABLE [Educations] ALTER COLUMN [Duration] nvarchar(50) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    ALTER TABLE [Educations] ADD [IsActive] bit NOT NULL DEFAULT CAST(1 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    ALTER TABLE [Educations] ADD [StartYear] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    DECLARE @var17 sysname;
    SELECT @var17 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Categories]') AND [c].[name] = N'CategoryName');
    IF @var17 IS NOT NULL EXEC(N'ALTER TABLE [Categories] DROP CONSTRAINT [' + @var17 + '];');
    ALTER TABLE [Categories] ALTER COLUMN [CategoryName] nvarchar(50) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    CREATE TABLE [Settings] (
        [SettingID] int NOT NULL IDENTITY,
        [SiteTitle] nvarchar(100) NOT NULL,
        [MetaDescription] nvarchar(160) NULL,
        [CvFilePath] nvarchar(max) NULL,
        [CvUpdatedDate] datetime2 NULL,
        CONSTRAINT [PK_Settings] PRIMARY KEY ([SettingID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    CREATE TABLE [Skills] (
        [SkillID] int NOT NULL IDENTITY,
        [SkillName] nvarchar(50) NOT NULL,
        [SkillCategory] nvarchar(50) NOT NULL,
        [Percentage] int NOT NULL,
        [IsActive] bit NOT NULL,
        CONSTRAINT [PK_Skills] PRIMARY KEY ([SkillID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN

                    UPDATE Educations  SET StartYear = TRY_CAST(SUBSTRING(Duration, PATINDEX('%[12][0-9][0-9][0-9]%', Duration), 4) AS int)
                    WHERE PATINDEX('%[12][0-9][0-9][0-9]%', Duration) > 0;
                    UPDATE Experiences SET StartYear = TRY_CAST(SUBSTRING(Duration, PATINDEX('%[12][0-9][0-9][0-9]%', Duration), 4) AS int)
                    WHERE PATINDEX('%[12][0-9][0-9][0-9]%', Duration) > 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN

                    INSERT INTO Skills (SkillName, SkillCategory, Percentage, IsActive) VALUES
                    (N'C#', N'Backend Development', 85, 1),
                    (N'ASP.NET Core MVC', N'Backend Development', 80, 1),
                    (N'Entity Framework Core', N'Backend Development', 75, 1),
                    (N'Java', N'Backend Development', 70, 1),
                    (N'HTML5 / CSS3', N'Frontend Development', 85, 1),
                    (N'JavaScript', N'Frontend Development', 70, 1),
                    (N'Bootstrap 5', N'Frontend Development', 80, 1),
                    (N'MS SQL Server', N'Database Technologies', 80, 1),
                    (N'PostgreSQL', N'Database Technologies', 60, 1),
                    (N'Git & GitHub', N'Tools & Practices', 80, 1),
                    (N'Postman / Swagger', N'Tools & Practices', 75, 1);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN

                    INSERT INTO Settings (SiteTitle, MetaDescription)
                    SELECT N'Özgür Nuri VURAL | Portfolyo', N'Yazılım mühendisi Özgür Nuri VURAL''ın kişisel portfolyo sitesi.'
                    WHERE NOT EXISTS (SELECT 1 FROM Settings);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116231725_CaseRequirements'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261116231725_CaseRequirements', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116233448_AddSocialMedia'
)
BEGIN
    CREATE TABLE [SocialMedias] (
        [SocialMediaID] int NOT NULL IDENTITY,
        [PlatformName] nvarchar(50) NOT NULL,
        [Url] nvarchar(300) NOT NULL,
        [IconClass] nvarchar(50) NOT NULL,
        [DisplayOrder] int NOT NULL,
        [IsActive] bit NOT NULL,
        CONSTRAINT [PK_SocialMedias] PRIMARY KEY ([SocialMediaID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116233448_AddSocialMedia'
)
BEGIN

                    INSERT INTO SocialMedias (PlatformName, Url, IconClass, DisplayOrder, IsActive)
                    SELECT TOP 1 N'GitHub', Github, N'bi-github', 1, 1 FROM Contacts WHERE Github IS NOT NULL AND Github <> '';
                    INSERT INTO SocialMedias (PlatformName, Url, IconClass, DisplayOrder, IsActive)
                    SELECT TOP 1 N'LinkedIn', Linkedin, N'bi-linkedin', 2, 1 FROM Contacts WHERE Linkedin IS NOT NULL AND Linkedin <> '';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261116233448_AddSocialMedia'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261116233448_AddSocialMedia', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Abouts)
    INSERT INTO Abouts (NameSurname, JobTitle, Location, Expert, Email, Description, OpentoWork) VALUES
    (N'Özgür Nuri VURAL', N'Yazılım Mühendisi', N'İstanbul, Türkiye', N'.NET & Full Stack Web Geliştirme', N'ozgurnurivural@hotmail.com',
     N'Merhaba, ben Özgür Nuri VURAL. İstanbul Aydın Üniversitesi Yazılım Mühendisliği bölümünden 2025 yılında mezun oldum. C# ve .NET ekosisteminde, özellikle ASP.NET MVC, Entity Framework ve SQL Server ile web uygulamaları geliştiriyorum. Gem Bilişim''de yazılım mühendisi olarak e-ticaret sistemlerinde ürün, stok, fiyat ve sipariş senkronizasyonu üzerinde çalıştım; pazaryeri entegrasyonlarını REST API''ler üzerinden geliştirdim ve SAP entegrasyon süreçlerinde yer aldım. Stajlarımda .NET MVC ile web geliştirme ve SQL Server tabanlı veri işlemleri üzerine deneyim kazandım. Şu anda Can Meşrubat''ta Muhasebe ve Operasyon Sorumlusu olarak Logo Netsis üzerinde veri girişi, muhasebe ve lojistik süreçlerini yürütüyorum. Bu deneyim, iş süreçlerini yazılımın gözünden görmemi sağlıyor. Hedefim, yazılım geliştirme alanında sürdürülebilir ve kullanıcıya değer katan çözümler üreten bir ekipte yer almak.',
     1);

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM HeroSections)
    INSERT INTO HeroSections (Title, SubTitle, Description, ImageUrl, TypingTexts, Card1Title, Card1SubTitle, Card2Title, Card2SubTitle) VALUES
    (N'Özgür Nuri VURAL', N'Yazılım Mühendisi',
     N'2025 yılında İstanbul Aydın Üniversitesi Yazılım Mühendisliği bölümünden mezun oldum. Java ve .NET teknolojileriyle masaüstü ve web tabanlı uygulamalar geliştiriyorum. Profesyonel deneyimimde e-ticaret sistemleri ve pazaryeri entegrasyonlarında ürün, stok, fiyat ve sipariş süreçleri üzerinde çalıştım; REST API tabanlı servislerle sistemler arası veri senkronizasyonu sağladım. SAP sistemleriyle veri entegrasyonu ve SQL Server tabanlı backend geliştirme konularında deneyim kazandım. Problem çözmeye, sürekli öğrenmeye ve iş süreçlerini yazılımla iyileştirmeye odaklanıyorum.',
     N'/images/profile.jpg',
     N'Modern Web Uygulamaları Geliştiriyorum.' + CHAR(10) + N'Yazılımla Problemlere Çözüm Üretiyorum.' + CHAR(10) + N'Kullanıcı Odaklı Deneyimler Tasarlıyorum.' + CHAR(10) + N'Yeni Teknolojilerle Geleceği İnşa Ediyorum.',
     N'Clean Code', N'C# & ASP.NET Core', N'Software Engineer', N'Full Stack Developer');

    -- Profil fotoğrafı eski siteye (ozgurnurivural.com) bağlıydı; artık sitenin kendi dosyası kullanılıyor.
    UPDATE HeroSections SET ImageUrl = N'/images/profile.jpg'
    WHERE ImageUrl = N'https://ozgurnurivural.com/1756255658234.jpg';

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Contacts)
    INSERT INTO Contacts (Description, Email, Linkedin, Location, Github, SubDescription) VALUES
    (N'Yazılım mühendisi olarak .NET ve Java ekosisteminde web uygulamaları, ERP entegrasyonları ve iş süreçlerini otomatikleştiren araçlar geliştiriyorum.',
     N'ozgurnurivural@hotmail.com', N'https://www.linkedin.com/in/ozgurnurivural/', N'İstanbul, Türkiye', N'https://github.com/sw0rdv',
     N'Projeler, iş birlikleri veya bir fikriniz için bana her zaman ulaşabilirsiniz.');

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM SocialMedias)
    INSERT INTO SocialMedias (PlatformName, Url, IconClass, DisplayOrder, IsActive) VALUES
    (N'GitHub',   N'https://github.com/sw0rdv',                     N'bi-github',   1, 1),
    (N'LinkedIn', N'https://www.linkedin.com/in/ozgurnurivural/',  N'bi-linkedin', 2, 1);

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Experiences)
    INSERT INTO Experiences (Title, CompanyName, Description, SideTitle, Duration, StartYear, WorkType, IsActive) VALUES
    (N'Yazılım Stajyeri', N'AIFTeam Yazılım',
     N'SQL Server üzerinde veri işlemleri yaptım ve SAP entegrasyon çalışmalarına destek verdim. Kurumsal sistemler arasında veri akışının nasıl kurulduğunu uygulamalı olarak öğrendim.',
     N'SQL Server, SAP', N'Tem 2024 – Eyl 2024', 2024, N'Staj', 1),
    (N'Yazılım Stajyeri', N'DonanımHaber Yazılım',
     N'.NET MVC ile web uygulaması geliştirme süreçlerinde yer aldım; controller–view yapısı, veri işlemleri ve sayfa geliştirme üzerine deneyim kazandım.',
     N'.NET MVC, C#', N'Kas 2024 – Ara 2024', 2024, N'Staj', 1),
    (N'Software Engineer', N'Gem Bilişim',
     N'SAP entegrasyon süreçlerinde yer aldım. E-ticaret sistemlerinde ürün, stok, fiyat ve sipariş senkronizasyonu üzerinde çalıştım; pazaryeri entegrasyonlarını REST API''ler üzerinden geliştirdim.',
     N'SAP, C#, .NET, REST API, SQL Server', N'Ara 2025 – May 2026', 2025, N'Tam Zamanlı', 1),
    (N'Muhasebe ve Operasyon Sorumlusu', N'Can Meşrubat',
     N'Logo Netsis üzerinde veri girişi, cari ve stok kayıtlarının takibi, muhasebe işlemleri ve günlük sevkiyat/lojistik süreçlerinin koordinasyonunu yürütüyorum. E-Flow tahsilat süreçlerinin takibi ve dağıtım planlamasına destek veriyorum.',
     N'Logo Netsis, E-Flow, Excel', N'Tem 2026 – Günümüz', 2026, N'Tam Zamanlı', 1);

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Educations)
    INSERT INTO Educations (Title, SubTitle, Description, Duration, StartYear, IsActive) VALUES
    (N'Işık Üniversitesi', N'Yazılım Mühendisliği — Hazırlık ve 1. Sınıf',
     N'İngilizce hazırlık eğitimimi tamamladıktan sonra yazılım mühendisliğinin temel derslerini aldım. Programlamaya giriş ve matematik dersleriyle algoritmik düşünme temellerimi bu dönemde oluşturdum.',
     N'2019 – 2021', 2019, 1),
    (N'İstanbul Aydın Üniversitesi', N'Yazılım Mühendisliği — Lisans',
     N'Nesne yönelimli programlama, veri yapıları ve algoritmalar, veritabanı yönetim sistemleri, yazılım mühendisliği ve web programlama alanlarında eğitim aldım. C#, .NET ve SQL Server ile projeler geliştirerek yazılım geliştirme altyapımı güçlendirdim.',
     N'2021 – 2025', 2021, 1);

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Skills)
    INSERT INTO Skills (SkillName, SkillCategory, Percentage, IsActive) VALUES
    (N'C#',                    N'Backend Development',   85, 1),
    (N'ASP.NET Core MVC',      N'Backend Development',   80, 1),
    (N'Entity Framework Core', N'Backend Development',   75, 1),
    (N'Java',                  N'Backend Development',   70, 1),
    (N'Go (gRPC)',             N'Backend Development',   55, 1),
    (N'HTML5 / CSS3',          N'Frontend Development',  85, 1),
    (N'JavaScript',            N'Frontend Development',  70, 1),
    (N'Bootstrap 5',           N'Frontend Development',  80, 1),
    (N'MS SQL Server',         N'Database Technologies', 80, 1),
    (N'PostgreSQL',            N'Database Technologies', 60, 1),
    (N'Redis / DynamoDB',      N'Database Technologies', 50, 1),
    (N'Git & GitHub',          N'Tools & Practices',     80, 1),
    (N'Postman / Swagger',     N'Tools & Practices',     75, 1),
    (N'Docker',                N'Tools & Practices',     55, 1);

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Certificates)
    INSERT INTO Certificates (Title, Issuer, Year, CertificateUrl) VALUES
    (N'Uygulamalı Girişimcilik Eğitimi',   N'KOSGEB',  N'2025', NULL),
    (N'TEOL B2 İngilizce Yeterlilik',      N'TEOL',    N'2023', NULL),
    (N'Eaquals C1 İngilizce Sertifikası',  N'Eaquals', N'2020', NULL),
    (N'C# ile Programlama Eğitimi',        N'Udemy',   N'2024', NULL),
    (N'SQL ve Veritabanı Yönetimi',        N'Udemy',   N'2024', NULL);

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Categories)
    INSERT INTO Categories (CategoryName) VALUES
    (N'ASP.NET Core MVC'),
    (N'ASP.NET MVC 5'),
    (N'Go & Mikroservis');

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Projects)
    BEGIN
        DECLARE @core INT = (SELECT TOP 1 CategoryID FROM Categories WHERE CategoryName = N'ASP.NET Core MVC' ORDER BY CategoryID);
        DECLARE @mvc5 INT = (SELECT TOP 1 CategoryID FROM Categories WHERE CategoryName = N'ASP.NET MVC 5'    ORDER BY CategoryID);
        DECLARE @go   INT = (SELECT TOP 1 CategoryID FROM Categories WHERE CategoryName = N'Go & Mikroservis' ORDER BY CategoryID);
        DECLARE @any  INT = (SELECT MIN(CategoryID) FROM Categories);

        INSERT INTO Projects (ProjectName, ProjectDescription, ProjectUrl, GithubUrl, ProjectImageUrl, IsActive, CategoryID) VALUES
        (N'TravelTrip — Seyahat Blogu',
         N'ASP.NET MVC 5, Entity Framework ve SQL Server ile geliştirilmiş seyahat blogu. Blog listeleme ve detay sayfaları, ziyaretçi yorumları, hakkımızda ve iletişim bölümleri ile giriş korumalı admin panelinden blog ekleme/güncelleme ve yorum yönetimi içerir.',
         NULL, N'https://github.com/sw0rdv/TravelTripProject', N'/images/projects/traveltrip.png', 1, COALESCE(@mvc5, @any)),

        (N'Good Swipe Platform',
         N'Go ile yazılmış gRPC tabanlı oyun backend servisi. Kullanıcı oluşturma, seviye/coin ilerlemesi, günlük turnuvalar, ödül toplama ile global ve turnuva grubu liderlik tabloları sunar. Veriler DynamoDB''de, liderlik tabloları Redis sorted set''lerinde tutulur; tüm sistem Docker Compose ile tek komutla ayağa kalkar.',
         NULL, N'https://github.com/sw0rdv/good-swipe-platform', N'/images/projects/goodswipe.png', 1, COALESCE(@go, @any)),

        (N'MvcCv — Dinamik CV & Portfolyo',
         N'ASP.NET MVC 5, Entity Framework ve SQL Server ile geliştirilmiş, admin panelli kişisel CV ve portfolyo uygulaması. Hakkımda, deneyim, eğitim, yetenek, hobi, sertifika ve proje bölümleri ile iletişim mesajları panelden dinamik olarak yönetilir.',
         NULL, N'https://github.com/sw0rdv/MvcCv', N'/images/projects/mvccv.png', 1, COALESCE(@mvc5, @any)),

        (N'My Portfolio Project',
         N'.NET 9, ASP.NET Core MVC ve EF Core 9 ile geliştirilmiş dinamik portfolyo ve yönetim paneli. Projeler, yetenekler, deneyimler ve iletişim bilgileri veritabanından yönetilir; gelen mesaj takibi, dashboard istatistikleri ve CV oluşturma/indirme özellikleri içerir.',
         NULL, N'https://github.com/sw0rdv/MyPortolioProject', N'/images/projects/myportfolio.png', 1, COALESCE(@core, @any)),

        (N'MyAcademy Portfolio',
         N'Şu an incelediğiniz site. ASP.NET Core MVC, EF Core (Code First) ve SQL Server ile geliştirildi; tüm içerik /Admin panelinden yönetilir. Kategoriye göre filtrelenen proje vitrini, CV yükleme/indirme, sosyal medya yönetimi, okundu/okunmadı takipli iletişim mesajları ve istatistik dashboard''u içerir.',
         NULL, N'https://github.com/sw0rdv/MyAcdemy_Portfolio', NULL, 1, COALESCE(@core, @any));
    END

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Settings)
    INSERT INTO Settings (SiteTitle, MetaDescription, CvFilePath, CvUpdatedDate) VALUES
    (N'Özgür Nuri VURAL | Portfolyo',
     N'Özgür Nuri VURAL — İstanbul''da .NET ve full stack web geliştirme yapan yazılım mühendisi. Projeler, deneyimler, sertifikalar ve iletişim.',
     NULL, NULL);

    UPDATE Settings
    SET MetaDescription = N'Özgür Nuri VURAL — İstanbul''da .NET ve full stack web geliştirme yapan yazılım mühendisi. Projeler, deneyimler, sertifikalar ve iletişim.'
    WHERE MetaDescription IS NULL OR MetaDescription = N'';

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208172447_SeedPortfolioContent'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261208172447_SeedPortfolioContent', N'9.0.20');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208173820_AdminUserAutoCvRemoveSkillLevel'
)
BEGIN
    DECLARE @var18 sysname;
    SELECT @var18 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Skills]') AND [c].[name] = N'Percentage');
    IF @var18 IS NOT NULL EXEC(N'ALTER TABLE [Skills] DROP CONSTRAINT [' + @var18 + '];');
    ALTER TABLE [Skills] DROP COLUMN [Percentage];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208173820_AdminUserAutoCvRemoveSkillLevel'
)
BEGIN
    DECLARE @var19 sysname;
    SELECT @var19 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Settings]') AND [c].[name] = N'CvFilePath');
    IF @var19 IS NOT NULL EXEC(N'ALTER TABLE [Settings] DROP CONSTRAINT [' + @var19 + '];');
    ALTER TABLE [Settings] DROP COLUMN [CvFilePath];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208173820_AdminUserAutoCvRemoveSkillLevel'
)
BEGIN
    DECLARE @var20 sysname;
    SELECT @var20 = [d].[name]
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Settings]') AND [c].[name] = N'CvUpdatedDate');
    IF @var20 IS NOT NULL EXEC(N'ALTER TABLE [Settings] DROP CONSTRAINT [' + @var20 + '];');
    ALTER TABLE [Settings] DROP COLUMN [CvUpdatedDate];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208173820_AdminUserAutoCvRemoveSkillLevel'
)
BEGIN
    CREATE TABLE [AdminUsers] (
        [AdminUserID] int NOT NULL IDENTITY,
        [Username] nvarchar(50) NOT NULL,
        [PasswordHash] nvarchar(500) NOT NULL,
        CONSTRAINT [PK_AdminUsers] PRIMARY KEY ([AdminUserID])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208173820_AdminUserAutoCvRemoveSkillLevel'
)
BEGIN
    CREATE UNIQUE INDEX [IX_AdminUsers_Username] ON [AdminUsers] ([Username]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208173820_AdminUserAutoCvRemoveSkillLevel'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM AdminUsers)
    INSERT INTO AdminUsers (Username, PasswordHash) VALUES
    (N'ozgur1', N'AQAAAAIAAYagAAAAEPG9XGij7c/szul3Y6bMYzH/1Pu+cRG7TIiV4/ytvHAZXDjiNUPq29tIXTR7Jr1WNw==');

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208173820_AdminUserAutoCvRemoveSkillLevel'
)
BEGIN

    IF NOT EXISTS (SELECT 1 FROM Skills WHERE SkillName = N'Go (gRPC)')
        INSERT INTO Skills (SkillName, SkillCategory, IsActive) VALUES (N'Go (gRPC)', N'Backend Development', 1);
    IF NOT EXISTS (SELECT 1 FROM Skills WHERE SkillName = N'Redis / DynamoDB')
        INSERT INTO Skills (SkillName, SkillCategory, IsActive) VALUES (N'Redis / DynamoDB', N'Database Technologies', 1);
    IF NOT EXISTS (SELECT 1 FROM Skills WHERE SkillName = N'Docker')
        INSERT INTO Skills (SkillName, SkillCategory, IsActive) VALUES (N'Docker', N'Tools & Practices', 1);

    UPDATE Projects
    SET ProjectDescription = N'Şu an incelediğiniz site. ASP.NET Core MVC, EF Core (Code First) ve SQL Server ile geliştirildi; tüm içerik şifre korumalı /Admin panelinden yönetilir. Kategoriye göre filtrelenen proje vitrini, sitedeki bilgilerden otomatik oluşturulan PDF CV, sosyal medya yönetimi, okundu/okunmadı takipli iletişim mesajları ve istatistik dashboard''u içerir.'
    WHERE GithubUrl = N'https://github.com/sw0rdv/MyAcdemy_Portfolio' AND ProjectDescription LIKE N'%CV yükleme/indirme%';

END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261208173820_AdminUserAutoCvRemoveSkillLevel'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261208173820_AdminUserAutoCvRemoveSkillLevel', N'9.0.20');
END;

COMMIT;
GO

