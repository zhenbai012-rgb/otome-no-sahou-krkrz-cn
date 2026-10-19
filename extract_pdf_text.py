import pymupdf

doc = pymupdf.open("ps6ffspecsv2.pdf")
needle = "brushes file format"
out = []
for i, page in enumerate(doc):
    text = page.get_text()
    if needle in text.lower() or "sampled brush parameters" in text.lower():
        out.append("=" * 30 + " PAGE " + str(i + 1) + " " + "=" * 30)
        out.append(text)
with open("pdf_brush_pages.txt", "w", encoding="utf-8") as f:
    f.write("\n".join(out))
print("pages:", len(out) // 2)
