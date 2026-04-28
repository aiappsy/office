#!/bin/bash

# Configuration
PROJECT_ID=$(gcloud config get-value project)
REGION="us-central1"
BACKEND_SERVICE_NAME="aiappsy-erp-backend"
FRONTEND_SERVICE_NAME="aiappsy-erp-frontend"

echo "🚀 Starting deployment to Google Cloud Run..."

# 1. Build and push Backend image
echo "📦 Building Backend image..."
gcloud builds submit --tag gcr.io/$PROJECT_ID/$BACKEND_SERVICE_NAME ./backend

# 2. Deploy Backend to Cloud Run
echo "🚀 Deploying Backend to Cloud Run..."
gcloud run deploy $BACKEND_SERVICE_NAME \
  --image gcr.io/$PROJECT_ID/$BACKEND_SERVICE_NAME \
  --platform managed \
  --region $REGION \
  --allow-unauthenticated \
  --set-env-vars "NODE_ENV=production"

# Get Backend URL
BACKEND_URL=$(gcloud run services describe $BACKEND_SERVICE_NAME --platform managed --region $REGION --format 'value(status.url)')
echo "✅ Backend deployed at: $BACKEND_URL"

# 3. Build and push Frontend image (injecting Backend URL if needed at build time, 
# though we handle it at runtime via env vars in this setup)
echo "📦 Building Frontend image..."
gcloud builds submit --tag gcr.io/$PROJECT_ID/$FRONTEND_SERVICE_NAME ./frontend

# 4. Deploy Frontend to Cloud Run
echo "🚀 Deploying Frontend to Cloud Run..."
gcloud run deploy $FRONTEND_SERVICE_NAME \
  --image gcr.io/$PROJECT_ID/$FRONTEND_SERVICE_NAME \
  --platform managed \
  --region $REGION \
  --allow-unauthenticated \
  --set-env-vars "BACKEND_URL=$BACKEND_URL"

echo "🎉 Deployment complete!"
FRONTEND_URL=$(gcloud run services describe $FRONTEND_SERVICE_NAME --platform managed --region $REGION --format 'value(status.url)')
echo "🔗 Frontend URL: $FRONTEND_URL"
