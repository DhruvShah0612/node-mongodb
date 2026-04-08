# 🚀 Full Stack Node.js + MongoDB Deployment Guide (AWS EC2)

## 📌 Project Overview

This guide explains how to:

* Deploy a Node.js app on AWS EC2
* Connect with MongoDB
* Use environment variables
* Run with PM2
* Verify database connection

---

# 🧰 Tech Stack

* Backend: Node.js + Express
* Database: MongoDB Atlas
* Server: AWS EC2 (Ubuntu)
* Process Manager: PM2

---

# 🌐 STEP 1: Setup EC2 Server

## Connect to EC2

```bash
ssh -i your-key.pem ubuntu@<EC2-PUBLIC-IP>
```

## Update system

```bash
sudo apt update && sudo apt upgrade -y
```

---

# 🟢 STEP 2: Install Node.js & NPM

```bash
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs
```

## Verify

```bash
node -v
npm -v
```

---

# 📦 STEP 3: Clone Project

```bash
git clone https://github.com/DhruvShah0612/node-mongodb.git
cd node-mongodb
npm install
npm audit fix
```

---

# ⚙️ STEP 4: Setup Environment Variables

Create `.env` file:

```bash
nano .env
```

Add:

```env
PORT=8001
MONGO_URI=mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/my_new_db?retryWrites=true&w=majority
DB_NAME=my_new_db
SECRET_KEY=123456
```

---

# 🍃 STEP 5: MongoDB Atlas Setup

## 1. Create Account

Go to MongoDB Atlas → Sign up

---

## 2. Create Cluster

* Click **Create Cluster**
* Choose Free Tier (M0)
* Region: nearest (e.g. Mumbai)
* Click **Create**

---

## 3. Create Database User

Go to **Database Access → Add New User**

```text
Username: dhruv_user
Password: Dhruv123
Role: Read and write to any database
```

---

## 4. IP Whitelist

Go to **Network Access → Add IP**

### Option 1 (Dev):

```text
0.0.0.0/0
```

### Option 2 (Production):

```text
<EC2-PUBLIC-IP>/32
```

---

## 5. Get Connection String

Go to:

* Cluster → Connect → Drivers

Copy:

```bash
mongodb+srv://dhruv_user:Dhruv123@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
```

Add DB name:

```bash
/my_new_db
```

---

# 🧠 IMPORTANT CONCEPT

👉 MongoDB automatically creates database
👉 When you insert first data

---

# 🗄️ STEP 6: Database Creation (Auto)

Add test route in `index.js`:

```js
app.get("/create-db", async (req, res) => {
  const db = await connectDB();

  await db.collection("test").insertOne({
    name: "Dhruv",
    createdAt: new Date()
  });

  res.send("Data Inserted");
});
```

Run:

```bash
node index.js
```

Open:

```bash
http://<EC2-IP>:8001/create-db
```

---

# 🔍 STEP 7: Check Database in Atlas

Go to:

* Browse Collections

You will see:

```text
my_new_db
 └── test
```

---

# 🔄 STEP 8: Fix Common Errors

## ❌ ENOTFOUND

* Wrong cluster URL
* Fix: Copy correct URI from Atlas

## ❌ Authentication failed

* Wrong username/password
* Fix: Reset password in Atlas

## ❌ IP not allowed

* Fix: Add IP in whitelist

## ❌ EADDRINUSE

* Port already running
* Fix:

```bash
pm2 stop all
```

---

# ⚡ STEP 9: Run with PM2

## Install PM2

```bash
npm install -g pm2
```

## Start App

```bash
pm2 start index.js --name node-app
```

## Check status

```bash
pm2 list
```

## Logs

```bash
pm2 logs node-app
```

---

# 💾 STEP 10: Save PM2

```bash
pm2 save
pm2 startup
```

---

# 🌐 STEP 11: Test API

Open:

```bash
http://<EC2-IP>:8001
```

Expected:

```text
API is working...!!
```

---

# 📊 FINAL CHECKLIST

| Task            | Status |
| --------------- | ------ |
| Node installed  | ✅      |
| Project cloned  | ✅      |
| .env setup      | ✅      |
| MongoDB cluster | ✅      |
| DB user created | ✅      |
| IP whitelisted  | ✅      |
| App running     | ✅      |
| DB connected    | ✅      |

---

# 🎉 FINAL RESULT

✔ Server running
✔ MongoDB connected
✔ Data visible in Atlas
✔ API working

---

# 🚀 Next Steps (Optional)

* Nginx setup (remove port)
* Domain setup
* SSL (HTTPS)
* Frontend integration

---

**✅ Your project is now production-ready!**
<img width="1917" height="737" alt="image" src="https://github.com/user-attachments/assets/542f3f7e-4c13-4ca7-99a5-6db18556998d" />
<img width="553" height="235" alt="image" src="https://github.com/user-attachments/assets/5b6fa460-5ffe-4a17-9dd5-1f5421f579f3" />
