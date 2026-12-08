/-
Dispositivos transcritos porque o art. 60 os usa por contraste ou porque
fixam a composição. Nem todo enunciado daqui vira predicado.
-/

import Constitution.Basic
import Init.Omega

set_option autoImplicit false


namespace Constitution.Apoio

open Constitution.Basic

/-! ## Art. 45 -/

/--
Art. 45. A Câmara dos Deputados compõe-se de representantes do povo, eleitos,
pelo sistema proporcional, em cada Estado, em cada Território e no Distrito Federal.
-/
def provArt45 : Proveniencia :=
  prov (art "45")
    "Art. 45. A Câmara dos Deputados compõe-se de representantes do povo, eleitos, pelo sistema proporcional, em cada Estado, em cada Território e no Distrito Federal."
    false

/--
§ 1º O número total de Deputados, bem como a representação por Estado e pelo
Distrito Federal, será estabelecido por lei complementar, proporcionalmente à
população, procedendo-se aos ajustes necessários, no ano anterior às eleições,
para que nenhuma daquelas unidades da Federação tenha menos de oito ou mais de
setenta Deputados.
-/
def provArt45par1 : Proveniencia :=
  prov (art "45" (some "1"))
    "§ 1º O número total de Deputados, bem como a representação por Estado e pelo Distrito Federal, será estabelecido por lei complementar, proporcionalmente à população, procedendo-se aos ajustes necessários, no ano anterior às eleições, para que nenhuma daquelas unidades da Federação tenha menos de oito ou mais de setenta Deputados."
    false

/-- § 2º Cada Território elegerá quatro Deputados. -/
def provArt45par2 : Proveniencia :=
  prov (art "45" (some "2"))
    "§ 2º Cada Território elegerá quatro Deputados."
    false

/-
O parágrafo 1º não escreve 513. A nota "(Vide Lei Complementar nº 78, de 1993)"
está em `Fonte.notasEditoriais` e não entrou no `texto`. A busca dessa lei
falhou; ver `Fonte.urlLeiComplementar78`. 513 abaixo é parâmetro da composição
atual, não numeral transcrito.
-/

/-- Parâmetro da composição atual da Câmara. Não é teorema do art. 45. -/
def deputadosAtuais : Nat := 513

/-! ## Art. 46 -/

/--
Art. 46. O Senado Federal compõe-se de representantes dos Estados e do Distrito
Federal, eleitos segundo o princípio majoritário.
-/
def provArt46 : Proveniencia :=
  prov (art "46")
    "Art. 46. O Senado Federal compõe-se de representantes dos Estados e do Distrito Federal, eleitos segundo o princípio majoritário."
    false

/--
§ 1º Cada Estado e o Distrito Federal elegerão três Senadores, com mandato de
oito anos.
-/
def provArt46par1 : Proveniencia :=
  prov (art "46" (some "1"))
    "§ 1º Cada Estado e o Distrito Federal elegerão três Senadores, com mandato de oito anos."
    true "senadoresPorUnidade"

/-- Três senadores por Estado e pelo Distrito Federal. Art. 46, § 1º. -/
def senadoresPorUnidade : Nat := 3

/--
§ 2º A representação de cada Estado e do Distrito Federal será renovada de
quatro em quatro anos, alternadamente, por um e dois terços.

"Um e dois terços" aqui é a renovação do Senado, não o quórum de emenda.
-/
def provArt46par2 : Proveniencia :=
  prov (art "46" (some "2"))
    "§ 2º A representação de cada Estado e do Distrito Federal será renovada de quatro em quatro anos, alternadamente, por um e dois terços."
    false

/-- § 3º Cada Senador será eleito com dois suplentes. -/
def provArt46par3 : Proveniencia :=
  prov (art "46" (some "3"))
    "§ 3º Cada Senador será eleito com dois suplentes."
    false

/-! ## Composição usada nos exemplos

81 é o parâmetro de composição atual do Senado pedido para este recorte.
O art. 46, § 1º, dá 3 senadores a cada Estado e ao Distrito Federal, no singular.
Se `3 * (estados + 1) = 81`, então `estados = 26`. O projeto não lista os
Estados pelo nome.
-/

def senadoresAtuais : Nat := 81

/-- O texto fala em "o Distrito Federal", no singular. -/
def distritoFederalUnico : Nat := 1

theorem estadosCompativeisComOitentaEUm (estados : Nat)
    (h : senadoresPorUnidade * (estados + distritoFederalUnico) = senadoresAtuais) :
    estados = 26 := by
  unfold senadoresPorUnidade distritoFederalUnico senadoresAtuais at h
  omega

def assembleiasEstaduaisAtuais : Nat := 26

theorem composicaoSenatorialFecha :
    senadoresPorUnidade * (assembleiasEstaduaisAtuais + distritoFederalUnico) = senadoresAtuais := rfl

structure OrgaosFederativos where
  assembleiasEstaduais : Nat
  camaraLegislativaDF : Nat
  deriving DecidableEq, Repr, BEq

