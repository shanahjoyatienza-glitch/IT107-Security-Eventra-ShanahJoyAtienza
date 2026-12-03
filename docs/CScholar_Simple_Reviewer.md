# CScholar Defense Reviewer — Simple English Version

**A CEIT thesis and capstone repository with two kinds of search**

This is the same information as the attached reviewer, but written in short,
everyday sentences. If a word sounds hard, look in section 5 — every important
word is explained there with an example.

> Important: this reviewer is based on the frozen build of **29 November 2026**.
> The acceptability survey was prepared but **not yet answered** by respondents,
> so we must not say it has results.

---

## 1. What is CScholar? (the 60-second story)

Imagine your college has many thesis and capstone PDFs.

Before CScholar, those PDFs were on shelves, in shared folders, or in group
chats. It was hard to know what studies existed, and even harder to find one by
topic.

**CScholar is like a smart library catalog for CEIT research.**

It does three jobs:

1. **Keeps one clean record for each study** — title, abstract, authors,
   adviser, year, program, status, and the PDF.
2. **Controls who can change things** — students only read, faculty can write
   drafts, admins can publish.
3. **Helps you find studies in two ways** — by exact words, or by meaning.

**One sentence to remember:**

> CScholar keeps CEIT research in one place, controls how it is published, and
> finds related studies by both exact words and meaning.

---

## 2. Why was it made?

There were **two big problems** and one extra problem.

### Problem 1 — No catalog

A student did not know what studies existed or where they were.

### Problem 2 — Exact-word search fails

Suppose a student types:

> "detecting cars on the road"

But the study is titled:

> "Vehicle Detection Using YOLO V5"

The words are different, but the meaning is the same. A normal search finds
nothing. CScholar's meaning search finds it.

### Problem 3 — No proper approval record

Before, drafts, approvals, and publishing were done by hand. There was no
clear record of **who approved what** or **when**. CScholar keeps that history.

**Short answer:** The problem was not storage. It was **description, finding,
and control**.

---

## 3. Who uses it?

| Who | What they can do | What they cannot do |
|---|---|---|
| **Student** | Search, read, save a study, see reading history, get related studies | See drafts; add or publish studies |
| **Faculty** | Create and edit their own drafts, attach PDFs, see advisees, view simple charts | Publish or archive; edit someone else's record |
| **Admin / library staff** | Review, approve, publish, archive, manage lists and users, see audit logs | Deactivate themselves; delete a published study without a recorded purge |

**Easy line:** Students **read**. Faculty **write drafts**. Admins **publish and
guard** the collection.

The rules are checked by the server. Hiding a button on the screen is **not**
enough.

---

## 4. How the two searches work

### 4.1 Keyword search = exact words

This is like looking for a name in a list.

- If you type `YOLO`, it finds records that contain the letters `YOLO`.
- It is fast and clear.
- It fails when you use different words that mean the same thing.
- It is good for exact names, like a person's name or a exact title.

### 4.2 Semantic search = meaning

Think of a **big map of meaning**.

- Every study is placed on the map based on what it is about.
- Your question is placed on the same map.
- The studies nearest to your question are the answers.

So "detecting cars on the road" lands near "Vehicle Detection Using YOLO V5",
even though the words are different.

### Simple example

