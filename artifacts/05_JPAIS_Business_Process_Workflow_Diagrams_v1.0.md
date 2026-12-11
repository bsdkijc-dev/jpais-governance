# JPAIS Business Process Workflow Diagrams v1.0

**Document ID:** JPAIS-GOV-WFD-001  
**Version:** 1.0  
**Status:** `APPROVED` (Disahkan Pimpinan JPAIS melalui GATE 3 & GATE 4 — 11 Desember 2026)  
**Date:** 11 Desember 2026  

Dokumen ini menyajikan diagram alur kerja (*workflow diagrams*) utama ekosistem **Judicial Policy and AI System (JPAIS)** menggunakan notasi Mermaid yang dapat dirender langsung di GitHub, Canvas, maupun dokumentasi internal.

---

## 1. Arsitektur Organisasi Fungsional JPAIS (10 Divisi & Kendali Pimpinan)

```mermaid
flowchart TD
    L["Pimpinan JPAIS / Human-in-Command (GATE 1-6)"]
    
    subgraph SG["Tata Kelola Strategis & Pengawasan Independen"]
        D01["D01: Strategic Planning & Institutional Development"]
        D10["D10: Monitoring, Evaluation, Risk & Internal Audit"]
    end

    subgraph CORE["Operasional Inti: Riset, Data & Rekayasa AI"]
        D07["D07: Research, Policy & Evaluation"]
        D06["D06: Data Governance & Knowledge Management"]
        D05["D05: Technology, AI & Infrastructure Engineering"]
    end

    subgraph SUP["Dukungan Program, Keuangan, Kepatuhan & Kemitraan"]
        D02["D02: Programme & Project Management"]
        D03["D03: Finance, Budgeting & Resource Management"]
        D04["D04: Legal, Ethics & Regulatory Compliance"]
        D08["D08: Operations, Procurement & Administration"]
        D09["D09: Partnership, Funding & Business Development"]
    end

    L --> D01
    L --> D10
    D01 --> D02
    D02 --> D03
    D02 --> D04
    D02 --> D05
    D02 --> D06
    D02 --> D07
    D03 --> D08
    D09 --> D02
    D04 -. "Kepatuhan & Etika AI" .-> D05
    D04 -. "Perlindungan Data & HKI" .-> D06
    D10 -. "Audit Independen & Risiko" .-> D02
    D10 -. "Audit Kepatuhan & Keuangan" .-> D03
```

---

## 2. Rantai Nilai Terpadu Antar-Domain Proses (Domain A–J)

```mermaid
flowchart LR
    A["Domain A: Strategic Management (A01-A05)"] --> B["Domain B: Programme & Project (B01-B09)"]
    B --> C["Domain C: Finance & Resource (C01-C10)"]
    B --> D["Domain D: Legal & Compliance (D01-D08)"]
    C --> H["Domain H: Operations & Procurement (H01-H08)"]
    D --> F["Domain F: Data Governance (F01-F10)"]
    F --> E["Domain E: Technology & AI Eng (E01-E10)"]
    F --> G["Domain G: Research & Policy (G01-G10)"]
    E --> G
    I["Domain I: Partnerships & Funding (I01-I08)"] --> B
    I --> C
    G --> J["Domain J: Monitoring, Eval & Audit (J01-J10)"]
    H --> J
    J --> A
```

---

## 3. Alur Persetujuan Program, Anggaran & Kepatuhan (B01–B03, C02–C07, D02–D07)

```mermaid
flowchart TD
    Start(["Pemicu: Kebutuhan Strategis / Rencana Kerja Tahunan"]) --> B01["B01: Pengajuan Proposal Program (D02)"]
    B01 --> A03{"A03: Penilaian Prioritas Strategis (D01)"}
    A03 -- "Tidak Selaras" --> Reject1["Ditolak / Ditunda dengan Catatan"]
    A03 -- "Selaras" --> C02["C02-C04: Pengajuan, Justifikasi & Verifikasi Anggaran (D03)"]
    C02 --> ZeroCost{"Prinsip Zero-Additional-Cost?"}
    ZeroCost -- "Biaya Baru Diperlukan" --> C07["C07: Otorisasi Pengeluaran oleh Pimpinan Manusia"]
    ZeroCost -- "Nol Biaya Tambahan (Open-Source/Lokal)" --> D02["D02-D07: Penilaian Hukum, Lisensi, Data & Etika AI (D04)"]
    C07 -- "Disetujui" --> D02
    C07 -- "Ditolak" --> Reject2["Revisi Proposal / Batalkan"]
    D02 -- "Lulus Kepatuhan" --> B03["B03: Persetujuan Project Charter oleh Pimpinan (GATE)"]
    D02 -- "Risiko Tinggi / Pelanggaran" --> Escalate["Eskalasi ke D04 & D10 + Pimpinan"]
    B03 --> Exec["B06: Eksekusi Proyek Terkendali"]
```

