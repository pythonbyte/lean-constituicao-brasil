/-
Art. 60 da Constituição de 1988. Texto do consolidado do Planalto em 2026-12-08.
A grafia "Assembléias" é a do portal, não a do acordo ortográfico.
-/

import Constitution.Apoio

set_option autoImplicit false


namespace Constitution.Art60

open Constitution.Basic
open Constitution.Apoio

/-! ## Texto -/

/-- Art. 60. A Constituição poderá ser emendada mediante proposta: -/
def provCaput : Proveniencia :=
  prov (art "60")
    "Art. 60. A Constituição poderá ser emendada mediante proposta:"
    true "iniciativaOk"

/--
I - de um terço, no mínimo, dos membros da Câmara dos Deputados ou do Senado Federal;
-/
def provIncisoI : Proveniencia :=
  prov (art "60" none (some "I"))
    "I - de um terço, no mínimo, dos membros da Câmara dos Deputados ou do Senado Federal;"
    true "iniciativaOk"

/-- II - do Presidente da República; -/
def provIncisoII : Proveniencia :=
  prov (art "60" none (some "II"))
    "II - do Presidente da República;"
    true "iniciativaOk"

/--
III - de mais da metade das Assembléias Legislativas das unidades da Federação,
manifestando-se, cada uma delas, pela maioria relativa de seus membros.
-/
def provIncisoIII : Proveniencia :=
  prov (art "60" none (some "III"))
    "III - de mais da metade das Assembléias Legislativas das unidades da Federação, manifestando-se, cada uma delas, pela maioria relativa de seus membros."
    true "iniciativaOk"

/--
§ 1º A Constituição não poderá ser emendada na vigência de intervenção federal,
de estado de defesa ou de estado de sítio.
-/
def provPar1 : Proveniencia :=
  prov (art "60" (some "1"))
    "§ 1º A Constituição não poderá ser emendada na vigência de intervenção federal, de estado de defesa ou de estado de sítio."
    true "podeConcluirEmenda"

/--
§ 2º A proposta será discutida e votada em cada Casa do Congresso Nacional, em
dois turnos, considerando-se aprovada se obtiver, em ambos, três quintos dos
votos dos respectivos membros.
-/
def provPar2 : Proveniencia :=
  prov (art "60" (some "2"))
    "§ 2º A proposta será discutida e votada em cada Casa do Congresso Nacional, em dois turnos, considerando-se aprovada se obtiver, em ambos, três quintos dos votos dos respectivos membros."
    true "casaAprovada"

/--
§ 3º A emenda à Constituição será promulgada pelas Mesas da Câmara dos Deputados
e do Senado Federal, com o respectivo número de ordem.
-/
def provPar3 : Proveniencia :=
  prov (art "60" (some "3"))
    "§ 3º A emenda à Constituição será promulgada pelas Mesas da Câmara dos Deputados e do Senado Federal, com o respectivo número de ordem."
    true "podeConcluirEmenda"

/-- § 4º Não será objeto de deliberação a proposta de emenda tendente a abolir: -/
def provPar4 : Proveniencia :=
  prov (art "60" (some "4"))
    "§ 4º Não será objeto de deliberação a proposta de emenda tendente a abolir:"
    true "tendeAAbolir"

/-- I - a forma federativa de Estado; -/
def provPar4i : Proveniencia :=
  prov (art "60" (some "4") (some "I"))
    "I - a forma federativa de Estado;"
    true "tendeAAbolir"

/-- II - o voto direto, secreto, universal e periódico; -/
def provPar4ii : Proveniencia :=
  prov (art "60" (some "4") (some "II"))
    "II - o voto direto, secreto, universal e periódico;"
    true "tendeAAbolir"

/-- III - a separação dos Poderes; -/
def provPar4iii : Proveniencia :=
  prov (art "60" (some "4") (some "III"))
    "III - a separação dos Poderes;"
    true "tendeAAbolir"

/-- IV - os direitos e garantias individuais. -/
def provPar4iv : Proveniencia :=
  prov (art "60" (some "4") (some "IV"))
    "IV - os direitos e garantias individuais."
    true "tendeAAbolir"

