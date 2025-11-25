# WorkAbroadly

Platform AI untuk membantu profesional Indonesia bekerja di luar negeri (Jepang & Korea Selatan).

## 🚀 Apa ini?

Aplikasi chat AI dengan 3 persona:
- **Clara** - Cultural Navigator (adaptasi budaya)
- **Sora** - Workplace Coach (karir & interview)
- **Arlo** - Life Admin (visa, housing, banking)

## 🛠️ Teknologi

### Backend
- **Express.js** + TypeScript
- **MongoDB** (database)
- **Google OAuth** (login)
- **JWT** (authentication)
- **OpenAI API** (AI chat)

### Frontend
- **Next.js 16** + React 19
- **Tailwind CSS** (styling)
- **Radix UI** (components)

## 📦 Instalasi

### 1. Clone Repository
```bash
git clone https://github.com/yourusername/workabroadly.git
cd workabroadly
```

### 2. Setup Backend
```bash
cd backend
npm install
cp .env.example .env
# Edit file .env, isi semua variable
npm run dev
```

Backend jalan di: http://localhost:3010

### 3. Setup Frontend
```bash
cd frontend_new
npm install
cp .env.example .env
# Edit file .env, isi semua variable
npm run dev
```

Frontend jalan di: http://localhost:3000

## ⚙️ Environment Variables

### Backend `.env`
```bash
PORT=3010
MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/workabroadly
JWT_SECRET=rahasia-panjang-minimal-32-karakter
FRONTEND_URL=http://localhost:3000

GOOGLE_CLIENT_ID=your-google-client-id
GOOGLE_CLIENT_SECRET=your-google-client-secret
GOOGLE_CALLBACK_URL=http://localhost:3010/auth/google/callback

OPENAI_API_KEY=your-openai-api-key
```

### Frontend `.env`
```bash
NEXT_PUBLIC_API_URL=http://localhost:3010
NEXT_PUBLIC_FRONTEND_URL=http://localhost:3000
NEXT_PUBLIC_GOOGLE_CLIENT_ID=your-google-client-id
```

## 🔑 Cara Dapat API Keys

### MongoDB
1. Buka https://www.mongodb.com/cloud/atlas
2. Buat akun & cluster gratis
3. Copy connection string

### Google OAuth
1. Buka https://console.cloud.google.com/
2. Create New Project
3. APIs & Services → Credentials
4. Create OAuth 2.0 Client ID
5. Authorized redirect URIs: `http://localhost:3010/auth/google/callback`

### OpenAI API
1. Buka https://platform.openai.com/
2. Create API Key
3. Copy key

## 📂 Struktur Folder

```
workabroadly/
├── backend/
│   ├── src/
│   │   ├── config/          # Database & Passport config
│   │   ├── models/          # MongoDB schemas
│   │   ├── routes/          # API endpoints
│   │   ├── controllers/     # Business logic
│   │   ├── middleware/      # JWT auth
│   │   └── server.ts        # Entry point
│   └── package.json
│
├── frontend_new/
│   ├── app/                 # Next.js pages
│   ├── components/          # React components
│   ├── contexts/            # Auth context
│   ├── lib/                 # Utilities
│   └── package.json
│
└── README.md
```

## 🧪 Testing

### Test Backend
```bash
# Health check
curl http://localhost:3010/health

# Expected: {"status":"ok","message":"WorkAbroadly API is running"}
```

### Test Frontend
```bash
# Buka browser
http://localhost:3000/login

# Login dengan Google
# Seharusnya redirect ke /home
```

## 🚀 Deployment

### Backend (Google Cloud Run)
```bash
cd backend
gcloud run deploy workabroadly-backend \
  --source . \
  --region asia-southeast1 \
  --allow-unauthenticated
```

### Frontend (Vercel)
```bash
cd frontend_new
vercel --prod
```

## 📝 API Endpoints

### Authentication
```
POST /auth/register       # Daftar akun baru
POST /auth/login          # Login email/password
GET  /auth/google         # Login Google
GET  /auth/me             # Get user saat ini
```

### Chat
```
POST   /api/chat          # Kirim pesan
GET    /api/chat/sessions # Get semua session
DELETE /api/chat/sessions/:id # Hapus session
```

### User
```
GET   /api/user/profile   # Get profile
GET   /api/user/credits   # Get kredit
PATCH /api/user/onboarding # Save onboarding
```

## 🐛 Troubleshooting

### Backend tidak jalan
- Cek MongoDB URI benar
- Cek semua env variables sudah diisi
- Lihat console untuk error

### Frontend tidak bisa konek backend
- Cek backend jalan di port 3010
- Cek `NEXT_PUBLIC_API_URL` benar
- Cek CORS di backend allow `http://localhost:3000`

### Login Google tidak jalan
- Cek Google Client ID & Secret benar
- Cek Authorized redirect URIs di Google Console
- Cek callback URL sama di backend & Google Console

## 📚 Dokumentasi Lengkap

Lihat folder `docs/` untuk dokumentasi interaktif:
- `architecture-overview.html` - Diagram arsitektur
- `build-guide.html` - Panduan step-by-step

## 📄 License

MIT

## 👤 Author

WorkAbroadly Team
# project-WorkAbroadly
# capstone-WorkAbroadly
