# Bibliography & Citation Verification Audit (`audit/CITATION_AUDIT.md`)

**Date:** 2026-12-10  
**Target File:** `paper/references.bib` (`35` entries, `0` unverified entries)  
**Verification Sources:** Live arXiv Atom API (`https://export.arxiv.org/api/query`), Live CrossRef REST API (`https://api.crossref.org/works/<doi>`), and primary journal archival record (JETP / ZhETF for Gertsenshtein 1962).

---

## 1. Summary of Corrections Caught Against Prior Drafts

1. **Author Misattribution Fixed (`arXiv:2401.05524`):** Prior `paper/paper.md` (line 137) cited `arXiv:2401.05524` as `"C. de Rham et al."`. Live arXiv & CrossRef lookup established that `arXiv:2401.05524` is in fact **Scott Melville**, *"Causality and quasi-normal modes in the GREFT"*, *Eur. Phys. J. Plus* **139**, 725 (2024), DOI `10.1140/epjp/s13360-024-05520-5`. Corrected to key `Melville2024`.
2. **Diacritic & Metadata Fixes on Original 7 Entries (`paper/references.bib`):**
   - `dRFZ2020`: Corrected author first-name spelling from `J{\'e}r{\'e}my` to **`J{\'e}r{\'e}mie`** (CrossRef & arXiv confirmed `Jérémie Francfort`); added `number = {2}`, `doi = {10.1103/PhysRevD.102.024079}`, and `primaryClass = {hep-th}`.
   - `CEMZ2014`: Corrected author diacritic `Xian` $\to$ `Xi{\'a}n` (CrossRef confirmed `Xián O. Camanho`); added `doi = {10.1007/JHEP02(2016)020}` and `primaryClass = {hep-th}`.
   - `ABDT2020`: Added missing serial comma in title (`deflection angle, and time delay`) matching CrossRef published record; added `number = {4}`, `doi = {10.1103/PhysRevD.102.046014}`, and `primaryClass = {hep-th}`.
   - `dRTZ2022`: Added `number = {13}`, `doi = {10.1103/PhysRevLett.128.131102}`, and `primaryClass = {gr-qc}`.
   - `Cano2019`: Added `doi = {10.1007/JHEP05(2019)189}` and `primaryClass = {gr-qc}`.
   - `CaronHuot2022`: Added `doi = {10.1007/JHEP05(2023)122}` and `primaryClass = {hep-th}`.
   - `AHLR2021`: Added `doi = {10.1007/JHEP03(2022)083}` and `primaryClass = {hep-th}`.
3. **Transition from Hand-Coded `thebibliography` to Audited BibTeX (`natbib` + `unsrtnat`):** Prior `paper/main.tex` embedded 7 hand-typed `\bibitem` entries and never invoked `references.bib`. The upgraded manuscript uses `\bibliography{references}` with `natbib` (`\bibliographystyle{unsrtnat}`) covering all 35 live-verified entries.

---

## 2. Entry-by-Entry Verification Table (`35 / 35` Verified)

