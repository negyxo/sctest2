SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [dbo].[Customer] (
	[CustomerId] int IDENTITY(1, 1),
	[Name] nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[Email] nvarchar(200) COLLATE SQL_Latin1_General_CP1_CI_AS,
	[Phone] nvarchar(30) COLLATE SQL_Latin1_General_CP1_CI_AS,
	CONSTRAINT [PK_Customer] PRIMARY KEY([CustomerId]) WITH (FILLFACTOR=100) ON [PRIMARY]
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000002_398D8EEE]
ON [dbo].[Customer] ([Name])