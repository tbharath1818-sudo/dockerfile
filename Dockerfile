# 1️⃣ Use official Node image
FROM node:18

# 2️⃣ Set working directory inside container
WORKDIR /app

# 3️⃣ Copy package.json first
COPY package*.json ./

# 4️⃣ Install dependencies
RUN npm install

# 5️⃣ Copy remaining files
COPY . .

# 6️⃣ Expose port
EXPOSE 3000

# 7️⃣ Start application
CMD ["node", "app.js"]