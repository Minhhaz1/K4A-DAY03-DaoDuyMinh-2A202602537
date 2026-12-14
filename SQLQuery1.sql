create database TH

use TH

create table Roles
(
	RoleId int identity(1,1) primary key,
	RoleName nvarchar(50) not null unique,
	MoTa nvarchar(255)
);

insert into Roles (RoleName, MoTa)
values
(N'Admin',N'Quản trị viên'),
(N'Warehouse',N'Nhân viên kho'),
(N'Viewer',N'Chỉ được xem');

create table Users
(
	 UserId INT IDENTITY(1,1) PRIMARY KEY,
	 Username varchar(50) not null unique,
	 PasswordHash varchar(50) not null,
	 FullName nvarchar(50) not null,
	 RoleId int not null,
	 IsActive BIT not null default 1,
	 CreateAt DATETIME2 not null default SYSDATETIME(),
	 constraint fk_Users_Roles
		foreign key (RoleId)
		references Roles(RoleId)
);

SELECT
    u.UserId,
    u.Username,
    u.FullName,
    r.RoleName
FROM Users u
INNER JOIN Roles r
    ON u.RoleId = r.RoleId;

	INSERT INTO Users
    (Username, PasswordHash, FullName, RoleId, IsActive)
VALUES
    ('1', '1', N'ADMIN', 1, 1),
    ('minh01', 'HASH_001', N'Trần Văn Minh', 2, 1),
    ('nam02', 'HASH_002', N'Nguyễn Hoàng Nam', 2, 1),
    ('tuan03', 'HASH_003', N'Lê Anh Tuấn', 2, 1),
    ('hoa04', 'HASH_004', N'Phạm Thị Hoa', 3, 1),
    ('lan05', 'HASH_005', N'Nguyễn Thị Lan', 3, 1),
    ('hung06', 'HASH_006', N'Trần Quốc Hùng', 2, 1),
    ('test07', 'HASH_007', N'Đỗ Văn Thành', 3, 0),
    ('khanh08', 'HASH_008', N'Hoàng Minh Khánh', 2, 1),
    ('duy09', 'HASH_009', N'Phạm Duy', 1, 1);

CREATE TABLE Permissions
(
    PermissionId INT IDENTITY(1,1) PRIMARY KEY,
    PermissionCode VARCHAR(50) NOT NULL UNIQUE,
    PermissionName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255)
);


INSERT INTO Permissions
    (PermissionCode, PermissionName, Description)
VALUES
('USER_VIEW', N'Xem tài khoản', N'Xem danh sách tài khoản'),
('USER_ADD', N'Thêm tài khoản', N'Tạo tài khoản mới'),
('USER_EDIT', N'Sửa tài khoản', N'Cập nhật tài khoản'),
('USER_DELETE', N'Xóa tài khoản', N'Ngừng hoạt động tài khoản'),

('ITEM_VIEW', N'Xem vật tư', N'Xem danh sách vật tư'),
('ITEM_ADD', N'Thêm vật tư', N'Tạo vật tư mới'),
('ITEM_EDIT', N'Sửa vật tư', N'Cập nhật vật tư'),
('ITEM_DELETE', N'Xóa vật tư', N'Ngừng sử dụng vật tư'),

('STOCK_IN', N'Nhập kho', N'Tạo phiếu nhập kho'),
('STOCK_OUT', N'Xuất kho', N'Tạo phiếu xuất kho'),
('STOCK_VIEW', N'Xem tồn kho', N'Xem số lượng tồn kho');


CREATE TABLE RolePermissions
(
    RoleId INT NOT NULL,
    PermissionId INT NOT NULL,

    CONSTRAINT PK_RolePermissions
        PRIMARY KEY (RoleId, PermissionId),

    CONSTRAINT FK_RolePermissions_Roles
        FOREIGN KEY (RoleId)
        REFERENCES Roles(RoleId),

    CONSTRAINT FK_RolePermissions_Permissions
        FOREIGN KEY (PermissionId)
        REFERENCES Permissions(PermissionId)
);

SELECT * FROM RolePermissions;

SELECT * FROM Permissions;

INSERT INTO RolePermissions (RoleId, PermissionId)
SELECT 2, PermissionId
FROM Permissions
WHERE PermissionCode IN
(
    'ITEM_VIEW',
    'STOCK_IN',
    'STOCK_OUT',
    'STOCK_VIEW'
);

