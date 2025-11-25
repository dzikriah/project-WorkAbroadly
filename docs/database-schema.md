# Database Schema - WorkAbroadly

## Overview
Database ini menggunakan **MongoDB** dengan **Mongoose ODM** untuk mengelola data aplikasi WorkAbroadly yang membantu pengguna mempersiapkan diri bekerja di luar negeri melalui AI chat, roleplay scenarios, dan vocabulary learning.

---

## Database Schema Diagram

### 1. User Collection

```
┌─────────────────────────────┬──────────────────────────┐
│          user               │      data type           │
├─────────────────────────────┼──────────────────────────┤
│ _id                         │ ObjectId (MongoDB)       │
│ googleId                    │ String (unique, sparse)  │
│ email                       │ String (required, unique)│
│ name                        │ String (required)        │
│ password                    │ String (hashed, optional)│
│ picture                     │ String (URL)             │
│ credits                     │ Number (default: 50)     │
│ tokens                      │ Number (default: 0)      │
│ planTier                    │ Enum: free/pro/premium   │
│ targetCountry               │ String                   │
│ careerGoals                 │ String                   │
│ experienceLevel             │ String                   │
│ isOnboarded                 │ Boolean (default: false) │
│ primaryInterest             │ String                   │
│ originCountry               │ String                   │
│ targetCulture               │ String                   │
│ employeeType                │ String                   │
│ educationLevel              │ String                   │
│ industry                    │ String                   │
│ occupation                  │ String                   │
│ yearsOfExperience           │ String                   │
│ hasCompletedOnboarding      │ Boolean (default: false) │
│ createdAt                   │ Date (auto)              │
│ updatedAt                   │ Date (auto)              │
└─────────────────────────────┴──────────────────────────┘
```

**Purpose:** Menyimpan informasi user accounts, profile, subscription, dan onboarding data

**Authentication Methods:** Google OAuth & Email/Password

---

### 2. ChatSession Collection

```
┌─────────────────────────────┬──────────────────────────┐
│       chat_session          │      data type           │
├─────────────────────────────┼──────────────────────────┤
│ _id                         │ ObjectId (MongoDB)       │
│ userId                      │ ObjectId (ref: User)     │
│ sessionId                   │ String (unique, indexed) │
│ title                       │ String                   │
│ persona                     │ Enum: clara/sora/arlo    │
│ messages                    │ Array (IMessage)         │
│   ├─ role                   │   - Enum: user/assistant │
│   ├─ content                │   - String (required)    │
│   ├─ timestamp              │   - Date                 │
│   └─ metadata               │   - Object (optional)    │
│       ├─ insight            │     - String             │
│       └─ hasInsight         │     - Boolean            │
│ conversationState           │ Object (IConversationState)│
│   ├─ step                   │   - Number (1-7)         │
│   ├─ selectedCulture        │   - String (id/ko/ja/en) │
│   ├─ selectedCategory       │   - String               │
│   ├─ selectedScenario       │   - String               │
│   ├─ selectedRole           │   - String               │
│   └─ isInRoleplay           │   - Boolean              │
│ createdAt                   │ Date (auto, indexed)     │
│ updatedAt                   │ Date (auto)              │
└─────────────────────────────┴──────────────────────────┘
```

**Purpose:** Menyimpan conversasi AI chat dengan 3 persona berbeda (Clara, Sora, Arlo)

**Indexes:**
- `sessionId` (unique)
- `userId` (ascending)
- Compound: `userId + createdAt` (descending)

**Features:**
- Dual-response system dengan cultural insights
- State management untuk Clara's guided roleplay menu
- Auto-generate title dari first message

---

### 3. Activity Collection

```
┌─────────────────────────────┬──────────────────────────┐
│         activity            │      data type           │
├─────────────────────────────┼──────────────────────────┤
│ _id                         │ ObjectId (MongoDB)       │
│ userId                      │ ObjectId (ref: User)     │
│ type                        │ Enum (indexed):          │
│                             │  - roleplay_started      │
│                             │  - roleplay_completed    │
│                             │  - chat_started          │
│                             │  - credit_purchased      │
│                             │  - credit_used           │
│                             │  - plan_upgraded         │
│ description                 │ String (required)        │
│ metadata                    │ Mixed (flexible object)  │
│   ├─ scenarioId             │   - String               │
│   ├─ sessionId              │   - String               │
│   ├─ creditsUsed            │   - Number               │
│   ├─ creditsPurchased       │   - Number               │
│   ├─ transactionId          │   - String               │
│   ├─ score                  │   - Number               │
│   └─ planTier               │   - String               │
│ createdAt                   │ Date (auto, indexed)     │
│ updatedAt                   │ Date (auto)              │
└─────────────────────────────┴──────────────────────────┘
```

