-- Sample branches and stock. Run once after catalog_seed.sql.
USE [shop_system_electronics]
GO
SET IDENTITY_INSERT [dbo].[store_branch] ON

INSERT [dbo].[store_branch] ([branch_id], [address], [branch_name], [contact_number], [location], [manager_name], [maps_url], [working_hours]) VALUES (5, N'25 Tràng Tiền, Hoàn Kiếm, Hà Nội', N'Chi nhánh Hà Nội', N'0243000001', N'Hoàn Kiếm, Hà Nội', N'Phạm Minh Đức', N'https://maps.app.goo.gl/hanoi1', N'08:00 - 22:00')
INSERT [dbo].[store_branch] ([branch_id], [address], [branch_name], [contact_number], [location], [manager_name], [maps_url], [working_hours]) VALUES (6, N'100 Lê Lợi, Q.1, TP.HCM', N'Chi nhánh TP.HCM', N'0283000002', N'Quận 1, TP.HCM', N'Nguyễn Thị Mai', N'https://maps.app.goo.gl/hcm1', N'08:00 - 22:00')
INSERT [dbo].[store_branch] ([branch_id], [address], [branch_name], [contact_number], [location], [manager_name], [maps_url], [working_hours]) VALUES (7, N'321 Nguyễn Văn Linh, Đà Nẵng', N'Chi nhánh Đà Nẵng', N'0236300003', N'Hải Châu, Đà Nẵng', N'Trần Thanh Hải', N'https://maps.app.goo.gl/danang1', N'08:00 - 21:00')
INSERT [dbo].[store_branch] ([branch_id], [address], [branch_name], [contact_number], [location], [manager_name], [maps_url], [working_hours]) VALUES (8, N'56 Hoà Bình, Ninh Kiều, Cần Thơ', N'Chi nhánh Cần Thơ', N'0292000004', N'Ninh Kiều, Cần Thơ', N'Lê Hoàng Anh', N'https://maps.app.goo.gl/cantho1', N'08:00 - 21:00')
SET IDENTITY_INSERT [dbo].[store_branch] OFF
GO
SET IDENTITY_INSERT [dbo].[branch_product_stock] ON

INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (9, CAST(N'2026-03-16T23:05:53.5663117' AS DateTime2), 50, 5, 16)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (10, CAST(N'2025-01-15T09:00:00.0000000' AS DateTime2), 100, 6, 17)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (11, CAST(N'2025-01-20T08:00:00.0000000' AS DateTime2), 30, 5, 18)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (12, CAST(N'2025-02-10T09:00:00.0000000' AS DateTime2), 45, 6, 19)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (13, CAST(N'2025-01-05T08:00:00.0000000' AS DateTime2), 25, 7, 20)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (14, CAST(N'2025-02-20T09:00:00.0000000' AS DateTime2), 15, 8, 21)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (15, CAST(N'2025-01-25T10:00:00.0000000' AS DateTime2), 20, 5, 22)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (16, CAST(N'2025-03-15T11:00:00.0000000' AS DateTime2), 35, 6, 23)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (17, CAST(N'2025-01-01T08:00:00.0000000' AS DateTime2), 60, 5, 24)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (18, CAST(N'2024-12-01T08:00:00.0000000' AS DateTime2), 200, 7, 25)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (19, CAST(N'2024-06-01T08:00:00.0000000' AS DateTime2), 40, 8, 26)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (20, CAST(N'2026-03-17T20:56:54.5574645' AS DateTime2), 1112, 5, 42)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (21, CAST(N'2026-03-17T01:32:51.9859522' AS DateTime2), 0, 6, 42)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (22, CAST(N'2026-03-17T01:32:51.9859522' AS DateTime2), 0, 7, 42)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (23, CAST(N'2026-03-17T01:32:51.9859522' AS DateTime2), 0, 8, 42)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (24, CAST(N'2026-03-17T20:55:14.4215114' AS DateTime2), 100, 6, 27)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (25, CAST(N'2026-03-17T20:55:14.4471331' AS DateTime2), 100, 6, 28)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (26, CAST(N'2026-03-17T20:55:14.4506425' AS DateTime2), 111, 6, 29)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (27, CAST(N'2026-03-17T20:55:14.4527108' AS DateTime2), 111, 6, 30)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (28, CAST(N'2026-03-17T20:55:14.4547870' AS DateTime2), 1111, 6, 31)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (29, CAST(N'2026-03-17T20:55:14.4588345' AS DateTime2), 1111, 6, 32)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (30, CAST(N'2026-03-17T20:56:54.5317244' AS DateTime2), 1111, 5, 33)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (31, CAST(N'2026-03-17T20:56:54.5362868' AS DateTime2), 1101, 5, 34)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (32, CAST(N'2026-03-17T20:56:54.5378010' AS DateTime2), 111, 5, 35)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (33, CAST(N'2026-03-17T20:56:54.5413143' AS DateTime2), 127, 5, 36)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (34, CAST(N'2026-03-17T20:56:54.5433367' AS DateTime2), 122, 5, 37)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (35, CAST(N'2026-03-17T20:56:54.5458721' AS DateTime2), 1112, 5, 38)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (36, CAST(N'2026-03-17T20:56:54.5494041' AS DateTime2), 1112, 5, 39)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (37, CAST(N'2026-03-17T20:56:54.5514121' AS DateTime2), 121, 5, 40)
INSERT [dbo].[branch_product_stock] ([branch_product_stock_id], [last_updated], [quantity], [branch_id], [product_id]) VALUES (38, CAST(N'2026-03-17T20:56:54.5554655' AS DateTime2), 1112, 5, 41)
SET IDENTITY_INSERT [dbo].[branch_product_stock] OFF
GO

