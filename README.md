# Portfólio acadêmico em Quarto + R

Site pessoal feito com [Quarto](https://quarto.org) e R. Todo o conteúdo fica em
arquivos de texto (`dados/*.yml`), então atualizar o site é editar texto.

## Como abrir
- **RStudio:** abra `portfolio.Rproj` e clique em **Build → Render Website**
  (ou na aba *Build*), ou abra qualquer `.qmd` e clique em **Render**.
- **Terminal:** `./visualizar.sh` (abre com atualização automática em http://localhost:4200).

## Onde editar cada coisa
O site é uma **página única rolante** (`index.qmd`): o menu do topo rola até cada seção.

| O que | Arquivo |
|---|---|
| Nome, menu, redes, cores do tema | `_quarto.yml`, `estilo.scss`, `estilo-escuro.scss` |
| Topo, Sobre e Contato (textos) | `index.qmd` |
| Números em destaque | `dados/numeros.yml` |
| Trajetória | `dados/trajetoria.yml` |
| Projetos | `dados/projetos.yml` + imagens em `imagens/projetos/` |
| Publicações | `dados/publicacoes.yml` (seu nome destacado: `meu_nome` em `index.qmd`) |
| Orientações | `dados/orientacoes.yml` |
| Gráfico de Habilidades | `dados/ferramentas.yml` (o painel usa também publicações e projetos) |
| CV | coloque `arquivos/CV.pdf` |
| Efeitos de rolagem (barra, menu ativo, digitação) | `rolagem.html` |

## Estrutura
```
_quarto.yml         configuração geral (menu, tema, rodapé)
index.qmd           a página única com todas as seções
R/funcoes.R         funções R que leem dados/ e montam cartões, linha do tempo etc.
dados/              conteúdo em YAML
imagens/, arquivos/ fotos e PDFs
estilo*.scss, extras.css, rolagem.html  aparência e efeitos
_site/              site gerado (não edite; é recriado a cada render)
```

## Publicação
Ainda não publicado. Quando estiver pronto, o caminho será o GitHub Pages
(`quarto publish gh-pages`).
