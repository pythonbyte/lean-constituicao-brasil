/-
Catálogo dos resultados que merecem leitura jurídica. O nome em `teorema`
é resolvido pelo elaborador: se o teorema sumir, este arquivo não compila.
-/

import Lean
import Constitution.CrossRef

set_option autoImplicit false


namespace Constitution.Issues

open Constitution.Art60
open Constitution.Apoio
open Constitution.CrossRef
open Constitution.Rights.Prisao

/--
`antinomiaAparente`: duas regras, sob uma identificação explícita, não têm
modelo comum. `ambiguidade`: duas leituras declaradas divergem num caso.
`consistencia`: o recorte tem modelo, ou uma leitura equivocada de outro artigo
não substitui a regra. `cobertura`: a citação existe e o destino não foi formalizado.
`fixture`: teste do verificador, não achado sobre a Constituição.
-/
inductive TipoAchado where
  | antinomiaAparente
  | ambiguidade
  | consistencia
  | cobertura
  | fixture
  deriving DecidableEq, Repr

structure Achado where
  codigo : String
  dispositivo : String
  tipo : TipoAchado
  teorema : Lean.Name
  resumo : String
  deriving Repr

def achados : List Achado := [
  { codigo := "ANT-60-2-4"
    dispositivo := "CF/88 art. 60, §§ 2º e 4º"
    tipo := .antinomiaAparente
    teorema := ``leituraPlanaParagrafos2e4Inconsistente
    resumo := "Se deliberação é discussão e votação, o § 2º plano e o § 4º não valem juntos para proposta tendente a abolir. A leitura da especialidade tem modelo." },
  { codigo := "AMB-60-1"
    dispositivo := "CF/88 art. 60, § 1º"
    tipo := .ambiguidade
    teorema := ``leiturasDoParagrafo1Divergem
    resumo := "O verbo é emendada. Estender o óbice à deliberação muda o resultado durante o estado de sítio; a conclusão continua bloqueada nas duas leituras." },
  { codigo := "AMB-60-3-DF"
    dispositivo := "CF/88 art. 60, III, e art. 32"
    tipo := .ambiguidade
    teorema := ``leiturasDoDistritoFederalDivergem
    resumo := "Treze Assembléias mais a Câmara Legislativa do Distrito Federal: a leitura literal do inciso III não alcança a maioria; a leitura que conta a Câmara alcança." },
  { codigo := "AMB-60-3-MR"
    dispositivo := "CF/88 art. 60, III"
    tipo := .ambiguidade
    teorema := ``leiturasDaMaioriaRelativaDivergem
    resumo := "Maioria relativa como mais favoráveis do que contrários, ou como maioria dos membros, diverge em 6 a 4 numa casa de 21." },
  { codigo := "AMB-60-4"
    dispositivo := "CF/88 art. 60, § 4º"
    tipo := .ambiguidade
    teorema := ``duplaRevisaoDivergeSobClassificador
    resumo := "Proteger ou não o próprio art. 60 é escolha. O teorema só diverge se um classificador externo marcar o procedimento." },
  { codigo := "AMB-60-4-II"
    dispositivo := "CF/88 art. 60, § 4º, II, e art. 14"
    tipo := .ambiguidade
    teorema := ``leiturasDeVotoPeriodicoDivergem
    resumo := "O adjetivo periódico está no § 4º, II, e não no caput do art. 14. Mandato com prazo fixo supre ou não esse adjetivo, conforme a leitura." },
  { codigo := "AMB-60-5"
    dispositivo := "CF/88 art. 60, § 5º"
    tipo := .ambiguidade
    teorema := ``leiturasDeMateriaDivergem
    resumo := "Mesmo tema e identificadores diferentes: a vedação da mesma sessão legislativa liga ou não, conforme o critério de matéria." },
  { codigo := "CON-60-EXISTE"
    dispositivo := "CF/88 art. 60"
    tipo := .consistencia
    teorema := ``existeCaminhoValido
    resumo := "Há emenda possível: iniciativa presidencial, sem regime excepcional, três quintos nos dois turnos de cada Casa e promulgação pelas Mesas." },
  { codigo := "CON-60-1-2"
    dispositivo := "CF/88 art. 60, §§ 1º e 2º"
    tipo := .consistencia
    teorema := ``sitioNaoAnulaOProcedimento
    resumo := "Os votos suficientes não concluem a emenda durante o estado de sítio e concluem fora dele. O limite circunstancial não anula o procedimento." },
  { codigo := "EX-60-SITIO"
    dispositivo := "CF/88 art. 60, I e § 1º"
    tipo := .consistencia
    teorema := ``pecDeUmTercoDuranteSitioNaoPodeSerDeliberada
    resumo := "Dado um terço dos deputados durante estado de sítio, a iniciativa é suficiente e, na leitura que veda deliberar, a proposta não é deliberada." },
  { codigo := "ACL-60-2"
    dispositivo := "CF/88 art. 60, § 2º"
    tipo := .consistencia
    teorema := ``truncamentoNaoAtingeTresQuintos
    resumo := "Na razão exata, o limiar da composição atual é 308 e 49 para três quintos, 171 e 27 para um terço. 307 e 48 ficam abaixo da fração." },
  { codigo := "CON-47-60"
    dispositivo := "CF/88 arts. 47 e 60, § 2º"
    tipo := .consistencia
    teorema := ``art47NaoBastaParaOArtigo60
    resumo := "257 votos, com a maioria absoluta presente, cumprem a leitura operada do art. 47 e não cumprem três quintos de 513. O art. 47 ressalva disposição constitucional em contrário." },
  { codigo := "ACL-46-60"
    dispositivo := "CF/88 art. 46, § 2º, e art. 60, § 2º"
    tipo := .consistencia
    teorema := ``doisTercosNaoEOQuorumDeEmenda
    resumo := "Um e dois terços renovam a representação do Senado. Três quintos aprovam emenda. No Senado atual os limiares são 54 e 49." },
  { codigo := "AMB-1-18"
    dispositivo := "CF/88 arts. 1º e 18"
    tipo := .ambiguidade
    teorema := ``listasDoArtigo1EDoArtigo18Diferem
    resumo := "O art. 1º nomeia Estados, Municípios e Distrito Federal na união indissolúvel. O art. 18 inclui também a União na organização político-administrativa." },
  { codigo := "AMB-5-CAPUT"
    dispositivo := "CF/88 art. 5º, caput e LXI"
    tipo := .ambiguidade
    teorema := ``caputENinguemDivergem
    resumo := "O caput nomeia brasileiros e estrangeiros residentes. O inciso diz ninguém. Para o estrangeiro não residente as leituras divergem." },
  { codigo := "AMB-5-LXII"
    dispositivo := "CF/88 art. 5º, LXII"
    tipo := .ambiguidade
    teorema := ``imediatamenteNaoFixaPrazo
    resumo := "Imediatamente não fixa hora. Um prazo de 24 horas e um prazo de 0 horas divergem; nenhum dos dois está no inciso." },
  { codigo := "REF-32"
    dispositivo := "CF/88 art. 32, §§ 2º e 3º"
    tipo := .cobertura
    teorema := ``citacoesDoArtigo32NaoEstaoFormalizadas
    resumo := "As citações aos arts. 77 e 27 estão no texto e os destinos não foram formalizados. As âncoras foram vistas na página. Não se trata de revogação." },
  { codigo := "REF-FIXTURE"
    dispositivo := "fixture art. 999"
    tipo := .fixture
    teorema := ``fixtureAusenteDoRecorte
    resumo := "O verificador marca como ausente do recorte um alvo inventado. Isso não é achado sobre a Constituição." }
]

theorem catalogoNaoVazio : achados.length = 18 := rfl

/-- Nomes que a auditoria e o catálogo precisam continuar enxergando. -/
def teoremasCitados : List Lean.Name :=
  achados.map fun a => a.teorema

end Constitution.Issues
