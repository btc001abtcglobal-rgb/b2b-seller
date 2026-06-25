# ⚡ Quick Testing Reference Card

---

## 🎯 **5-MINUTE COMPLETE TEST**

### **1. Product Creation (2 min)**
```
Dashboard → Products → + Button
├─ Basic: Name="Test Product", SKU="TEST-001", Category="Construction"
├─ Media: SKIP
├─ Price: Price=500, MOQ=10, Stock=100
└─ Specs: SKIP → SUBMIT
✅ Should see product in list
```

### **2. Order Management (2 min)**
```
Dashboard → Orders
├─ Should load 45 orders
├─ Click any Pending order
├─ Click "Confirm Order"
└─ Confirm in dialog
✅ Status should change to Confirmed
```

### **3. Verification (1 min)**
```
✓ Product appears in list
✓ Orders loaded correctly
✓ Status update worked
✓ No crashes
```

---

## 🐛 **Common Issues & Quick Fixes**

| Issue | Quick Fix |
|-------|-----------|
| **Orders not loading** | Check console logs, verify API response format |
| **Product creation fails** | Skip images, ensure all required fields filled |
| **Status update fails** | Already fixed - should work with query param |
| **App crashes** | Note the screen and action, check console |

---

## 📊 **What to Look For**

### **✅ SUCCESS Indicators:**
- ✅ Green success messages
- ✅ Smooth navigation
- ✅ Data appears correctly
- ✅ Loading indicators show/hide properly
- ✅ Console shows 200 status codes

### **❌ ERROR Indicators:**
- ❌ Red error messages
- ❌ Empty lists when data should exist
- ❌ App crashes
- ❌ Console shows 4xx/5xx errors
- ❌ Infinite loading

---

## 📝 **Quick Bug Report Template**

```
BUG: [One line description]
SCREEN: [Which screen]
STEPS: [What you did]
ERROR: [Error message or behavior]
LOGS: [Console output if available]
```

---

## 🎯 **Test Priorities**

### **MUST TEST:**
1. ⭐⭐⭐ Product Creation
2. ⭐⭐⭐ Order List Loading
3. ⭐⭐⭐ Order Status Update

### **SHOULD TEST:**
4. ⭐⭐ Product Search
5. ⭐⭐ Order Filtering
6. ⭐⭐ Product Detail

### **NICE TO TEST:**
7. ⭐ Product Delete
8. ⭐ Order Search
9. ⭐ Pull to Refresh

---

## 🚀 **Expected Results Summary**

| Feature | Expected Behavior |
|---------|-------------------|
| **Add Product** | 4-step flow → Success message → Appears in list |
| **Product List** | Shows products, search works, filters work |
| **Order List** | Shows 45 orders, tabs filter correctly |
| **Order Detail** | All info visible, actions available |
| **Status Update** | Confirmation → Loading → Success → Status changes |

---

## 💡 **Pro Tips**

1. **Keep console open** - Most issues show up there first
2. **Test one thing at a time** - Easier to identify issues
3. **Note exact steps** - Helps reproduce bugs
4. **Check network tab** - See actual API calls
5. **Screenshot errors** - Visual reference helps

---

## 🔍 **Console Log Patterns**

### **Good (Success):**
```
*** Response ***
statusCode: 200
Response Text: {...}
```

### **Bad (Error):**
```
*** Response ***
statusCode: 400/500
Response Text: {"detail": "error message"}
```

---

## ⏱️ **Testing Timeline**

| Time | Action |
|------|--------|
| 0:00 | Start - Open app |
| 0:30 | Navigate to Products |
| 1:00 | Start adding product |
| 2:00 | Product created ✅ |
| 2:30 | Navigate to Orders |
| 3:00 | Orders loaded ✅ |
| 3:30 | Open order detail |
| 4:00 | Update status |
| 4:30 | Status updated ✅ |
| 5:00 | Done! Report results |

---

**Last Updated**: 2026-01-13 10:25 IST
