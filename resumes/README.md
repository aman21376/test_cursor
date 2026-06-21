# Aman Ranjan — Tailored Resumes

Two one-page, ATS-friendly resumes built from the same source experience, each
tailored for a different track. Designed for applications in the **Netherlands,
Ireland, and Germany** (clean, photo-free, EU-friendly format).

| File | Target roles |
|------|--------------|
| `aman_ranjan_product_manager.html` → `Aman_Ranjan_Product_Manager.pdf` | Associate / Junior Product Manager |
| `aman_ranjan_business.html` → `Aman_Ranjan_Business_Category_Client.pdf` | Category Management, Client / Account Management, Business |

## What differs between the two

Same facts, dates, and achievements — only the framing changes:

- **Product Manager resume** leads with experimentation, A/B testing, user
  research, discovery, roadmapping, and 0→1 product delivery.
- **Business resume** leads with category management, brand onboarding &
  partnerships, client/account management, marketplace growth, and operations.

The summary line, role subtitle, skills section, and the ordering/wording of
bullets are adjusted per track. The Meesho "Senior Associate" title is presented
with a track-relevant qualifier (`Product` vs `Category & Business`).

## Edit / rebuild

1. Edit the relevant `.html` file (and `style.css` for shared styling).
2. Rebuild the PDFs:

   ```bash
   ./build.sh
   ```

   This uses headless Google Chrome to print each HTML file to an A4 PDF.

## Before you apply — fill these in

- The `LinkedIn` and `GitHub` links use placeholder `href="#"`. Replace them
  with your real profile URLs in both HTML files.
