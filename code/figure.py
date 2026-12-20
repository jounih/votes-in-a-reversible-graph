"""Two different paths with identical final ninth moments."""

from pathlib import Path
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from .run import trains


def plot():
    c = Canvas(str(Path(__file__).with_name("paths.pdf")), pagesize=(450, 242))
    teal = HexColor("#10535A")
    rust = HexColor("#C54519")
    for left, word in [(16, (1, 1, 0, 0)), (246, (0, 0, 1, 1))]:
        c.setFillColor(teal)
        c.setFont("Helvetica-Bold", 12)
        c.drawString(left, 226, "Input   " + "   ".join(map(str, word)))
        a, b = trains(word)
        z = 8
        low = 29
        for i, x in enumerate(b):
            for j, y in enumerate(a):
                c.setFillColor(HexColor("#8AC2BC" if x and y else "#E8EFEF"))
                c.rect(left + i * z, low + j * z, z - 0.6, z - 0.6, fill=1, stroke=0)
        c.setStrokeColor(teal)
        c.setLineWidth(0.45)
        for w in range(7, 24, 4):
            c.rect(left, low, z * w, z * w)
        c.setStrokeColor(rust)
        c.setLineWidth(1.9)
        i = j = t = 0
        path = c.beginPath()
        path.moveTo(left - 6, low + 4)
        replies = []
        for w in range(7, 24, 4):
            while max(i, j) < w:
                path.lineTo(left + 4 + i * z, low + 4 + j * z)
                t ^= int(a[j] != 0 and b[i] != 0)
                i += 1 - t
                j += t
            replies.append("N" if t else "E")
        path.lineTo(left + 4 + i * z, low + 4 + j * z)
        c.drawPath(path)
        c.setFillColor(rust)
        c.setFont("Helvetica-Bold", 10)
        c.drawString(left, 8, "Exits    " + "    ".join(replies))
    c.save()


if __name__ == "__main__":
    plot()
