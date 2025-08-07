#!/bin/bash

# Build scripts for different environments

echo "🚀 Flutter Build Scripts with Environment Variables"
echo "=================================================="
echo "1. Development (debug)"
echo "2. Production (release)"
echo "3. Development (release)"
echo "4. Clean project and install dependencies"
echo "5. Install dependencies only"
echo ""
read -p "Choose option (1-5): " choice

case $choice in
  1)
    echo "🔧 Building for Development (Debug)..."
    echo "📄 Using .env.development file"
    fvm flutter pub get
    fvm flutter run -t lib/main_development.dart --debug
    ;;
  2)
    echo "🏭 Building for Production (Release)..."
    echo "📄 Using .env.production file"
    fvm flutter pub get
    fvm flutter build apk -t lib/main_production.dart --release
    ;;
  3)
    echo "🔧 Building for Development (Release)..."
    echo "📄 Using .env.development file"
    fvm flutter pub get
    fvm flutter build apk -t lib/main_development.dart --release
    ;;
  4)
    echo "🧹 Cleaning project and installing dependencies..."
    fvm flutter clean
    fvm flutter pub get
    echo "✅ Project cleaned and dependencies installed!"
    ;;
  5)
    echo "📦 Installing dependencies..."
    fvm flutter pub get
    echo "✅ Dependencies installed!"
    ;;
  *)
    echo "❌ Invalid option"
    ;;
esac
