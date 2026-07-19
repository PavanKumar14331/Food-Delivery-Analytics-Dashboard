USE FoodDeliveryDB;
GO

INSERT INTO MenuItems (RestaurantID, ItemName, Category, Price, Availability)
VALUES
-- Restaurant 1
(1,'Chicken Biryani','Biryani',250,1),
(1,'Veg Biryani','Biryani',180,1),
(1,'Chicken Fried Rice','Chinese',220,1),
(1,'Butter Naan','North Indian',40,1),
(1,'Gulab Jamun','Dessert',60,1),

-- Restaurant 2
(2,'Masala Dosa','South Indian',120,1),
(2,'Idli','South Indian',70,1),
(2,'Vada','South Indian',60,1),
(2,'Poori','South Indian',90,1),
(2,'Filter Coffee','Beverage',40,1),

-- Restaurant 3
(3,'Paneer Butter Masala','North Indian',240,1),
(3,'Butter Naan','North Indian',45,1),
(3,'Jeera Rice','North Indian',150,1),
(3,'Dal Fry','North Indian',170,1),
(3,'Lassi','Beverage',70,1),

-- Restaurant 4
(4,'Veg Fried Rice','Chinese',180,1),
(4,'Chicken Noodles','Chinese',210,1),
(4,'Spring Roll','Chinese',160,1),
(4,'Manchurian','Chinese',190,1),
(4,'Momos','Chinese',140,1),

-- Restaurant 5
(5,'Margherita Pizza','Pizza',299,1),
(5,'Veg Supreme Pizza','Pizza',399,1),
(5,'Garlic Bread','Pizza',149,1),
(5,'Cheese Burst Pizza','Pizza',499,1),
(5,'Pepsi','Beverage',50,1),

-- Restaurant 6
(6,'Veg Burger','Fast Food',120,1),
(6,'Chicken Burger','Fast Food',170,1),
(6,'French Fries','Fast Food',110,1),
(6,'Coke','Beverage',50,1),
(6,'Chocolate Shake','Beverage',120,1),

-- Restaurant 7
(7,'Ice Cream','Dessert',90,1),
(7,'Brownie','Dessert',140,1),
(7,'Falooda','Dessert',130,1),
(7,'Chocolate Cake','Dessert',180,1),
(7,'Cold Coffee','Beverage',110,1),

-- Restaurant 8
(8,'Chicken 65','Starter',220,1),
(8,'Apollo Fish','Starter',280,1),
(8,'Mutton Biryani','Biryani',340,1),
(8,'Egg Biryani','Biryani',190,1),
(8,'Curd Rice','South Indian',120,1),

-- Restaurant 9
(9,'Pav Bhaji','Street Food',130,1),
(9,'Samosa','Snacks',30,1),
(9,'Kachori','Snacks',40,1),
(9,'Tea','Beverage',20,1),
(9,'Coffee','Beverage',30,1),

-- Restaurant 10
(10,'Fish Curry','Sea Food',320,1),
(10,'Prawn Fry','Sea Food',420,1),
(10,'Chicken Curry','North Indian',260,1),
(10,'Roti','North Indian',25,1),
(10,'Lime Soda','Beverage',60,1),

-- Restaurant 11
(11,'Paneer Pizza','Pizza',350,1),
(11,'Veg Pasta','Italian',280,1),
(11,'White Sauce Pasta','Italian',320,1),
(11,'Garlic Bread','Italian',160,1),
(11,'Mojito','Beverage',120,1),

-- Restaurant 12
(12,'Hyderabadi Biryani','Biryani',290,1),
(12,'Chicken 555','Starter',260,1),
(12,'Raita','Side Dish',40,1),
(12,'Double Ka Meetha','Dessert',90,1),
(12,'Sprite','Beverage',50,1),

-- Restaurant 13
(13,'Chapathi','North Indian',40,1),
(13,'Palak Paneer','North Indian',230,1),
(13,'Veg Pulao','Rice',180,1),
(13,'Curd','Side Dish',30,1),
(13,'Sweet Lassi','Beverage',70,1),

-- Restaurant 14
(14,'Chicken Wrap','Fast Food',180,1),
(14,'Veg Wrap','Fast Food',140,1),
(14,'French Fries','Fast Food',120,1),
(14,'Burger Combo','Fast Food',250,1),
(14,'Milkshake','Beverage',130,1),

-- Restaurant 15
(15,'Rasgulla','Dessert',80,1),
(15,'Jalebi','Dessert',70,1),
(15,'Rabdi','Dessert',120,1),
(15,'Kulfi','Dessert',90,1),
(15,'Badam Milk','Beverage',80,1),

-- Restaurant 16
(16,'Chicken Tikka','Starter',260,1),
(16,'Tandoori Chicken','Starter',340,1),
(16,'Butter Chicken','North Indian',320,1),
(16,'Naan','North Indian',35,1),
(16,'Mineral Water','Beverage',20,1),

-- Restaurant 17
(17,'Veg Sandwich','Snacks',90,1),
(17,'Grilled Sandwich','Snacks',130,1),
(17,'French Toast','Breakfast',140,1),
(17,'Hot Chocolate','Beverage',110,1),
(17,'Muffin','Dessert',80,1),

-- Restaurant 18
(18,'Chicken Shawarma','Arabian',180,1),
(18,'Falafel','Arabian',140,1),
(18,'Hummus','Arabian',120,1),
(18,'Kubboos','Arabian',20,1),
(18,'Mint Juice','Beverage',70,1),

-- Restaurant 19
(19,'Mushroom Soup','Soup',120,1),
(19,'Tomato Soup','Soup',90,1),
(19,'Sweet Corn Soup','Soup',110,1),
(19,'Veg Salad','Salad',100,1),
(19,'Orange Juice','Beverage',90,1),

-- Restaurant 20
(20,'Chicken Dum Biryani','Biryani',310,1),
(20,'Veg Meals','Meals',180,1),
(20,'Chicken Meals','Meals',260,1),
(20,'Curd Rice','Meals',110,1),
(20,'Buttermilk','Beverage',30,1);

