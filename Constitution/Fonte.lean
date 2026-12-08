/-
Fonte documental deste recorte. Os literais normativos ficam nos módulos
de cada artigo; aqui está o que a compilação consultada permite afirmar
sobre data, emenda e o que não foi possível obter.
-/
set_option autoImplicit false

namespace Constitution.Fonte

/-- Texto consolidado oficial usado como fonte primária. -/
def urlConsolidada : String :=
  "https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm"

/-- Quadro oficial das emendas constitucionais. -/
def urlQuadroEmendas : String :=
  "https://www.planalto.gov.br/ccivil_03/constituicao/Emendas/Emc/quadro_emc.htm"

/-- Texto da emenda mais recente, no portal do Planalto. -/
def urlEmenda142 : String :=
  "https://www.planalto.gov.br/ccivil_03/constituicao/Emendas/Emc/emc142.htm"

/-- Documento do Senado (RTF) usado só como conferência do art. 60. -/
def urlConferenciaSenado : String :=
  "https://legis.senado.leg.br/sdleg-getter/documento?dm=4517823"

/-- Data em que as páginas acima foram baixadas, no calendário ISO. -/
def recuperadoEm : String := "2026-12-08"

def emendaMaisRecenteNumero : Nat := 142

/-- Data da promulgação, como no quadro do Planalto: 3.12.2026. -/
def emendaMaisRecenteData : String := "2026-12-03"

def emendaMaisRecentePublicacao : String := "DOU 3.12.2026 - Edição extra"

/-- Ementa transcrita do quadro de emendas, não do texto articulado. -/
def emendaMaisRecenteEmenta : String :=
  "Altera os arts. 5º, 15, 22, 23, 24, 40, 49, 84, 103-B, 130-A e 144 da Constituição Federal e o art. 76 do Ato das Disposições Constitucionais Transitórias; acrescenta os arts. 144-A e 144-B à Constituição Federal e os arts. 139 e 140 ao Ato das Disposições Constitucionais Transitórias; e dá outras providências."

/-
A página consolidada já incorpora a EC n.º 142: o art. 5º, LXXXI, aparece
com a nota "Incluído pela Emenda Constitucional nº 142". Os dispositivos
formalizados neste recorte (arts. 1º a 4º, 5º caput e incisos LXI e LXII,
14 caput, 18 caput e § 1º, 32 caput a § 3º, 45 a 47, 57 caput e 60) não
trazem, na mesma página, nota de redação dada pela EC n.º 142.

O art. 60 foi conferido, no mesmo dia, com o RTF do Senado em
`urlConferenciaSenado`. A redação coincide, inclusive na grafia
"Assembléias". O RTF quebra algumas palavras na margem; a comparação
usou o texto já juntado. A página do normas.leg.br em HTML exigia
JavaScript e não devolveu o articulado.

O art. 140 do ADCT e os §§ 11 e 12 do art. 144 trazem nota de inclusão
pela EC n.º 142. O art. 6º da emenda, sobre a data da publicação, está
em `urlEmenda142` e não no consolidado. `urlAdctSeparada` respondeu 404;
o ADCT foi lido no fim de `urlConsolidada` e o art. 140 foi conferido
com a página da emenda.
-/

/-- A lei complementar citada na nota editorial do art. 45, § 1º. -/
def urlLeiComplementar78 : String :=
  "https://www.planalto.gov.br/ccivil_03/LEIS/LCP/Lcp78.htm"

/--
Página pedida só para o ADCT. Em 2026-12-08 o portal respondeu 404.
O ADCT usado está no fim de `urlConsolidada`. O art. 140 foi conferido
com `urlEmenda142`: o enunciado é o mesmo.
-/
def urlAdctSeparada : String :=
  "https://www.planalto.gov.br/ccivil_03/constituicao/adct.htm"

/-
A obtenção de `urlLeiComplementar78` falhou em 2026-12-08 (curl, resposta
vazia, código 52), também na variante com o caminho em minúsculas. Este
projeto não transcreve a LC n.º 78/1993 e não trata 513 como numeral
constitucional. O art. 45, § 1º, do consolidado não escreve 513 nem
"quinhentos e treze".
-/

/--
Contagem, no HTML consolidado baixado em `recuperadoEm`, depois de apagar
os trechos `<strike>`: a frase "voto direto, secreto, universal e periódico"
aparece uma vez. Não é teorema do kernel sobre edições futuras da página.
-/
def ocorrenciasFraseVotoPetreo : Nat := 1

/-- Nota de redação ou "vide" que está na página e não faz parte do enunciado. -/
structure NotaEditorial where
  dispositivo : String
  textoNaPagina : String
  deriving Repr, DecidableEq

def notasEditoriais : List NotaEditorial := [
  { dispositivo := "CF/88 art. 1º, IV"
    textoNaPagina := "(Vide Lei nº 13.874, de 2019)" },
  { dispositivo := "CF/88 art. 45, § 1º"
    textoNaPagina := "(Vide Lei Complementar nº 78, de 1993)" },
  { dispositivo := "CF/88 art. 57, caput"
    textoNaPagina := "(Redação dada pela Emenda Constitucional nº 50, de 2006)" },
  { dispositivo := "CF/88 art. 32, § 4º"
    textoNaPagina := "(Redação dada pela Emenda Constitucional nº 104, de 2019)" },
  { dispositivo := "ADCT art. 140"
    textoNaPagina := "(Incluído pela Emenda Constitucional nº 142, de 2026)" },
  { dispositivo := "ADCT art. 140, § 1º"
    textoNaPagina := "(Incluído pela Emenda Constitucional nº 142, de 2026)" },
  { dispositivo := "ADCT art. 140, § 2º"
    textoNaPagina := "(Incluído pela Emenda Constitucional nº 142, de 2026)" },
  { dispositivo := "CF/88 art. 144, § 11"
    textoNaPagina := "(Incluído pela Emenda Constitucional nº 142, de 2026)" },
  { dispositivo := "CF/88 art. 144, § 12"
    textoNaPagina := "(Incluído pela Emenda Constitucional nº 142, de 2026)" },
  { dispositivo := "CF/88 art. 144, § 12, I"
    textoNaPagina := "(Incluído pela Emenda Constitucional nº 142, de 2026)" },
  { dispositivo := "CF/88 art. 144, § 12, II"
    textoNaPagina := "(Incluído pela Emenda Constitucional nº 142, de 2026)" }
]

end Constitution.Fonte
