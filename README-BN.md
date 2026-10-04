# Sabit Hafizzi Portfolio · GitHub Source

সম্পূর্ণ পোর্টফোলিও, তিনটি প্রজেক্ট, তিনটি landing page, isolated Shifa demo, আসল অ্যাপের মতো CashOut demo, ছবি, Bornomala font, signature, দুইটি APK এবং download/review backend এই প্যাকেজে আছে।

## GitHub-এ আপলোড
1. ZIP Extract করুন।
2. একটি নতুন GitHub repository তৈরি করুন।
3. Sabit-Portfolio-GitHub ফোল্ডারের **ভেতরের ফাইলগুলো** repository root-এ আপলোড করুন। ZIP ফাইল নিজে আপলোড করলে সাইট চালু হবে না।
4. node_modules আপলোড করবেন না। .gitignore দেওয়া আছে।

## Vercel-এ ওয়েবসাইট প্রকাশ
Vercel → Add New Project → GitHub repository Import → Deploy।
Framework: Other · Build Command: npm run build · Output Directory: dist/client
vercel.json-এ এগুলো দেওয়া আছে।

এই পথে পোর্টফোলিও, landing pages, demo, gallery এবং APK download কাজ করবে। **বর্তমান /api/apps API Cloudflare Worker/D1-এর জন্য লেখা, তাই Vercel static deployment-এ review publish ও download count কাজ করবে না।** এদের জন্য নিচের Cloudflare deployment ব্যবহার করুন অথবা backend আলাদাভাবে port করুন। ডাউনলোড কাউন্টার না চললেও APK download fallback আছে।

## সব ফিচারসহ Cloudflare Workers + D1
Node.js এবং Cloudflare account প্রয়োজন। repository root-এ terminal খুলুন:

```sh
npm ci
npm run build
npx wrangler login
npx wrangler d1 create sabit-portfolio-db
```
শেষ কমান্ডের database_id কপি করে root wrangler.jsonc-এর REPLACE_WITH_YOUR_D1_DATABASE_ID বদলান। তারপর:

```sh
npx wrangler d1 migrations apply DB --remote
npx wrangler deploy
```
এতে website, APK, review API এবং counters একই domain-এ চলবে। GitHub auto deployment চাইলে Cloudflare Workers-এর Git integration-এ repository যুক্ত করুন; build npm run build, deploy npx wrangler deploy রাখুন। প্রথমবার migrations apply করতে হবে।

## কোন ফাইল কোথায়
- dist/index.html: মূল portfolio।
- dist/agent-cashflow.html: Agent CashFlow landing page।
- dist/kashout-calculator.html: CashOut Calculator landing page।
- dist/kashout-demo.html: গোল বাটনওয়ালা আসল অ্যাপের মতো demo।
- dist/shifa-management.html: Shifa landing page।
- dist/shifa-demo.html: সম্পূর্ণ আলাদা sample-data demo। বাস্তব Shifa app-এর সঙ্গে যোগাযোগ করে না।
- dist/downloads/: দুইটি APK।
- worker/index.js: review/download API।
- drizzle/: database schema migrations।
- styles/: Tailwind source; compiled CSS dist-এ অন্তর্ভুক্ত।

## পরিবর্তন ও পুনঃপ্রকাশ
সব HTML/CSS/JS ও ছবি dist-এর মূল ফাইলগুলোতে বদলান। dist/client generated output। npm run build দিয়ে আবার তৈরি হবে।
CashOut APK বদলাতে dist/downloads/cashout-calculator.apk বদলান, অথবা dist/kashout.js-এর APK_DOWNLOAD_URL বদলান। Build এই URL backend-এও বসায়।
Tailwind class বদলালে:
```sh
npx tailwindcss -i styles/kashout-tailwind.css -o dist/kashout-tailwind.css --minify
npx tailwindcss -i styles/kashout-demo-tailwind.css -o dist/kashout-demo-tailwind.css --minify
npm run build
```
তারপর GitHub commit করুন। hosting git integration থাকলে নতুন সংস্করণ প্রকাশ হবে।

## ডেটা ও এডিটর
লাইভ সাইটের বর্তমান database rows, reviews, email ও নতুন download events ZIP-এ নেই। নতুন D1 database শুরুতে খালি থাকবে। Agent-এর আপনার জানানো আগের ৮৫টি সরাসরি বিতরণ baseline কোডে রাখা আছে।
সাইনে পাঁচবার ক্লিকের editor-এ স্থানীয় draft, নতুন লেখা ও typography আছে। Online Admin login/public publish এখনো যুক্ত করা হয়নি। Firebase configuration/rules ঐচ্ছিক পুরনো setup file হিসেবে আছে; কোনো account সংযুক্ত নেই। স্থানীয় draft অন্যদের দেখাবে না। সবার জন্য বদলাতে source update করে deploy করুন।

## সরকারি নির্দেশনা
https://vercel.com/docs/project-configuration/vercel-json
https://developers.cloudflare.com/workers/wrangler/configuration/
https://developers.cloudflare.com/workers/wrangler/commands/d1/
