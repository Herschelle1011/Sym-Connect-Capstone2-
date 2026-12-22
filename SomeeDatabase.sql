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
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetRoles] (
        [Id] nvarchar(450) NOT NULL,
        [Name] nvarchar(256) NULL,
        [NormalizedName] nvarchar(256) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoles] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUsers] (
        [Id] nvarchar(450) NOT NULL,
        [FirstName] nvarchar(max) NOT NULL,
        [LastName] nvarchar(max) NOT NULL,
        [MiddleName] nvarchar(max) NULL,
        [Status] nvarchar(max) NOT NULL,
        [DateRegistered] datetime2 NOT NULL,
        [UserName] nvarchar(256) NULL,
        [NormalizedUserName] nvarchar(256) NULL,
        [Email] nvarchar(256) NULL,
        [NormalizedEmail] nvarchar(256) NULL,
        [EmailConfirmed] bit NOT NULL,
        [PasswordHash] nvarchar(max) NULL,
        [SecurityStamp] nvarchar(max) NULL,
        [ConcurrencyStamp] nvarchar(max) NULL,
        [PhoneNumber] nvarchar(max) NULL,
        [PhoneNumberConfirmed] bit NOT NULL,
        [TwoFactorEnabled] bit NOT NULL,
        [LockoutEnd] datetimeoffset NULL,
        [LockoutEnabled] bit NOT NULL,
        [AccessFailedCount] int NOT NULL,
        CONSTRAINT [PK_AspNetUsers] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [Facilities] (
        [FacilityId] int NOT NULL IDENTITY,
        [FacilityName] nvarchar(100) NOT NULL,
        [FacilityDescription] nvarchar(250) NULL,
        [Status] int NOT NULL,
        CONSTRAINT [PK_Facilities] PRIMARY KEY ([FacilityId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetRoleClaims] (
        [Id] int NOT NULL IDENTITY,
        [RoleId] nvarchar(450) NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserClaims] (
        [Id] int NOT NULL IDENTITY,
        [UserId] nvarchar(450) NOT NULL,
        [ClaimType] nvarchar(max) NULL,
        [ClaimValue] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserLogins] (
        [LoginProvider] nvarchar(128) NOT NULL,
        [ProviderKey] nvarchar(128) NOT NULL,
        [ProviderDisplayName] nvarchar(max) NULL,
        [UserId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY ([LoginProvider], [ProviderKey]),
        CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserRoles] (
        [UserId] nvarchar(450) NOT NULL,
        [RoleId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY ([UserId], [RoleId]),
        CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [AspNetRoles] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [AspNetUserTokens] (
        [UserId] nvarchar(450) NOT NULL,
        [LoginProvider] nvarchar(128) NOT NULL,
        [Name] nvarchar(128) NOT NULL,
        [Value] nvarchar(max) NULL,
        CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY ([UserId], [LoginProvider], [Name]),
        CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [Activities] (
        [ActivityId] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [Description] nvarchar(max) NOT NULL,
        [PointsAwarded] int NOT NULL,
        [Type] int NOT NULL,
        [Category] int NOT NULL,
        [Status] int NOT NULL,
        [ScheduleDate] datetime2 NOT NULL,
        [StartTime] time NOT NULL,
        [EndTime] time NOT NULL,
        [FacilityId] int NULL,
        [YouthGroupId] int NULL,
        [SubmittedByUserId] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_Activities] PRIMARY KEY ([ActivityId]),
        CONSTRAINT [FK_Activities_AspNetUsers_SubmittedByUserId] FOREIGN KEY ([SubmittedByUserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_Activities_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [YouthGroups] (
        [YouthGroupId] int NOT NULL IDENTITY,
        [GroupName] nvarchar(max) NOT NULL,
        [Description] nvarchar(max) NOT NULL,
        [Status] nvarchar(max) NOT NULL,
        [DateCreated] datetime2 NOT NULL,
        [LeaderYouthMemberId] int NULL,
        CONSTRAINT [PK_YouthGroups] PRIMARY KEY ([YouthGroupId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE TABLE [YouthMembers] (
        [YouthMemberId] int NOT NULL IDENTITY,
        [UserId] nvarchar(450) NOT NULL,
        [YouthGroupId] int NOT NULL,
        [IsApproved] bit NOT NULL,
        [TotalPoints] int NOT NULL,
        [DateJoined] datetime2 NOT NULL,
        CONSTRAINT [PK_YouthMembers] PRIMARY KEY ([YouthMemberId]),
        CONSTRAINT [FK_YouthMembers_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE NO ACTION,
        CONSTRAINT [FK_YouthMembers_YouthGroups_YouthGroupId] FOREIGN KEY ([YouthGroupId]) REFERENCES [YouthGroups] ([YouthGroupId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Activities_FacilityId] ON [Activities] ([FacilityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Activities_SubmittedByUserId] ON [Activities] ([SubmittedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Activities_YouthGroupId] ON [Activities] ([YouthGroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetRoleClaims_RoleId] ON [AspNetRoleClaims] ([RoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [RoleNameIndex] ON [AspNetRoles] ([NormalizedName]) WHERE [NormalizedName] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserClaims_UserId] ON [AspNetUserClaims] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserLogins_UserId] ON [AspNetUserLogins] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_AspNetUserRoles_RoleId] ON [AspNetUserRoles] ([RoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [EmailIndex] ON [AspNetUsers] ([NormalizedEmail]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UserNameIndex] ON [AspNetUsers] ([NormalizedUserName]) WHERE [NormalizedUserName] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_YouthGroups_LeaderYouthMemberId] ON [YouthGroups] ([LeaderYouthMemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_YouthMembers_UserId] ON [YouthMembers] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_YouthMembers_YouthGroupId] ON [YouthMembers] ([YouthGroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    ALTER TABLE [Activities] ADD CONSTRAINT [FK_Activities_YouthGroups_YouthGroupId] FOREIGN KEY ([YouthGroupId]) REFERENCES [YouthGroups] ([YouthGroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    ALTER TABLE [YouthGroups] ADD CONSTRAINT [FK_YouthGroups_YouthMembers_LeaderYouthMemberId] FOREIGN KEY ([LeaderYouthMemberId]) REFERENCES [YouthMembers] ([YouthMemberId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260505142413_InitialCreate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260505142413_InitialCreate', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260506131100_RegisterMigrates'
)
BEGIN
    DECLARE @var nvarchar(max);
    SELECT @var = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'LastName');
    IF @var IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT ' + @var + ';');
    ALTER TABLE [AspNetUsers] ALTER COLUMN [LastName] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260506131100_RegisterMigrates'
)
BEGIN
    DECLARE @var1 nvarchar(max);
    SELECT @var1 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'FirstName');
    IF @var1 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT ' + @var1 + ';');
    ALTER TABLE [AspNetUsers] ALTER COLUMN [FirstName] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260506131100_RegisterMigrates'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260506131100_RegisterMigrates', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260512131413_AddProfilePictureUrl'
)
BEGIN
    ALTER TABLE [YouthMembers] DROP CONSTRAINT [FK_YouthMembers_AspNetUsers_UserId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260512131413_AddProfilePictureUrl'
)
BEGIN
    DROP INDEX [IX_YouthMembers_UserId] ON [YouthMembers];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260512131413_AddProfilePictureUrl'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [ProfilePictureUrl] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260512131413_AddProfilePictureUrl'
)
BEGIN
    CREATE INDEX [IX_YouthMembers_UserId] ON [YouthMembers] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260512131413_AddProfilePictureUrl'
)
BEGIN
    ALTER TABLE [YouthMembers] ADD CONSTRAINT [FK_YouthMembers_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260512131413_AddProfilePictureUrl'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260512131413_AddProfilePictureUrl', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    ALTER TABLE [Activities] DROP CONSTRAINT [FK_Activities_YouthGroups_YouthGroupId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    ALTER TABLE [YouthGroups] DROP CONSTRAINT [FK_YouthGroups_YouthMembers_LeaderYouthMemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    DROP TABLE [YouthMembers];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    DROP TABLE [YouthGroups];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    EXEC sp_rename N'[Activities].[YouthGroupId]', N'GroupId', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    EXEC sp_rename N'[Activities].[IX_Activities_YouthGroupId]', N'IX_Activities_GroupId', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    CREATE TABLE [Members] (
        [MemberId] int NOT NULL IDENTITY,
        [FirstName] nvarchar(max) NOT NULL,
        [MiddleName] nvarchar(max) NULL,
        [LastName] nvarchar(max) NOT NULL,
        [Email] nvarchar(max) NOT NULL,
        [ContactNumber] nvarchar(max) NOT NULL,
        [Address] nvarchar(max) NULL,
        [BirthDate] datetime2 NOT NULL,
        [Gender] nvarchar(max) NOT NULL,
        [Status] nvarchar(max) NOT NULL,
        [DateRegistered] datetime2 NOT NULL,
        CONSTRAINT [PK_Members] PRIMARY KEY ([MemberId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    CREATE TABLE [Groups] (
        [GroupId] int NOT NULL IDENTITY,
        [GroupName] nvarchar(max) NOT NULL,
        [Description] nvarchar(max) NOT NULL,
        [Status] nvarchar(max) NOT NULL,
        [LeaderId] int NULL,
        CONSTRAINT [PK_Groups] PRIMARY KEY ([GroupId]),
        CONSTRAINT [FK_Groups_Members_LeaderId] FOREIGN KEY ([LeaderId]) REFERENCES [Members] ([MemberId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    CREATE TABLE [GroupDetails] (
        [GroupDetailsId] int NOT NULL IDENTITY,
        [GroupId] int NOT NULL,
        [MemberId] int NOT NULL,
        CONSTRAINT [PK_GroupDetails] PRIMARY KEY ([GroupDetailsId]),
        CONSTRAINT [FK_GroupDetails_Groups_GroupId] FOREIGN KEY ([GroupId]) REFERENCES [Groups] ([GroupId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_GroupDetails_Members_MemberId] FOREIGN KEY ([MemberId]) REFERENCES [Members] ([MemberId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    CREATE INDEX [IX_GroupDetails_GroupId] ON [GroupDetails] ([GroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    CREATE INDEX [IX_GroupDetails_MemberId] ON [GroupDetails] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    CREATE INDEX [IX_Groups_LeaderId] ON [Groups] ([LeaderId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    ALTER TABLE [Activities] ADD CONSTRAINT [FK_Activities_Groups_GroupId] FOREIGN KEY ([GroupId]) REFERENCES [Groups] ([GroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260514174854_changesModel'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260514174854_changesModel', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    ALTER TABLE [Activities] DROP CONSTRAINT [FK_Activities_Facilities_FacilityId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    ALTER TABLE [GroupDetails] DROP CONSTRAINT [FK_GroupDetails_Members_MemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    ALTER TABLE [Groups] DROP CONSTRAINT [FK_Groups_Members_LeaderId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    DECLARE @var2 nvarchar(max);
    SELECT @var2 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[GroupDetails]') AND [c].[name] = N'MemberId');
    IF @var2 IS NOT NULL EXEC(N'ALTER TABLE [GroupDetails] DROP CONSTRAINT ' + @var2 + ';');
    ALTER TABLE [GroupDetails] ALTER COLUMN [MemberId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    ALTER TABLE [Facilities] ADD [Capacity] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    ALTER TABLE [Activities] ADD CONSTRAINT [FK_Activities_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    ALTER TABLE [GroupDetails] ADD CONSTRAINT [FK_GroupDetails_Members_MemberId] FOREIGN KEY ([MemberId]) REFERENCES [Members] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    ALTER TABLE [Groups] ADD CONSTRAINT [FK_Groups_Members_LeaderId] FOREIGN KEY ([LeaderId]) REFERENCES [Members] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525185009_addFacilityandEvaluation'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260525185009_addFacilityandEvaluation', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525193320_updateappdbcontext'
)
BEGIN
    CREATE TABLE [Evaluations] (
        [EvaluationId] int NOT NULL IDENTITY,
        [MemberId] int NULL,
        [EvaluationTitle] nvarchar(max) NOT NULL,
        [Feedback] nvarchar(250) NOT NULL,
        [Rating] int NOT NULL,
        [DateSubmitted] datetime2 NOT NULL,
        [Status] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Evaluations] PRIMARY KEY ([EvaluationId]),
        CONSTRAINT [FK_Evaluations_Members_MemberId] FOREIGN KEY ([MemberId]) REFERENCES [Members] ([MemberId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525193320_updateappdbcontext'
)
BEGIN
    CREATE INDEX [IX_Evaluations_MemberId] ON [Evaluations] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260525193320_updateappdbcontext'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260525193320_updateappdbcontext', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260531150229_archivedGroup'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260531150229_archivedGroup', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260531150515_AddarchivedGroup'
)
BEGIN
    ALTER TABLE [Groups] ADD [IsArchived] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260531150515_AddarchivedGroup'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260531150515_AddarchivedGroup', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    ALTER TABLE [Evaluations] DROP CONSTRAINT [FK_Evaluations_Members_MemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    DROP INDEX [IX_Evaluations_MemberId] ON [Evaluations];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    DECLARE @var3 nvarchar(max);
    SELECT @var3 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Evaluations]') AND [c].[name] = N'Feedback');
    IF @var3 IS NOT NULL EXEC(N'ALTER TABLE [Evaluations] DROP CONSTRAINT ' + @var3 + ';');
    ALTER TABLE [Evaluations] DROP COLUMN [Feedback];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    DECLARE @var4 nvarchar(max);
    SELECT @var4 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Evaluations]') AND [c].[name] = N'MemberId');
    IF @var4 IS NOT NULL EXEC(N'ALTER TABLE [Evaluations] DROP CONSTRAINT ' + @var4 + ';');
    ALTER TABLE [Evaluations] DROP COLUMN [MemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    DECLARE @var5 nvarchar(max);
    SELECT @var5 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Evaluations]') AND [c].[name] = N'Rating');
    IF @var5 IS NOT NULL EXEC(N'ALTER TABLE [Evaluations] DROP CONSTRAINT ' + @var5 + ';');
    ALTER TABLE [Evaluations] DROP COLUMN [Rating];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    EXEC sp_rename N'[Evaluations].[DateSubmitted]', N'DateCreated', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    ALTER TABLE [Groups] ADD [ArchivedDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [Description] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601123031_EvaluationUpdate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260601123031_EvaluationUpdate', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601140529_EvaluationUpdateArchived'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [ArchivedDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601140529_EvaluationUpdateArchived'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [IsArchived] bit NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601140529_EvaluationUpdateArchived'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260601140529_EvaluationUpdateArchived', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260601140802_EvaluationUpdateArchivedV2'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260601140802_EvaluationUpdateArchivedV2', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602133331_updatedFacility'
)
BEGIN
    DECLARE @var6 nvarchar(max);
    SELECT @var6 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Facilities]') AND [c].[name] = N'FacilityDescription');
    IF @var6 IS NOT NULL EXEC(N'ALTER TABLE [Facilities] DROP CONSTRAINT ' + @var6 + ';');
    EXEC(N'UPDATE [Facilities] SET [FacilityDescription] = N'''' WHERE [FacilityDescription] IS NULL');
    ALTER TABLE [Facilities] ALTER COLUMN [FacilityDescription] nvarchar(500) NOT NULL;
    ALTER TABLE [Facilities] ADD DEFAULT N'' FOR [FacilityDescription];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602133331_updatedFacility'
)
BEGIN
    ALTER TABLE [Facilities] ADD [FacilityTypes] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602133331_updatedFacility'
)
BEGIN
    ALTER TABLE [Facilities] ADD [Photos] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602133331_updatedFacility'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [UpdatedAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602133331_updatedFacility'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260602133331_updatedFacility', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602134217_updatedFacilityArchived'
)
BEGIN
    ALTER TABLE [Facilities] ADD [ArchiveDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602134217_updatedFacilityArchived'
)
BEGIN
    ALTER TABLE [Facilities] ADD [IsArchived] bit NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602134217_updatedFacilityArchived'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260602134217_updatedFacilityArchived', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602153921_addSeedFacility'
)
BEGIN
    CREATE TABLE [FacilityPhoto] (
        [FacilityPhotoId] int NOT NULL IDENTITY,
        [PhotoUrl] nvarchar(max) NOT NULL,
        [FacilityId] int NOT NULL,
        CONSTRAINT [PK_FacilityPhoto] PRIMARY KEY ([FacilityPhotoId]),
        CONSTRAINT [FK_FacilityPhoto_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602153921_addSeedFacility'
)
BEGIN
    CREATE INDEX [IX_FacilityPhoto_FacilityId] ON [FacilityPhoto] ([FacilityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260602153921_addSeedFacility'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260602153921_addSeedFacility', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260607172247_AddDeletePhotos'
)
BEGIN
    ALTER TABLE [FacilityPhoto] DROP CONSTRAINT [FK_FacilityPhoto_Facilities_FacilityId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260607172247_AddDeletePhotos'
)
BEGIN
    ALTER TABLE [FacilityPhoto] DROP CONSTRAINT [PK_FacilityPhoto];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260607172247_AddDeletePhotos'
)
BEGIN
    EXEC sp_rename N'[FacilityPhoto]', N'FacilityPhotos', 'OBJECT';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260607172247_AddDeletePhotos'
)
BEGIN
    EXEC sp_rename N'[FacilityPhotos].[IX_FacilityPhoto_FacilityId]', N'IX_FacilityPhotos_FacilityId', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260607172247_AddDeletePhotos'
)
BEGIN
    ALTER TABLE [FacilityPhotos] ADD CONSTRAINT [PK_FacilityPhotos] PRIMARY KEY ([FacilityPhotoId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260607172247_AddDeletePhotos'
)
BEGIN
    ALTER TABLE [FacilityPhotos] ADD CONSTRAINT [FK_FacilityPhotos_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260607172247_AddDeletePhotos'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260607172247_AddDeletePhotos', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    ALTER TABLE [Activities] DROP CONSTRAINT [FK_Activities_AspNetUsers_SubmittedByUserId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    DROP INDEX [IX_Activities_SubmittedByUserId] ON [Activities];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    DECLARE @var7 nvarchar(max);
    SELECT @var7 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Evaluations]') AND [c].[name] = N'Status');
    IF @var7 IS NOT NULL EXEC(N'ALTER TABLE [Evaluations] DROP CONSTRAINT ' + @var7 + ';');
    ALTER TABLE [Evaluations] DROP COLUMN [Status];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    DECLARE @var8 nvarchar(max);
    SELECT @var8 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Activities]') AND [c].[name] = N'SubmittedByUserId');
    IF @var8 IS NOT NULL EXEC(N'ALTER TABLE [Activities] DROP CONSTRAINT ' + @var8 + ';');
    ALTER TABLE [Activities] DROP COLUMN [SubmittedByUserId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [ClosedAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [OpenAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    ALTER TABLE [Activities] ADD [SubmittedById] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    CREATE TABLE [EvaluationQuestions] (
        [QuestionId] int NOT NULL IDENTITY,
        [QuestionText] nvarchar(max) NOT NULL,
        [answerType] nvarchar(max) NOT NULL,
        [DateCreated] datetime2 NOT NULL,
        CONSTRAINT [PK_EvaluationQuestions] PRIMARY KEY ([QuestionId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    CREATE TABLE [EvaluationDetail] (
        [EvaluationDetailId] int NOT NULL IDENTITY,
        [EvaluationId] int NOT NULL,
        [QuestionId] int NOT NULL,
        [evaluationQuestionQuestionId] int NULL,
        [DateCreated] datetime2 NOT NULL,
        [IsArchived] bit NULL,
        [UpdatedAt] datetime2 NULL,
        [ArchiveDate] datetime2 NULL,
        CONSTRAINT [PK_EvaluationDetail] PRIMARY KEY ([EvaluationDetailId]),
        CONSTRAINT [FK_EvaluationDetail_EvaluationQuestions_evaluationQuestionQuestionId] FOREIGN KEY ([evaluationQuestionQuestionId]) REFERENCES [EvaluationQuestions] ([QuestionId]),
        CONSTRAINT [FK_EvaluationDetail_Evaluations_EvaluationId] FOREIGN KEY ([EvaluationId]) REFERENCES [Evaluations] ([EvaluationId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    CREATE INDEX [IX_Activities_SubmittedById] ON [Activities] ([SubmittedById]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    CREATE INDEX [IX_EvaluationDetail_EvaluationId] ON [EvaluationDetail] ([EvaluationId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    CREATE INDEX [IX_EvaluationDetail_evaluationQuestionQuestionId] ON [EvaluationDetail] ([evaluationQuestionQuestionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    ALTER TABLE [Activities] ADD CONSTRAINT [FK_Activities_AspNetUsers_SubmittedById] FOREIGN KEY ([SubmittedById]) REFERENCES [AspNetUsers] ([Id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703125304_UpdateEvaluation'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260703125304_UpdateEvaluation', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703130449_UpdateEvaluationPolished'
)
BEGIN
    ALTER TABLE [EvaluationDetail] DROP CONSTRAINT [FK_EvaluationDetail_EvaluationQuestions_evaluationQuestionQuestionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703130449_UpdateEvaluationPolished'
)
BEGIN
    EXEC sp_rename N'[EvaluationQuestions].[answerType]', N'AnswerType', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703130449_UpdateEvaluationPolished'
)
BEGIN
    EXEC sp_rename N'[EvaluationDetail].[evaluationQuestionQuestionId]', N'EvaluationQuestionQuestionId', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703130449_UpdateEvaluationPolished'
)
BEGIN
    EXEC sp_rename N'[EvaluationDetail].[IX_EvaluationDetail_evaluationQuestionQuestionId]', N'IX_EvaluationDetail_EvaluationQuestionQuestionId', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703130449_UpdateEvaluationPolished'
)
BEGIN
    ALTER TABLE [EvaluationDetail] ADD CONSTRAINT [FK_EvaluationDetail_EvaluationQuestions_EvaluationQuestionQuestionId] FOREIGN KEY ([EvaluationQuestionQuestionId]) REFERENCES [EvaluationQuestions] ([QuestionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703130449_UpdateEvaluationPolished'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260703130449_UpdateEvaluationPolished', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260703135650_UpdateEnums'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260703135650_UpdateEnums', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260707104306_isRequiredAdd'
)
BEGIN
    DECLARE @var9 nvarchar(max);
    SELECT @var9 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EvaluationDetail]') AND [c].[name] = N'DateCreated');
    IF @var9 IS NOT NULL EXEC(N'ALTER TABLE [EvaluationDetail] DROP CONSTRAINT ' + @var9 + ';');
    ALTER TABLE [EvaluationDetail] DROP COLUMN [DateCreated];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260707104306_isRequiredAdd'
)
BEGIN
    DECLARE @var10 nvarchar(max);
    SELECT @var10 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Evaluations]') AND [c].[name] = N'OpenAt');
    IF @var10 IS NOT NULL EXEC(N'ALTER TABLE [Evaluations] DROP CONSTRAINT ' + @var10 + ';');
    EXEC(N'UPDATE [Evaluations] SET [OpenAt] = ''0001-01-01T00:00:00.0000000'' WHERE [OpenAt] IS NULL');
    ALTER TABLE [Evaluations] ALTER COLUMN [OpenAt] datetime2 NOT NULL;
    ALTER TABLE [Evaluations] ADD DEFAULT '0001-01-01T00:00:00.0000000' FOR [OpenAt];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260707104306_isRequiredAdd'
)
BEGIN
    DECLARE @var11 nvarchar(max);
    SELECT @var11 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Evaluations]') AND [c].[name] = N'ClosedAt');
    IF @var11 IS NOT NULL EXEC(N'ALTER TABLE [Evaluations] DROP CONSTRAINT ' + @var11 + ';');
    EXEC(N'UPDATE [Evaluations] SET [ClosedAt] = ''0001-01-01T00:00:00.0000000'' WHERE [ClosedAt] IS NULL');
    ALTER TABLE [Evaluations] ALTER COLUMN [ClosedAt] datetime2 NOT NULL;
    ALTER TABLE [Evaluations] ADD DEFAULT '0001-01-01T00:00:00.0000000' FOR [ClosedAt];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260707104306_isRequiredAdd'
)
BEGIN
    ALTER TABLE [EvaluationDetail] ADD [IsRequired] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260707104306_isRequiredAdd'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260707104306_isRequiredAdd', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260708150309_updating'
)
BEGIN
    ALTER TABLE [EvaluationDetail] DROP CONSTRAINT [FK_EvaluationDetail_EvaluationQuestions_EvaluationQuestionQuestionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260708150309_updating'
)
BEGIN
    DROP INDEX [IX_EvaluationDetail_EvaluationQuestionQuestionId] ON [EvaluationDetail];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260708150309_updating'
)
BEGIN
    DECLARE @var12 nvarchar(max);
    SELECT @var12 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EvaluationDetail]') AND [c].[name] = N'EvaluationQuestionQuestionId');
    IF @var12 IS NOT NULL EXEC(N'ALTER TABLE [EvaluationDetail] DROP CONSTRAINT ' + @var12 + ';');
    ALTER TABLE [EvaluationDetail] DROP COLUMN [EvaluationQuestionQuestionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260708150309_updating'
)
BEGIN
    DECLARE @var13 nvarchar(max);
    SELECT @var13 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EvaluationDetail]') AND [c].[name] = N'IsRequired');
    IF @var13 IS NOT NULL EXEC(N'ALTER TABLE [EvaluationDetail] DROP CONSTRAINT ' + @var13 + ';');
    ALTER TABLE [EvaluationDetail] DROP COLUMN [IsRequired];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260708150309_updating'
)
BEGIN
    CREATE INDEX [IX_EvaluationDetail_QuestionId] ON [EvaluationDetail] ([QuestionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260708150309_updating'
)
BEGIN
    ALTER TABLE [EvaluationDetail] ADD CONSTRAINT [FK_EvaluationDetail_EvaluationQuestions_QuestionId] FOREIGN KEY ([QuestionId]) REFERENCES [EvaluationQuestions] ([QuestionId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260708150309_updating'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260708150309_updating', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [EventId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE TABLE [Events] (
        [EventId] int NOT NULL IDENTITY,
        [EventTitle] nvarchar(max) NOT NULL,
        [EventDescription] nvarchar(max) NULL,
        [IsAllDay] bit NOT NULL,
        [StartTime] time NULL,
        [EndTime] time NULL,
        [StartDate] datetime2 NOT NULL,
        [EndDate] datetime2 NOT NULL,
        [FacilityId] int NOT NULL,
        [Status] int NOT NULL,
        [CreatedByUserId] nvarchar(450) NULL,
        [DateCreated] datetime2 NOT NULL,
        [IsArchived] bit NOT NULL,
        [ArchiveDate] datetime2 NULL,
        CONSTRAINT [PK_Events] PRIMARY KEY ([EventId]),
        CONSTRAINT [FK_Events_AspNetUsers_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [AspNetUsers] ([Id]),
        CONSTRAINT [FK_Events_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE TABLE [Attendances] (
        [AttendanceId] int NOT NULL IDENTITY,
        [EventId] int NOT NULL,
        [MemberId] int NOT NULL,
        [ScannedByUserId] nvarchar(450) NULL,
        [DateScanned] datetime2 NOT NULL,
        CONSTRAINT [PK_Attendances] PRIMARY KEY ([AttendanceId]),
        CONSTRAINT [FK_Attendances_AspNetUsers_ScannedByUserId] FOREIGN KEY ([ScannedByUserId]) REFERENCES [AspNetUsers] ([Id]),
        CONSTRAINT [FK_Attendances_Events_EventId] FOREIGN KEY ([EventId]) REFERENCES [Events] ([EventId]) ON DELETE CASCADE,
        CONSTRAINT [FK_Attendances_Members_MemberId] FOREIGN KEY ([MemberId]) REFERENCES [Members] ([MemberId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE TABLE [EventGroups] (
        [EventGroupId] int NOT NULL IDENTITY,
        [EventId] int NOT NULL,
        [GroupId] int NOT NULL,
        CONSTRAINT [PK_EventGroups] PRIMARY KEY ([EventGroupId]),
        CONSTRAINT [FK_EventGroups_Events_EventId] FOREIGN KEY ([EventId]) REFERENCES [Events] ([EventId]) ON DELETE CASCADE,
        CONSTRAINT [FK_EventGroups_Groups_GroupId] FOREIGN KEY ([GroupId]) REFERENCES [Groups] ([GroupId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE INDEX [IX_Evaluations_EventId] ON [Evaluations] ([EventId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE INDEX [IX_Attendances_EventId] ON [Attendances] ([EventId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE INDEX [IX_Attendances_MemberId] ON [Attendances] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE INDEX [IX_Attendances_ScannedByUserId] ON [Attendances] ([ScannedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE UNIQUE INDEX [IX_EventGroups_EventId_GroupId] ON [EventGroups] ([EventId], [GroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE INDEX [IX_EventGroups_GroupId] ON [EventGroups] ([GroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE INDEX [IX_Events_CreatedByUserId] ON [Events] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    CREATE INDEX [IX_Events_FacilityId] ON [Events] ([FacilityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    ALTER TABLE [Evaluations] ADD CONSTRAINT [FK_Evaluations_Events_EventId] FOREIGN KEY ([EventId]) REFERENCES [Events] ([EventId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260712141126_EventAttendance'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260712141126_EventAttendance', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    DECLARE @var14 nvarchar(max);
    SELECT @var14 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Evaluations]') AND [c].[name] = N'IsArchived');
    IF @var14 IS NOT NULL EXEC(N'ALTER TABLE [Evaluations] DROP CONSTRAINT ' + @var14 + ';');
    EXEC(N'UPDATE [Evaluations] SET [IsArchived] = CAST(0 AS bit) WHERE [IsArchived] IS NULL');
    ALTER TABLE [Evaluations] ALTER COLUMN [IsArchived] bit NOT NULL;
    ALTER TABLE [Evaluations] ADD DEFAULT CAST(0 AS bit) FOR [IsArchived];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    CREATE TABLE [EvaluationSubmissions] (
        [SubmissionId] int NOT NULL IDENTITY,
        [EvaluationId] int NOT NULL,
        [UserId] nvarchar(450) NOT NULL,
        [Status] int NOT NULL,
        [SubmittedAt] datetime2 NULL,
        [CreatedAt] datetime2 NOT NULL,
        CONSTRAINT [PK_EvaluationSubmissions] PRIMARY KEY ([SubmissionId]),
        CONSTRAINT [FK_EvaluationSubmissions_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_EvaluationSubmissions_Evaluations_EvaluationId] FOREIGN KEY ([EvaluationId]) REFERENCES [Evaluations] ([EvaluationId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    CREATE TABLE [EvaluationResponses] (
        [ResponseId] int NOT NULL IDENTITY,
        [SubmissionId] int NOT NULL,
        [EvaluationDetailId] int NOT NULL,
        [Answer] nvarchar(max) NULL,
        [EvaluationSubmissionSubmissionId] int NULL,
        CONSTRAINT [PK_EvaluationResponses] PRIMARY KEY ([ResponseId]),
        CONSTRAINT [FK_EvaluationResponses_EvaluationDetail_EvaluationDetailId] FOREIGN KEY ([EvaluationDetailId]) REFERENCES [EvaluationDetail] ([EvaluationDetailId]) ON DELETE CASCADE,
        CONSTRAINT [FK_EvaluationResponses_EvaluationSubmissions_EvaluationSubmissionSubmissionId] FOREIGN KEY ([EvaluationSubmissionSubmissionId]) REFERENCES [EvaluationSubmissions] ([SubmissionId]),
        CONSTRAINT [FK_EvaluationResponses_EvaluationSubmissions_SubmissionId] FOREIGN KEY ([SubmissionId]) REFERENCES [EvaluationSubmissions] ([SubmissionId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    CREATE INDEX [IX_EvaluationResponses_EvaluationDetailId] ON [EvaluationResponses] ([EvaluationDetailId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    CREATE INDEX [IX_EvaluationResponses_EvaluationSubmissionSubmissionId] ON [EvaluationResponses] ([EvaluationSubmissionSubmissionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    CREATE INDEX [IX_EvaluationResponses_SubmissionId] ON [EvaluationResponses] ([SubmissionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    CREATE INDEX [IX_EvaluationSubmissions_EvaluationId] ON [EvaluationSubmissions] ([EvaluationId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    CREATE INDEX [IX_EvaluationSubmissions_UserId] ON [EvaluationSubmissions] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260715224809_newevaluation'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260715224809_newevaluation', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260726172838_smallAdjustmentMember'
)
BEGIN
    DROP INDEX [IX_GroupDetails_MemberId] ON [GroupDetails];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260726172838_smallAdjustmentMember'
)
BEGIN
    DECLARE @var15 nvarchar(max);
    SELECT @var15 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Members]') AND [c].[name] = N'BirthDate');
    IF @var15 IS NOT NULL EXEC(N'ALTER TABLE [Members] DROP CONSTRAINT ' + @var15 + ';');
    ALTER TABLE [Members] ALTER COLUMN [BirthDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260726172838_smallAdjustmentMember'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_GroupDetails_MemberId] ON [GroupDetails] ([MemberId]) WHERE [MemberId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260726172838_smallAdjustmentMember'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260726172838_smallAdjustmentMember', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729101300_ElectionModule'
)
BEGIN
    CREATE TABLE [Elections] (
        [ElectionId] int NOT NULL IDENTITY,
        [ElectionName] nvarchar(max) NOT NULL,
        [StartDate] datetime2 NOT NULL,
        [CloseDate] datetime2 NOT NULL,
        [StartTime] time NOT NULL,
        [EndTime] time NOT NULL,
        CONSTRAINT [PK_Elections] PRIMARY KEY ([ElectionId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729101300_ElectionModule'
)
BEGIN
    CREATE TABLE [PartyList] (
        [PartyListId] int NOT NULL IDENTITY,
        [PartyName] nvarchar(max) NOT NULL,
        [ElectionId] int NOT NULL,
        CONSTRAINT [PK_PartyList] PRIMARY KEY ([PartyListId]),
        CONSTRAINT [FK_PartyList_Elections_ElectionId] FOREIGN KEY ([ElectionId]) REFERENCES [Elections] ([ElectionId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729101300_ElectionModule'
)
BEGIN
    CREATE TABLE [Candidates] (
        [CandidateId] int NOT NULL IDENTITY,
        [position] int NOT NULL,
        [MemberId] int NOT NULL,
        [PartyId] int NOT NULL,
        CONSTRAINT [PK_Candidates] PRIMARY KEY ([CandidateId]),
        CONSTRAINT [FK_Candidates_Members_MemberId] FOREIGN KEY ([MemberId]) REFERENCES [Members] ([MemberId]) ON DELETE CASCADE,
        CONSTRAINT [FK_Candidates_PartyList_PartyId] FOREIGN KEY ([PartyId]) REFERENCES [PartyList] ([PartyListId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729101300_ElectionModule'
)
BEGIN
    CREATE INDEX [IX_Candidates_MemberId] ON [Candidates] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729101300_ElectionModule'
)
BEGIN
    CREATE INDEX [IX_Candidates_PartyId] ON [Candidates] ([PartyId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729101300_ElectionModule'
)
BEGIN
    CREATE INDEX [IX_PartyList_ElectionId] ON [PartyList] ([ElectionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729101300_ElectionModule'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260729101300_ElectionModule', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [Candidates] DROP CONSTRAINT [FK_Candidates_PartyList_PartyId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [PartyList] DROP CONSTRAINT [FK_PartyList_Elections_ElectionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [PartyList] DROP CONSTRAINT [PK_PartyList];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    EXEC sp_rename N'[PartyList]', N'PartyLists', 'OBJECT';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    EXEC sp_rename N'[Elections].[CloseDate]', N'EndDate', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    EXEC sp_rename N'[PartyLists].[IX_PartyList_ElectionId]', N'IX_PartyLists_ElectionId', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [Elections] ADD [ArchivedDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [Elections] ADD [IsArchived] bit NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [Elections] ADD [UpdatedAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [PartyLists] ADD [PartyListDescription] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [PartyLists] ADD CONSTRAINT [PK_PartyLists] PRIMARY KEY ([PartyListId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [Candidates] ADD CONSTRAINT [FK_Candidates_PartyLists_PartyId] FOREIGN KEY ([PartyId]) REFERENCES [PartyLists] ([PartyListId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    ALTER TABLE [PartyLists] ADD CONSTRAINT [FK_PartyLists_Elections_ElectionId] FOREIGN KEY ([ElectionId]) REFERENCES [Elections] ([ElectionId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729114401_ElectionTablesAdded'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260729114401_ElectionTablesAdded', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729220922_fixarchive'
)
BEGIN
    ALTER TABLE [PartyLists] DROP CONSTRAINT [FK_PartyLists_Elections_ElectionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729220922_fixarchive'
)
BEGIN
    DECLARE @var16 nvarchar(max);
    SELECT @var16 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[PartyLists]') AND [c].[name] = N'ElectionId');
    IF @var16 IS NOT NULL EXEC(N'ALTER TABLE [PartyLists] DROP CONSTRAINT ' + @var16 + ';');
    ALTER TABLE [PartyLists] ALTER COLUMN [ElectionId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729220922_fixarchive'
)
BEGIN
    ALTER TABLE [PartyLists] ADD [ArchivedDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729220922_fixarchive'
)
BEGIN
    ALTER TABLE [PartyLists] ADD [isArchived] bit NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729220922_fixarchive'
)
BEGIN
    ALTER TABLE [PartyLists] ADD CONSTRAINT [FK_PartyLists_Elections_ElectionId] FOREIGN KEY ([ElectionId]) REFERENCES [Elections] ([ElectionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260729220922_fixarchive'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260729220922_fixarchive', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730212330_VoteElectionForMembers'
)
BEGIN
    CREATE TABLE [Vote] (
        [VoteId] int NOT NULL IDENTITY,
        [MemberId] int NOT NULL,
        [ElectionId] int NOT NULL,
        [Position] int NOT NULL,
        [CandidateId] int NOT NULL,
        [DateVoted] datetime2 NOT NULL,
        CONSTRAINT [PK_Vote] PRIMARY KEY ([VoteId]),
        CONSTRAINT [FK_Vote_Candidates_CandidateId] FOREIGN KEY ([CandidateId]) REFERENCES [Candidates] ([CandidateId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Vote_Elections_ElectionId] FOREIGN KEY ([ElectionId]) REFERENCES [Elections] ([ElectionId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Vote_Members_MemberId] FOREIGN KEY ([MemberId]) REFERENCES [Members] ([MemberId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730212330_VoteElectionForMembers'
)
BEGIN
    CREATE INDEX [IX_Vote_CandidateId] ON [Vote] ([CandidateId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730212330_VoteElectionForMembers'
)
BEGIN
    CREATE INDEX [IX_Vote_ElectionId] ON [Vote] ([ElectionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730212330_VoteElectionForMembers'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Vote_MemberId_ElectionId_Position] ON [Vote] ([MemberId], [ElectionId], [Position]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730212330_VoteElectionForMembers'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260730212330_VoteElectionForMembers', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    ALTER TABLE [Vote] DROP CONSTRAINT [FK_Vote_Candidates_CandidateId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    ALTER TABLE [Vote] DROP CONSTRAINT [FK_Vote_Elections_ElectionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    ALTER TABLE [Vote] DROP CONSTRAINT [FK_Vote_Members_MemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    ALTER TABLE [Vote] DROP CONSTRAINT [PK_Vote];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    EXEC sp_rename N'[Vote]', N'Votes', 'OBJECT';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    EXEC sp_rename N'[Votes].[IX_Vote_MemberId_ElectionId_Position]', N'IX_Votes_MemberId_ElectionId_Position', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    EXEC sp_rename N'[Votes].[IX_Vote_ElectionId]', N'IX_Votes_ElectionId', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    EXEC sp_rename N'[Votes].[IX_Vote_CandidateId]', N'IX_Votes_CandidateId', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    ALTER TABLE [Votes] ADD CONSTRAINT [PK_Votes] PRIMARY KEY ([VoteId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    ALTER TABLE [Votes] ADD CONSTRAINT [FK_Votes_Candidates_CandidateId] FOREIGN KEY ([CandidateId]) REFERENCES [Candidates] ([CandidateId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    ALTER TABLE [Votes] ADD CONSTRAINT [FK_Votes_Elections_ElectionId] FOREIGN KEY ([ElectionId]) REFERENCES [Elections] ([ElectionId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    ALTER TABLE [Votes] ADD CONSTRAINT [FK_Votes_Members_MemberId] FOREIGN KEY ([MemberId]) REFERENCES [Members] ([MemberId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260730233613_VoteElectionForMembersDB'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260730233613_VoteElectionForMembersDB', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731010219_AddProfilePictureUrlToMember'
)
BEGIN
    ALTER TABLE [Members] ADD [ProfilePictureUrl] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731010219_AddProfilePictureUrlToMember'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260731010219_AddProfilePictureUrlToMember', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731032800_GUIDUserErrorFix'
)
BEGIN
    ALTER TABLE [Votes] DROP CONSTRAINT [FK_Votes_Members_MemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731032800_GUIDUserErrorFix'
)
BEGIN
    DROP INDEX [IX_Votes_MemberId_ElectionId_Position] ON [Votes];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731032800_GUIDUserErrorFix'
)
BEGIN
    DECLARE @var17 nvarchar(max);
    SELECT @var17 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Votes]') AND [c].[name] = N'MemberId');
    IF @var17 IS NOT NULL EXEC(N'ALTER TABLE [Votes] DROP CONSTRAINT ' + @var17 + ';');
    ALTER TABLE [Votes] DROP COLUMN [MemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731032800_GUIDUserErrorFix'
)
BEGIN
    ALTER TABLE [Votes] ADD [UserId] nvarchar(450) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731032800_GUIDUserErrorFix'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Votes_UserId_ElectionId_Position] ON [Votes] ([UserId], [ElectionId], [Position]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731032800_GUIDUserErrorFix'
)
BEGIN
    ALTER TABLE [Votes] ADD CONSTRAINT [FK_Votes_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260731032800_GUIDUserErrorFix'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260731032800_GUIDUserErrorFix', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803131302_PositionCrud'
)
BEGIN
    ALTER TABLE [Candidates] ADD [PositionId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803131302_PositionCrud'
)
BEGIN
    CREATE TABLE [Positions] (
        [PositionId] int NOT NULL IDENTITY,
        [Name] nvarchar(100) NOT NULL,
        [DisplayOrder] int NOT NULL,
        [IsActive] bit NOT NULL,
        [ElectionId] int NOT NULL,
        CONSTRAINT [PK_Positions] PRIMARY KEY ([PositionId]),
        CONSTRAINT [FK_Positions_Elections_ElectionId] FOREIGN KEY ([ElectionId]) REFERENCES [Elections] ([ElectionId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803131302_PositionCrud'
)
BEGIN
    CREATE INDEX [IX_Candidates_PositionId] ON [Candidates] ([PositionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803131302_PositionCrud'
)
BEGIN
    CREATE INDEX [IX_Positions_ElectionId] ON [Positions] ([ElectionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803131302_PositionCrud'
)
BEGIN
    ALTER TABLE [Candidates] ADD CONSTRAINT [FK_Candidates_Positions_PositionId] FOREIGN KEY ([PositionId]) REFERENCES [Positions] ([PositionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803131302_PositionCrud'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260803131302_PositionCrud', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    ALTER TABLE [Candidates] DROP CONSTRAINT [FK_Candidates_Positions_PositionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    ALTER TABLE [Positions] DROP CONSTRAINT [FK_Positions_Elections_ElectionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    ALTER TABLE [Positions] DROP CONSTRAINT [PK_Positions];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    DROP INDEX [IX_Positions_ElectionId] ON [Positions];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    DROP INDEX [IX_Candidates_PositionId] ON [Candidates];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    DECLARE @var18 nvarchar(max);
    SELECT @var18 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Positions]') AND [c].[name] = N'ElectionId');
    IF @var18 IS NOT NULL EXEC(N'ALTER TABLE [Positions] DROP CONSTRAINT ' + @var18 + ';');
    ALTER TABLE [Positions] DROP COLUMN [ElectionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    DECLARE @var19 nvarchar(max);
    SELECT @var19 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Candidates]') AND [c].[name] = N'PositionId');
    IF @var19 IS NOT NULL EXEC(N'ALTER TABLE [Candidates] DROP CONSTRAINT ' + @var19 + ';');
    ALTER TABLE [Candidates] DROP COLUMN [PositionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    EXEC sp_rename N'[Positions]', N'positions', 'OBJECT';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    ALTER TABLE [positions] ADD CONSTRAINT [PK_positions] PRIMARY KEY ([PositionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260803134329_PositionCrudFinale'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260803134329_PositionCrudFinale', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    ALTER TABLE [Votes] DROP CONSTRAINT [FK_Votes_Candidates_CandidateId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    ALTER TABLE [Votes] DROP CONSTRAINT [FK_Votes_Elections_ElectionId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    EXEC sp_rename N'[Votes].[Position]', N'positionId', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    EXEC sp_rename N'[Votes].[IX_Votes_UserId_ElectionId_Position]', N'IX_Votes_UserId_ElectionId_positionId', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    EXEC sp_rename N'[positions].[Name]', N'PositionName', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    EXEC sp_rename N'[Candidates].[position]', N'positionId', 'COLUMN';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    ALTER TABLE [positions] ADD [Description] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    CREATE INDEX [IX_Votes_positionId] ON [Votes] ([positionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    CREATE INDEX [IX_Candidates_positionId] ON [Candidates] ([positionId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    ALTER TABLE [Candidates] ADD CONSTRAINT [FK_Candidates_positions_positionId] FOREIGN KEY ([positionId]) REFERENCES [positions] ([PositionId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    ALTER TABLE [Votes] ADD CONSTRAINT [FK_Votes_Candidates_CandidateId] FOREIGN KEY ([CandidateId]) REFERENCES [Candidates] ([CandidateId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    ALTER TABLE [Votes] ADD CONSTRAINT [FK_Votes_Elections_ElectionId] FOREIGN KEY ([ElectionId]) REFERENCES [Elections] ([ElectionId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    ALTER TABLE [Votes] ADD CONSTRAINT [FK_Votes_positions_positionId] FOREIGN KEY ([positionId]) REFERENCES [positions] ([PositionId]) ON DELETE NO ACTION;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804061939_newUpdateForPosition'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260804061939_newUpdateForPosition', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804103153_twoCandidatesInPosition'
)
BEGIN
    ALTER TABLE [positions] ADD [MaxCandidates] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260804103153_twoCandidatesInPosition'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260804103153_twoCandidatesInPosition', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806001819_newUpdateForElectionMembers'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260806001819_newUpdateForElectionMembers', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806131934_QrGeneratorCode'
)
BEGIN
    DROP TABLE [Activities];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806131934_QrGeneratorCode'
)
BEGIN
    ALTER TABLE [Members] ADD [QRToken] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806131934_QrGeneratorCode'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260806131934_QrGeneratorCode', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806165059_allowNullForUsers'
)
BEGIN
    ALTER TABLE [Members] ADD [UserId] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806165059_allowNullForUsers'
)
BEGIN
    CREATE INDEX [IX_Members_UserId] ON [Members] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806165059_allowNullForUsers'
)
BEGIN
    ALTER TABLE [Members] ADD CONSTRAINT [FK_Members_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806165059_allowNullForUsers'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260806165059_allowNullForUsers', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806165310_allowNullForUsersV2'
)
BEGIN
    DROP INDEX [IX_Members_UserId] ON [Members];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806165310_allowNullForUsersV2'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Members_UserId] ON [Members] ([UserId]) WHERE [UserId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260806165310_allowNullForUsersV2'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260806165310_allowNullForUsersV2', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260808111918_AttendanceScannerTimeIn'
)
BEGIN
    ALTER TABLE [Members] DROP CONSTRAINT [FK_Members_AspNetUsers_UserId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260808111918_AttendanceScannerTimeIn'
)
BEGIN
    DECLARE @var20 nvarchar(max);
    SELECT @var20 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Attendances]') AND [c].[name] = N'DateScanned');
    IF @var20 IS NOT NULL EXEC(N'ALTER TABLE [Attendances] DROP CONSTRAINT ' + @var20 + ';');
    ALTER TABLE [Attendances] DROP COLUMN [DateScanned];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260808111918_AttendanceScannerTimeIn'
)
BEGIN
    ALTER TABLE [Attendances] ADD [TimeIn] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260808111918_AttendanceScannerTimeIn'
)
BEGIN
    ALTER TABLE [Attendances] ADD [TimeOut] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260808111918_AttendanceScannerTimeIn'
)
BEGIN
    ALTER TABLE [Members] ADD CONSTRAINT [FK_Members_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [AspNetUsers] ([Id]) ON DELETE SET NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260808111918_AttendanceScannerTimeIn'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260808111918_AttendanceScannerTimeIn', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260808170929_AddDateJoinedInGroupDetails'
)
BEGIN
    ALTER TABLE [GroupDetails] ADD [DateJoined] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260808170929_AddDateJoinedInGroupDetails'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260808170929_AddDateJoinedInGroupDetails', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260810124022_AddPoints'
)
BEGIN
    ALTER TABLE [Members] ADD [EarnedPoints] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260810124022_AddPoints'
)
BEGIN
    ALTER TABLE [Events] ADD [Points] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260810124022_AddPoints'
)
BEGIN
    ALTER TABLE [Attendances] ADD [Points] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260810124022_AddPoints'
)
BEGIN
    ALTER TABLE [Attendances] ADD [Status] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260810124022_AddPoints'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260810124022_AddPoints', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    ALTER TABLE [Events] DROP CONSTRAINT [FK_Events_Facilities_FacilityId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    DECLARE @var21 nvarchar(max);
    SELECT @var21 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[positions]') AND [c].[name] = N'Description');
    IF @var21 IS NOT NULL EXEC(N'ALTER TABLE [positions] DROP CONSTRAINT ' + @var21 + ';');
    ALTER TABLE [positions] DROP COLUMN [Description];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    DECLARE @var22 nvarchar(max);
    SELECT @var22 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Members]') AND [c].[name] = N'Address');
    IF @var22 IS NOT NULL EXEC(N'ALTER TABLE [Members] DROP CONSTRAINT ' + @var22 + ';');
    EXEC(N'UPDATE [Members] SET [Address] = N'''' WHERE [Address] IS NULL');
    ALTER TABLE [Members] ALTER COLUMN [Address] nvarchar(max) NOT NULL;
    ALTER TABLE [Members] ADD DEFAULT N'' FOR [Address];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    ALTER TABLE [Members] ADD [Barangay] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    ALTER TABLE [Members] ADD [City] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    ALTER TABLE [Members] ADD [Country] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    ALTER TABLE [Members] ADD [Province] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    ALTER TABLE [Members] ADD [StreetAddress] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    DECLARE @var23 nvarchar(max);
    SELECT @var23 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Events]') AND [c].[name] = N'FacilityId');
    IF @var23 IS NOT NULL EXEC(N'ALTER TABLE [Events] DROP CONSTRAINT ' + @var23 + ';');
    ALTER TABLE [Events] ALTER COLUMN [FacilityId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    DECLARE @var24 nvarchar(max);
    SELECT @var24 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Events]') AND [c].[name] = N'EndDate');
    IF @var24 IS NOT NULL EXEC(N'ALTER TABLE [Events] DROP CONSTRAINT ' + @var24 + ';');
    ALTER TABLE [Events] ALTER COLUMN [EndDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    ALTER TABLE [Events] ADD CONSTRAINT [FK_Events_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143103_ValidationAddress'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260815143103_ValidationAddress', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143511_dropStreetAddress'
)
BEGIN
    DECLARE @var25 nvarchar(max);
    SELECT @var25 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Members]') AND [c].[name] = N'StreetAddress');
    IF @var25 IS NOT NULL EXEC(N'ALTER TABLE [Members] DROP CONSTRAINT ' + @var25 + ';');
    ALTER TABLE [Members] DROP COLUMN [StreetAddress];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260815143511_dropStreetAddress'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260815143511_dropStreetAddress', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816061012_EventFacilityModelUpdate'
)
BEGIN
    ALTER TABLE [Events] DROP CONSTRAINT [FK_Events_Facilities_FacilityId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816061012_EventFacilityModelUpdate'
)
BEGIN
    DROP INDEX [IX_Events_FacilityId] ON [Events];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816061012_EventFacilityModelUpdate'
)
BEGIN
    DECLARE @var26 nvarchar(max);
    SELECT @var26 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Events]') AND [c].[name] = N'FacilityId');
    IF @var26 IS NOT NULL EXEC(N'ALTER TABLE [Events] DROP CONSTRAINT ' + @var26 + ';');
    ALTER TABLE [Events] DROP COLUMN [FacilityId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816061012_EventFacilityModelUpdate'
)
BEGIN
    CREATE TABLE [EventFacility] (
        [EventId] int NOT NULL IDENTITY,
        [EventId1] int NOT NULL,
        [FacilityId] int NOT NULL,
        CONSTRAINT [PK_EventFacility] PRIMARY KEY ([EventId]),
        CONSTRAINT [FK_EventFacility_Events_EventId1] FOREIGN KEY ([EventId1]) REFERENCES [Events] ([EventId]) ON DELETE CASCADE,
        CONSTRAINT [FK_EventFacility_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816061012_EventFacilityModelUpdate'
)
BEGIN
    CREATE INDEX [IX_EventFacility_EventId1] ON [EventFacility] ([EventId1]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816061012_EventFacilityModelUpdate'
)
BEGIN
    CREATE INDEX [IX_EventFacility_FacilityId] ON [EventFacility] ([FacilityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816061012_EventFacilityModelUpdate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260816061012_EventFacilityModelUpdate', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816100010_ScannerOpenColumns'
)
BEGIN
    ALTER TABLE [Events] ADD [TimeInScannerOpensOffset] time NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816100010_ScannerOpenColumns'
)
BEGIN
    ALTER TABLE [Events] ADD [TimeOutScannerOpensOffset] time NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816100010_ScannerOpenColumns'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260816100010_ScannerOpenColumns', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260816134043_FacilityTypeToList'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260816134043_FacilityTypeToList', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260818074711_ClosesTimeScanner'
)
BEGIN
    DECLARE @var27 nvarchar(max);
    SELECT @var27 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Events]') AND [c].[name] = N'EndDate');
    IF @var27 IS NOT NULL EXEC(N'ALTER TABLE [Events] DROP CONSTRAINT ' + @var27 + ';');
    EXEC(N'UPDATE [Events] SET [EndDate] = ''0001-01-01T00:00:00.0000000'' WHERE [EndDate] IS NULL');
    ALTER TABLE [Events] ALTER COLUMN [EndDate] datetime2 NOT NULL;
    ALTER TABLE [Events] ADD DEFAULT '0001-01-01T00:00:00.0000000' FOR [EndDate];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260818074711_ClosesTimeScanner'
)
BEGIN
    ALTER TABLE [Events] ADD [TimeInScannerClosesOffset] time NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260818074711_ClosesTimeScanner'
)
BEGIN
    ALTER TABLE [Events] ADD [TimeOutScannerClosesOffset] time NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260818074711_ClosesTimeScanner'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260818074711_ClosesTimeScanner', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    ALTER TABLE [Events] DROP CONSTRAINT [FK_Events_AspNetUsers_CreatedByUserId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    DROP INDEX [IX_Events_CreatedByUserId] ON [Events];
    DECLARE @var28 nvarchar(max);
    SELECT @var28 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Events]') AND [c].[name] = N'CreatedByUserId');
    IF @var28 IS NOT NULL EXEC(N'ALTER TABLE [Events] DROP CONSTRAINT ' + @var28 + ';');
    ALTER TABLE [Events] ALTER COLUMN [CreatedByUserId] int NULL;
    CREATE INDEX [IX_Events_CreatedByUserId] ON [Events] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    ALTER TABLE [Events] ADD [ApprovalStatus] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    ALTER TABLE [Events] ADD [ApprovedByUserId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    ALTER TABLE [Events] ADD [ApprovedDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    ALTER TABLE [Events] ADD [RejectionReason] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    CREATE INDEX [IX_Events_ApprovedByUserId] ON [Events] ([ApprovedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    ALTER TABLE [Events] ADD CONSTRAINT [FK_Events_Members_ApprovedByUserId] FOREIGN KEY ([ApprovedByUserId]) REFERENCES [Members] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    ALTER TABLE [Events] ADD CONSTRAINT [FK_Events_Members_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [Members] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260820135342_EventForLeaders'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260820135342_EventForLeaders', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821113504_FixRedundantOnUsers'
)
BEGIN
    DECLARE @var29 nvarchar(max);
    SELECT @var29 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'FirstName');
    IF @var29 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT ' + @var29 + ';');
    ALTER TABLE [AspNetUsers] DROP COLUMN [FirstName];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821113504_FixRedundantOnUsers'
)
BEGIN
    DECLARE @var30 nvarchar(max);
    SELECT @var30 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'LastName');
    IF @var30 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT ' + @var30 + ';');
    ALTER TABLE [AspNetUsers] DROP COLUMN [LastName];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821113504_FixRedundantOnUsers'
)
BEGIN
    DECLARE @var31 nvarchar(max);
    SELECT @var31 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'MiddleName');
    IF @var31 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT ' + @var31 + ';');
    ALTER TABLE [AspNetUsers] DROP COLUMN [MiddleName];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821113504_FixRedundantOnUsers'
)
BEGIN
    DECLARE @var32 nvarchar(max);
    SELECT @var32 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'Status');
    IF @var32 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT ' + @var32 + ';');
    ALTER TABLE [AspNetUsers] DROP COLUMN [Status];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821113504_FixRedundantOnUsers'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [MemberId] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821113504_FixRedundantOnUsers'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260821113504_FixRedundantOnUsers', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821113902_allowNullMember'
)
BEGIN
    DECLARE @var33 nvarchar(max);
    SELECT @var33 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'MemberId');
    IF @var33 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT ' + @var33 + ';');
    ALTER TABLE [AspNetUsers] ALTER COLUMN [MemberId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821113902_allowNullMember'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260821113902_allowNullMember', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821172918_emailToUsers'
)
BEGIN
    DECLARE @var34 nvarchar(max);
    SELECT @var34 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Members]') AND [c].[name] = N'Email');
    IF @var34 IS NOT NULL EXEC(N'ALTER TABLE [Members] DROP CONSTRAINT ' + @var34 + ';');
    ALTER TABLE [Members] DROP COLUMN [Email];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260821172918_emailToUsers'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260821172918_emailToUsers', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260825121559_NewUpdateAttendance'
)
BEGIN
    ALTER TABLE [Attendances] DROP CONSTRAINT [FK_Attendances_Members_MemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260825121559_NewUpdateAttendance'
)
BEGIN
    DROP INDEX [IX_Attendances_MemberId] ON [Attendances];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260825121559_NewUpdateAttendance'
)
BEGIN
    DECLARE @var35 nvarchar(max);
    SELECT @var35 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Attendances]') AND [c].[name] = N'MemberId');
    IF @var35 IS NOT NULL EXEC(N'ALTER TABLE [Attendances] DROP CONSTRAINT ' + @var35 + ';');
    ALTER TABLE [Attendances] ALTER COLUMN [MemberId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260825121559_NewUpdateAttendance'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Attendances_MemberId_EventId] ON [Attendances] ([MemberId], [EventId]) WHERE [MemberId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260825121559_NewUpdateAttendance'
)
BEGIN
    ALTER TABLE [Attendances] ADD CONSTRAINT [FK_Attendances_Members_MemberId] FOREIGN KEY ([MemberId]) REFERENCES [Members] ([MemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260825121559_NewUpdateAttendance'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260825121559_NewUpdateAttendance', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260828165908_AnnouncementDB'
)
BEGIN
    CREATE TABLE [Announcements] (
        [AnnouncementId] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [Content] nvarchar(max) NOT NULL,
        [TargetAudience] int NOT NULL,
        [GroupId] int NULL,
        [PublishOption] int NOT NULL,
        [PublishDate] datetime2 NULL,
        [ExpirationOption] int NOT NULL,
        [ExpirationDate] datetime2 NULL,
        [CreatedDate] datetime2 NOT NULL,
        [CreateMemberId] int NULL,
        [IsArchived] bit NOT NULL,
        [ArchiveDate] datetime2 NULL,
        CONSTRAINT [PK_Announcements] PRIMARY KEY ([AnnouncementId]),
        CONSTRAINT [FK_Announcements_Groups_GroupId] FOREIGN KEY ([GroupId]) REFERENCES [Groups] ([GroupId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260828165908_AnnouncementDB'
)
BEGIN
    CREATE INDEX [IX_Announcements_GroupId] ON [Announcements] ([GroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260828165908_AnnouncementDB'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260828165908_AnnouncementDB', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829120934_AddCreatedByAnnouncement'
)
BEGIN
    DECLARE @var36 nvarchar(max);
    SELECT @var36 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Announcements]') AND [c].[name] = N'CreateMemberId');
    IF @var36 IS NOT NULL EXEC(N'ALTER TABLE [Announcements] DROP CONSTRAINT ' + @var36 + ';');
    ALTER TABLE [Announcements] DROP COLUMN [CreateMemberId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829120934_AddCreatedByAnnouncement'
)
BEGIN
    ALTER TABLE [Announcements] ADD [CreatedByUserId] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829120934_AddCreatedByAnnouncement'
)
BEGIN
    CREATE INDEX [IX_Announcements_CreatedByUserId] ON [Announcements] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829120934_AddCreatedByAnnouncement'
)
BEGIN
    ALTER TABLE [Announcements] ADD CONSTRAINT [FK_Announcements_AspNetUsers_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [AspNetUsers] ([Id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829120934_AddCreatedByAnnouncement'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260829120934_AddCreatedByAnnouncement', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829124922_DisplayName'
)
BEGIN
    ALTER TABLE [AspNetUsers] ADD [DisplayName] nvarchar(max) NOT NULL DEFAULT N'';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829124922_DisplayName'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260829124922_DisplayName', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829142512_AddPhotoUrlInSeed'
)
BEGIN
    DECLARE @var37 nvarchar(max);
    SELECT @var37 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[AspNetUsers]') AND [c].[name] = N'DisplayName');
    IF @var37 IS NOT NULL EXEC(N'ALTER TABLE [AspNetUsers] DROP CONSTRAINT ' + @var37 + ';');
    ALTER TABLE [AspNetUsers] ALTER COLUMN [DisplayName] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829142512_AddPhotoUrlInSeed'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260829142512_AddPhotoUrlInSeed', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829184547_isPinned'
)
BEGIN
    ALTER TABLE [Announcements] ADD [IsPinned] bit NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829184547_isPinned'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260829184547_isPinned', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829191313_isPinnedUpdate'
)
BEGIN
    DECLARE @var38 nvarchar(max);
    SELECT @var38 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Announcements]') AND [c].[name] = N'IsPinned');
    IF @var38 IS NOT NULL EXEC(N'ALTER TABLE [Announcements] DROP CONSTRAINT ' + @var38 + ';');
    EXEC(N'UPDATE [Announcements] SET [IsPinned] = CAST(0 AS bit) WHERE [IsPinned] IS NULL');
    ALTER TABLE [Announcements] ALTER COLUMN [IsPinned] bit NOT NULL;
    ALTER TABLE [Announcements] ADD DEFAULT CAST(0 AS bit) FOR [IsPinned];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260829191313_isPinnedUpdate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260829191313_isPinnedUpdate', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260830183059_mediaAndDocuments'
)
BEGIN
    CREATE TABLE [MediaFolders] (
        [MediaFolderId] int NOT NULL IDENTITY,
        [FolderName] nvarchar(max) NOT NULL,
        [CreatedDate] datetime2 NOT NULL,
        [CreatedByMemberId] int NOT NULL,
        [isArchived] bit NULL,
        [ArchiveDate] datetime2 NULL,
        CONSTRAINT [PK_MediaFolders] PRIMARY KEY ([MediaFolderId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260830183059_mediaAndDocuments'
)
BEGIN
    CREATE TABLE [MediaFiles] (
        [MediaFileId] int NOT NULL IDENTITY,
        [MediaFolderId] int NULL,
        [FileName] nvarchar(max) NOT NULL,
        [FileUrl] nvarchar(max) NOT NULL,
        [PublicId] nvarchar(max) NOT NULL,
        [ResourceType] nvarchar(max) NOT NULL,
        [FileExtension] nvarchar(max) NOT NULL,
        [FileSizeBytes] bigint NOT NULL,
        [UploadDate] datetime2 NOT NULL,
        [UploadedByMemberId] int NOT NULL,
        CONSTRAINT [PK_MediaFiles] PRIMARY KEY ([MediaFileId]),
        CONSTRAINT [FK_MediaFiles_MediaFolders_MediaFolderId] FOREIGN KEY ([MediaFolderId]) REFERENCES [MediaFolders] ([MediaFolderId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260830183059_mediaAndDocuments'
)
BEGIN
    CREATE INDEX [IX_MediaFiles_MediaFolderId] ON [MediaFiles] ([MediaFolderId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260830183059_mediaAndDocuments'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260830183059_mediaAndDocuments', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260830204628_AddMemberIdIdentitySeed'
)
BEGIN
    ALTER TABLE [MediaFolders] ADD [IsPrivate] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260830204628_AddMemberIdIdentitySeed'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260830204628_AddMemberIdIdentitySeed', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260830205153_identityseed'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260830205153_identityseed', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260831052652_AddArchiveMedia'
)
BEGIN
    ALTER TABLE [MediaFiles] ADD [DateArchived] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260831052652_AddArchiveMedia'
)
BEGIN
    ALTER TABLE [MediaFiles] ADD [IsArchived] bit NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260831052652_AddArchiveMedia'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260831052652_AddArchiveMedia', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260901123755_Notification'
)
BEGIN
    CREATE INDEX [IX_MediaFiles_UploadedByMemberId] ON [MediaFiles] ([UploadedByMemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260901123755_Notification'
)
BEGIN
    ALTER TABLE [MediaFiles] ADD CONSTRAINT [FK_MediaFiles_Members_UploadedByMemberId] FOREIGN KEY ([UploadedByMemberId]) REFERENCES [Members] ([MemberId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260901123755_Notification'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260901123755_Notification', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260901123935_NotificationAdd'
)
BEGIN
    CREATE TABLE [Notifications] (
        [NotificationId] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [Message] nvarchar(max) NOT NULL,
        [CreatedAt] datetime2 NOT NULL,
        [IsRead] bit NOT NULL,
        [UserId] nvarchar(max) NULL,
        [Url] nvarchar(max) NULL,
        CONSTRAINT [PK_Notifications] PRIMARY KEY ([NotificationId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260901123935_NotificationAdd'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260901123935_NotificationAdd', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260903192013_newFkFolderMember'
)
BEGIN
    CREATE INDEX [IX_MediaFolders_CreatedByMemberId] ON [MediaFolders] ([CreatedByMemberId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260903192013_newFkFolderMember'
)
BEGIN
    ALTER TABLE [MediaFolders] ADD CONSTRAINT [FK_MediaFolders_Members_CreatedByMemberId] FOREIGN KEY ([CreatedByMemberId]) REFERENCES [Members] ([MemberId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260903192013_newFkFolderMember'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260903192013_newFkFolderMember', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260903215416_addStatusDocumentsAndMedia'
)
BEGIN
    ALTER TABLE [MediaFiles] ADD [MediaFileStatus] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260903215416_addStatusDocumentsAndMedia'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260903215416_addStatusDocumentsAndMedia', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260904104141_MediaPendingFiles'
)
BEGIN
    ALTER TABLE [MediaFiles] ADD [ApprovalDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260904104141_MediaPendingFiles'
)
BEGIN
    ALTER TABLE [MediaFiles] ADD [ApprovedByMemberId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260904104141_MediaPendingFiles'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260904104141_MediaPendingFiles', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260906015002_AddEventInEvaluationUpdated'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260906015002_AddEventInEvaluationUpdated', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260906105058_AddEmailVerification'
)
BEGIN
    CREATE TABLE [EmailVerifications] (
        [EmailVerificationId] int NOT NULL IDENTITY,
        [Email] nvarchar(max) NOT NULL,
        [VerificationCode] nvarchar(max) NOT NULL,
        [ExpiresAt] datetime2 NOT NULL,
        [IsVerified] bit NOT NULL,
        CONSTRAINT [PK_EmailVerifications] PRIMARY KEY ([EmailVerificationId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260906105058_AddEmailVerification'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260906105058_AddEmailVerification', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260906131632_MembershipAppUpdate'
)
BEGIN
    ALTER TABLE [Members] ADD [ApplicationStatus] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260906131632_MembershipAppUpdate'
)
BEGIN
    ALTER TABLE [Members] ADD [PreferredGroupId] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260906131632_MembershipAppUpdate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260906131632_MembershipAppUpdate', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260907103451_AddMemberDateApplied'
)
BEGIN
    DECLARE @var39 nvarchar(max);
    SELECT @var39 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Members]') AND [c].[name] = N'PreferredGroupId');
    IF @var39 IS NOT NULL EXEC(N'ALTER TABLE [Members] DROP CONSTRAINT ' + @var39 + ';');
    ALTER TABLE [Members] ALTER COLUMN [PreferredGroupId] int NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260907103451_AddMemberDateApplied'
)
BEGIN
    ALTER TABLE [Members] ADD [DateApplied] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260907103451_AddMemberDateApplied'
)
BEGIN
    CREATE INDEX [IX_Members_PreferredGroupId] ON [Members] ([PreferredGroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260907103451_AddMemberDateApplied'
)
BEGIN
    ALTER TABLE [Members] ADD CONSTRAINT [FK_Members_Groups_PreferredGroupId] FOREIGN KEY ([PreferredGroupId]) REFERENCES [Groups] ([GroupId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260907103451_AddMemberDateApplied'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260907103451_AddMemberDateApplied', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260907104525_AddMemberDateAppliedUpdate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260907104525_AddMemberDateAppliedUpdate', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260907104709_AddMemberDateAppliedUpdateUpdate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260907104709_AddMemberDateAppliedUpdateUpdate', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    ALTER TABLE [EventFacility] DROP CONSTRAINT [FK_EventFacility_Events_EventId1];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    ALTER TABLE [EventFacility] DROP CONSTRAINT [FK_EventFacility_Facilities_FacilityId];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    ALTER TABLE [EventFacility] DROP CONSTRAINT [PK_EventFacility];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    EXEC sp_rename N'[EventFacility]', N'EventFacilities', 'OBJECT';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    EXEC sp_rename N'[EventFacilities].[IX_EventFacility_FacilityId]', N'IX_EventFacilities_FacilityId', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    EXEC sp_rename N'[EventFacilities].[IX_EventFacility_EventId1]', N'IX_EventFacilities_EventId1', 'INDEX';
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    ALTER TABLE [EventFacilities] ADD CONSTRAINT [PK_EventFacilities] PRIMARY KEY ([EventId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    ALTER TABLE [EventFacilities] ADD CONSTRAINT [FK_EventFacilities_Events_EventId1] FOREIGN KEY ([EventId1]) REFERENCES [Events] ([EventId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    ALTER TABLE [EventFacilities] ADD CONSTRAINT [FK_EventFacilities_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]) ON DELETE CASCADE;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909013525_EventFacilities'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260909013525_EventFacilities', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909093649_UpdateAnnouncementLeader'
)
BEGIN
    ALTER TABLE [Announcements] ADD [PinScope] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260909093649_UpdateAnnouncementLeader'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260909093649_UpdateAnnouncementLeader', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260911112555_ArchiveMember'
)
BEGIN
    ALTER TABLE [Members] ADD [ArchiveDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260911112555_ArchiveMember'
)
BEGIN
    ALTER TABLE [Members] ADD [IsArchive] bit NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260911112555_ArchiveMember'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260911112555_ArchiveMember', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913061806_CancelEvents'
)
BEGIN
    DECLARE @var40 nvarchar(max);
    SELECT @var40 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Members]') AND [c].[name] = N'ProfilePictureUrl');
    IF @var40 IS NOT NULL EXEC(N'ALTER TABLE [Members] DROP CONSTRAINT ' + @var40 + ';');
    ALTER TABLE [Members] DROP COLUMN [ProfilePictureUrl];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913061806_CancelEvents'
)
BEGIN
    ALTER TABLE [Events] ADD [CancellationReason] nvarchar(max) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913061806_CancelEvents'
)
BEGIN
    ALTER TABLE [Events] ADD [CancelledDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913061806_CancelEvents'
)
BEGIN
    ALTER TABLE [Events] ADD [IsCancelled] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913061806_CancelEvents'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260913061806_CancelEvents', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913082809_AddEventExpiration'
)
BEGIN
    ALTER TABLE [Events] ADD [ExpiredDate] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913082809_AddEventExpiration'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260913082809_AddEventExpiration', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913085207_AddEventReminder'
)
BEGIN
    ALTER TABLE [Events] ADD [OneDayReminderSentAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913085207_AddEventReminder'
)
BEGIN
    ALTER TABLE [Events] ADD [OneHourReminderSentAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913085207_AddEventReminder'
)
BEGIN
    ALTER TABLE [Events] ADD [ThreeDayReminderSentAt] datetime2 NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260913085207_AddEventReminder'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260913085207_AddEventReminder', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260916230726_removedDuplicateEventId'
)
BEGIN
    CREATE TABLE [EventFacilities_Temp] (
        [EventId] int NOT NULL,
        [FacilityId] int NOT NULL
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260916230726_removedDuplicateEventId'
)
BEGIN

                    INSERT INTO EventFacilities_Temp
                        (EventId, FacilityId)

                    SELECT EventId1, FacilityId
                    FROM EventFacilities;
                
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260916230726_removedDuplicateEventId'
)
BEGIN
    DROP TABLE [EventFacilities];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260916230726_removedDuplicateEventId'
)
BEGIN
    CREATE TABLE [EventFacilities] (
        [EventId] int NOT NULL,
        [FacilityId] int NOT NULL,
        CONSTRAINT [PK_EventFacilities] PRIMARY KEY ([EventId], [FacilityId]),
        CONSTRAINT [FK_EventFacilities_Events_EventId] FOREIGN KEY ([EventId]) REFERENCES [Events] ([EventId]) ON DELETE CASCADE,
        CONSTRAINT [FK_EventFacilities_Facilities_FacilityId] FOREIGN KEY ([FacilityId]) REFERENCES [Facilities] ([FacilityId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260916230726_removedDuplicateEventId'
)
BEGIN
    CREATE INDEX [IX_EventFacilities_FacilityId] ON [EventFacilities] ([FacilityId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260916230726_removedDuplicateEventId'
)
BEGIN

                    INSERT INTO EventFacilities
                        (EventId, FacilityId)

                    SELECT EventId, FacilityId
                    FROM EventFacilities_Temp;
                
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260916230726_removedDuplicateEventId'
)
BEGIN
    DROP TABLE [EventFacilities_Temp];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260916230726_removedDuplicateEventId'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260916230726_removedDuplicateEventId', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917120259_AddEvaluationPoints'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [Points] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917120259_AddEvaluationPoints'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260917120259_AddEvaluationPoints', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917125328_AddPointSubmission'
)
BEGIN
    ALTER TABLE [EvaluationSubmissions] ADD [PointsEarned] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917125328_AddPointSubmission'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260917125328_AddPointSubmission', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917203757_updatedEvaluation'
)
BEGIN
    DECLARE @var41 nvarchar(max);
    SELECT @var41 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EvaluationQuestions]') AND [c].[name] = N'DateCreated');
    IF @var41 IS NOT NULL EXEC(N'ALTER TABLE [EvaluationQuestions] DROP CONSTRAINT ' + @var41 + ';');
    ALTER TABLE [EvaluationQuestions] DROP COLUMN [DateCreated];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917203757_updatedEvaluation'
)
BEGIN
    DECLARE @var42 nvarchar(max);
    SELECT @var42 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EvaluationDetail]') AND [c].[name] = N'ArchiveDate');
    IF @var42 IS NOT NULL EXEC(N'ALTER TABLE [EvaluationDetail] DROP CONSTRAINT ' + @var42 + ';');
    ALTER TABLE [EvaluationDetail] DROP COLUMN [ArchiveDate];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917203757_updatedEvaluation'
)
BEGIN
    DECLARE @var43 nvarchar(max);
    SELECT @var43 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EvaluationDetail]') AND [c].[name] = N'IsArchived');
    IF @var43 IS NOT NULL EXEC(N'ALTER TABLE [EvaluationDetail] DROP CONSTRAINT ' + @var43 + ';');
    ALTER TABLE [EvaluationDetail] DROP COLUMN [IsArchived];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917203757_updatedEvaluation'
)
BEGIN
    DECLARE @var44 nvarchar(max);
    SELECT @var44 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EvaluationDetail]') AND [c].[name] = N'UpdatedAt');
    IF @var44 IS NOT NULL EXEC(N'ALTER TABLE [EvaluationDetail] DROP CONSTRAINT ' + @var44 + ';');
    ALTER TABLE [EvaluationDetail] DROP COLUMN [UpdatedAt];
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260917203757_updatedEvaluation'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260917203757_updatedEvaluation', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260919114211_evaluationNewUpdate'
)
BEGIN
    ALTER TABLE [Evaluations] ADD [CreatedByUserId] nvarchar(450) NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260919114211_evaluationNewUpdate'
)
BEGIN
    CREATE INDEX [IX_Evaluations_CreatedByUserId] ON [Evaluations] ([CreatedByUserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260919114211_evaluationNewUpdate'
)
BEGIN
    ALTER TABLE [Evaluations] ADD CONSTRAINT [FK_Evaluations_AspNetUsers_CreatedByUserId] FOREIGN KEY ([CreatedByUserId]) REFERENCES [AspNetUsers] ([Id]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20260919114211_evaluationNewUpdate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20260919114211_evaluationNewUpdate', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261023005212_DonationPrac'
)
BEGIN
    CREATE TABLE [Donations] (
        [donationId] int NOT NULL IDENTITY,
        [Name] nvarchar(max) NOT NULL,
        [Amount] int NOT NULL,
        [DonationDate] datetime2 NOT NULL,
        [Purpose] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Donations] PRIMARY KEY ([donationId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261023005212_DonationPrac'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261023005212_DonationPrac', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261023054949_DonationPracDecimal'
)
BEGIN
    DECLARE @var45 nvarchar(max);
    SELECT @var45 = QUOTENAME([d].[name])
    FROM [sys].[default_constraints] [d]
    INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
    WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Donations]') AND [c].[name] = N'Amount');
    IF @var45 IS NOT NULL EXEC(N'ALTER TABLE [Donations] DROP CONSTRAINT ' + @var45 + ';');
    ALTER TABLE [Donations] ALTER COLUMN [Amount] decimal(18,2) NOT NULL;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261023054949_DonationPracDecimal'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261023054949_DonationPracDecimal', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261028123844_EventPhoto'
)
BEGIN
    CREATE TABLE [EventPhotos] (
        [EventPhotoGalleryId] int NOT NULL IDENTITY,
        [Photo] nvarchar(max) NULL,
        [EventId] int NOT NULL,
        [caption] nvarchar(max) NOT NULL,
        [UploadedAt] datetime2 NOT NULL,
        [UploadedByMember] nvarchar(450) NOT NULL,
        CONSTRAINT [PK_EventPhotos] PRIMARY KEY ([EventPhotoGalleryId]),
        CONSTRAINT [FK_EventPhotos_AspNetUsers_UploadedByMember] FOREIGN KEY ([UploadedByMember]) REFERENCES [AspNetUsers] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_EventPhotos_Events_EventId] FOREIGN KEY ([EventId]) REFERENCES [Events] ([EventId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261028123844_EventPhoto'
)
BEGIN
    CREATE INDEX [IX_EventPhotos_EventId] ON [EventPhotos] ([EventId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261028123844_EventPhoto'
)
BEGIN
    CREATE INDEX [IX_EventPhotos_UploadedByMember] ON [EventPhotos] ([UploadedByMember]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261028123844_EventPhoto'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261028123844_EventPhoto', N'10.0.8');
END;

COMMIT;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261029062630_Limit'
)
BEGIN
    ALTER TABLE [Groups] ADD [IsFull] bit NOT NULL DEFAULT CAST(0 AS bit);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261029062630_Limit'
)
BEGIN
    ALTER TABLE [Groups] ADD [Limit] int NOT NULL DEFAULT 0;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261029062630_Limit'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261029062630_Limit', N'10.0.8');
END;

COMMIT;
GO