| You type | Keyword search | Meaning search |
|---|---|---|
| `library` | Finds it | Finds it |
| `detecting cars on the road` | Misses | Finds it |
| `Vistal` (a person's name) | Finds it | Misses |

**Why both?** Because exact names are better with keyword search, and topic
questions are better with meaning search. The system keeps both.

### How meaning search is made (very simple)

1. Read the PDF text.
2. Cut it into small pieces (about 200 words each).
3. Turn each piece into a **list of 384 numbers** — like a "meaning fingerprint."
4. Store those numbers in the database.
5. When you search, turn your question into numbers too.
6. Find the pieces whose numbers point in the most similar direction.
7. Show the studies that own those pieces.

A score of **0.57** does **not** mean 57% correct. It only means the two
meaning-fingerprints point in a similar direction.

---

## 5. The meaning of every important word

| Word | Simple meaning | Everyday example |
|---|---|---|
| **Repository** | A neat, searchable place where studies are kept | A library catalog, not a pile of folders |
| **Metadata** | Information *about* the study | Title, author, year, abstract, PDF name |
| **Keyword search** | Finding by exact letters or words | Searching `YOLO` finds only `YOLO` |
| **Semantic search** | Finding by what you mean | `cars on the road` finds `Vehicle Detection` |
| **Embedding** | A list of numbers that stands for meaning | A "meaning fingerprint" made of 384 numbers |
| **Chunk** | A small piece of the PDF text | About 200 words from the paper |
| **Lead chunk** | The first piece, made from title + abstract | The short summary used to find similar studies |
| **Cosine similarity** | How much two meaning-fingerprints point the same way | 1 = same direction, 0 = unrelated |
| **pgvector** | A tool inside PostgreSQL that stores and compares meaning-fingerprints | The "map" where the fingerprints live |
| **HNSW** | A fast way to find nearby fingerprints | Like a map index that skips irrelevant places |
| **ef_search** | How wide the search looks | Set to 100 in CScholar |
| **Lifecycle** | The steps a study goes through | draft → approved → published → archived |
| **RBAC** | Rules that say what each role may do | Student reads, faculty drafts, admin publishes |
| **Audit trail** | A diary of important actions | "Admin Ana published this on Nov 29 at 10:05" |
| **Hit@3** | Out of 10 questions, how many had the right study in the first 3 answers | Semantic: 9/10, keyword: 6/10 |
| **MRR** | A score that rewards putting the right answer higher | Rank 1 = 1.0, rank 2 = 0.5, rank 3 = 0.33 |
| **Retained record** | A study that was published once, so it cannot be deleted casually | Like a book that already has a library number |
| **Purge** | A special, recorded permanent delete | Done only with an audit note |
| **OCR** | Reading text from a scanned image | Used when a PDF has no selectable text |
| **JWT** | A login pass that proves who you are | Like a timed ID card, valid 24 hours |
| **bcrypt** | A way to store passwords safely | The real password is never saved |

---

## 6. What happens to a study

Every new study starts as a **draft**.

```
draft → approved → published → archived
```

- **Draft** = written but not public.
- **Approved** = checked and accepted.
- **Published** = students can see and search it.
- **Archived** = kept but not shown as current.

Only an **admin** can publish. If two admins try to approve the same draft at
the same time, only one succeeds. The system returns a conflict instead of
letting both win.

Every decision is written down in the review history and the audit log.

---

## 7. The important numbers (in plain words)

| Number | What it means |
|---|---|
| **19** | Published capstone records in the pilot |
| **462** | Small text pieces made from those PDFs |
| **21** | Database tables: 18 for the library, 3 for operations |
| **26** | Links between tables |
| **75** | API operations (ways the app talks to the server) |
| **594** | Tests that pass, spread over 55 test files |
| **9/10** | Meaning search put the right study in the top 3 for 9 of 10 questions |
| **6/10** | Keyword search did that for only 6 of 10 |
| **0.85 vs 0.60** | MRR score: meaning search ranks the right answer higher |
| **32 ms vs 10 ms** | Meaning search is slower, but still very fast |
| **0.35** | Minimum similarity before a study is called "related" |

**Ten to memorize:** 19 records · 462 chunks · 21 tables · 26 links · 75
operations · 594 tests · 9/10 vs 6/10 · 0.85 vs 0.60 · 32 ms vs 10 ms · 0.35.

---

## 8. Say this, not that

| Do **not** say | Say instead |
|---|---|
| "It is 99% accurate" | "In 10 test questions, meaning search found the right study in the top 3 nine times" |
| "The AI understands" | "It compares meaning-fingerprints and ranks the nearest studies" |
| "It is ChatGPT for theses" | "It uses sentence embeddings and pgvector, not a chatbot" |
| "It learns your interests" | "It uses your last viewed or saved study as the starting point" |
| "Students can upload" | "Faculty and admins create; students only read" |
| "Adding a study publishes it" | "It saves a draft; an admin approves and publishes" |
| "Production-ready" | "A pilot with 19 records, deployed on free-tier services" |
| "All CEIT studies" | "19 complete records with PDFs and metadata, growing" |

---

## 9. Short demo order

Keep it under five minutes.

1. Student logs in.
2. Search with a topic question that keyword search would miss.
3. Open the study and its PDF.
4. Save the study.
5. Show related research.
6. Switch to admin.
7. Move a draft to published.
8. Show the review row and audit row.

If the live site fails, use the preflight evidence (11/11 passing) and explain
what the endpoint should return. Do not improvise.

---

## 10. The most honest answer

> We tested 10 questions on 19 records. Meaning search put the expected study
> in the top three 9 times; keyword search did it 6 times. This shows the method
> works and the direction is real. It does **not** prove accuracy for a large
> production collection. The acceptability survey is prepared but has no results
> yet.

**Last reminder:** A short, exact answer with a measured number and a clear
limitation is stronger than a big claim.