INSERT INTO RolePermissions (RoleId, PermissionId)
SELECT 3, PermissionId
FROM Permissions
WHERE PermissionCode IN
(
    'ITEM_VIEW',
    'STOCK_VIEW'
);

INSERT INTO RolePermissions (RoleId, PermissionId)
SELECT 1, PermissionId
FROM Permissions;

SELECT
    r.RoleName,
    p.PermissionCode,
    p.PermissionName
FROM RolePermissions rp

INNER JOIN Roles r
    ON rp.RoleId = r.RoleId

INNER JOIN Permissions p
    ON rp.PermissionId = p.PermissionId

ORDER BY r.RoleId;

SELECT p.PermissionCode
FROM RolePermissions rp
INNER JOIN Permissions p
    ON rp.PermissionId = p.PermissionId
WHERE rp.RoleId = 2;


CREATE TABLE Units
(
    UnitId INT IDENTITY(1,1) PRIMARY KEY,

    UnitName NVARCHAR(50) NOT NULL UNIQUE,

    IsActive BIT NOT NULL DEFAULT 1
);


INSERT INTO Units (UnitName)
VALUES
(N'Cái'),
(N'Hộp'),
(N'Kg'),
(N'Mét'),
(N'Cuộn'),
(N'Bộ'),
(N'Thùng'),
(N'Chiếc'),
(N'Chai'),
(N'Tấm'),
(N'Bao'),
(N'Lon');



CREATE TABLE Categories
(
    CategoryId INT IDENTITY(1,1) PRIMARY KEY,

    CategoryName NVARCHAR(100) NOT NULL UNIQUE,

    IsActive BIT NOT NULL DEFAULT 1
);


INSERT INTO Categories (CategoryName)
VALUES
(N'Linh kiện điện tử'),
(N'Vật tư sản xuất'),
(N'Dụng cụ'),
(N'Thiết bị'),
(N'Vật tư đóng gói'),
(N'Vật tư bảo trì');


CREATE TABLE Items
(
    ItemId INT IDENTITY(1,1) PRIMARY KEY,

    ItemCode VARCHAR(50) NOT NULL UNIQUE,

    ItemName NVARCHAR(150) NOT NULL,

    CategoryId INT NOT NULL,

    UnitId INT NOT NULL,

    MinStock DECIMAL(18,3) NOT NULL DEFAULT 0,

    IsActive BIT NOT NULL DEFAULT 1,

    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    CreatedBy INT NULL,

    CONSTRAINT CK_Items_MinStock
        CHECK (MinStock >= 0),

    CONSTRAINT FK_Items_Categories
        FOREIGN KEY (CategoryId)
        REFERENCES Categories(CategoryId),

    CONSTRAINT FK_Items_Units
        FOREIGN KEY (UnitId)
        REFERENCES Units(UnitId),

    CONSTRAINT FK_Items_Users
        FOREIGN KEY (CreatedBy)
        REFERENCES Users(UserId)
);

INSERT INTO Items
(
    ItemCode,
    ItemName,
    CategoryId,
    UnitId,
    MinStock,
    CreatedBy
)
VALUES
('VT001', N'Dây mạng', 1, 4, 10, 1),
('VT002', N'Ốc vít', 2, 1, 100, 1),
('VT003', N'Băng keo', 5, 5, 20, 1),
('VT004', N'Bóng đèn LED', 1, 1, 10, 1),
('VT005', N'Găng tay bảo hộ', 3, 1, 50, 1),
('VT006', N'Thùng carton', 5, 7, 20, 1),
('VT007', N'Máy đúc', 4, 6, 2, 1),
('VT008', N'Mực máy', 6, 3, 10, 1);




CREATE TABLE StockTransactions
(
    TransId INT IDENTITY(1,1) PRIMARY KEY,

    TransCode VARCHAR(50) NOT NULL UNIQUE,

    TransType VARCHAR(3) NOT NULL,

    TransDate DATETIME2 NOT NULL,

    CreatedBy INT NOT NULL,

    Note NVARCHAR(255) NULL,

    CreatedAt DATETIME2 NOT NULL
        DEFAULT SYSDATETIME(),

    CONSTRAINT CK_StockTransactions_Type
        CHECK (TransType IN ('IN', 'OUT')),

    CONSTRAINT FK_StockTransactions_Users
        FOREIGN KEY (CreatedBy)
        REFERENCES Users(UserId)
);


