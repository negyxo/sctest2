SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON

CREATE TABLE [dbo].[Invoice] (
	[InvoiceId] int IDENTITY(1, 1),
	[CustomerId] int NOT NULL,
	[InvoiceDate] date NOT NULL,
	[Amount] decimal(12, 2) NOT NULL,
	[CurrencyCode] char(3) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[StatusId] tinyint NOT NULL,
	[DueDate] date,
	CONSTRAINT [PK_Invoice] PRIMARY KEY([InvoiceId]) WITH (FILLFACTOR=100) ON [PRIMARY],
	CONSTRAINT [FK_Invoice_Currency] FOREIGN KEY ([CurrencyCode])
		REFERENCES [dbo].[Currency] ([CurrencyCode])
	,
	CONSTRAINT [FK_Invoice_Customer] FOREIGN KEY ([CustomerId])
		REFERENCES [dbo].[Customer] ([CustomerId])
	,
	CONSTRAINT [FK_Invoice_Status] FOREIGN KEY ([StatusId])
		REFERENCES [dbo].[InvoiceStatus] ([StatusId])
	
) ON [PRIMARY]
CREATE STATISTICS [_WA_Sys_00000007_3B75D760]
ON [dbo].[Invoice] ([DueDate])