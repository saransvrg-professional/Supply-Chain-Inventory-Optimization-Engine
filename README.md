# 🛒 Supply Chain & Inventory Optimization Engine

### 📌 Project Overview
In the retail industry, **"Stock-outs"** (running out of inventory) lead to significant revenue loss, while **"Overstocking"** increases holding costs. 
This project is an **End-to-End Data Analytics solution** designed to optimize inventory levels and analyze sales performance across multiple cities.

### 🚀 Tech Stack Used
* **Python (Pandas/Faker):** Generated a synthetic dataset of 10,000+ transactions to simulate a real-world retail environment.
* **SQL (PostgreSQL):** Designed a Star Schema (Fact & Dimension tables) and performed complex joins to extract business insights.
* **Power BI (DAX):** Built an interactive dashboard to visualize Critical Low Stock levels and Revenue trends.

### 🔍 Key Business Insights
1.  **Inventory Risk Analysis:** Identifying products with stock levels below the reorder point (<20 units) to prevent sales loss.
2.  **Regional Performance:** Analyzed revenue distribution across cities (Hyderabad, Chennai, Bangalore) using heat-map logic.
3.  **Profitability:** Evaluated category-wise profit margins to identify high-performing segments.

### 📊 Dashboard Snippet
![Dashboard Preview](<img width="1163" height="636" alt="Supply Chain   Inventory Optimization Engine Dashboard" src="https://github.com/user-attachments/assets/60741847-b05c-4276-adff-1cb8f7353157" />
)
*(Please click the image to view the full interactive dashboard design)*

### 💻 How to Run
1.  Run the Python script to generate the CSV datasets.
2.  Import the CSVs into PostgreSQL using the provided SQL schema script.
3.  Connect Power BI to the database and refresh the visuals.

---
*Created by [Saravanakumar]
