
# Olist E-Commerce Dataset — Data Dictionary

## 1. Project Information

Project: E-commerce Business Intelligence & Predictive Analytics System

Source: Brazilian E-Commerce Public Dataset by Olist

Total datasets: 9

Total records: 1,550,922

## 2. Dataset Overview

| Dataset | Records | Purpose |
|---|---:|---|
| Customers | 99,441 | Customer information |
| Geolocation | 1,000,163 | ZIP-code geographic information |
| Orders | 99,441 | Order lifecycle and timestamps |
| Order Items | 112,650 | Products purchased in each order |
| Payments | 103,886 | Payment information |
| Reviews | 99,224 | Customer feedback |
| Products | 32,951 | Product information |
| Sellers | 3,095 | Seller information |
| Category Translation | 71 | Portuguese-to-English category mapping |

## 3. Dataset Descriptions

### 3.1 Customers
Contains customer identifiers and location information.

### 3.2 Geolocation
Contains geographic coordinates and location information associated with ZIP-code prefixes.

### 3.3 Orders
Contains order status and important order lifecycle timestamps.

### 3.4 Order Items
Contains products, sellers, item prices, freight charges and shipping deadlines for each order.

### 3.5 Payments
Contains payment methods, installments and payment values.

### 3.6 Reviews
Contains customer review scores, comments and review timestamps.

### 3.7 Products
Contains product categories, dimensions, weight and descriptive information.

### 3.8 Sellers
Contains seller identifiers and location information.

### 3.9 Product Category Translation
Maps Portuguese product category names to English names.

## 4. Data Dictionary Details

Column-level definitions and relationships will be documented in the following sections.

## 4.1 Customers Dataset
#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `customer_id` | VARCHAR | Unique identifier assigned to a customer within an order | Connects customer records with orders |
| `customer_unique_id` | VARCHAR | Identifier representing the underlying unique customer | Identifies repeat customers across multiple orders |
| `customer_zip_code_prefix` | INTEGER | First five digits of the customer's ZIP code | Supports geographical analysis |
| `customer_city` | VARCHAR | City where the customer is located | Supports city-level sales analysis |
| `customer_state` | VARCHAR | State where the customer is located | Supports regional sales analysis |

#### Primary Key

- `customer_id`

#### Relationship

- `customer_id` connects the Customers dataset to the Orders dataset.
- `customer_unique_id` helps identify the same customer across different orders.

#### Business Applications

1. Identify repeat customers.
2. Analyze customer distribution by state and city.
3. Support customer segmentation.
4. Analyze regional purchasing patterns.
## 4.2 Geolocation

#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `geolocation_zip_code_prefix` | INTEGER | ZIP-code prefix associated with a geographic location | Connects geographic information with customer and seller locations |
| `geolocation_lat` | FLOAT | Latitude coordinate of the location | Identifies north-south geographic position |
| `geolocation_lng` | FLOAT | Longitude coordinate of the location | Identifies east-west geographic position |
| `geolocation_city` | VARCHAR | City associated with the geographic location | Supports geographical analysis |
| `geolocation_state` | VARCHAR | State associated with the geographic location | Supports state-level geographical analysis |

#### Primary Key

- No single-column primary key is defined in the original dataset.

#### Relationships

- `geolocation_zip_code_prefix` can be used to connect geographic information with customer ZIP-code prefixes.
- It can also be used to connect geographic information with seller ZIP-code prefixes.

#### Business Applications

1. Analyze customer geographical distribution.
2. Analyze seller geographical distribution.
3. Visualize sales across different regions.
4. Support regional business performance analysis.

#### Data Quality Considerations

- Multiple records may share the same ZIP-code prefix.
- Geographic coordinates may vary within the same ZIP-code prefix.
- Duplicate records should be investigated before transformation.
- Latitude and longitude must be validated before geographical analysis.
## 4.3 Orders

#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `order_id` | VARCHAR | Unique identifier assigned to an order | Identifies and connects order records |
| `customer_id` | VARCHAR | Identifier of the customer associated with the order | Connects orders with customer information |
| `order_status` | VARCHAR | Current or final status of the order | Analyzes order completion and cancellation |
| `order_purchase_timestamp` | DATETIME | Date and time when the customer placed the order | Analyzes sales trends and purchase behavior |
| `order_approved_at` | DATETIME | Date and time when the order was approved | Measures order approval time |
| `order_delivered_carrier_date` | DATETIME | Date and time when the order was handed to the carrier | Analyzes seller-to-carrier processing time |
| `order_delivered_customer_date` | DATETIME | Date and time when the order was delivered to the customer | Measures delivery performance |
| `order_estimated_delivery_date` | DATETIME | Estimated delivery date provided for the order | Compares estimated and actual delivery performance |

