# Sabit Hafizzi পোর্টফলিও: Firebase-এ নেওয়ার সম্পূর্ণ নির্দেশনা

এই প্যাকেজে ওয়েবসাইট, বর্ণমালা ফন্ট, সিগনেচার, ছবির গ্রাফিক, এডিট মোড এবং Firebase সেটআপের ফাইল আছে। Node.js LTS ইনস্টল করে Windows Terminal / PowerShell ব্যবহার করুন।

## এখন কী কাজ করে

- WhatsApp: https://wa.me/8801703203792
- Instagram: https://www.instagram.com/sabithafizzi7930/
- Pinterest: https://pin.it/3ILpkP5V0
- উপরের বাঁ পাশের সিগনেচারে পাঁচ সেকেন্ডের মধ্যে পাঁচবার ক্লিক করলে এডিট মোড খুলবে। কিবোর্ডে সিগনেচার ফোকাস করে পাঁচবার Enter চাপলেও হবে।
- লেখায় ক্লিক করে লেখা বদলান। ছবিতে ক্লিক করে ছবি বদলান। লিংকে ডাবল-ক্লিক করে URL বদলান।
- খসড়া সংরক্ষণ শুধু বর্তমান ব্রাউজারে থাকে। অন্যরা সেটি দেখবে না।
- আপডেট করা HTML বাটনে index.html ডাউনলোড হবে। প্যাকেজের dist/index.html বদলে আবার deploy করলে সেটি সবার জন্য হবে।
- Firebase সংযোগ ও অ্যাডমিন UID সেট করার পরে সবার জন্য প্রকাশ বাটন Firestore-এ পরিবর্তন সংরক্ষণ করবে। তখন লেখা/ছবি/লিংক বদলাতে প্রতিবার hosting deploy প্রয়োজন হবে না।
- ব্যাকআপ বাটনে JSON ডাউনলোড হয়; ব্যাকআপ আনুন দিয়ে আবার নেওয়া যায়।
- নতুন অংশ বা নতুন ফিচার তৈরি করা এই এডিটরের কাজ নয়; পেজে থাকা লেখা, ছবি এবং লিংক বদলানো যায়।
- সব ছবিসহ সংরক্ষিত কনটেন্ট 700 KB-এর নিচে রাখুন। খুব বড় হলে ছোট ছবি বা HTTPS ছবির লিংক দিন।

## 1. Firebase প্রকল্প তৈরি

1. https://console.firebase.google.com খুলে Google অ্যাকাউন্ট দিয়ে লগইন করুন।
2. Create a project দিয়ে নাম দিন Sabit Hafizzi Portfolio। Analytics প্রয়োজন না হলে বন্ধ রাখতে পারেন।
3. প্রকল্পের Project ID লিখে রাখুন। প্রদত্ত ID ফাঁকা না থাকলে অন্য ID বেছে নিতে হবে। Project name পোর্টফলিওর শিরোনাম বা custom domain নির্ধারণ করে না।
4. এই সাইটের জন্য Firebase Hosting ব্যবহার করুন। Firebase App Hosting নির্বাচন করার প্রয়োজন নেই।

## 2. কম্পিউটারে ফাইল প্রস্তুত ও প্রথম আপলোড

ZIP extract করুন। firebase.json যেখানে আছে সেই ফোল্ডারে Terminal খুলুন।

```powershell
npm install -g firebase-tools
firebase login
firebase use --add
```

শেষ কমান্ডে আপনার তৈরি প্রকল্প নির্বাচন করুন। Alias চাইলে default দিন। প্যাকেজে firebase.json প্রস্তুত আছে, তাই firebase init করে সেটি বদলানোর প্রয়োজন নেই।

```powershell
firebase deploy --only hosting
```

টার্মিনালে সফল ফলাফল ও Hosting URL দেখা যাবে। সাধারণত https://YOUR_PROJECT_ID.web.app ঠিকানায় সাইট পাওয়া যাবে। এটি একটি উদাহরণ, প্রকৃত URL কমান্ডের ফলাফল থেকে নিন।

## 3. Firebase-এ Google লগইন চালু

1. Firebase Console → Build → Authentication → Get started।
2. Sign-in method / Sign-in providers → Google → Enable। Support email দিন ও Save করুন।
3. Authentication → Settings → Authorized domains-এ আপনার প্রকৃত web.app domain রাখুন। Custom domain যোগ করার পরে সেটিও এখানে যোগ করুন।
4. Project settings → General → Your apps → Web (</>) দিয়ে web app register করুন।
5. দেখানো firebaseConfig থেকে apiKey, authDomain, projectId, appId কপি করুন।
6. dist/firebase-config.json-এ firebase অবজেক্টের চারটি মান বসান। এখন ownerUid ফাঁকা রাখুন। API key এখানে Firebase web configuration, service-account private key নয়। কোনো private key এই ফাইলে রাখবেন না।

উদাহরণ:

```json
{
  "firebase": {
    "apiKey": "FIREBASE_WEB_API_KEY",
    "authDomain": "YOUR_PROJECT_ID.firebaseapp.com",
    "projectId": "YOUR_PROJECT_ID",
    "appId": "YOUR_FIREBASE_APP_ID"
  },
  "ownerUid": ""
}
```

## 4. ডেটাবেস ও অ্যাডমিন নির্ধারণ

