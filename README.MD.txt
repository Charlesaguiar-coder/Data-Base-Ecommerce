# 🛒 E-commerce Database

## 📖 Description
This project is a **relational database for an e-commerce system**.  
It manages **clients, products, orders, payments, suppliers, sellers, inventory, and deliveries**.  
Perfect for **learning, testing, or integrating with e-commerce applications**.

---

## 🗂️ Structure Overview

### Main Tables
- **clients**: Individual or legal entity clients  
- **product**: Products available for sale  
- **orders**: Customer orders  
- **payments**: Payment methods  
- **delivery**: Order delivery tracking  

### Relationship Tables
- **orderPayments**: Links orders and payments  
- **productOrder**: Products in each order  
- **productSupplier**: Products from suppliers  
- **productSeller**: Products sold by sellers  
- **storageLocation**: Product stock locations  

### Auxiliary Tables
- **supplier**: Supplier info  
- **seller**: Seller info  
- **productStorage**: Physical stock management  

---

## 📝 Business Rules
- Clients can be **individual** or **legal entity** only.  
- Orders can include **multiple products** and **multiple payment methods**.  
- Products can be linked to **multiple suppliers and sellers**.  
- Each delivery is linked to an order and has a **tracking status**.  

---

## 🚀 Getting Started
1. Clone the repo  
2. Import the SQL script into MySQL  
3. Explore the database using any SQL client  

---

## 🤝 Contributing
Contributions are welcome via **fork, branch, commit, push, and pull request**.  

---

## 📄 License
**MIT License**