**Purpose:** Audit trail dan analytics untuk user activities

**Indexes:**
- `userId` (ascending)
- Compound: `userId + createdAt` (descending)
- Compound: `userId + type + createdAt`

---

### 4. UserProgress Collection

```
┌─────────────────────────────┬──────────────────────────┐
│       user_progress         │      data type           │
├─────────────────────────────┼──────────────────────────┤
│ _id                         │ ObjectId (MongoDB)       │
│ userId                      │ String (User ID)         │
│ completedScenarios          │ Array of Strings         │
│ totalSessions               │ Number (default: 0)      │
│ totalTime                   │ Number (default: 0)      │
│ totalScore                  │ Number (default: 0)      │
│ vocabularyLearned           │ Number (default: 0)      │
│ recommendations             │ Array of Strings         │
│ lastUpdated                 │ Date                     │
└─────────────────────────────┴──────────────────────────┘
```

**Purpose:** Tracking user learning progress dan achievements

---

### 5. VocabularyItem Collection

```
┌─────────────────────────────┬──────────────────────────┐
│      vocabulary_item        │      data type           │
├─────────────────────────────┼──────────────────────────┤
│ _id                         │ ObjectId (MongoDB)       │
│ userId                      │ String (User ID)         │
│ word                        │ String (required)        │
│ meaning                     │ String (required)        │
│ language                    │ Enum: japanese/korean    │
│ example                     │ String (optional)        │
│ mastered                    │ Boolean (default: false) │
│ addedFrom                   │ String (source)          │
│ createdAt                   │ Date (auto)              │
└─────────────────────────────┴──────────────────────────┘
```

**Purpose:** Menyimpan vocabulary items untuk language learning

---

### 6. RoleplaySession Collection

```
┌─────────────────────────────┬──────────────────────────┐
│      roleplay_session       │      data type           │
├─────────────────────────────┼──────────────────────────┤
│ _id                         │ ObjectId (MongoDB)       │
│ userId                      │ String (User ID)         │
│ scenarioId                  │ String (Scenario ID)     │
│ answers                     │ Array (IUserAnswer)      │
│   ├─ stepId                 │   - Number               │
│   ├─ selectedOption         │   - String               │
│   ├─ score                  │   - Number               │
│   └─ feedback               │   - String (optional)    │
│ totalScore                  │ Number (default: 0)      │
│ completed                   │ Boolean (default: false) │
│ startedAt                   │ Date (auto)              │
│ endedAt                     │ Date (optional)          │
└─────────────────────────────┴──────────────────────────┘
```

**Purpose:** Tracking user responses dan scores during roleplay scenarios

---

### 7. RoleplayScenario Collection

```
┌─────────────────────────────┬──────────────────────────┐
│      roleplay_scenario      │      data type           │
├─────────────────────────────┼──────────────────────────┤
│ _id                         │ ObjectId (MongoDB)       │
│ title                       │ String (required)        │
│ description                 │ String (optional)        │
│ category                    │ Enum: interview/         │
│                             │       workplace/daily    │
│ language                    │ Enum: japanese/korean    │
│ difficulty                  │ Enum: beginner/          │
│                             │       intermediate/      │
│                             │       advanced           │
│ steps                       │ Array (IScenarioStep)    │
│   ├─ id                     │   - Number (required)    │
│   ├─ speaker                │   - Enum: assistant/user │
│   ├─ script                 │   - String (dialog)      │
│   └─ options                │   - Array (IScenarioOption)│
│       ├─ text               │     - String (required)  │
│       ├─ score              │     - Number (points)    │
│       ├─ feedback           │     - String (optional)  │
│       └─ nextStep           │     - Number (optional)  │
│ createdAt                   │ Date (auto)              │
└─────────────────────────────┴──────────────────────────┘
```

**Purpose:** Mendefinisikan interactive roleplay scenario content dan structure

---

### 8. Transaction Collection

```
┌─────────────────────────────┬──────────────────────────┐
│        transaction          │      data type           │
├─────────────────────────────┼──────────────────────────┤
│ _id                         │ ObjectId (MongoDB)       │
│ orderId                     │ String (unique)          │
│ userId                      │ String (User ID)         │
│ productId                   │ String (product name)    │
│ amount                      │ Number (IDR)             │
│ tokens                      │ Number (purchased)       │
│ status                      │ Enum: pending/           │
│                             │       settlement/        │
│                             │       expire/cancel/deny │
│ paymentType                 │ String (optional)        │
│ transactionId               │ String (Midtrans ID)     │
│ vaNumber                    │ String (optional)        │
│ createdAt                   │ Date (auto)              │
│ updatedAt                   │ Date (auto)              │
└─────────────────────────────┴──────────────────────────┘
```

