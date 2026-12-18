USE [learningsql]

DROP table Students
GO

/****** Object:  Table [dbo].[Students]    Script Date: 12/15/2026 12:37:28 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Students](
	[StudentID] [smallint] NULL,
	[StudentName] [varchar](50) NULL,
	[CGPA] [decimal](18, 0) NULL,
	[Ph_NO] [varchar](15) NULL,
	[Email] [varchar](50) NULL
) ON [PRIMARY]
GO


