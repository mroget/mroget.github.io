l="cv publications teaching SciCom"
l2="cv.pdf publications.pdf teaching.pdf SciCom.pdf"

mkdir "tmp"
cd tmp
for i in $l; do
  chromium --headless --no-pdf-header-footer --no-sandbox --print-to-pdf=$i.pdf http://127.0.0.1:4000/$i
done

qpdf --empty --pages $l2 -- out.pdf

cd ..
cp tmp/out.pdf CV.pdf
rm -rf tmp