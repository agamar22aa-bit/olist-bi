-- Olist data warehouse (SQL Server): 12 staging tables, 9 dimensions, 6 fact tables

CREATE TABLE [dbo].[Dim_Customer](
	[CustomerKey] [int] IDENTITY(1,1) NOT NULL,
	[CustomerUniqueID] [nvarchar](32) NOT NULL,
	[ZipPrefix] [nvarchar](10) NULL,
	[City] [nvarchar](60) NULL,
	[StateCode] [char](2) NULL,
	[GeoKey] [int] NULL,
	[FirstPurchaseDate] [date] NULL,
	[TotalOrders] [smallint] NULL,
	[IsRepeatCustomer] [bit] NULL,
	[ValidFrom] [date] NULL,
	[ValidTo] [date] NULL,
	[IsCurrent] [bit] NULL,
	[VersionNo] [smallint] NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomerKey] ASC
)
)
GO
CREATE TABLE [dbo].[Dim_Date](
	[DateKey] [int] NOT NULL,
	[FullDate] [date] NOT NULL,
	[DayOfMonth] [tinyint] NULL,
	[DayOfWeek] [tinyint] NULL,
	[DayName] [nvarchar](10) NULL,
	[IsWeekend] [bit] NULL,
	[WeekOfYear] [tinyint] NULL,
	[Month] [tinyint] NULL,
	[MonthName] [nvarchar](10) NULL,
	[Quarter] [tinyint] NULL,
	[Year] [smallint] NULL,
	[YearMonth] [char](7) NULL,
	[Season] [nvarchar](10) NULL,
	[IsHoliday] [bit] NULL,
	[HolidayName] [nvarchar](50) NULL,
	[IsBlackFridayWeek] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[DateKey] ASC
),
UNIQUE NONCLUSTERED 
(
	[FullDate] ASC
)
)
GO
CREATE TABLE [dbo].[Dim_Geography](
	[GeoKey] [int] IDENTITY(1,1) NOT NULL,
	[ZipPrefix] [nvarchar](10) NOT NULL,
	[City] [nvarchar](60) NULL,
	[StateKey] [tinyint] NULL,
	[Latitude] [decimal](9, 6) NULL,
	[Longitude] [decimal](9, 6) NULL,
PRIMARY KEY CLUSTERED 
(
	[GeoKey] ASC
),
UNIQUE NONCLUSTERED 
(
	[ZipPrefix] ASC
)
)
GO
CREATE TABLE [dbo].[Dim_OrderStatus](
	[StatusKey] [tinyint] IDENTITY(1,1) NOT NULL,
	[StatusCode] [nvarchar](20) NOT NULL,
	[StatusDescription] [nvarchar](50) NOT NULL,
	[IsFinal] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[StatusKey] ASC
),
UNIQUE NONCLUSTERED 
(
	[StatusCode] ASC
)
)
GO
CREATE TABLE [dbo].[Dim_PaymentType](
	[PaymentTypeKey] [tinyint] IDENTITY(1,1) NOT NULL,
	[PaymentType] [nvarchar](20) NOT NULL,
	[Description] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[PaymentTypeKey] ASC
),
UNIQUE NONCLUSTERED 
(
	[PaymentType] ASC
)
)
GO
CREATE TABLE [dbo].[Dim_Product](
	[ProductKey] [int] IDENTITY(1,1) NOT NULL,
	[ProductID] [nvarchar](32) NOT NULL,
	[CategoryNamePT] [nvarchar](60) NULL,
	[CategoryNameEN] [nvarchar](60) NULL,
	[CategoryGroup] [nvarchar](30) NULL,
	[PhotosQty] [tinyint] NULL,
	[WeightG] [int] NULL,
	[LengthCm] [smallint] NULL,
	[HeightCm] [smallint] NULL,
	[WidthCm] [smallint] NULL,
	[VolumeCm3] [int] NULL,
	[SizeClass] [nvarchar](10) NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductKey] ASC
),
UNIQUE NONCLUSTERED 
(
	[ProductID] ASC
)
)
GO
CREATE TABLE [dbo].[Dim_Seller](
	[SellerKey] [int] IDENTITY(1,1) NOT NULL,
	[SellerID] [nvarchar](32) NOT NULL,
	[ZipPrefix] [nvarchar](10) NULL,
	[City] [nvarchar](60) NULL,
	[StateCode] [char](2) NULL,
	[GeoKey] [int] NULL,
	[CurrentTier] [nvarchar](10) NULL,
	[PreviousTier] [nvarchar](10) NULL,
	[TierChangeDate] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[SellerKey] ASC
),
UNIQUE NONCLUSTERED 
(
	[SellerID] ASC
)
)
GO
CREATE TABLE [dbo].[Dim_State](
	[StateKey] [tinyint] IDENTITY(1,1) NOT NULL,
	[StateCode] [char](2) NOT NULL,
	[StateName] [nvarchar](40) NOT NULL,
	[Region] [nvarchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[StateKey] ASC
),
UNIQUE NONCLUSTERED 
(
	[StateCode] ASC
)
)
GO
CREATE TABLE [dbo].[Dim_Year](
	[Year] [smallint] NOT NULL,
	[IsPartialYear] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Year] ASC
)
)
GO
CREATE TABLE [dbo].[Fact_Delivery](
	[OrderID] [nvarchar](32) NOT NULL,
	[PurchaseDateKey] [int] NOT NULL,
	[ApprovedDateKey] [int] NULL,
	[CarrierDateKey] [int] NULL,
	[DeliveredDateKey] [int] NULL,
	[EstimatedDateKey] [int] NULL,
	[CustomerKey] [int] NOT NULL,
	[CustomerGeoKey] [int] NULL,
	[StatusKey] [tinyint] NOT NULL,
	[ItemsCount] [tinyint] NULL,
	[SellersCount] [tinyint] NULL,
	[OrderValue] [decimal](10, 2) NULL,
	[OrderFreight] [decimal](10, 2) NULL,
	[ApprovalHours] [decimal](7, 1) NULL,
	[HandlingDays] [decimal](5, 1) NULL,
	[ShippingDays] [decimal](5, 1) NULL,
	[DeliveryDays] [decimal](5, 1) NULL,
	[EstimatedDays] [smallint] NULL,
	[DelayDays] [smallint] NULL,
	[IsLate] [bit] NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderID] ASC
)
)
GO
CREATE TABLE [dbo].[Fact_Payments](
	[OrderID] [nvarchar](32) NOT NULL,
	[PaymentSequential] [tinyint] NOT NULL,
	[PurchaseDateKey] [int] NOT NULL,
	[CustomerKey] [int] NOT NULL,
	[PaymentTypeKey] [tinyint] NOT NULL,
	[PaymentValue] [decimal](10, 2) NOT NULL,
	[Installments] [tinyint] NULL,
 CONSTRAINT [PK_Fact_Payments] PRIMARY KEY CLUSTERED 
(
	[OrderID] ASC,
	[PaymentSequential] ASC
)
)
GO
CREATE TABLE [dbo].[Fact_Reviews](
	[ReviewID] [nvarchar](32) NOT NULL,
	[OrderID] [nvarchar](32) NOT NULL,
	[CreationDateKey] [int] NULL,
	[AnswerDateKey] [int] NULL,
	[CustomerKey] [int] NOT NULL,
	[ReviewScore] [tinyint] NOT NULL,
	[IsNegative] [bit] NOT NULL,
	[HasComment] [bit] NOT NULL,
	[ResponseHours] [decimal](7, 1) NULL,
	[IsLate] [bit] NULL,
	[DelayDays] [smallint] NULL,
 CONSTRAINT [PK_Fact_Reviews] PRIMARY KEY CLUSTERED 
(
	[ReviewID] ASC,
	[OrderID] ASC
)
)
GO
CREATE TABLE [dbo].[Fact_Sales](
	[OrderID] [nvarchar](32) NOT NULL,
	[OrderItemID] [tinyint] NOT NULL,
	[PurchaseDateKey] [int] NOT NULL,
	[CustomerKey] [int] NOT NULL,
	[SellerKey] [int] NOT NULL,
	[ProductKey] [int] NOT NULL,
	[StatusKey] [tinyint] NOT NULL,
	[CustomerGeoKey] [int] NULL,
	[SellerGeoKey] [int] NULL,
	[Price] [decimal](10, 2) NOT NULL,
	[FreightValue] [decimal](10, 2) NOT NULL,
	[ItemTotal] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_Fact_Sales] PRIMARY KEY CLUSTERED 