| # | BibTeX Key | Authors & Year | Venue / Vol. / Page | Identifier(s) | Verification Source |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | `AMNV2007` | N. Arkani-Hamed, L. Motl, A. Nicolis, C. Vafa (2007) | JHEP **06**, 060 | `hep-th/0601001` · `10.1088/1126-6708/2007/06/060` | arXiv API + CrossRef |
| 2 | `Adams2006` | A. Adams, N. Arkani-Hamed, S. Dubovsky, A. Nicolis, R. Rattazzi (2006) | JHEP **10**, 014 | `hep-th/0602178` · `10.1088/1126-6708/2006/10/014` | arXiv API + CrossRef |
| 3 | `KMP2007` | Y. Kats, L. Motl, M. Padi (2007) | JHEP **12**, 068 | `hep-th/0606100` · `10.1088/1126-6708/2007/12/068` | arXiv API + CrossRef |
| 4 | `CLR2018` | C. Cheung, J. Liu, G. N. Remmen (2018) | JHEP **10**, 004 | `1801.08546` · `10.1007/JHEP10(2018)004` | arXiv API + CrossRef |
| 5 | `Andriolo2018` | S. Andriolo, D. Junghans, T. Noumi, G. Shiu (2018) | Fortsch. Phys. **66**, 1800020 | `1802.04287` · `10.1002/prop.201800020` | arXiv API + CrossRef |
| 6 | `HNS2019` | Y. Hamada, T. Noumi, G. Shiu (2019) | Phys. Rev. Lett. **123**, 051601 | `1810.03637` · `10.1103/PhysRevLett.123.051601` | arXiv API + CrossRef |
| 7 | `ReallSantos2019` | H. S. Reall, J. E. Santos (2019) | JHEP **04**, 021 | `1901.11535` · `10.1007/JHEP04(2019)021` | arXiv API + CrossRef |
| 8 | `BLS2019` | B. Bellazzini, M. Lewandowski, J. Serra (2019) | Phys. Rev. Lett. **123**, 251103 | `1902.03250` · `10.1103/PhysRevLett.123.251103` | arXiv API + CrossRef |
| 9 | `CLR2019` | C. Cheung, J. Liu, G. N. Remmen (2019) | Phys. Rev. D **100**, 046003 | `1903.09156` · `10.1103/PhysRevD.100.046003` | arXiv API + CrossRef |
| 10 | `Loges2020` | G. J. Loges, T. Noumi, G. Shiu (2020) | Phys. Rev. D **102**, 046010 | `1909.01352` · `10.1103/PhysRevD.102.046010` | arXiv API + CrossRef |
| 11 | `AHLR2021` | N. Arkani-Hamed, Y.-t. Huang, J.-Y. Liu, G. N. Remmen (2022) | JHEP **03**, 083 | `2109.13937` · `10.1007/JHEP03(2022)083` | arXiv API + CrossRef |
| 12 | `HMRV2022` | J. Henriksson, B. McPeak, F. Russo, A. Vichi (2022) | JHEP **08**, 184 | `2203.08164` · `10.1007/JHEP08(2022)184` | arXiv API + CrossRef |
| 13 | `Harlow2023` | D. Harlow, B. Heidenreich, M. Reece, T. Rudelius (2023) | Rev. Mod. Phys. **95**, 035003 | `2201.08380` · `10.1103/RevModPhys.95.035003` | arXiv API + CrossRef |
| 14 | `CEMZ2014` | X. O. Camanho, J. D. Edelstein, J. Maldacena, A. Zhiboedov (2016) | JHEP **02**, 020 | `1407.5597` · `10.1007/JHEP02(2016)020` | arXiv API + CrossRef |
| 15 | `EGHS2017` | S. Endlich, V. Gorbenko, J. Huang, L. Senatore (2017) | JHEP **09**, 122 | `1704.01590` · `10.1007/JHEP09(2017)122` | arXiv API + CrossRef |
| 16 | `Cano2019` | P. A. Cano, A. Ruipérez (2019) | JHEP **05**, 189 | `1901.01315` · `10.1007/JHEP05(2019)189` | arXiv API + CrossRef |
| 17 | `dRFZ2020` | C. de Rham, J. Francfort, J. Zhang (2020) | Phys. Rev. D **102**, 024079 | `2005.13923` · `10.1103/PhysRevD.102.024079` | arXiv API + CrossRef |
| 18 | `ABDT2020` | M. Accettulli Huber, A. Brandhuber, S. De Angelis, G. Travaglini (2020) | Phys. Rev. D **102**, 046014 | `2006.02375` · `10.1103/PhysRevD.102.046014` | arXiv API + CrossRef |
| 19 | `dRT2020` | C. de Rham, A. J. Tolley (2020) | Phys. Rev. D **102**, 084048 | `2007.01847` · `10.1103/PhysRevD.102.084048` | arXiv API + CrossRef |
| 20 | `dRTZ2022` | C. de Rham, A. J. Tolley, J. Zhang (2022) | Phys. Rev. Lett. **128**, 131102 | `2112.05054` · `10.1103/PhysRevLett.128.131102` | arXiv API + CrossRef |
| 21 | `CaronHuot2022` | S. Caron-Huot, Y.-Z. Li, J. Parra-Martinez, D. Simmons-Duffin (2023) | JHEP **05**, 122 | `2201.06602` · `10.1007/JHEP05(2023)122` | arXiv API + CrossRef |
| 22 | `CdRPT2022` | M. Carrillo González, C. de Rham, V. Pozsgay, A. J. Tolley (2022) | Phys. Rev. D **106**, 105018 | `2207.03491` · `10.1103/PhysRevD.106.105018` | arXiv API + CrossRef |
| 23 | `Melville2024` | S. Melville (2024) | Eur. Phys. J. Plus **139**, 725 | `2401.05524` · `10.1140/epjp/s13360-024-05520-5` | arXiv API + CrossRef |
| 24 | `KLT1986` | H. Kawai, D. C. Lewellen, S.-H. H. Tye (1986) | Nucl. Phys. B **269**, 1--23 | `10.1016/0550-3213(86)90362-7` | CrossRef |
| 25 | `MetsaevTseytlin1987` | R. R. Metsaev, A. A. Tseytlin (1987) | Phys. Lett. B **185**, 52--58 | `10.1016/0370-2693(87)91527-9` | CrossRef |
| 26 | `GrossSloan1987` | D. J. Gross, J. H. Sloan (1987) | Nucl. Phys. B **291**, 41--89 | `10.1016/0550-3213(87)90465-2` | CrossRef |
| 27 | `DrummondHathrell1980` | I. T. Drummond, S. J. Hathrell (1980) | Phys. Rev. D **22**, 343--355 | `10.1103/PhysRevD.22.343` | CrossRef |
| 28 | `HollowoodShore2008` | T. J. Hollowood, G. M. Shore (2008) | JHEP **12**, 091 | `0806.1019` · `10.1088/1126-6708/2008/12/091` | arXiv API + CrossRef |
| 29 | `Schwinger1951` | J. Schwinger (1951) | Phys. Rev. **82**, 664--679 | `10.1103/PhysRev.82.664` | CrossRef |
| 30 | `Gertsenshtein1962` | M. E. Gertsenshtein (1962) | Sov. Phys. JETP **14**, 84--85 | ZhETF **41**, 113--114 (1961) | Primary JETP/ZhETF record |
| 31 | `ReggeWheeler1957` | T. Regge, J. A. Wheeler (1957) | Phys. Rev. **108**, 1063--1069 | `10.1103/PhysRev.108.1063` | CrossRef |
| 32 | `Zerilli1970` | F. J. Zerilli (1970) | Phys. Rev. Lett. **24**, 737--738 | `10.1103/PhysRevLett.24.737` | CrossRef |
| 33 | `MartelPoisson2005` | K. Martel, E. Poisson (2005) | Phys. Rev. D **71**, 104003 | `gr-qc/0502028` · `10.1103/PhysRevD.71.104003` | arXiv API + CrossRef |
| 34 | `Kemble1935` | E. C. Kemble (1935) | Phys. Rev. **48**, 549--561 | `10.1103/PhysRev.48.549` | CrossRef |
| 35 | `MouraUllrich2021` | L. de Moura, S. Ullrich (2021) | CADE 28, LNCS **12699**, 625--635 | `10.1007/978-3-030-79876-5_37` | CrossRef |