**Purpose:** Tracking payment transactions dan credit/token purchases

**Payment Gateway:** Midtrans (Indonesian payment processor)

---

## Entity Relationships

```
User (1) ──────────── (*) ChatSession
  │
  ├────────────────── (*) Activity
  │
  ├────────────────── (1) UserProgress
  │
  ├────────────────── (*) VocabularyItem
  │
  ├────────────────── (*) RoleplaySession
  │
  └────────────────── (*) Transaction


RoleplayScenario (1) ── (*) RoleplaySession
                            (via scenarioId)
```

**Relationship Key:**
- `(1)` = One
- `(*)` = Many
- `ObjectId (ref: User)` = Hard reference (MongoDB ObjectId)
- `String (User ID)` = Soft reference (String ID)

---

## Summary Statistics

| Metric | Count |
|--------|-------|
| **Total Collections** | 8 |
| **Total Fields** | ~120+ |
| **Collections with ObjectId refs** | 2 (ChatSession, Activity) |
| **Collections with String refs** | 5 (UserProgress, VocabularyItem, RoleplaySession, Transaction) |
| **Enum-constrained fields** | 11 |
| **Indexed collections** | 2 (ChatSession, Activity) |
| **Collections with timestamps** | 4 (User, ChatSession, Activity, Transaction) |

---

## Database Technology Stack

- **Database:** MongoDB (NoSQL Document Database)
- **ODM Framework:** Mongoose (TypeScript)
- **Configuration Location:** `/backend/src/config/db.ts`
- **Models Location:** `/backend/src/models/`
- **Connection:** Environment variable `MONGO_URI`

---

## Key Features

### Authentication & Authorization
- Google OAuth integration
- Email/password authentication
- Bcrypt password hashing
- JWT token-based sessions

### Credits & Subscription System
- Free tier: 50 credits
- Pro/Premium tiers available
- Credit consumption tracking
- Token purchase system
- Midtrans payment integration

### AI Chat System
- 3 different AI personas (Clara, Sora, Arlo)
- Dual-response with cultural insights
- Conversation state management
- Guided roleplay menu system

### Learning & Progress Tracking
- Vocabulary learning (Japanese/Korean)
- Interactive roleplay scenarios
- Progress tracking with scores
- Activity audit trail
- Personalized recommendations

### Internationalization
- Support for multiple cultures (Indonesian, Korean, Japanese, English)
- Bilingual content (Japanese/Korean vocabulary)
- Cultural insights in chat responses

---

## Database Configuration

```typescript
// /backend/src/config/db.ts
export const connectDB = async () => {
  try {
    const conn = await mongoose.connect(process.env.MONGO_URI as string);
    console.log(`[MongoDB] Connected: ${conn.connection.host}`);
  } catch (error: any) {
    console.error("[MongoDB] Connection Error:", error.message);
    process.exit(1);
  }
};
```

**Environment Variables Required:**
- `MONGO_URI` - MongoDB connection string

---

## Indexes for Performance Optimization

### ChatSession Collection
```javascript
// Single field indexes
sessionId: unique index
userId: ascending index

// Compound indexes
{ userId: 1, createdAt: -1 }  // Most common query pattern
```

### Activity Collection
```javascript
// Single field indexes
userId: ascending index
type: ascending index

// Compound indexes
{ userId: 1, createdAt: -1 }     // User activity timeline
{ userId: 1, type: 1, createdAt: -1 }  // Filtered activity queries
```

### User Collection
```javascript
email: unique index
googleId: unique, sparse index (allows null for email/password users)
```

---

## Notes

1. **Soft References vs Hard References:**
   - ChatSession & Activity use ObjectId references (hard refs) for stronger consistency
   - Other collections use String IDs (soft refs) for flexibility

2. **Timestamps:**
   - Most user-facing collections have `createdAt` and `updatedAt`
   - Automatically managed by Mongoose

3. **Enum Constraints:**
   - Persona types, difficulty levels, categories are enum-constrained
   - Ensures data consistency at database level

4. **Password Security:**
   - Passwords are bcrypt-hashed
   - Password field is not selected by default in queries (`select: false`)

5. **Credit System:**
   - Minimum credit: 0 (cannot go negative)
   - Default credits: 50 for new users
   - Credits consumed for AI coaching & roleplay

6. **Sparse Indexes:**
   - `googleId` is sparse to allow null for non-Google users
   - Enables both OAuth and email/password authentication

---

## Generated on
**Date:** 2025-11-24
**Project:** WorkAbroadly - AI-Powered Career Coaching for Working Abroad
