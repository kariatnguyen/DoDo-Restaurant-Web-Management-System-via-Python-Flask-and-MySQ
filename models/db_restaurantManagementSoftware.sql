CREATE TABLE `ingredients` (
    `ingredient_id` int PRIMARY KEY,
    `name` varchar(255),
    `stock` decimal,
    `unit` varchar(255)
);

CREATE TABLE `inventory_logs` (
    `log_id` int PRIMARY KEY,
    `ingredient_id` int,
    `change_qty` decimal,
    `type` varchar(255),
    `created_at` datetime
);

CREATE TABLE `customers` (
    `customer_id` int PRIMARY KEY,
    `name` varchar(255),
    `phone` varchar(255),
    `email` varchar(255),
    `created_at` datetime
);

CREATE TABLE `roles` (
    `role_id` int PRIMARY KEY,
    `role_name` varchar(255)
);

CREATE TABLE `employees` (
    `employee_id` int PRIMARY KEY,
    `name` varchar(255),
    `phone` varchar(255),
    `username` varchar(255),
    `password` varchar(255),
    `role_id` int,
    `status` varchar(255)
);

CREATE TABLE `tables` (
    `table_id` int PRIMARY KEY,
    `table_code` varchar(255),
    `table_name` varchar(255),
    `capacity` int,
    `status` varchar(255)
);

CREATE TABLE `reservations` (
    `reservation_id` int PRIMARY KEY,
    `customer_id` int,
    `table_id` int,
    `reservation_time` datetime,
    `status` varchar(255),
    `created_by` int
);

CREATE TABLE `orders` (
    `order_id` int PRIMARY KEY,
    `table_id` int,
    `customer_id` int,
    `order_time` datetime,
    `status` varchar(255)
);

CREATE TABLE `payments` (
    `payment_id` int PRIMARY KEY,
    `order_id` int,
    `amount` decimal,
    `payment_method` varchar(255),
    `paid_by` int,
    `paid_time` datetime
);

CREATE TABLE `menu_categories` (
    `category_id` int PRIMARY KEY,
    `name` varchar(255)
);

CREATE TABLE `menu_items` (
    `item_id` int PRIMARY KEY,
    `category_id` int,
    `name` varchar(255),
    `price` decimal,
    `status` varchar(255)
);

CREATE TABLE `order_items` (
    `order_item_id` int PRIMARY KEY,
    `order_id` int,
    `item_id` int,
    `quantity` int,
    `status` varchar(255)
);

CREATE TABLE `kitchen_logs` (
    `log_id` int PRIMARY KEY,
    `order_item_id` int,
    `chef_id` int,
    `start_time` datetime,
    `end_time` datetime,
    `status` varchar(255)
);

ALTER TABLE `inventory_logs`
ADD FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`ingredient_id`);

ALTER TABLE `employees`
ADD FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`);

ALTER TABLE `reservations`
ADD FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

ALTER TABLE `reservations`
ADD FOREIGN KEY (`table_id`) REFERENCES `tables` (`table_id`);

ALTER TABLE `reservations`
ADD FOREIGN KEY (`created_by`) REFERENCES `employees` (`employee_id`);

ALTER TABLE `orders`
ADD FOREIGN KEY (`table_id`) REFERENCES `tables` (`table_id`);

ALTER TABLE `orders`
ADD FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

ALTER TABLE `payments`
ADD FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

ALTER TABLE `payments`
ADD FOREIGN KEY (`paid_by`) REFERENCES `employees` (`employee_id`);

ALTER TABLE `menu_items`
ADD FOREIGN KEY (`category_id`) REFERENCES `menu_categories` (`category_id`);

ALTER TABLE `order_items`
ADD FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

ALTER TABLE `order_items`
ADD FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`);

ALTER TABLE `kitchen_logs`
ADD FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`order_item_id`);

ALTER TABLE `kitchen_logs`
ADD FOREIGN KEY (`chef_id`) REFERENCES `employees` (`employee_id`);