/--
§ 5º A matéria constante de proposta de emenda rejeitada ou havida por
prejudicada não pode ser objeto de nova proposta na mesma sessão legislativa.
-/
def provPar5 : Proveniencia :=
  prov (art "60" (some "5"))
    "§ 5º A matéria constante de proposta de emenda rejeitada ou havida por prejudicada não pode ser objeto de nova proposta na mesma sessão legislativa."
    true "paragrafo5Veda"

#guard provIncisoIII.texto.contains "Assembléias" = true
#guard provPar4ii.texto.contains "periódico" = true

/-! ## Quórum da composição atual

Interpretação: "três quintos dos votos dos respectivos membros" exige um número
de votos favoráveis `v` tal que `v / membros ≥ 3/5`, isto é `5 * v ≥ 3 * membros`.
O denominador é a composição da Casa, não o número de presentes. O limiar é o
menor natural que cumpre a desigualdade. 307 não é três quintos de 513, porque
`307 * 5 = 1535` e `3 * 513 = 1539`. O mesmo vale para 48 e 81 (`240 < 243`).
-/

theorem tresQuintosDaCamaraAtual (v : Nat) :
    quorumMinimo 3 5 513 = 308 ∧ (3 * 513 ≤ v * 5 ↔ 308 ≤ v) := by
  refine ⟨rfl, ?_⟩
  have h := quorumMinimo_iff (Nat.succ_pos 4) (num := 3) (den := 5) (mem := 513) (v := v)
  rw [show quorumMinimo 3 5 513 = 308 from rfl] at h
  exact h.symm

theorem tresQuintosDoSenadoAtual (v : Nat) :
    quorumMinimo 3 5 81 = 49 ∧ (3 * 81 ≤ v * 5 ↔ 49 ≤ v) := by
  refine ⟨rfl, ?_⟩
  have h := quorumMinimo_iff (Nat.succ_pos 4) (num := 3) (den := 5) (mem := 81) (v := v)
  rw [show quorumMinimo 3 5 81 = 49 from rfl] at h
  exact h.symm

theorem umTercoDaCamaraAtual (v : Nat) :
    quorumMinimo 1 3 513 = 171 ∧ (1 * 513 ≤ v * 3 ↔ 171 ≤ v) := by
  refine ⟨rfl, ?_⟩
  have h := quorumMinimo_iff (Nat.succ_pos 2) (num := 1) (den := 3) (mem := 513) (v := v)
  rw [show quorumMinimo 1 3 513 = 171 from rfl] at h
  exact h.symm

theorem umTercoDoSenadoAtual (v : Nat) :
    quorumMinimo 1 3 81 = 27 ∧ (1 * 81 ≤ v * 3 ↔ 27 ≤ v) := by
  refine ⟨rfl, ?_⟩
  have h := quorumMinimo_iff (Nat.succ_pos 2) (num := 1) (den := 3) (mem := 81) (v := v)
  rw [show quorumMinimo 1 3 81 = 27 from rfl] at h
  exact h.symm

theorem truncamentoNaoAtingeTresQuintos :
    atendeFracao 307 3 5 513 = false ∧
    atendeFracao 308 3 5 513 = true ∧
    atendeFracao 48 3 5 81 = false ∧
    atendeFracao 49 3 5 81 = true ∧
    atendeFracao 170 1 3 513 = false ∧
    atendeFracao 171 1 3 513 = true ∧
    atendeFracao 26 1 3 81 = false ∧
    atendeFracao 27 1 3 81 = true := by fecha

#guard quorumMinimo 3 5 composicaoAtual.deputados = 308
#guard quorumMinimo 3 5 composicaoAtual.senadores = 49
#guard quorumMinimo 1 3 composicaoAtual.deputados = 171
#guard quorumMinimo 1 3 composicaoAtual.senadores = 27

/-! ## Leituras que o texto não fecha -/

inductive RegimeExcepcional where
  | nenhum
  | intervencaoFederal
  | estadoDeDefesa
  | estadoDeSitio
  deriving DecidableEq, Repr, BEq

def regimeVigente : RegimeExcepcional → Bool
  | .nenhum => false
  | .intervencaoFederal | .estadoDeDefesa | .estadoDeSitio => true