#### Primary Key

- `order_id`

#### Foreign Key Relationships

- `customer_id` references the Customers dataset.
- `order_id` connects to Order Items.
- `order_id` connects to Payments.
- `order_id` connects to Reviews.

#### Business Applications

1. Calculate total orders and completed orders.
2. Analyze monthly order trends.
3. Identify cancelled and unavailable orders.
4. Calculate delivery delays.
5. Analyze order approval and delivery duration.
6. Support customer retention and purchase behavior analysis.

#### Data Quality Considerations

- Some orders may not have approval timestamps.
- Some orders may not have carrier handover timestamps.
- Some orders may not have actual delivery timestamps.
- Actual delivery dates should be compared with estimated delivery dates.
- Date columns must be converted from strings into proper datetime values before analysis.


## 4.3 Orders
#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `order_id` | VARCHAR | Unique identifier assigned to an order | Identifies and connects order records |
| `customer_id` | VARCHAR | Identifier of the customer associated with the order | Connects orders with customer information |
| `order_status` | VARCHAR | Current or final status of the order | Analyzes order completion and cancellation |
| `order_purchase_timestamp` | DATETIME | Date and time when the customer placed the order | Analyzes sales trends and purchase behavior |
| `order_approved_at` | DATETIME | Date and time when the order was approved | Measures order approval time |
| `order_delivered_carrier_date` | DATETIME | Date and time when the order was handed to the carrier | Analyzes seller-to-carrier processing time |
| `order_delivered_customer_date` | DATETIME | Date and time when the order was delivered to the customer | Measures delivery performance |
| `order_estimated_delivery_date` | DATETIME | Estimated delivery date provided for the order | Compares estimated and actual delivery performance |

#### Primary Key

- `order_id`

#### Foreign Key Relationships

- `customer_id` references the Customers dataset.
- `order_id` connects to Order Items.
- `order_id` connects to Payments.
- `order_id` connects to Reviews.

#### Business Applications

1. Calculate total orders and completed orders.
2. Analyze monthly order trends.
3. Identify cancelled and unavailable orders.
4. Calculate delivery delays.
5. Analyze order approval and delivery duration.
6. Support customer retention and purchase behavior analysis.

#### Data Quality Considerations

- Some orders may not have approval timestamps.
- Some orders may not have carrier handover timestamps.
- Some orders may not have actual delivery timestamps.
- Actual delivery dates should be compared with estimated delivery dates.
- Date columns must be converted from strings into proper datetime values before analysis.


## 4.4 Orders Items
#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `order_id` | VARCHAR | Identifier of the order containing the product | Connects order items with the Orders dataset |
| `order_item_id` | INTEGER | Sequential item number within an order | Identifies individual items within an order |
| `product_id` | VARCHAR | Identifier of the purchased product | Connects items with product information |
| `seller_id` | VARCHAR | Identifier of the seller providing the product | Supports seller performance analysis |
| `shipping_limit_date` | DATETIME | Deadline by which the seller should hand the item to the carrier | Evaluates seller shipping performance |
| `price` | FLOAT | Price of the individual product item | Calculates product sales revenue |
| `freight_value` | FLOAT | Shipping charge associated with the individual item | Analyzes shipping costs charged to customers |

#### Primary Key

- Composite key: (`order_id`, `order_item_id`)

#### Foreign Key Relationships

- `order_id` connects to the Orders dataset.
- `product_id` connects to the Products dataset.
- `seller_id` connects to the Sellers dataset.

#### Business Applications

1. Identify best-selling products.
2. Calculate product-level revenue.
3. Analyze seller performance.
4. Calculate total item quantities sold.
5. Analyze shipping charges.
6. Identify product demand trends.

#### Data Quality Considerations

- An order can contain multiple items.
- Each order can have multiple sellers.
- `price` and `freight_value` should be checked for missing, negative or unusual values.
- `shipping_limit_date` should be converted to a datetime type.
- Avoid counting order rows as product quantities.

#### Important Revenue Calculation

Product sales revenue:

`SUM(price)`

Total freight value:

`SUM(freight_value)`

Combined customer item and freight value:

`SUM(price + freight_value)`

## 4.5 Payments Dataset
#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `order_id` | VARCHAR | Identifier of the order associated with the payment | Connects payment records with Orders |
| `payment_sequential` | INTEGER | Sequential number identifying a payment within an order | Distinguishes multiple payment records for one order |
| `payment_type` | VARCHAR | Payment method used by the customer | Analyzes customer payment preferences |
| `payment_installments` | INTEGER | Number of installments selected for the payment | Studies installment-based purchasing behavior |
| `payment_value` | FLOAT | Monetary value of the payment record | Analyzes payment amounts and transaction values |

