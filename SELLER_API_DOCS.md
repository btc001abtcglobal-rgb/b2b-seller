# 🏥 Seller Comprehensive API Documentation

This document provides a detailed reference for all API endpoints designed for **Sellers** on the B2B platform.

---

## 📑 Table of Contents
1.  [🔐 Authentication & Security](#1--authentication--security)
2.  [🏁 Onboarding Workflow](#2--onboarding-workflow)
3.  [📊 Analytics & Insights](#3--analytics--insights)
4.  [🏢 Business Profile Management](#4--business-profile-management)
5.  [📦 Product & Catalog Management](#5--product--catalog-management)
6.  [📈 Leads & Enquiry Management](#6--leads--enquiry-management)
7.  [💬 Chat & Communication](#7--chat--communication)
8.  [📦 Orders & Fulfillment](#8--orders--fulfillment)
9.  [💳 Subscription & Billing](#9--subscription--billing)
10. [🔔 Notifications & Alerts](#10--notifications--alerts)
11. [⚙️ Account Settings & Support](#11--account-settings--support)

---

## 1. 🔐 Authentication & Security
**Base URL**: `/api/v1/auth`

### **Seller Registration**
*   **POST** `/register`
*   **Request Body**:
    ```json
    {
      "email": "seller@example.com",
      "password": "SecurePass123!",
      "business_name": "Premium Electronics Ltd",
      "business_type": "Manufacturer",
      "location": {
        "country": "India",
        "state": "Delhi",
        "city": "New Delhi",
        "pincode": "110001",
        "address": "45-A Industrial Estate"
      },
      "categories": {
        "primary": "Electronics",
        "secondary": ["Laptops", "Peripherals"]
      },
      "otp": "123456"
    }
    ```
*   **Response** (`201 Created`):
    ```json
    {
      "success": true,
      "message": "Business account created successfully",
      "data": {
        "user_id": "usr_abc123",
        "email": "seller@example.com",
        "role": "seller",
        "business": { "business_id": "biz_def456", "business_name": "Premium Electronics Ltd", ... }
      }
    }
    ```

### **Seller Login**
*   **POST** `/login`
*   **Request Body**: `{"email": "seller@example.com", "password": "..."}`
*   **Response**: Returns `access_token`, `refresh_token`, `expires_in`, and `business` info.

### **Password Management**
*   **POST** `/forgot-password`: `{"email": "..."}` or `{"phone_number": "..."}`
*   **POST** `/reset-password`: `{"new_password": "..."}` (Requires identifier in query)

---

## 2. 🏁 Onboarding Workflow
**Base URL**: `/api/v1/onboarding`

### **Set Account Type**
*   **POST** `/account-type`
*   **Request Body**: `{"user_type": "seller"}`

### **Complete Seller Profile**
*   **POST** `/seller-registration`
*   **Request Body**:
    ```json
    {
      "company_name": "Acme Corp",
      "business_type": "Traders",
      "tax_id": "GSTIN123456",
      "address": "123 Main St",
      "full_name": "John Doe"
    }
    ```

---

## 3. 📊 Analytics & Insights
**Base URL**: `/api/v1/analytics`

### **Business Dashboard Summary**
*   **GET** `/summary`
*   **Response**:
    ```json
    {
      "total_revenue": 500000,
      "total_orders": 120,
      "total_leads": 450,
      "profile_views": 3200,
      "revenue_growth": 12.5
    }
    ```

### **Other Analytics**
*   **GET** `/products`: Performance per product (views, conversion).
*   **GET** `/leads`: Lead funnel analytics (New -> Contacted -> Converted).
*   **GET** `/location-demand`: Geographical heat-map of buyer interest.

---

## 4. 🏢 Business Profile Management
**Base URL**: `/api/v1/business-profile`

### **Basic Information Update**
*   **PATCH** `/profile/basic`: Update `name`, `industry`, `company_address`.

### **Media Assets**
*   **POST** `/profile/upload/logo`: Upload image (multipart/form-data).
*   **POST** `/profile/upload/banner`: Upload banner (multipart/form-data).

### **Working Hours & Contact**
*   **PATCH** `/profile/contact`
*   **Request Body**:
    ```json
    {
      "working_hours": {
        "monday": { "is_open": true, "open_time": "09:00", "close_time": "18:00" },
        "timezone": "Asia/Kolkata"
      },
      "contact_info": {
        "phone": "+91-9876543210",
        "linkedin_url": "https://linkedin.com/..."
      }
    }
    ```

---

## 5. 📦 Product & Catalog Management
**Base URL**: `/api/v1/catalog`

### **Create Product**
*   **POST** `/`
*   **Request Body**:
    ```json
    {
      "name": "Industrial Valve X1",
      "sku": "VALVE-001",
      "price": 250.0,
      "moq": 10,
      "stock_quantity": 500,
      "specifications": { "material": "Steel", "pressure": "10 bar" }
    }
    ```

### **Bulk Pricing & Inventory**
*   **PATCH** `/{id}/pricing`
*   **Request Body**:
    ```json
    {
      "bulk_pricing": [
        { "min_qty": 50, "max_qty": 100, "price": 230.0 },
        { "min_qty": 101, "max_qty": null, "price": 210.0 }
      ],
      "low_stock_threshold": 20
    }
    ```

---

## 6. 📈 Leads & Enquiry Management
**Base URL**: `/api/v1/leads`

### **Lead List**
*   **GET** `/?status=new&priority=high`

### **Log Call Interaction**
*   **POST** `/{id}/call`
*   **Request Body**:
    ```json
    {
      "call_duration_seconds": 120,
      "call_status": "answered",
      "outcome": "follow_up_needed",
      "description": "Buyer requested technical datasheet."
    }
    ```

### **Block/Report Buyer**
*   **POST** `/{id}/block`: `{"reason": "Spam behavior detected"}`

---

## 7. 💬 Chat & Communication
**Base URL**: `/api/v1/chat`

### **Inbox & Conversations**
*   **GET** `/inbox`: List all active buyer chats.
*   **GET** `/conversations/{id}/messages`: Fetch message history.

### **Quick Replies**
*   **POST** `/quick-replies`: Create canned responses for faster communication.
    ```json
    { "shortcut": "/price", "content": "Our wholesale price is $X for Y units." }
    ```

---

## 8. 📦 Orders & Fulfillment
**Base URL**: `/api/v1/orders`

### **Seller Order Management**
*   **GET** `/seller`: Fetch orders received by the seller.
*   **PATCH** `/{order_id}/status`: Update status (e.g., `shipped`, `delivered`).

---

## 9. 💳 Subscription & Billing
**Base URL**: `/api/v1/subscription`

### **Manage Plans**
*   **GET** `/plans`: List available tiers (Basic, Pro, Enterprise).
*   **GET** `/current`: View current active plan & usage limits.

### **Payment & Invoices**
*   **POST** `/upgrade`: `{"plan_id": "uuid"}` -> Returns payment gateway link.
*   **GET** `/invoices`: Download GST-compliant tax invoices.

---

## 10. 🔔 Notifications & Alerts
**Base URL**: `/api/v1/notifications`

### **Management**
*   **GET** `/`: In-app notification list (New Order, New Lead, System Updates).
*   **GET** `/stats`: Unread count.
*   **PUT** `/preferences`: Toggle Email/Push/SMS alerts.

---

## 11. ⚙️ Account Settings & Support
**Base URL**: `/api/v1/settings`

### **Account Security**
*   **POST** `/change-password`: Internal password update.
*   **POST** `/change-contact`: Update primary email/mobile (requires verification).

### **Help & Support**
*   **GET** `/faqs`: Frequently asked questions for sellers.
*   **POST** `/support/ticket`: Raise a help request.
    ```json
    { "subject": "Payment delayed", "description": "Transaction #123 is still pending." }
    ```