/--
O § 1º diz "não poderá ser emendada", não "não será objeto de deliberação"
(essa frase é do § 4º). `vedaSomenteConclusao` acompanha o verbo "emendada".
`vedaDeliberacao` estende o obstáculo à discussão e à votação.
-/
inductive LeituraLimiteCircunstancial where
  | vedaDeliberacao
  | vedaSomenteConclusao
  deriving DecidableEq, Repr, BEq

/--
"Maioria relativa de seus membros": "relativa" puxa para mais favoráveis do que
contrários; "de seus membros" puxa para maioria dos integrantes.
-/
inductive LeituraMaioriaRelativa where
  | maisFavoraveisQueContrarios
  | maioriaDosMembros
  deriving DecidableEq, Repr, BEq

/--
O inciso III nomeia Assembléias Legislativas. O art. 32 nomeia, para o Distrito
Federal, a Câmara Legislativa. A segunda leitura conta essa Câmara no denominador
e entre os proponentes.
-/
inductive LeituraUnidadesProponentes where
  | somenteAssembleiasEstaduais
  | incluiCamaraLegislativaDoDF
  deriving DecidableEq, Repr, BEq

/--
O § 4º lista quatro incisos e não menciona o próprio art. 60. Proteger o
procedimento de emenda contra emenda é a tese da dupla revisão, tratada aqui
como escolha, não como fato.
-/
inductive LeituraDuplaRevisao where
  | naoProtegeOArt60
  | protegeOArt60
  deriving DecidableEq, Repr, BEq

/--
Leitura plana: o § 2º manda discutir e votar toda proposta, e o § 4º proíbe
deliberar a que tende a abolir. Leitura da especialidade: o § 4º filtra antes,
e o § 2º só alcança proposta admitida à deliberação.
-/
inductive LeituraParagrafos2e4 where
  | plana
  | especialidade
  deriving DecidableEq, Repr, BEq

/--
"Matéria constante" não vem com critério. As duas leituras comparam
identificadores fornecidos de fora: o da proposta, ou o tema em que alguém a classificou.
-/
inductive LeituraMateria where
  | mesmoIdentificador
  | mesmoTema
  deriving DecidableEq, Repr, BEq

/--
O adjetivo "periódico" do § 4º, II, não está no caput do art. 14. A frase inteira
aparece uma vez na página consolidada (`Fonte.ocorrenciasFraseVotoPetreo`).
`mandatoFixoBasta` trata prazo certo de mandato, como os oito anos do art. 46, § 1º,
como realização do adjetivo. `exigeAdjetivoExpresso` não.
-/
inductive LeituraVotoPeriodico where
  | exigeAdjetivoExpresso
  | mandatoFixoBasta
  deriving DecidableEq, Repr, BEq

structure LeiturasArt60 where
  circunstancial : LeituraLimiteCircunstancial
  unidades : LeituraUnidadesProponentes
  duplaRevisao : LeituraDuplaRevisao
  paragrafos : LeituraParagrafos2e4
  materia : LeituraMateria
  votoPeriodico : LeituraVotoPeriodico
  deriving DecidableEq, Repr, BEq

/--
Leitura de trabalho, não uma tese sobre a doutrina correta: acompanha o verbo
do § 1º, o substantivo "Assembléias" do inciso III, a lista fechada do § 4º,
a especialidade entre os §§ 2º e 4º, o identificador estrito de matéria e a
exigência de texto expresso para "periódico".
-/
def leituraDeTrabalho : LeiturasArt60 where
  circunstancial := .vedaSomenteConclusao
  unidades := .somenteAssembleiasEstaduais
  duplaRevisao := .naoProtegeOArt60
  paragrafos := .especialidade
  materia := .mesmoIdentificador
  votoPeriodico := .exigeAdjetivoExpresso

/-! ## Predicados -/

structure VotoAssembleia where
  membros : Nat
  favoraveis : Nat
  contrarios : Nat
  deriving DecidableEq, Repr, BEq

def maioriaRelativa (l : LeituraMaioriaRelativa) (v : VotoAssembleia) : Bool :=
  match l with
  | .maisFavoraveisQueContrarios => v.contrarios.blt v.favoraveis
  | .maioriaDosMembros => v.membros.blt (v.favoraveis * 2)

