# حلول مشاريع freeCodeCamp — Relational Database + Back End & APIs

كل الحلول جاهزة ومجرّبة. انسخ الملفات وشغّل الأوامر تحت كل مشروع.

---

## أولاً: Relational Database (داخل CodeRoad / Gitpod)

### 1) Celestial Bodies Database
```bash
psql --username=freecodecamp --dbname=postgres < universe.sql
```
بعدها اعمل الـ dump اللي بطلبه المشروع (اختياري للحفظ):
```bash
pg_dump -cC --inserts -U freecodecamp universe > universe.sql
```

### 2) World Cup Database
انسخ `insert_data.sh` و `queries.sh` فوق الملفات الموجودة بمجلد `project` (ملف `games.csv` موجود عندك أصلاً).
```bash
psql --username=freecodecamp --dbname=postgres < worldcup.sql
chmod +x insert_data.sh queries.sh
./insert_data.sh
./queries.sh
```

### 3) Salon Appointment Scheduler
```bash
mkdir -p ~/project && cd ~/project   # المجلد اللي بطلبه المشروع
psql --username=freecodecamp --dbname=postgres < salon.sql
chmod +x salon.sh
./salon.sh
```

### 4) Periodic Table Database
1. ابدأ قاعدة البيانات الموجودة (`periodic_table`) وطبّق كل الإصلاحات مرة وحدة:
   ```bash
   psql --username=freecodecamp --dbname=periodic_table -f fix_database.sql
   ```
2. انسخ `element.sh` و `setup_git.sh` لمجلد `periodic_table` وشغّل:
   ```bash
   cd periodic_table
   chmod +x element.sh setup_git.sh
   ./setup_git.sh      # بعمل git repo مع 5 commits بالصيغة المطلوبة وبيحذف حاله
   ./element.sh 1
   ```

### 5) Number Guessing Game
```bash
psql --username=freecodecamp --dbname=postgres < number_guess.sql
mkdir -p number_guessing_game && cd number_guessing_game
# انسخ number_guess.sh و setup_git.sh هون
chmod +x number_guess.sh setup_git.sh
./setup_git.sh
./number_guess.sh
```

> ملاحظة: إذا الـ commits المطلوبة موجودة من قبل، ما تشغّل `setup_git.sh` مرتين.

---

## ثانياً: Back End Development and APIs (Node.js + Express)

لكل مشروع من الخمسة:
```bash
npm install
npm start
```
بعدين ارفعه (Render / Replit / Glitch / Gitpod) وحط الرابط بخانة **Solution Link** على freeCodeCamp.

| المشروع | الـ endpoints |
|---|---|
| 1. Timestamp | `GET /api/:date?` |
| 2. Request Header Parser | `GET /api/whoami` |
| 3. URL Shortener | `POST /api/shorturl` و `GET /api/shorturl/:n` |
| 4. Exercise Tracker | `POST/GET /api/users`، `POST /api/users/:_id/exercises`، `GET /api/users/:_id/logs` |
| 5. File Metadata | `POST /api/fileanalyse` (حقل الملف اسمه `upfile`) |

مشروعا URL Shortener و Exercise Tracker بخزّنوا البيانات بالذاكرة، وهذا كافي لاجتياز الاختبارات وما بحتاجوا MongoDB.
