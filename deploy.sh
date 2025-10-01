#!/bin/bash
# Fast deploy script for lava-zone-checker

echo "🚀 Fast deploying..."

# Build locally
npm run build || { echo "❌ Build failed"; exit 1; }

# Commit and push
git add .
git commit -m "Deploy: $(date '+%Y-%m-%d %H:%M:%S')" || echo "No changes"
git push origin main || { echo "❌ Push failed"; exit 1; }

# Deploy to server
ssh -i /Users/carriesnow/visual-studio-files/_dev-projects/.pems/umyeah-ubuntu-key.pem ubuntu@98.88.64.220 << 'ENDSSH'
cd ~/apps/carrie-nextjs-sandbox
git pull origin main
npm install --silent
npm run build
pm2 restart lava-zone-checker
echo "✅ Live at http://98.88.64.220:3000"
ENDSSH
echo -e "${YELLOW}🔧 Setting up on EC2...${NC}"
ssh -i "$PEM_FILE" -o ConnectTimeout=10 -o ServerAliveInterval=60 -o ServerAliveCountMax=3 -o StrictHostKeyChecking=no "$EC2_USER@$EC2_IP" << 'EOF'
    # Update system
    sudo apt update

    # Install Node.js and npm if not already installed
    if ! command -v node &> /dev/null; then
        echo "Installing Node.js..."
        curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
        sudo apt-get install -y nodejs
    fi

    # Install PM2 for process management
    if ! command -v pm2 &> /dev/null; then
        echo "Installing PM2..."
        sudo npm install -g pm2
    fi

    # Create app directory structure
    sudo mkdir -p /home/ubuntu/apps/carrie-nextjs-sandbox
    sudo chown -R ubuntu:ubuntu /home/ubuntu/apps

    # Extract and setup app
    cd /home/ubuntu/apps/carrie-nextjs-sandbox
    tar -xzf /tmp/deploy.tar.gz
    rm /tmp/deploy.tar.gz

cd ~/apps/carrie-nextjs-sandbox
git pull origin main
npm install --silent
npm run build
pm2 restart lava-zone-checker
echo "✅ Live at http://98.88.64.220:3000"
ENDSSH
