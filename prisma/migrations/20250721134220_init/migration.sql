BEGIN TRY

BEGIN TRAN;

-- CreateTable
CREATE TABLE [dbo].[Project] (
    [id] UNIQUEIDENTIFIER NOT NULL CONSTRAINT [Project_id_df] DEFAULT newid(),
    [unitId] NCHAR(10) NOT NULL,
    [name] NCHAR(10) NOT NULL,
    [createdAt] DATETIMEOFFSET NOT NULL,
    [status] NCHAR(10) NOT NULL,
    [createdBy] NCHAR(20),
    [description] NCHAR(100),
    CONSTRAINT [PK_Project] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[Document] (
    [id] UNIQUEIDENTIFIER NOT NULL CONSTRAINT [DF_Document_id] DEFAULT newid(),
    [projectId] UNIQUEIDENTIFIER NOT NULL,
    [parentDocumentId] UNIQUEIDENTIFIER,
    [documentTypeId] UNIQUEIDENTIFIER NOT NULL,
    [prefixId] INT,
    [prefix] NVARCHAR(4000),
    [prefixName] NVARCHAR(4000),
    [name] NVARCHAR(150) NOT NULL,
    [createdAt] DATETIMEOFFSET NOT NULL CONSTRAINT [DF_Document_createdAt] DEFAULT CURRENT_TIMESTAMP,
    [createdBy] NVARCHAR(150),
    [companyId] UNIQUEIDENTIFIER,
    [status] TINYINT NOT NULL CONSTRAINT [DF_Document_status] DEFAULT 0,
    [unitId] NVARCHAR(10),
    [expireAt] DATETIMEOFFSET,
    CONSTRAINT [PK_Document] PRIMARY KEY CLUSTERED ([id])
);

-- AddForeignKey
ALTER TABLE [dbo].[Document] ADD CONSTRAINT [FK_Document_Project] FOREIGN KEY ([projectId]) REFERENCES [dbo].[Project]([id]) ON DELETE CASCADE ON UPDATE NO ACTION;

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