(
	[OrderID] ASC,
	[OrderItemID] ASC
)
)
GO
CREATE TABLE [dbo].[Fact_SellerMonthly](
	[SellerKey] [int] NOT NULL,
	[MonthDateKey] [int] NOT NULL,
	[SalesValue] [decimal](12, 2) NOT NULL,
	[ItemsCount] [int] NOT NULL,
	[OrdersCount] [int] NOT NULL,
	[DeliveredOrdersCount] [int] NOT NULL,
	[LateOrdersCount] [int] NOT NULL,
	[CanceledOrdersCount] [int] NOT NULL,
	[HandlingDaysSum] [decimal](9, 1) NOT NULL,
	[HandlingOrdersCount] [int] NOT NULL,
	[ReviewsCount] [int] NOT NULL,
	[ReviewScoreSum] [int] NOT NULL,
	[NegativeReviewsCount] [int] NOT NULL,
 CONSTRAINT [PK_Fact_SellerMonthly] PRIMARY KEY CLUSTERED 
(
	[SellerKey] ASC,
	[MonthDateKey] ASC
)
)
GO
CREATE TABLE [dbo].[Fact_StateDemographics](
	[StateKey] [tinyint] NOT NULL,
	[Year] [smallint] NOT NULL,
	[Population] [int] NOT NULL,
	[IncomePerCapita] [decimal](10, 2) NOT NULL,
	[SourceName] [nvarchar](50) NULL,
 CONSTRAINT [PK_Fact_StateDemographics] PRIMARY KEY CLUSTERED 
(
	[StateKey] ASC,
	[Year] ASC
)
)
GO
CREATE TABLE [dbo].[stg_category_translation](
	[product_category_name] [nvarchar](50) NULL,
	[product_category_name_english] [nvarchar](50) NULL
)
GO
CREATE TABLE [dbo].[stg_customer_key_map](
	[customer_id] [nvarchar](50) NOT NULL,
	[CustomerKey] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[customer_id] ASC
)
)
GO
CREATE TABLE [dbo].[stg_customers](
	[customer_id] [nvarchar](50) NULL,
	[customer_unique_id] [nvarchar](50) NULL,
	[customer_zip_code_prefix] [int] NULL,
	[customer_city] [nvarchar](50) NULL,
	[customer_state] [nvarchar](50) NULL
)
GO
CREATE TABLE [dbo].[stg_geolocation](
	[geolocation_zip_code_prefix] [int] NULL,
	[geolocation_lat] [float] NULL,
	[geolocation_lng] [float] NULL,
	[geolocation_city] [nvarchar](50) NULL,
	[geolocation_state] [nvarchar](50) NULL
)
GO
CREATE TABLE [dbo].[stg_holidays](
	[HolidayDate] [date] NOT NULL,
	[HolidayName] [nvarchar](50) NOT NULL,
	[IsNational] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[HolidayDate] ASC
)
)
GO
CREATE TABLE [dbo].[stg_ibge](
	[StateCode] [nvarchar](50) NULL,
	[Year] [smallint] NULL,
	[Population] [int] NULL,
	[IncomePerCapita] [smallint] NULL,
	[SourceName] [nvarchar](50) NULL
)
GO
CREATE TABLE [dbo].[stg_order_items](
	[order_id] [nvarchar](50) NULL,
	[order_item_id] [tinyint] NULL,
	[product_id] [nvarchar](50) NULL,
	[seller_id] [nvarchar](50) NULL,
	[shipping_limit_date] [datetime2](7) NULL,
	[price] [float] NULL,
	[freight_value] [float] NULL
)
GO
CREATE TABLE [dbo].[stg_orders](
	[order_id] [nvarchar](50) NULL,
	[customer_id] [nvarchar](50) NULL,
	[order_status] [nvarchar](50) NULL,
	[order_purchase_timestamp] [datetime2](7) NULL,
	[order_approved_at] [datetime2](7) NULL,
	[order_delivered_carrier_date] [datetime2](7) NULL,
	[order_delivered_customer_date] [datetime2](7) NULL,
	[order_estimated_delivery_date] [datetime2](7) NULL
)
GO
CREATE TABLE [dbo].[stg_payments](
	[order_id] [nvarchar](50) NULL,
	[payment_sequential] [tinyint] NULL,
	[payment_type] [nvarchar](50) NULL,
	[payment_installments] [tinyint] NULL,
	[payment_value] [float] NULL
)
GO
CREATE TABLE [dbo].[stg_products](
	[product_id] [nvarchar](50) NULL,
	[product_category_name] [nvarchar](50) NULL,
	[product_name_lenght] [tinyint] NULL,
	[product_description_lenght] [smallint] NULL,
	[product_photos_qty] [tinyint] NULL,
	[product_weight_g] [int] NULL,
	[product_length_cm] [tinyint] NULL,
	[product_height_cm] [tinyint] NULL,
	[product_width_cm] [tinyint] NULL
)
GO
CREATE TABLE [dbo].[stg_reviews](
	[review_id] [nvarchar](50) NULL,
	[order_id] [nvarchar](50) NULL,
	[review_score] [tinyint] NULL,
	[review_comment_title] [varchar](max) NULL,
	[review_comment_message] [varchar](max) NULL,
	[review_creation_date] [datetime2](7) NULL,
	[review_answer_timestamp] [datetime2](7) NULL
) TEXTIMAGE_ON [PRIMARY]
GO
CREATE TABLE [dbo].[stg_sellers](
	[seller_id] [nvarchar](50) NULL,
	[seller_zip_code_prefix] [int] NULL,
	[seller_city] [nvarchar](50) NULL,
	[seller_state] [nvarchar](50) NULL
)
GO
ALTER TABLE [dbo].[Dim_Customer]  WITH CHECK ADD  CONSTRAINT [FK_Dim_Customer_Geography] FOREIGN KEY([GeoKey])
REFERENCES [dbo].[Dim_Geography] ([GeoKey])
GO
ALTER TABLE [dbo].[Dim_Date]  WITH CHECK ADD  CONSTRAINT [FK_Dim_Date_Year] FOREIGN KEY([Year])
REFERENCES [dbo].[Dim_Year] ([Year])
GO
ALTER TABLE [dbo].[Dim_Geography]  WITH CHECK ADD  CONSTRAINT [FK_Dim_Geography_State] FOREIGN KEY([StateKey])
REFERENCES [dbo].[Dim_State] ([StateKey])
GO
ALTER TABLE [dbo].[Dim_Seller]  WITH CHECK ADD  CONSTRAINT [FK_Dim_Seller_Geography] FOREIGN KEY([GeoKey])
REFERENCES [dbo].[Dim_Geography] ([GeoKey])
GO
ALTER TABLE [dbo].[Fact_Delivery]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Delivery_ApprovedDate] FOREIGN KEY([ApprovedDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Delivery]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Delivery_CarrierDate] FOREIGN KEY([CarrierDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Delivery]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Delivery_Customer] FOREIGN KEY([CustomerKey])
REFERENCES [dbo].[Dim_Customer] ([CustomerKey])
GO
ALTER TABLE [dbo].[Fact_Delivery]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Delivery_CustomerGeo] FOREIGN KEY([CustomerGeoKey])
REFERENCES [dbo].[Dim_Geography] ([GeoKey])
GO
ALTER TABLE [dbo].[Fact_Delivery]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Delivery_DeliveredDate] FOREIGN KEY([DeliveredDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Delivery]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Delivery_EstimatedDate] FOREIGN KEY([EstimatedDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Delivery]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Delivery_PurchaseDate] FOREIGN KEY([PurchaseDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Delivery]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Delivery_Status] FOREIGN KEY([StatusKey])
REFERENCES [dbo].[Dim_OrderStatus] ([StatusKey])
GO
ALTER TABLE [dbo].[Fact_Payments]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Payments_Customer] FOREIGN KEY([CustomerKey])
REFERENCES [dbo].[Dim_Customer] ([CustomerKey])
GO
ALTER TABLE [dbo].[Fact_Payments]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Payments_PaymentType] FOREIGN KEY([PaymentTypeKey])
REFERENCES [dbo].[Dim_PaymentType] ([PaymentTypeKey])
GO
ALTER TABLE [dbo].[Fact_Payments]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Payments_PurchaseDate] FOREIGN KEY([PurchaseDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Reviews]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Reviews_AnswerDate] FOREIGN KEY([AnswerDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Reviews]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Reviews_CreationDate] FOREIGN KEY([CreationDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Reviews]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Reviews_Customer] FOREIGN KEY([CustomerKey])
REFERENCES [dbo].[Dim_Customer] ([CustomerKey])
GO
ALTER TABLE [dbo].[Fact_Sales]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Sales_Customer] FOREIGN KEY([CustomerKey])
REFERENCES [dbo].[Dim_Customer] ([CustomerKey])
GO
ALTER TABLE [dbo].[Fact_Sales]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Sales_CustomerGeo] FOREIGN KEY([CustomerGeoKey])
REFERENCES [dbo].[Dim_Geography] ([GeoKey])
GO
ALTER TABLE [dbo].[Fact_Sales]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Sales_Product] FOREIGN KEY([ProductKey])
REFERENCES [dbo].[Dim_Product] ([ProductKey])
GO
ALTER TABLE [dbo].[Fact_Sales]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Sales_PurchaseDate] FOREIGN KEY([PurchaseDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_Sales]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Sales_Seller] FOREIGN KEY([SellerKey])
REFERENCES [dbo].[Dim_Seller] ([SellerKey])
GO
ALTER TABLE [dbo].[Fact_Sales]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Sales_SellerGeo] FOREIGN KEY([SellerGeoKey])
REFERENCES [dbo].[Dim_Geography] ([GeoKey])
GO
ALTER TABLE [dbo].[Fact_Sales]  WITH CHECK ADD  CONSTRAINT [FK_Fact_Sales_Status] FOREIGN KEY([StatusKey])
REFERENCES [dbo].[Dim_OrderStatus] ([StatusKey])
GO
ALTER TABLE [dbo].[Fact_SellerMonthly]  WITH CHECK ADD  CONSTRAINT [FK_Fact_SellerMonthly_MonthDate] FOREIGN KEY([MonthDateKey])
REFERENCES [dbo].[Dim_Date] ([DateKey])
GO
ALTER TABLE [dbo].[Fact_SellerMonthly]  WITH CHECK ADD  CONSTRAINT [FK_Fact_SellerMonthly_Seller] FOREIGN KEY([SellerKey])
REFERENCES [dbo].[Dim_Seller] ([SellerKey])
GO
ALTER TABLE [dbo].[Fact_StateDemographics]  WITH CHECK ADD  CONSTRAINT [FK_Fact_StateDemographics_State] FOREIGN KEY([StateKey])
REFERENCES [dbo].[Dim_State] ([StateKey])
GO
ALTER TABLE [dbo].[Fact_StateDemographics]  WITH CHECK ADD  CONSTRAINT [FK_Fact_StateDemographics_Year] FOREIGN KEY([Year])
REFERENCES [dbo].[Dim_Year] ([Year])
GO