#### Primary Key

- Composite key: (`order_id`, `payment_sequential`)

#### Foreign Key Relationships

- `order_id` connects to the Orders dataset.

#### Business Applications

1. Analyze customer payment preferences.
2. Calculate total payment values.
3. Compare payment methods.
4. Analyze installment-based purchases.
5. Understand payment behavior across order values.

#### Data Quality Considerations

- An order may contain multiple payment records.
- Check for missing payment types.
- Validate payment values for negative or unusual amounts.
- Verify that installment counts are valid.
- Compare aggregated payment values with order item prices and freight values.

#### Important Analytical Note

Payment value is not necessarily the same as product price.

For example:

- Product price: ₹1,000
- Freight value: ₹100
- Total payment: ₹1,100

Payment aggregation should be performed at the appropriate order level to avoid double-counting when joining multiple tables.


## 4.6 
### 3.6 Reviews
Contains customer review scores, comments and review timestamps.

#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `review_id` | VARCHAR | Identifier assigned to a customer review | Identifies individual review records |
| `order_id` | VARCHAR | Identifier of the order associated with the review | Connects reviews with Orders |
| `review_score` | INTEGER | Customer rating, generally on a scale from 1 to 5 | Measures customer satisfaction |
| `review_comment_title` | VARCHAR | Short title written by the customer about their experience | Helps understand the main topic of feedback |
| `review_comment_message` | TEXT | Detailed written feedback provided by the customer | Supports qualitative and text analysis |
| `review_creation_date` | DATETIME | Date and time when the review was created | Supports review trend analysis |
| `review_answer_timestamp` | DATETIME | Date and time when the review was answered | Measures response time to customer feedback |

#### Primary Key

- `review_id` is the review identifier.
- Verify whether `review_id` is unique before enforcing it as a primary key in the database.

#### Foreign Key Relationships

- `order_id` connects to the Orders dataset.

#### Business Applications

1. Analyze customer satisfaction using review scores.
2. Identify products and orders associated with low ratings.
3. Investigate relationships between delivery delays and review scores.
4. Analyze customer feedback trends over time.
5. Identify common complaints using review comments.
6. Evaluate how quickly reviews receive responses.

#### Data Quality Considerations

- Review titles and messages may contain missing values.
- Review scores should be validated against the expected 1–5 range.
- Review timestamps should be converted into datetime values.
- Multiple review records may potentially be associated with an order; investigate this before joining.
- Text fields may contain spelling variations, punctuation and inconsistent language.

#### Important Analytical Note

A low review score can indicate customer dissatisfaction, but it does not independently prove why the customer was dissatisfied.

Compare review scores with delivery performance, order status and other available information to investigate possible relationships.


### 3.7 Products
Contains product categories, dimensions, weight and descriptive information.

#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `product_id` | VARCHAR | Unique identifier assigned to a product | Identifies products and connects them with order items |
| `product_category_name` | VARCHAR | Product category name in the original Portuguese language | Supports product category analysis |
| `product_name_lenght` | INTEGER | Length of the product name | Supports product metadata analysis |
| `product_description_lenght` | INTEGER | Length of the product description | Helps analyze product description completeness |
| `product_photos_qty` | INTEGER | Number of photos associated with the product | Supports product listing quality analysis |
| `product_weight_g` | INTEGER | Product weight measured in grams | Supports shipping and logistics analysis |
| `product_length_cm` | INTEGER | Product length measured in centimeters | Supports product dimension analysis |
| `product_height_cm` | INTEGER | Product height measured in centimeters | Supports product dimension analysis |
| `product_width_cm` | INTEGER | Product width measured in centimeters | Supports product dimension analysis |

#### Primary Key

- `product_id`

#### Foreign Key Relationships

- `product_id` connects to the Order Items dataset.
- `product_category_name` connects to the Product Category Translation dataset.

#### Business Applications

1. Identify top-selling products.
2. Analyze revenue by product category.
3. Understand product demand patterns.
4. Analyze product weight and dimensions.
5. Investigate relationships between product characteristics and freight charges.
6. Analyze product listing completeness and quality.

#### Data Quality Considerations

- Product category names may contain missing values.
- Product dimensions and weight may contain missing or invalid values.
- Product descriptions and names may have inconsistent lengths.
- Check whether product identifiers are unique.
- Validate dimensions and weight before using them in logistics analysis.

#### Important Technical Note

The original column names contain the spelling `lenght`:

- `product_name_lenght`
- `product_description_lenght`

