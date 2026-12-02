SUMAYA'S DREAM — সেটআপ গাইড (বাংলা)
=====================================

এই প্যাকেজে আছে:
- index.html: কাস্টমার ওয়েবসাইট + Admin Dashboard
- config.js: Supabase সংযোগের জায়গা
- setup.sql: ডেটাবেজ ও নিরাপত্তা নিয়ম

গুরুত্বপূর্ণ:
এই ফাইলগুলো এখনো অনলাইনে প্রকাশিত নয়। নিচের সেটআপ শেষ হলে সাইট কাজ করবে।
Supabase/GitHub অ্যাকাউন্ট তৈরি করতে হবে। কোনো পাসওয়ার্ড কাউকে দেবেন না।
config.js-এ শুধু Supabase Project URL ও anon/public key বসাবেন; service_role key কখনো নয়।

ধাপ ১ — Supabase ফ্রি প্রজেক্ট
1. https://supabase.com এ গিয়ে নিজের অ্যাকাউন্ট খুলুন।
2. New project তৈরি করুন, একটি শক্তিশালী database password দিন এবং নিরাপদে রাখুন।
3. Project তৈরি হলে Project Settings > API (বা API Keys) থেকে Project URL এবং anon/public key কপি করুন।
4. config.js ফাইলে YOUR_SUPABASE_PROJECT_URL ও YOUR_SUPABASE_ANON_PUBLIC_KEY বদলে দিন।

ধাপ ২ — ডেটাবেজ তৈরি
1. Supabase-এর SQL Editor খুলুন।
2. setup.sql ফাইলের সম্পূর্ণ SQL কপি করে New query-তে পেস্ট করুন।
3. Run চাপুন।
4. Authentication > Providers-এ Email provider চালু রাখুন।

ধাপ ৩ — নিজের Admin অ্যাকাউন্ট
1. Supabase Dashboard > Authentication > Users থেকে Add user করুন।
2. নিজের email এবং নিজের পছন্দের password দিয়ে account তৈরি করুন।
3. SQL Editor-এ নিচের query-তে নিজের ইমেইল বসিয়ে Run করুন:

INSERT INTO public.admin_users(user_id)
SELECT id FROM auth.users WHERE email = 'YOUR-ADMIN-EMAIL';

এতে ওই account-টি Admin হবে। অন্য কাউকে Admin করতে হলে একইভাবে তার user ID যোগ করতে হবে।
Admin email/password কখনো ওয়েবসাইটের HTML-এ লিখবেন না।

ধাপ ৪ — ফ্রি হোস্টিং (GitHub Pages)
1. https://github.com এ account খুলুন।
2. New repository তৈরি করুন; নাম দিন sumayas-dream-shop।
3. index.html এবং config.js ফাইল repository-তে upload করুন।
4. Repository > Settings > Pages খুলুন।
5. Build and deployment-এ Deploy from a branch নির্বাচন করুন।
6. Branch: main এবং folder: / (root) নির্বাচন করে Save করুন।
7. কিছুক্ষণ পর GitHub Pages একটি public website link দেখাবে।

ধাপ ৫ — পরীক্ষা
1. ওয়েবসাইট খুলে একটি test product যোগ করতে Admin Login ব্যবহার করুন।
2. কাস্টমার হিসেবে একটি test order দিন।
3. Admin Dashboard-এ গিয়ে অর্ডার দেখা ও status পরিবর্তন করা যায় কি না পরীক্ষা করুন।
4. সব ঠিক থাকলে পেজের link দিয়ে Facebook Page/Ad-এ ব্যবহার করুন।

কীভাবে পণ্য যোগ করবেন:
1. ওয়েবসাইটের একেবারে নিচে Admin Login চাপুন।
2. নিজের Admin email/password দিয়ে লগইন করুন।
3. পণ্যের নাম, বর্ণনা, দাম ও ছবি নির্বাচন করুন।
4. পণ্য যোগ করুন চাপুন। পণ্য স্বয়ংক্রিয়ভাবে Customer Website-এ দেখা যাবে।

অর্ডার ম্যানেজ:
Admin Login > অর্ডার ম্যানেজমেন্ট-এ কাস্টমারের নাম, ফোন, ঠিকানা, পণ্য ও মোট টাকা দেখবেন।
Dropdown থেকে Pending / Confirmed / Shipped / Delivered / Cancelled বেছে আপডেট করুন।

ডেলিভারি চার্জ:
এই সাইটে আপাতত সারা বাংলাদেশে ফ্ল্যাট ৳১৩০ নির্ধারিত।

সতর্কতা:
- ফ্রি প্ল্যানের usage/storage সীমা থাকতে পারে; Supabase-এর বর্তমান free-plan limits দেখে নেবেন।
- কাস্টমারের নাম, ফোন ও ঠিকানা ব্যক্তিগত তথ্য। Admin password সুরক্ষিত রাখুন; অপ্রয়োজনে অর্ডার ডেটা শেয়ার করবেন না।
- GitHub Pages-এ config.js-এর anon key দেখা যাবে—এটি public client key। নিরাপত্তা RLS policy দিয়ে নিয়ন্ত্রিত। service_role/secret key কখনো প্রকাশ করবেন না।
- এই starter checkout-এ অনলাইন পেমেন্ট নেই; COD/ফোনে অর্ডার নিশ্চিত করার জন্য।
- পণ্যের ছবি ছোট/কমপ্রেসড রাখলে ফ্রি storage সীমা বাঁচবে।
