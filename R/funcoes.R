library(yaml)
library(htmltools)

ler_dados <- function(arquivo) {
  caminho <- file.path("dados", arquivo)
  linhas <- readLines(caminho, encoding = "UTF-8", warn = FALSE)
  yaml::yaml.load(paste(linhas, collapse = "\n"))
}

vazio <- function(x) {
  is.null(x) || length(x) == 0 || identical(x, "")
}

etiquetas <- function(tags) {
  if (vazio(tags)) return(NULL)
  tagList(lapply(tags, function(t)
    span(class = "etiqueta", t)))
}

numeros <- function(itens) {
  div(class = "numeros",
    lapply(itens, function(i)
      div(class = "numero",
        tags$strong(i$valor),
        span(i$rotulo))))
}

linha_do_tempo <- function(eventos) {
  div(class = "linha-tempo",
    lapply(eventos, function(e)
      div(class = "evento",
        span(class = "data", e$data),
        span(class = "etiqueta tipo", e$tipo),
        h3(e$titulo),
        p(tags$strong(e$instituicao)),
        p(e$descricao))))
}

destacar_autor <- function(autores, meu_nome) {
  nomes <- trimws(unlist(strsplit(meu_nome, ";")))
  nomes <- nomes[order(-nchar(nomes))]
  nomes <- gsub("([.()\\[\\]^$*+?{}|\\\\])", "\\\\\\1", nomes, perl = TRUE)
  padrao <- paste0("(", paste(nomes, collapse = "|"), ")")
  HTML(gsub(padrao,
            '<span class="eu">\\1</span>',
            htmlEscape(autores), perl = TRUE))
}

italico <- function(texto) {
  HTML(gsub("\\*([^*]+)\\*",
            "<em>\\1</em>",
            htmlEscape(texto)))
}

lista_publicacoes <- function(pubs, meu_nome, tipos = NULL, titulo_ano = "h3") {
  if (!is.null(tipos))
    pubs <- Filter(function(p) isTRUE(p$tipo %in% tipos), pubs)
  if (length(pubs) == 0) return(NULL)
  anos <- sort(unique(sapply(pubs, `[[`, "ano")), decreasing = TRUE)
  tagList(lapply(anos, function(a) {
    do_ano <- Filter(function(p) p$ano == a, pubs)
    tagList(
      tags[[titulo_ano]](class = "ano-titulo", a),
      lapply(do_ano, function(p)
        div(class = "pub",
          div(class = "titulo",
            if (!vazio(p$tipo)) span(class = "etiqueta", p$tipo),
            italico(p$titulo)),
          div(class = "autores", destacar_autor(p$autores, meu_nome)),
          div(class = "veiculo",
            p$revista,
            if (!vazio(p$detalhes)) span(class = "detalhes", paste0(" · ", p$detalhes))),
          div(class = "links",
            if (!vazio(p$doi))  a(href = paste0("https://doi.org/", p$doi), "DOI"),
            if (!vazio(p$pdf))  a(href = p$pdf, "PDF"),
            if (!vazio(p$link)) a(href = p$link, "Página"))))
    )
  }))
}

lista_orientacoes <- function(itens) {
  categorias <- unique(sapply(itens, `[[`, "categoria"))
  tagList(lapply(categorias, function(cat) {
    da_cat <- Filter(function(o) o$categoria == cat, itens)
    da_cat <- da_cat[order(-sapply(da_cat, `[[`, "ano"))]
    tagList(
      h3(class = "ano-titulo", cat),
      lapply(da_cat, function(o) {
        juntar <- function(...) {
          partes <- Filter(Negate(vazio), list(...))
          paste(unlist(partes), collapse = " · ")
        }
        tem_titulo <- !vazio(o$titulo)
        div(class = "pub",
          div(class = "titulo",
            span(class = "etiqueta", o$ano),
            if (tem_titulo) italico(o$titulo)
            else o$estudante),
          div(class = "autores",
            if (tem_titulo) tagList(tags$strong(o$estudante), " · "),
            juntar(o$curso, o$local, o$instituicao)),
          div(class = "veiculo",
            juntar(if (!vazio(o$orientador)) paste0("Orientador(a): ", o$orientador),
                   if (!vazio(o$periodo)) paste0("Período: ", o$periodo),
                   if (!vazio(o$defesa)) paste0("Defesa em ", o$defesa),
                   o$observacao)))
      })
    )
  }))
}

contar_tipos <- function(pubs) {
  tipos <- sapply(pubs, function(p) if (vazio(p$tipo)) "Outro" else p$tipo)
  n <- table(factor(tipos, levels = unique(tipos)))
  div(class = "numeros",
    lapply(names(n), function(t)
      div(class = "numero",
        tags$strong(n[[t]]),
        span(t))))
}

iniciais <- function(nome) {
  partes <- strsplit(nome, " ")[[1]]
  toupper(paste0(substr(partes[1], 1, 1),
                 substr(partes[length(partes)], 1, 1)))
}

cartoes_orientados <- function(pessoas) {
  div(class = "grade",
    lapply(pessoas, function(o) {
      foto <- file.path("imagens/orientandos", o$foto)
      div(class = "cartao pessoa",
        if (!vazio(o$foto) && file.exists(foto))
          img(src = foto, alt = o$nome)
        else
          div(class = "iniciais", iniciais(o$nome)),
        h3(o$nome),
        div(class = "meta", o$nivel),
        div(class = "meta", o$instituicao),
        div(class = "redes",
          if (!vazio(o$linkedin)) a(href = o$linkedin, tags$i(class = "bi bi-linkedin")),
          if (!vazio(o$lattes))   a(href = o$lattes,   tags$i(class = "bi bi-mortarboard")),
          if (!vazio(o$email))    a(href = paste0("mailto:", o$email), tags$i(class = "bi bi-envelope"))))
    }))
}

galeria <- function(fotos) {
  ordem <- order(sapply(fotos, `[[`, "data"), decreasing = TRUE)
  div(class = "galeria",
    lapply(fotos[ordem], function(f)
      tags$figure(
        a(href = file.path("imagens/galeria", f$imagem),
          class = "lightbox",
          `data-gallery` = "galeria",
          `data-description` = f$legenda,
          img(src = file.path("imagens/galeria", f$imagem), alt = f$legenda)),
        tags$figcaption(f$legenda))))
}
