## Getting started with Aiappsy Office

Follow these steps to set up Aiappsy Office on your local machine or in the cloud.

#### Step 1: Clone the repository

```bash
git clone https://github.com/aiappsy/office.git
```

```bash
cd office
```

#### Step 2: Create Your MongoDB Account and Database Cluster

- Create your own MongoDB account by visiting the MongoDB website and signing up for a new account.
- Create a new database or cluster. Note down the "Connect to your application URI" for the database. 
- Replace `<password>` in the URI with your own password.
- Add your current IP address to the MongoDB IP whitelist.

#### Step 3: Edit the Environment File

- Navigate to the `/backend` directory and check for the `.env` file.
- This file stores environment variables like your database URI and API keys.

#### Step 4: Update MongoDB URI

In the `.env` file, find the line:
`DATABASE="your-mongodb-uri"`
Replace `"your-mongodb-uri"` with your actual MongoDB connection string.

#### Step 5: Install Backend Dependencies

```bash
cd backend
npm install
```

#### Step 6: Run Setup Script

```bash
npm run setup
```
This script initializes the database and prepares the application for first use.

#### Step 7: Run the Backend Server

```bash
npm run dev
```

#### Step 8: Install Frontend Dependencies

Open a new terminal window:
```bash
cd frontend
npm install
```

#### Step 9: Run the Frontend Server

```bash
npm run dev
```
The application will be accessible at `http://localhost:3000`.

---

## ☁️ Deployment to Google Cloud Run

Aiappsy Office is pre-configured for **Google Cloud Run**.

1. Ensure you have the [Google Cloud SDK](https://cloud.google.com/sdk/docs/install) installed.
2. Run the deployment script from the root directory:
   ```bash
   chmod +x cloud-run-deploy.sh
   ./cloud-run-deploy.sh
   ```
3. Follow the prompts to select your project and region.

---

### Troubleshooting: OpenSSL Errors

If you encounter an OpenSSL error with Node.js v17+, try one of the following:

- **Upgrade to Node.js v20** (Recommended).
- **Enable legacy OpenSSL provider**:
  - Unix/macOS: `export NODE_OPTIONS=--openssl-legacy-provider`
  - Windows CMD: `set NODE_OPTIONS=--openssl-legacy-provider`
  - PowerShell: `$env:NODE_OPTIONS = "--openssl-legacy-provider"`