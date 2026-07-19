USE FoodDeliveryDB;
GO

-- ==========================================
-- Customers Table
-- ==========================================
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15) UNIQUE NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Gender VARCHAR(10),
    City VARCHAR(50),
    RegistrationDate DATE DEFAULT GETDATE()
);

-- ==========================================
-- Restaurants Table
-- ==========================================
CREATE TABLE Restaurants (
    RestaurantID INT IDENTITY(1,1) PRIMARY KEY,
    RestaurantName VARCHAR(100) NOT NULL,
    CuisineType VARCHAR(50),
    City VARCHAR(50),
    Rating DECIMAL(2,1),
    OpeningTime TIME,
    ClosingTime TIME
);

-- ==========================================
-- Delivery Partners Table
-- ==========================================
CREATE TABLE DeliveryPartners (
    PartnerID INT IDENTITY(1,1) PRIMARY KEY,
    PartnerName VARCHAR(100),
    Phone VARCHAR(15),
    VehicleType VARCHAR(20),
    Rating DECIMAL(2,1),
    JoiningDate DATE
);

-- ==========================================
-- Menu Items Table
-- ==========================================
CREATE TABLE MenuItems (
    ItemID INT IDENTITY(1,1) PRIMARY KEY,
    RestaurantID INT NOT NULL,
    ItemName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Availability BIT DEFAULT 1,

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID)
);

-- ==========================================
-- Coupons Table
-- ==========================================
CREATE TABLE Coupons (
    CouponID INT IDENTITY(1,1) PRIMARY KEY,
    CouponCode VARCHAR(20) UNIQUE,
    DiscountPercent INT,
    ExpiryDate DATE
);

-- ==========================================
-- Orders Table
-- ==========================================
CREATE TABLE Orders (
    OrderID INT IDENTITY(1001,1) PRIMARY KEY,

    CustomerID INT NOT NULL,
    RestaurantID INT NOT NULL,
    PartnerID INT NULL,
    CouponID INT NULL,

    OrderDate DATETIME DEFAULT GETDATE(),

    TotalAmount DECIMAL(10,2),

    DeliveryFee DECIMAL(10,2),

    FinalAmount DECIMAL(10,2),

    OrderStatus VARCHAR(20),

    PaymentStatus VARCHAR(20),

    DeliveryTimeMinutes INT,

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    FOREIGN KEY (RestaurantID)
        REFERENCES Restaurants(RestaurantID),

    FOREIGN KEY (PartnerID)
        REFERENCES DeliveryPartners(PartnerID),

    FOREIGN KEY (CouponID)
        REFERENCES Coupons(CouponID)
);

-- ==========================================
-- Order Items Table
-- ==========================================
CREATE TABLE OrderItems (

    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,

    OrderID INT,

    ItemID INT,

    Quantity INT,

    ItemPrice DECIMAL(10,2),

    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),

    FOREIGN KEY (ItemID)
        REFERENCES MenuItems(ItemID)
);

-- ==========================================
-- Payments Table
-- ==========================================
CREATE TABLE Payments (

    PaymentID INT IDENTITY(1,1) PRIMARY KEY,

    OrderID INT UNIQUE,

    PaymentMethod VARCHAR(30),

    PaymentDate DATETIME,

    PaymentAmount DECIMAL(10,2),

    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID)
);

-- ==========================================
-- Reviews Table
-- ==========================================
CREATE TABLE Reviews (

    ReviewID INT IDENTITY(1,1) PRIMARY KEY,

    OrderID INT UNIQUE,

    CustomerID INT,

    RestaurantID INT,

    Rating INT,

    ReviewText VARCHAR(300),

    ReviewDate DATE,

    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    FOREIGN KEY (RestaurantID)
        REFERENCES Restaurants(RestaurantID)
);

PRINT 'All Tables Created Successfully';