structure Composicao where
  deputados : Nat
  senadores : Nat
  orgaos : OrgaosFederativos
  deriving DecidableEq, Repr, BEq

def composicaoAtual : Composicao where
  deputados := deputadosAtuais
  senadores := senadoresAtuais
  orgaos := { assembleiasEstaduais := assembleiasEstaduaisAtuais, camaraLegislativaDF := distritoFederalUnico }

/-! ## Art. 47 -/

/--
Art. 47. Salvo disposição constitucional em contrário, as deliberações de cada
Casa e de suas Comissões serão tomadas por maioria dos votos, presente a maioria
absoluta de seus membros.
-/
def provArt47 : Proveniencia :=
  prov (art "47")
    "Art. 47. Salvo disposição constitucional em contrário, as deliberações de cada Casa e de suas Comissões serão tomadas por maioria dos votos, presente a maioria absoluta de seus membros."
    true "deliberacaoOrdinaria"

/--
Leitura operacional do art. 47, declarada: "maioria dos votos" é mais favoráveis
do que contrários; "presente a maioria absoluta" é `presentes * 2 > membros`.
Abstenção conta na presença e não conta como voto. O art. 60, § 2º, é disposição
constitucional em contrário, então esta regra não aprova emenda.
-/
def deliberacaoOrdinaria (membros presentes favor contra : Nat) : Bool :=
  membros.blt (presentes * 2) && contra.blt favor

/--
257 favoráveis, com a maioria absoluta presente, cumprem esta leitura do art. 47
e não cumprem três quintos de 513.
-/
theorem art47NaoBastaParaOArtigo60 :
    deliberacaoOrdinaria 513 257 257 0 = true ∧
    atendeFracao 257 3 5 513 = false ∧
    atendeFracao 308 3 5 513 = true := by fecha

/--
Dois terços, fração do art. 46, § 2º, não é o quórum do art. 60, § 2º.
No Senado atual a distância é 54 contra 49; na Câmara, 342 contra 308.
-/
theorem doisTercosNaoEOQuorumDeEmenda :
    quorumMinimo 2 3 81 = 54 ∧
    quorumMinimo 3 5 81 = 49 ∧
    quorumMinimo 2 3 513 = 342 ∧
    quorumMinimo 3 5 513 = 308 := by fecha

/-! ## Art. 32, caput ao § 3º -/

/--
Art. 32. O Distrito Federal, vedada sua divisão em Municípios, reger- se-á por
lei orgânica, votada em dois turnos com interstício mínimo de dez dias, e
aprovada por dois terços da Câmara Legislativa, que a promulgará, atendidos os
princípios estabelecidos nesta Constituição.

O HTML do Planalto traz espaço em "reger- se-á". O campo `texto` preserva isso.
O órgão legislativo nomeado é a Câmara Legislativa, não uma Assembléia.
O § 4º, com redação da EC n.º 104/2019, ficou de fora deste recorte.
-/
def provArt32 : Proveniencia :=
  prov (art "32")
    "Art. 32. O Distrito Federal, vedada sua divisão em Municípios, reger- se-á por lei orgânica, votada em dois turnos com interstício mínimo de dez dias, e aprovada por dois terços da Câmara Legislativa, que a promulgará, atendidos os princípios estabelecidos nesta Constituição."
    false

/--
§ 1º Ao Distrito Federal são atribuídas as competências legislativas reservadas
aos Estados e Municípios.
-/
def provArt32par1 : Proveniencia :=
  prov (art "32" (some "1"))
    "§ 1º Ao Distrito Federal são atribuídas as competências legislativas reservadas aos Estados e Municípios."
    false

/--
§ 2º A eleição do Governador e do Vice-Governador, observadas as regras do
art. 77, e dos Deputados Distritais coincidirá com a dos Governadores e
Deputados Estaduais, para mandato de igual duração.
-/
def provArt32par2 : Proveniencia :=
  prov (art "32" (some "2"))
    "§ 2º A eleição do Governador e do Vice-Governador, observadas as regras do art. 77, e dos Deputados Distritais coincidirá com a dos Governadores e Deputados Estaduais, para mandato de igual duração."
    false

/--
§ 3º Aos Deputados Distritais e à Câmara Legislativa aplica-se o disposto no art. 27.
-/
def provArt32par3 : Proveniencia :=
  prov (art "32" (some "3"))
    "§ 3º Aos Deputados Distritais e à Câmara Legislativa aplica-se o disposto no art. 27."
    false

/-! ## Art. 57, caput -/

/--
Art. 57. O Congresso Nacional reunir-se-á, anualmente, na Capital Federal, de
2 de fevereiro a 17 de julho e de 1º de agosto a 22 de dezembro.