1. Build → Firestore Database → Create database। Standard edition/default database নির্বাচন করুন; production rules ব্যবহার করুন। অবস্থান নির্বাচন করে তৈরি করুন।
2. এই প্যাকেজের firestore.rules-এ UID placeholder আপাতত রেখে দিন। এতে সবাই পেজের public content পড়তে পারবে, কিন্তু কেউ প্রকাশ করতে পারবে না।
3. চালান:

```powershell
firebase deploy --only hosting,firestore:rules
```

4. সাইট খুলুন। সিগনেচারে পাঁচবার ক্লিক করে নিজের Google অ্যাকাউন্ট দিয়ে লগইন করুন। ownerUid তখন ফাঁকা থাকায় "এডিট অ্যাক্সেস নেই" দেখাবে। এটি এই একবারের সেটআপে স্বাভাবিক।
5. Firebase Console → Authentication → Users থেকে সদ্য লগইন করা আপনার অ্যাকাউন্টের UID কপি করুন। অন্য কারও UID নেবেন না।
6. dist/firebase-config.json-এর ownerUid-এ আপনার UID বসান।
7. firestore.rules-এর REPLACE_WITH_YOUR_ADMIN_UID-ও একই UID দিয়ে বদলান।
8. আবার চালান:

```powershell
firebase deploy --only hosting,firestore:rules
```

9. পেজ রিফ্রেশ করে সিগনেচারে পাঁচবার ক্লিক করুন। নিজের অনুমোদিত অ্যাকাউন্ট দিয়ে লগইন হলে এডিট করতে পারবেন।
10. সবার জন্য প্রকাশ চাপুন। সফল বার্তা আসার পর অন্য ব্রাউজারে সাইট খুলে যাচাই করুন।

পাঁচবার ক্লিক শুধু এডিট মোড খোলার শর্টকাট। প্রকাশের অনুমতি Google login এবং Firestore rules দিয়ে নিয়ন্ত্রিত। শুধু client-side ownerUid বদলালে প্রকাশের অধিকার পাওয়া যাবে না।

## 5. Sabuthafizzi.dev ডোমেইন যোগ

আপনার লেখা বানান Sabuthafizzi.dev। কেনার আগে বানান মিলিয়ে নিন; Sabithafizzi.dev চাইলে সেটি আলাদা ডোমেইন। এখানে কোনো ডোমেইনের availability বা দাম নিশ্চিত করা হয়নি।

- .dev custom domain আলাদা করে registrar থেকে কিনতে হয়। Firebase project-এর নাম দিলেই .dev পাওয়া যায় না। শূন্য খরচে প্রথমে Firebase-এর web.app subdomain ব্যবহার করতে পারেন, প্রযোজ্য free quota-এর মধ্যে।
- Firebase Console → Build → Hosting → Add custom domain।
- কেনা domain লিখুন। Firebase যে TXT record দেখাবে, registrar-এর DNS panel-এ হুবহু বসান।
- Verify শেষ হলে Firebase যে A/CNAME/অন্য প্রয়োজনীয় DNS record দেখাবে, সেগুলো হুবহু বসান। এখানে কোনো অনুমান করা IP দেওয়া হয়নি।
- শুধু Firebase নির্দেশিত conflicting record সরাবেন; ইমেইলের MX record অকারণে মুছবেন না।
- DNS verification ও SSL certificate প্রস্তুত হওয়া পর্যন্ত অপেক্ষা করুন। Firebase নির্দেশনা অনুযায়ী SSL provisioning 24 ঘণ্টা পর্যন্ত নিতে পারে।
- .dev-এ HTTPS বাধ্যতামূলক। Firebase Hosting-এর SSL প্রস্তুত হলে https://Sabuthafizzi.dev খুলুন।
- Authentication → Settings → Authorized domains-এ domain যোগ করুন।

## 6. পরেরবার আপডেট

Firebase editor সংযুক্ত হলে: পাঁচবার ক্লিক → নিজের Google login → লেখা/ছবি/লিংক বদলান → সবার জন্য প্রকাশ।

HTML দিয়ে আপডেট করলে: আপডেট করা HTML ডাউনলোড → dist/index.html বদলান → firebase deploy --only hosting।

নতুন HTML baseline deploy করার পর পুরনো Firestore content সেই পরিবর্তন ঢেকে রাখতে পারে। baseline থেকে শুরু করতে চাইলে Firebase Console-এ portfolio/main document প্রয়োজন বুঝে মুছুন এবং নিজের ব্রাউজারের পুরনো draft-ও পরিষ্কার করুন। আগে JSON ব্যাকআপ রাখুন।

## বর্তমান সীমা

Firebase-এর কোনো অ্যাকাউন্ট এই কাজের সময় সংযুক্ত ছিল না। তাই আপনার প্রকল্পে login, Firestore publish, domain mapping বা Firebase deploy করা হয়নি। কোড ও configuration প্রস্তুত আছে; উপরের setup সম্পন্ন করে live publish যাচাই করতে হবে। সাধারণ JS, draft save/cancel ও পাঁচবার ক্লিকের ট্রিগার পরীক্ষা করা হয়েছে।

## সরকারি নির্দেশনা

- https://firebase.google.com/docs/hosting/quickstart
- https://firebase.google.com/docs/hosting/custom-domain
- https://firebase.google.com/docs/auth/web/google-signin
- https://firebase.google.com/docs/web/alt-setup
- https://www.registry.google/domains/dev/
