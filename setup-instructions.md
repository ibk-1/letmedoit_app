# Supabase Setup Instructions

Since the MCP create_project function requires a team parameter that needs clarification,
here are two options:

## Option 1: Create Project Manually (Recommended)
1. Go to https://supabase.com/dashboard
2. Create a new project in your organization
3. Once created, get the project URL and API keys from Settings > API
4. Update .env.local with these values

## Option 2: Use Docker Setup (If Docker is available)
The project includes a full Docker Compose setup with Supabase.
See docker/DOCKER.md for instructions.

## Required Environment Variables
After creating the project, add these to .env.local:
- NEXT_PUBLIC_SUPABASE_URL
- NEXT_PUBLIC_SUPABASE_ANON_KEY  
- SUPABASE_SERVICE_ROLE_KEY