Preserve these original names when reading the raw CSV. We can introduce cleaner names in a transformed dataset later, with documented mappings.
### 3.8 Sellers
Contains seller identifiers and location information.
#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `seller_id` | VARCHAR | Unique identifier assigned to a seller | Identifies sellers and connects them with order items |
| `seller_zip_code_prefix` | INTEGER | First five digits of the seller's ZIP code | Supports seller geographical analysis |
| `seller_city` | VARCHAR | City where the seller is located | Supports city-level seller analysis |
| `seller_state` | VARCHAR | State where the seller is located | Supports regional seller analysis |

#### Primary Key

- `seller_id`

#### Foreign Key Relationships

- `seller_id` connects to the Order Items dataset.
- `seller_zip_code_prefix` can be matched with the Geolocation dataset.

#### Business Applications

1. Analyze seller distribution across states and cities.
2. Identify sellers generating the highest sales revenue.
3. Compare seller performance.
4. Analyze shipping performance by seller.
5. Identify regional seller concentration.
6. Investigate relationships between seller location and delivery performance.

#### Data Quality Considerations

- Check whether `seller_id` values are unique.
- Validate seller ZIP-code prefixes.
- Check for missing city and state information.
- Verify geographical matches before joining with Geolocation.
- Avoid treating seller revenue as seller profit because seller costs are not available.

### 3.9 Product Category Translation
Maps Portuguese product category names to English names.
#### Columns

| Column Name | Data Type | Description | Business Purpose |
|---|---|---|---|
| `product_category_name` | VARCHAR | Original product category name in Portuguese | Connects category information with the Products dataset |
| `product_category_name_english` | VARCHAR | English translation of the product category name | Makes category analysis easier for English-speaking users |

#### Primary Key

- `product_category_name` (verify uniqueness before defining it as a database primary key).

#### Foreign Key Relationships

- `product_category_name` connects to the Products dataset.

#### Business Applications

1. Display product categories in English.
2. Analyze revenue by product category.
3. Identify top-performing product categories.
4. Create understandable Power BI dashboards.
5. Support product category comparisons.

#### Data Quality Considerations

- Check for missing category names.
- Verify uniqueness of Portuguese category names.
- Identify product categories without English translations.
- Preserve the original Portuguese category name for traceability.
- Avoid assuming that every product has a translated category.

## 5. Dataset Relationships

### 5.1 Customers and Orders

- Common column: `customer_id`
- Relationship: One-to-Many (1:M)
- One customer record can be associated with multiple orders.
- Used for customer purchase history and retention analysis.

### 5.2 Orders and Order Items

- Common column: `order_id`
- Relationship: One-to-Many (1:M)
- One order can contain multiple product items.
- Used for product sales and order-level analysis.

### 5.3 Orders and Payments

- Common column: `order_id`
- Relationship: One-to-Many (1:M)
- One order can have multiple payment records.
- Used for payment behavior and transaction analysis.

### 5.4 Orders and Reviews

- Common column: `order_id`
- Relationship: One-to-Many or potentially one-to-one depending on actual records.
- Used for customer satisfaction and delivery experience analysis.
- Actual cardinality must be verified.

### 5.5 Order Items and Products

- Common column: `product_id`
- Relationship: Many-to-One (M:1)
- Multiple order items can reference the same product.
- Used for product performance and category analysis.

### 5.6 Order Items and Sellers

- Common column: `seller_id`
- Relationship: Many-to-One (M:1)
- Multiple order items can reference the same seller.
- Used for seller performance analysis.

### 5.7 Products and Category Translation

- Common column: `product_category_name`
- Relationship: Many-to-One (M:1)
- Multiple products can belong to the same category.
- Used for English product category reporting.

### 5.8 Customers and Geolocation

- Common columns:
  - `customer_zip_code_prefix`
  - `geolocation_zip_code_prefix`
- Relationship: ZIP-code-based geographical association.
- Used for customer geographical analysis.
- Geolocation prefixes may have multiple coordinate records.

### 5.9 Sellers and Geolocation

- Common columns:
  - `seller_zip_code_prefix`
  - `geolocation_zip_code_prefix`
- Relationship: ZIP-code-based geographical association.
- Used for seller geographical analysis.
- Geolocation prefixes may have multiple coordinate records.

### 5.10 Important Join Considerations

1. Verify primary key uniqueness before joining datasets.
2. Check for unmatched foreign key values.
3. Aggregate Order Items and Payments separately when calculating order-level metrics.
4. Avoid directly joining multiple one-to-many tables without considering row multiplication.
5. Investigate duplicate ZIP-code prefixes before joining Geolocation.
6. Preserve original dataset identifiers during transformation.

## 6. Documentation Status

All nine Olist datasets have been documented with their column descriptions, business purposes, relationships and data quality considerations.

Further validation of data types, missing values, duplicate records, key uniqueness and referential integrity will be performed during the data profiling and data quality phases.