inductive Iniciativa where
  | deputados (assinaturas : Nat)
  | senadores (assinaturas : Nat)
  | presidente
  | assembleias (estaduaisFavoraveis : Nat) (dfFavoravel : Nat) (cadaUmaAtende : Bool)
  deriving DecidableEq, Repr, BEq

def denominador (l : LeituraUnidadesProponentes) (o : OrgaosFederativos) : Nat :=
  match l with
  | .somenteAssembleiasEstaduais => o.assembleiasEstaduais
  | .incluiCamaraLegislativaDoDF => o.assembleiasEstaduais + o.camaraLegislativaDF

def contaProponentes (l : LeituraUnidadesProponentes) (estaduais df : Nat) : Nat :=
  match l with
  | .somenteAssembleiasEstaduais => estaduais
  | .incluiCamaraLegislativaDoDF => estaduais + df

/--
Iniciativa do inciso III: cada proponente contado já atendeu à leitura de
maioria escolhida, o número não excede o denominador e é mais da metade dele.
-/
def iniciativaAssembleias (l : LeituraUnidadesProponentes) (o : OrgaosFederativos)
    (estaduais df : Nat) (cadaUma : Bool) : Bool :=
  let n := contaProponentes l estaduais df
  let d := denominador l o
  cadaUma && n.ble d && maisDaMetade n d

def iniciativaOk (l : LeiturasArt60) (comp : Composicao) : Iniciativa → Bool
  | .deputados n => atendeFracao n 1 3 comp.deputados
  | .senadores n => atendeFracao n 1 3 comp.senadores
  | .presidente => true
  | .assembleias estaduais df cadaUma =>
      iniciativaAssembleias l.unidades comp.orgaos estaduais df cadaUma

structure VotacaoCasa where
  primeiroTurno : Nat
  segundoTurno : Nat
  deriving DecidableEq, Repr, BEq

/-- Dois turnos, os dois com três quintos dos membros. Um turno curto não aprova a Casa. -/
def casaAprovada (membros : Nat) : Option VotacaoCasa → Bool
  | none => false
  | some v =>
      atendeFracao v.primeiroTurno 3 5 membros &&
      atendeFracao v.segundoTurno 3 5 membros

/--
Classificador externo. `true` não é prova de que a proposta tende a abolir:
`tendente a abolir` é `ClausulaAberta.tendenteAAbolir`. O predicado só combina
os quatro incisos, mais o art. 60 se a leitura da dupla revisão estiver ligada.
-/
structure ClassificacaoPetrea where
  formaFederativa : Bool
  votoDiretoSecretoUniversalPeriodico : Bool
  separacaoDosPoderes : Bool
  direitosEGarantiasIndividuais : Bool
  procedimentoDoArt60 : Bool
  deriving DecidableEq, Repr, BEq

def classificacaoVazia : ClassificacaoPetrea where
  formaFederativa := false
  votoDiretoSecretoUniversalPeriodico := false
  separacaoDosPoderes := false
  direitosEGarantiasIndividuais := false
  procedimentoDoArt60 := false

def tendeAAbolir (l : LeituraDuplaRevisao) (c : ClassificacaoPetrea) : Bool :=
  c.formaFederativa || c.votoDiretoSecretoUniversalPeriodico || c.separacaoDosPoderes ||
    c.direitosEGarantiasIndividuais ||
      (match l with
        | .protegeOArt60 => c.procedimentoDoArt60
        | .naoProtegeOArt60 => false)

structure Materia where
  identificador : Nat
  tema : Nat
  deriving DecidableEq, Repr, BEq

def mesmaMateria (l : LeituraMateria) (anterior nova : Materia) : Bool :=
  match l with
  | .mesmoIdentificador => anterior.identificador == nova.identificador
  | .mesmoTema => anterior.tema == nova.tema

inductive DestinoAnterior where
  | rejeitada
  | prejudicada
  | aprovada
  | emTramitacao
  deriving DecidableEq, Repr, BEq

structure RegistroSessao where
  materia : Materia
  sessao : Nat
  destino : DestinoAnterior
  deriving DecidableEq, Repr, BEq

def paragrafo5Veda (l : LeituraMateria) (anterior : Option RegistroSessao)
    (nova : Materia) (sessao : Nat) : Bool :=
  match anterior with
  | none => false
  | some r =>
      r.sessao == sessao &&
        (r.destino == .rejeitada || r.destino == .prejudicada) &&
          mesmaMateria l r.materia nova

