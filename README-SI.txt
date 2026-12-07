MELEFISENT STUDIO V2.0 – ආරම්භක ව්‍යාපෘතිය

මෙහි අඩංගු වන්නේ:
- Magazine-style customer website (mobile responsive)
- Page navigation සහ swipe interaction
- Supabase සම්බන්ධ කළ හැකි public content / portfolio
- Private owner login dashboard
- Supabase SQL schema සහ security policies

වැදගත්:
මෙය deploy කළ සම්පූර්ණ live website එකක් නොවේ. Hosting සහ database accounts ඔබගේම නමින් සාදා සම්බන්ධ කළ යුතු starter project එකකි. Free plans වල සීමා/නීති වෙනස් විය හැක.

පියවර 1 – Supabase project එකක් සාදන්න
1. https://supabase.com වෙත ගොස් Free account එකක් සාදන්න.
2. New project එකක් සාදන්න.
3. Project Settings > API වෙතින් Project URL සහ anon/public key ලබාගන්න.
4. මෙම folder එකේ config.example.js පිටපත් කර config.js ලෙස නම් කරන්න.
5. config.js තුළ URL සහ anon key දමන්න. service_role key එක කිසිවිටෙක browser code තුළ නොදමන්න.

පියවර 2 – Database එක සකසන්න
1. Supabase Dashboard > SQL Editor > New query.
2. schema.sql ගොනුවේ සියලු SQL paste කර Run කරන්න.
3. Authentication > Users වෙතින් ඔබගේම user account එකක් සාදන්න.
4. එම user එකේ UUID එක copy කරන්න.
5. SQL Editor එකේ පහත query එක ඔබගේ UUID එක යොදා run කරන්න:
   insert into public.admin_users(user_id) values ('YOUR-USER-UUID');
මෙම පියවරෙන් පසුව එම account එකට පමණක් admin dashboard access ලැබේ.
Admin URL එක සඟවා තැබීම පමණක් ආරක්ෂාවක් නොවේ; database policies තමයි access පාලනය කරන්නේ.

පියවර 3 – Local preview
- index.html, admin.html, styles.css, app.js, admin.js, config.js එකම folder එකේ තබන්න.
- Local web server එකකින් හෝ hosting preview එකකින් විවෘත කරන්න.
- file:// ලෙස විවෘත කිරීම වෙනුවට local server භාවිත කිරීම වඩා සුදුසුය.

පියවර 4 – Free hosting
1. Cloudflare account එකක් සාදා Pages වෙත යන්න.
2. මෙම project folder එක GitHub repository එකකට push කරන්න.
3. Cloudflare Pages තුළ repository එක connect කර deploy කරන්න.
4. Build command හිස්ව තබා output directory ලෙස project root එක තෝරන්න.
5. config.js එක deploy වන files අතර තිබෙන බව තහවුරු කරන්න. (මෙහි ඇත්තේ public anon key පමණක් විය යුතුය.)

වෙනස්කම්:
- Cover සහ typography: styles.css
- Main page text: Admin dashboard
- Portfolio images: Admin dashboard > Add portfolio image
- Theme colors: styles.css හි :root variables
  --bg, --paper, --ink, --accent

දැනට සීමා:
- Online payments ඇතුළත් කර නැත.
- Customer order submission / order management තවම ඇතුළත් කර නැත.
- Visual theme editor තවම නැත; CSS variables හරහා theme වෙනස් කළ හැක.
- Cover/portrait upload editor සහ page builder ඉදිරි අදියරේ එක් කළ යුතුය.
- Portfolio images public bucket එකේ public URLs භාවිත කරයි.
- Free hosting/storage/database quotas අදාළ වේ.

ආරක්ෂාව:
- Supabase service_role secret key කිසිවිටෙක client-side config.js තුළ දමන්න එපා.
- ඔබගේ Supabase owner login password වෙනත් කිසිවෙකුට නොදෙන්න.
- SQL policies වෙනස් කිරීමට පෙර backup එකක් තබාගන්න.
