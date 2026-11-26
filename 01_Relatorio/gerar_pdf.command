#!/bin/bash
# Gera o PDF do relatório a partir do HTML, usando o Google Chrome.
# Coloque os prints na pasta "prints" com os nomes indicados no relatório e dê dois cliques neste arquivo.
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
if [ ! -x "$CHROME" ]; then echo "Google Chrome não encontrado em /Applications."; read -r -p "Enter para fechar"; exit 1; fi
"$CHROME" --headless --disable-gpu --no-pdf-header-footer --run-all-compositor-stages-before-draw \
  --virtual-time-budget=8000 --print-to-pdf="$PWD/Relatorio_AuMineiro.pdf" "file://$PWD/Relatorio_AuMineiro.html" 2>/dev/null
if [ -f "Relatorio_AuMineiro.pdf" ]; then
  PAGINAS=$(mdls -raw -name kMDItemNumberOfPages "Relatorio_AuMineiro.pdf" 2>/dev/null)
  echo "PDF gerado: Relatorio_AuMineiro.pdf ($PAGINAS páginas; o limite é 12)"
  open "Relatorio_AuMineiro.pdf"
else
  echo "Não foi possível gerar o PDF."
fi