/--
`textoExplicito` é verdadeiro só se algum dispositivo transcrito, fora o próprio
§ 4º, II, chama o voto de periódico. No caput do art. 14 isso é falso.
`mandatoComPrazoFixo` registra, por exemplo, o mandato de oito anos.
-/
def votoPeriodicoReconhecido (l : LeituraVotoPeriodico)
    (textoExplicito mandatoComPrazoFixo : Bool) : Bool :=
  match l with
  | .exigeAdjetivoExpresso => textoExplicito
  | .mandatoFixoBasta => textoExplicito || mandatoComPrazoFixo

structure Proposta where
  iniciativa : Iniciativa
  regime : RegimeExcepcional
  camara : Option VotacaoCasa
  senado : Option VotacaoCasa
  classificacao : ClassificacaoPetrea
  materia : Materia
  sessao : Nat
  anterior : Option RegistroSessao
  mesasPromulgaram : Bool
  deriving DecidableEq, Repr, BEq

def podeSerDeliberada (l : LeiturasArt60) (comp : Composicao) (p : Proposta) : Bool :=
  iniciativaOk l comp p.iniciativa &&
    !paragrafo5Veda l.materia p.anterior p.materia p.sessao &&
      !((l.circunstancial == .vedaDeliberacao) && regimeVigente p.regime) &&
        !((l.paragrafos == .especialidade) && tendeAAbolir l.duplaRevisao p.classificacao)

/--
Conclusão da emenda na leitura da especialidade. O regime vigente bloqueia a
conclusão nas duas leituras do § 1º, porque o verbo do texto é "emendada".
Sem promulgação pelas Mesas, o § 3º não se cumpre. Não há, neste modelo, ato
de promulgação pelo Presidente da República.
-/
def podeConcluirEmenda (l : LeiturasArt60) (comp : Composicao) (p : Proposta) : Bool :=
  l.paragrafos == .especialidade &&
    podeSerDeliberada l comp p &&
      casaAprovada comp.deputados p.camara &&
        casaAprovada comp.senadores p.senado &&
          !regimeVigente p.regime &&
            p.mesasPromulgaram &&
              !tendeAAbolir l.duplaRevisao p.classificacao

/-! ## Antinomia aparente dos §§ 2º e 4º

"Deliberação", neste teorema, é discussão e votação. Essa identificação é
hipótese da leitura plana, não uma palavra do § 4º.
-/

def Paragrafo2Plano (apresentada discutida votada : Bool) : Prop :=
  apresentada = true → discutida = true ∧ votada = true

def Paragrafo4 (tende discutida votada : Bool) : Prop :=
  tende = true → ¬ (discutida = true ∧ votada = true)

/-- O § 2º, se só vale para proposta admitida. -/
def Paragrafo2Especial (admitida discutida votada : Bool) : Prop :=
  admitida = true → discutida = true ∧ votada = true

theorem leituraPlanaParagrafos2e4Inconsistente (discutida votada : Bool)
    (h2 : Paragrafo2Plano true discutida votada)
    (h4 : Paragrafo4 true discutida votada) : False := by
  exact h4 rfl (h2 rfl)

theorem paragrafosCompativeisQuandoNaoTende :
    Paragrafo2Plano true true true ∧ Paragrafo4 false true true := by
  constructor
  · intro _
    constructor <;> rfl
  · intro h
    cases h

theorem especialidadeNaoDiscutePropostaExcluida :
    Paragrafo4 true false false ∧ Paragrafo2Especial false false false := by
  constructor
  · intro _ h
    cases h.1
  · intro h
    cases h

/-! ## Exemplos -/

def votosCheios : Option VotacaoCasa :=
  some { primeiroTurno := 308, segundoTurno := 308 }

def votosSenado : Option VotacaoCasa :=
  some { primeiroTurno := 49, segundoTurno := 49 }

def materiaUm : Materia := { identificador := 1, tema := 7 }

def propostaValida : Proposta where
  iniciativa := .presidente
  regime := .nenhum
  camara := votosCheios
  senado := votosSenado
  classificacao := classificacaoVazia
  materia := materiaUm
  sessao := 2026
  anterior := none
  mesasPromulgaram := true

