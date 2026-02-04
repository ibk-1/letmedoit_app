-- Grant Pro Access to All Users
-- Run this SQL in your Supabase SQL Editor to grant Pro access to all users
-- Or modify the WHERE clause to target specific users

-- Option 1: Grant Pro to all existing users
INSERT INTO public.subscriptions (user_id, subscription_plan, subscription_status, created_at, updated_at)
SELECT 
  id as user_id,
  'pro' as subscription_plan,
  'active' as subscription_status,
  NOW() as created_at,
  NOW() as updated_at
FROM auth.users
WHERE id NOT IN (SELECT user_id FROM public.subscriptions)
ON CONFLICT (user_id) 
DO UPDATE SET
  subscription_plan = 'pro',
  subscription_status = 'active',
  updated_at = NOW();

-- Option 2: Grant Pro to a specific user by email (replace with your email)
-- INSERT INTO public.subscriptions (user_id, subscription_plan, subscription_status, created_at, updated_at)
-- SELECT 
--   id as user_id,
--   'pro' as subscription_plan,
--   'active' as subscription_status,
--   NOW() as created_at,
--   NOW() as updated_at
-- FROM auth.users
-- WHERE email = 'your-email@example.com'
-- ON CONFLICT (user_id) 
-- DO UPDATE SET
--   subscription_plan = 'pro',
--   subscription_status = 'active',
--   updated_at = NOW();

-- Option 3: Update existing subscriptions to Pro
-- UPDATE public.subscriptions
-- SET 
--   subscription_plan = 'pro',
--   subscription_status = 'active',
--   updated_at = NOW()
-- WHERE subscription_plan != 'pro' OR subscription_status != 'active';