---

## 4. Alur Tata Kelola Data, Rekayasa AI & Rilis Terkendali (F01–F10 & E01–E10)

```mermaid
flowchart TD
    F01["F01: Identifikasi Sumber Data Resmi / Sintetis (D06)"] --> F02["F02: Otorisasi Akuisisi Data (D06 + D04)"]
    F02 --> F03["F03: Klasifikasi Data P1-P5 / S0_SYNTHETIC (D06)"]
    F03 --> F04["F04-F06: Kualitas, Metadata & Provenance 10-Field (D06)"]
    F04 --> F07["F07-F08: Pemrosesan & Validasi Dataset (D06 + D05)"]
    F08 --> GateData{"F09: Review Publikasi & Privasi (D06 + D04)"}
    GateData -- "P3-P5 Terbatas" --> LocalVault["Simpan Lokal Terenkripsi (127.0.0.1 / GEEKOM A8)"]
    GateData -- "P1/P2/S0 Disetujui Manusia" --> Pub["Publikasi Terkendali (GitHub / Kaggle)"]
    
    F08 --> E04["E04-E06: Pengembangan Software, Agen AI & DB (D05)"]
    E04 --> E08["E08: Pengujian Teknis & Evaluasi AI (D05 + D07)"]
    E08 --> E09{"E09: Otorisasi Deployment oleh Pimpinan Manusia"}
    E09 -- "Disetujui" --> Prod["Rilis Lokal / Terkendali & Pemantauan E10"]
    E09 -- "Gagal Uji / Risiko AI" --> Rework["Perbaikan & Evaluasi Ulang"]
```

---

## 5. Alur Riset Kebijakan, Audit Independen & Perbaikan Berkelanjutan (G01–G10 & J01–J10)

```mermaid
flowchart LR
    G01["G01-G03: Agenda, Proposal & Metodologi Riset (D07)"] --> G05["G05-G07: Pelaksanaan Riset, Verifikasi Bukti & Analisis Kebijakan (D07)"]
    G05 --> G08["G08: Evaluasi AI / Benchmark (D07 + D05)"]
    G08 --> G09["G09: Penjaminan Mutu Riset & Peer Review (D07 + D04)"]
    G09 --> G10["G10: Publikasi Riset Disetujui Pimpinan (D07 + D06)"]
    
    G10 --> J02["J02-J05: Pemantauan Program, Kepatuhan & Uji Pengendalian Internal (D10)"]
    J02 --> J07{"J07: Temuan / Deviasi?"}
    J07 -- "Ya" --> CAPA["Tindakan Korektif & Eskalasi (D10 -> Pemilik Proses)"]
    J07 -- "Tidak" --> J08["J08: Verifikasi Audit Trail (D10)"]
    CAPA --> J09["J09-J10: Lessons Learned & Peningkatan Kelembagaan (D10 + D01)"]
    J08 --> J09
```

---

## 6. Mekanisme Enam Gerbang Persetujuan Manusia (*Human Approval Gates*)

```mermaid
flowchart LR
    G1["GATE 1: Struktur Organisasi"] --> G2["GATE 2: Mandat 10 Divisi"]
    G2 --> G3["GATE 3: Katalog 88 Proses Bisnis"]
    G3 --> G4["GATE 4: Matriks RACI & Kewenangan"]
    G4 --> G5["GATE 5: Pengesahan Paket Dokumen v1.0"]
    G5 --> G6["GATE 6: Otorisasi Implementasi Digital"]
```