INSERT INTO StockTransactions
(
    TransCode,
    TransType,
    TransDate,
    CreatedBy,
    Note
)
VALUES
(
    'PN001',
    'IN',
    '2026-12-07 08:00:00',
    1,
    N'Nhập vật tư đầu kỳ'
),
(
    'PN002',
    'IN',
    '2026-12-07 09:00:00',
    2,
    N'Nhập vật tư sản xuất'
),
(
    'PX001',
    'OUT',
    '2026-12-07 10:00:00',
    2,
    N'Xuất vật tư cho sản xuất'
),
(
    'PX002',
    'OUT',
    '2026-12-07 14:00:00',
    3,
    N'Xuất vật tư bảo trì'
);


CREATE TABLE StockTransactionDetails
(
    DetailId INT IDENTITY(1,1) PRIMARY KEY,

    TransId INT NOT NULL,

    ItemId INT NOT NULL,

    Quantity DECIMAL(18,3) NOT NULL,

    UnitPrice DECIMAL(18,2) NOT NULL DEFAULT 0,

    Note NVARCHAR(255) NULL,

    CONSTRAINT CK_StockDetails_Quantity
        CHECK (Quantity > 0),

    CONSTRAINT CK_StockDetails_UnitPrice
        CHECK (UnitPrice >= 0),

    CONSTRAINT FK_StockDetails_Transactions
        FOREIGN KEY (TransId)
        REFERENCES StockTransactions(TransId),

    CONSTRAINT FK_StockDetails_Items
        FOREIGN KEY (ItemId)
        REFERENCES Items(ItemId),

    CONSTRAINT UQ_StockDetails_Trans_Item
        UNIQUE (TransId, ItemId)
);


INSERT INTO StockTransactionDetails
(
    TransId,
    ItemId,
    Quantity,
    UnitPrice,
    Note
)
VALUES
-- Phiếu nhập PN001
(1, 1, 100, 5000, N'Nhập dây điện'),
(1, 2, 200, 1000, N'Nhập ốc vít'),
(1, 3, 50, 20000, N'Nhập băng keo'),

-- Phiếu nhập PN002
(2, 1, 50, 5500, N'Nhập thêm dây điện'),

-- Phiếu xuất PX001
(3, 1, 20, 5000, N'Xuất cho sản xuất'),
(3, 2, 30, 1000, N'Xuất ốc vít');


SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;


SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.parent_object_id) AS TableName,
    COL_NAME(
        fkc.parent_object_id,
        fkc.parent_column_id
    ) AS ColumnName,
    OBJECT_NAME(fk.referenced_object_id) AS ReferenceTable
FROM sys.foreign_keys fk
INNER JOIN sys.foreign_key_columns fkc
    ON fk.object_id = fkc.constraint_object_id
ORDER BY TableName;



const string filter = @"
        WHERE (@TuNgay IS NULL OR t.TransDate >= @TuNgay)
          AND (@DenNgay IS NULL OR t.TransDate < DATEADD(DAY, 1, @DenNgay))
          AND (@LoaiPhieu IS NULL OR t.TransType = @LoaiPhieu)
          AND (
                @TuKhoa IS NULL
                OR t.TransCode LIKE '%' + @TuKhoa + '%'
                OR EXISTS
                (
                    SELECT 1
                    FROM StockTransactionDetails td2
                    INNER JOIN Items i2 ON i2.ItemId = td2.ItemId
                    WHERE td2.TransId = t.TransId
                      AND (
                            i2.ItemCode LIKE '%' + @TuKhoa + '%'
                            OR i2.ItemName LIKE '%' + @TuKhoa + '%'
                          )
                )
              )";

    string query = @"
        SELECT t.TransId, t.TransCode, t.TransType, t.TransDate,
               t.Note, t.CreatedAt, u.FullName
        FROM StockTransactions t
        INNER JOIN Users u ON t.CreatedBy = u.UserId
    " + filter;

    string query2 = @"
        SELECT t.TransId, t.TransCode, t.TransType, t.TransDate,
               t.CreatedBy, i.ItemCode, i.ItemName, c.CategoryName,
               us.FullName, un.UnitName, td.Quantity, td.UnitPrice, td.Note
        FROM StockTransactions t
        INNER JOIN StockTransactionDetails td ON t.TransId = td.TransId
        INNER JOIN Items i ON i.ItemId = td.ItemId
        INNER JOIN Categories c ON i.CategoryId = c.CategoryId
        INNER JOIN Units un ON i.UnitId = un.UnitId
        INNER JOIN Users us ON i.CreatedBy = us.UserId
    " + filter;