A nota de redação da EC n.º 50/2006 está em `Fonte.notasEditoriais`.
O calendário, o dia útil e a sessão extraordinária não foram operados.
O art. 60, § 5º, usa "sessão legislativa" como identificador, não como data.
-/
def provArt57 : Proveniencia :=
  prov (art "57")
    "Art. 57. O Congresso Nacional reunir-se-á, anualmente, na Capital Federal, de 2 de fevereiro a 17 de julho e de 1º de agosto a 22 de dezembro."
    false

/-! ## Art. 14, caput e incisos I a III -/

/--
Art. 14. A soberania popular será exercida pelo sufrágio universal e pelo voto
direto e secreto, com valor igual para todos, e, nos termos da lei, mediante:
-/
def provArt14 : Proveniencia :=
  prov (art "14")
    "Art. 14. A soberania popular será exercida pelo sufrágio universal e pelo voto direto e secreto, com valor igual para todos, e, nos termos da lei, mediante:"
    true "meiosDoArtigo14"

def provArt14i : Proveniencia :=
  prov (art "14" none (some "I")) "I - plebiscito;" true "meiosDoArtigo14"
def provArt14ii : Proveniencia :=
  prov (art "14" none (some "II")) "II - referendo;" true "meiosDoArtigo14"
def provArt14iii : Proveniencia :=
  prov (art "14" none (some "III")) "III - iniciativa popular;" true "meiosDoArtigo14"

inductive MeioDeSoberaniaPopular where
  | plebiscito
  | referendo
  | iniciativaPopular
  deriving DecidableEq, Repr, BEq

def meiosDoArtigo14 : List MeioDeSoberaniaPopular :=
  [.plebiscito, .referendo, .iniciativaPopular]

theorem tresMeiosDoArtigo14 : meiosDoArtigo14.length = 3 := rfl

-- O caput transcrito não contém o adjetivo "periódico".
#guard provArt14.texto.contains "periódico" = false
#guard provArt14.texto.contains "direto e secreto" = true
#guard provArt14.texto.contains "sufrágio universal" = true
#guard provArt45par1.texto.contains "513" = false
#guard provArt45par1.texto.contains "quinhentos e treze" = false
#guard provArt46par1.texto.contains "três Senadores" = true

/-- Remissão aberta do caput do art. 14: "nos termos da lei". -/
def remissaoArt14Lei : RemissaoVaga where
  origem := art "14"
  trecho := "nos termos da lei"
  nota := "O caput não nomeia a lei. Não é citação de artigo da Constituição."

/-! ## Art. 18, caput e § 1º -/

/--
Art. 18. A organização político-administrativa da República Federativa do Brasil
compreende a União, os Estados, o Distrito Federal e os Municípios, todos
autônomos, nos termos desta Constituição.
-/
def provArt18 : Proveniencia :=
  prov (art "18")
    "Art. 18. A organização político-administrativa da República Federativa do Brasil compreende a União, os Estados, o Distrito Federal e os Municípios, todos autônomos, nos termos desta Constituição."
    true "entesDoArtigo18"

/-- § 1º Brasília é a Capital Federal. -/
def provArt18par1 : Proveniencia :=
  prov (art "18" (some "1"))
    "§ 1º Brasília é a Capital Federal."
    true "capitalFederal"

inductive CapitalFederal where
  | brasilia
  deriving DecidableEq, Repr

def capitalFederal : CapitalFederal := .brasilia

inductive NomeDeEnte where
  | uniao
  | estados
  | municipios
  | distritoFederal
  deriving DecidableEq, Repr, BEq

/-- Entes nomeados no art. 1º, caput: Estados, Municípios e Distrito Federal. -/
def entesDoArtigo1 : List NomeDeEnte :=
  [.estados, .municipios, .distritoFederal]

/-- Entes nomeados no art. 18, caput, na ordem do texto. -/
def entesDoArtigo18 : List NomeDeEnte :=
  [.uniao, .estados, .distritoFederal, .municipios]

/--
As duas enumerações não são o mesmo catálogo: a União entra no art. 18 e não
entra na lista do art. 1º. Não são frases com o mesmo ofício. O art. 1º fala
da união indissolúvel que forma a República; o art. 18 fala da organização
político-administrativa. Tratar as listas como intercambiáveis discorda dos dois textos.
-/
theorem listasDoArtigo1EDoArtigo18Diferem :
    entesDoArtigo1.contains .uniao = false ∧
    entesDoArtigo18.contains .uniao = true ∧
    entesDoArtigo1.contains .estados = true ∧
    entesDoArtigo18.contains .municipios = true := by fecha

def remissaoArt18Caput : RemissaoVaga where
  origem := art "18"
  trecho := "nos termos desta Constituição"
  nota := "Remissão à própria Constituição, sem número de artigo."

def provenienciasApoio : List Proveniencia := [
  provArt45, provArt45par1, provArt45par2,
  provArt46, provArt46par1, provArt46par2, provArt46par3,
  provArt47, provArt32, provArt32par1, provArt32par2, provArt32par3,
  provArt57, provArt14, provArt14i, provArt14ii, provArt14iii,
  provArt18, provArt18par1
]

end Constitution.Apoio
