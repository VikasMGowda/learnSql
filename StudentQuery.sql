USE [learningsql];
GO

INSERT INTO [dbo].[Students]
(
    [StudentID],
    [StudentName],
    [Ph_NO],
    [Email]
)
VALUES
(4, 'vikas', 9845859340, 'vikasmgowda@gmail.com'),
(5, 'raju', 84939393993, 'raju@gmail.com'),
(6, 'shivu', 5638939930, 'shivu@gmail.com');

GO

SELECT * FROM [dbo].[Students];