/-- Há caminho de emenda: iniciativa presidencial, regime comum, dois turnos em cada Casa, Mesas. -/
theorem existeCaminhoValido :
    podeConcluirEmenda leituraDeTrabalho composicaoAtual propostaValida = true := rfl

theorem existeCaminhoValidoExiste :
    ∃ p : Proposta, podeConcluirEmenda leituraDeTrabalho composicaoAtual p = true :=
  ⟨propostaValida, existeCaminhoValido⟩

def propostaNoSitio : Proposta :=
  { propostaValida with regime := .estadoDeSitio }

/--
O § 1º e o § 2º cabem no mesmo modelo: os votos que bastariam não concluem a
emenda durante o estado de sítio, e concluem quando o regime não está vigente.
-/
theorem sitioNaoAnulaOProcedimento :
    podeConcluirEmenda leituraDeTrabalho composicaoAtual propostaNoSitio = false ∧
    casaAprovada composicaoAtual.deputados propostaNoSitio.camara = true ∧
    casaAprovada composicaoAtual.senadores propostaNoSitio.senado = true ∧
    podeConcluirEmenda leituraDeTrabalho composicaoAtual propostaValida = true := by fecha

/--
Dado: proposta de 171 deputados, um terço de 513, na vigência de estado de sítio.
Quando: a leitura estende o § 1º à deliberação.
Então: a iniciativa basta e a deliberação não ocorre.
A leitura presa ao verbo "emendada" não bloqueia a deliberação e continua
impedindo a conclusão enquanto o regime durar.
-/
def pecUmTercoNoSitio : Proposta where
  iniciativa := .deputados 171
  regime := .estadoDeSitio
  camara := none
  senado := none
  classificacao := classificacaoVazia
  materia := materiaUm
  sessao := 2026
  anterior := none
  mesasPromulgaram := false

def leituraQueVedaDeliberacao : LeiturasArt60 :=
  { leituraDeTrabalho with circunstancial := .vedaDeliberacao }

theorem pecDeUmTercoDuranteSitioTemIniciativa :
    iniciativaOk leituraDeTrabalho composicaoAtual pecUmTercoNoSitio.iniciativa = true := rfl

theorem pecDeUmTercoDuranteSitioNaoPodeSerDeliberada :
    podeSerDeliberada leituraQueVedaDeliberacao composicaoAtual pecUmTercoNoSitio = false ∧
    podeConcluirEmenda leituraDeTrabalho composicaoAtual pecUmTercoNoSitio = false := by fecha

theorem leiturasDoParagrafo1Divergem :
    podeSerDeliberada leituraQueVedaDeliberacao composicaoAtual propostaNoSitio = false ∧
    podeSerDeliberada leituraDeTrabalho composicaoAtual propostaNoSitio = true ∧
    podeConcluirEmenda leituraDeTrabalho composicaoAtual propostaNoSitio = false := by fecha

theorem osTresRegimesBloqueiam :
    regimeVigente .intervencaoFederal = true ∧
    regimeVigente .estadoDeDefesa = true ∧
    regimeVigente .estadoDeSitio = true ∧
    regimeVigente .nenhum = false := by fecha

theorem assinaturaAbaixoDoTercoNaoInicia :
    iniciativaOk leituraDeTrabalho composicaoAtual (.deputados 170) = false ∧
    iniciativaOk leituraDeTrabalho composicaoAtual (.deputados 171) = true ∧
    iniciativaOk leituraDeTrabalho composicaoAtual (.senadores 26) = false ∧
    iniciativaOk leituraDeTrabalho composicaoAtual (.senadores 27) = true ∧
    iniciativaOk leituraDeTrabalho composicaoAtual .presidente = true := by fecha

/-- Treze assembléias e a Câmara Legislativa: as leituras do inciso III divergem. -/
theorem leiturasDoDistritoFederalDivergem :
    iniciativaAssembleias .somenteAssembleiasEstaduais composicaoAtual.orgaos 13 1 true = false ∧
    iniciativaAssembleias .incluiCamaraLegislativaDoDF composicaoAtual.orgaos 13 1 true = true := by fecha

