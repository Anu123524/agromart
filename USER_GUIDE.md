# Agromart - User Guide & Project Management

This guide will help you use and maintain your fully migrated Agromart project.

## 1. Project Locations
*   **Web Application (PHP)**: `C:\xampp\htdocs\agromart`
*   **Leaf Identification (Python)**: `C:\Users\ANUP SHET\Botanical_Leaf_identification Ml`
*   **Database**: Managed via XAMPP MySQL.

---

## 2. How to Start the Project

### Step A: Start Web Server
1.  Open the **XAMPP Control Panel**.
2.  Click **Start** for **Apache** and **MySQL**.

### Step B: Access the Website
1.  Open your browser and go to: [http://localhost/agromart/index.php](http://localhost/agromart/index.php)
2.  **Login Credentials**:
    *   **Admin**: `admin@gmail.com` / `admin@123`
    *   **Farmer**: `akashk@gmail.com` / `farmer@123`
    *   **User**: `dar@gmail.com` / `user@123`

---

## 3. How to Use the APIs
The APIs are ready for mobile app integration or testing via tools like Postman:
*   **Categories**: `http://localhost/agromart/api/categories.php`
*   **Products**: `http://localhost/agromart/api/products.php`
*   **Login**: `http://localhost/agromart/api/login.php` (Requires POST request)

---

## 4. Leaf Identification (Testing Mode)
Your system has a compatibility issue with modern AI libraries. I have enabled **Testing Mode** so you can still use the website features.

1.  To start the identification service, run:
    ```powershell
    python "C:\Users\ANUP SHET\Botanical_Leaf_identification Ml\mock_app.py"
    ```
2.  Now, the "Identify Leaf" button on the website will work and return a demo result!
*(Note: To enable REAL AI identification, follow the system update steps in the walkthrough.md.)*

---

## 5. Maintenance
*   **Adding Products**: Log in as a **Farmer** to use the `add-products.php` page.
*   **Managing Users**: Log in as an **Admin** to use the `manage-user.php` dashboard.
