#!/bin/bash
# Setup script for ResumeLM Supabase configuration
# This script helps you set up your Supabase project

echo "🚀 ResumeLM Supabase Setup"
echo "=========================="
echo ""
echo "This script will help you configure your Supabase project."
echo ""

# Check if .env.local exists
if [ ! -f .env.local ]; then
    echo "📝 Creating .env.local file..."
    cat > .env.local << 'ENVEOF'
# Supabase Configuration (REQUIRED)
# Get these from your Supabase project dashboard: Settings > API
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key_here

# AI Provider API Keys (At least one REQUIRED for AI features)
OPENAI_API_KEY=
ANTHROPIC_API_KEY=
GOOGLE_AI_API_KEY=
OPENROUTER_API_KEY=

# Redis Configuration (OPTIONAL)
USE_LOCAL_REDIS=false
REDIS_URL=
UPSTASH_REDIS_REST_URL=
UPSTASH_REDIS_REST_TOKEN=

# Stripe Configuration (OPTIONAL)
STRIPE_SECRET_KEY=
STRIPE_WEBHOOK_SECRET=
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=
NEXT_PUBLIC_STRIPE_PRO_PRICE_ID=

# Application Configuration
NEXT_PUBLIC_SITE_URL=http://localhost:3000
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=change-this-to-a-random-secret-in-production
VERCEL=0
ENVEOF
    echo "✅ Created .env.local file"
    echo ""
fi

echo "📋 Next Steps:"
echo "1. Create a Supabase project at https://supabase.com/dashboard"
echo "2. Go to Settings > API in your project"
echo "3. Copy the following values to .env.local:"
echo "   - Project URL → NEXT_PUBLIC_SUPABASE_URL"
echo "   - anon/public key → NEXT_PUBLIC_SUPABASE_ANON_KEY"
echo "   - service_role key → SUPABASE_SERVICE_ROLE_KEY"
echo ""
echo "4. Apply the database schema:"
echo "   - Go to SQL Editor in Supabase dashboard"
echo "   - Copy and paste the contents of schema.sql"
echo "   - Run the SQL"
echo ""
echo "5. Add at least one AI API key to .env.local (OpenAI, Anthropic, or OpenRouter)"
echo ""
echo "6. Restart your dev server: pnpm dev"
echo ""
echo "✅ Setup complete! Your app should now work with Supabase."