/-- Seis votos a quatro, em casa de 21 membros: relativa e maioria dos membros divergem. -/
def votoQueSeparaAsLeituras : VotoAssembleia :=
  { membros := 21, favoraveis := 6, contrarios := 4 }

theorem leiturasDaMaioriaRelativaDivergem :
    maioriaRelativa .maisFavoraveisQueContrarios votoQueSeparaAsLeituras = true ∧
    maioriaRelativa .maioriaDosMembros votoQueSeparaAsLeituras = false := by fecha

theorem maioriaDaAssembleiaCondicionaAIniciativa :
    iniciativaOk leituraDeTrabalho composicaoAtual (.assembleias 14 0 false) = false ∧
    iniciativaOk leituraDeTrabalho composicaoAtual (.assembleias 14 0 true) = true := by fecha

def classificacaoSoDoProcedimento : ClassificacaoPetrea :=
  { classificacaoVazia with procedimentoDoArt60 := true }

def propostaQueSoMexeNoProcedimento : Proposta :=
  { propostaValida with classificacao := classificacaoSoDoProcedimento }

def leituraQueProtegeOArt60 : LeiturasArt60 :=
  { leituraDeTrabalho with duplaRevisao := .protegeOArt60 }

/--
Dado um classificador que marca só o procedimento do art. 60, as leituras da
dupla revisão divergem. O classificador é hipótese. O teorema não diz que
alterar o quórum tende a abolir o art. 60.
-/
theorem duplaRevisaoDivergeSobClassificador :
    tendeAAbolir .naoProtegeOArt60 classificacaoSoDoProcedimento = false ∧
    tendeAAbolir .protegeOArt60 classificacaoSoDoProcedimento = true ∧
    podeConcluirEmenda leituraDeTrabalho composicaoAtual propostaQueSoMexeNoProcedimento = true ∧
    podeConcluirEmenda leituraQueProtegeOArt60 composicaoAtual propostaQueSoMexeNoProcedimento = false := by fecha

def registroRejeitado : RegistroSessao where
  materia := { identificador := 1, tema := 7 }
  sessao := 2026
  destino := .rejeitada

def materiaDoMesmoTema : Materia := { identificador := 2, tema := 7 }

theorem leiturasDeMateriaDivergem :
    paragrafo5Veda .mesmoIdentificador (some registroRejeitado) materiaDoMesmoTema 2026 = false ∧
    paragrafo5Veda .mesmoTema (some registroRejeitado) materiaDoMesmoTema 2026 = true := by fecha

theorem propostaRejeitadaNaoVoltaNaMesmaSessao :
    paragrafo5Veda .mesmoIdentificador (some registroRejeitado) materiaUm 2026 = true ∧
    paragrafo5Veda .mesmoIdentificador (some { registroRejeitado with destino := .prejudicada }) materiaUm 2026 = true ∧
    paragrafo5Veda .mesmoIdentificador (some { registroRejeitado with destino := .aprovada }) materiaUm 2026 = false := by fecha

theorem propostaRejeitadaPodeVoltarNaSessaoSeguinte :
    paragrafo5Veda .mesmoIdentificador (some registroRejeitado) materiaUm 2027 = false := rfl

theorem semAsMesasNaoHaEmenda :
    podeConcluirEmenda leituraDeTrabalho composicaoAtual
      { propostaValida with mesasPromulgaram := false } = false := rfl

#guard casaAprovada 513 (some { primeiroTurno := 307, segundoTurno := 308 }) = false
#guard casaAprovada 513 (some { primeiroTurno := 308, segundoTurno := 307 }) = false
#guard casaAprovada 81 (some { primeiroTurno := 48, segundoTurno := 49 }) = false
#guard casaAprovada 81 (some { primeiroTurno := 49, segundoTurno := 49 }) = true

theorem leiturasDeVotoPeriodicoDivergem :
    votoPeriodicoReconhecido .exigeAdjetivoExpresso false true = false ∧
    votoPeriodicoReconhecido .mandatoFixoBasta false true = true := by fecha

def provenienciasArt60 : List Proveniencia := [
  provCaput, provIncisoI, provIncisoII, provIncisoIII,
  provPar1, provPar2, provPar3, provPar4, provPar4i, provPar4ii, provPar4iii, provPar4iv,
  provPar5
]

end Constitution.Art60
