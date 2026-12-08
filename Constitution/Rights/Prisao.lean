/-
Art. 5º, caput e incisos LXI e LXII. A EC n.º 142 acrescentou outros incisos
ao art. 5º e não reescreveu estes dois: no consolidado eles não têm nota de
redação nova.
-/

import Constitution.Basic

set_option autoImplicit false


namespace Constitution.Rights.Prisao

open Constitution.Basic

/--
Art. 5º Todos são iguais perante a lei, sem distinção de qualquer natureza,
garantindo-se aos brasileiros e aos estrangeiros residentes no País a
inviolabilidade do direito à vida, à liberdade, à igualdade, à segurança e à
propriedade, nos termos seguintes:
-/
def provCaput : Proveniencia :=
  prov (art "5")
    "Art. 5º Todos são iguais perante a lei, sem distinção de qualquer natureza, garantindo-se aos brasileiros e aos estrangeiros residentes no País a inviolabilidade do direito à vida, à liberdade, à igualdade, à segurança e à propriedade, nos termos seguintes:"
    true "destinatarioDoCaput"

/--
LXI - ninguém será preso senão em flagrante delito ou por ordem escrita e
fundamentada de autoridade judiciária competente, salvo nos casos de
transgressão militar ou crime propriamente militar, definidos em lei;
-/
def provLxi : Proveniencia :=
  prov (art "5" none (some "LXI"))
    "LXI - ninguém será preso senão em flagrante delito ou por ordem escrita e fundamentada de autoridade judiciária competente, salvo nos casos de transgressão militar ou crime propriamente militar, definidos em lei;"
    true "prisaoPermitidaPeloInciso"

/--
LXII - a prisão de qualquer pessoa e o local onde se encontre serão comunicados
imediatamente ao juiz competente e à família do preso ou à pessoa por ele indicada;
-/
def provLxii : Proveniencia :=
  prov (art "5" none (some "LXII"))
    "LXII - a prisão de qualquer pessoa e o local onde se encontre serão comunicados imediatamente ao juiz competente e à família do preso ou à pessoa por ele indicada;"
    true "conteudoEDestinatarios"

inductive Pessoa where
  | brasileiro
  | estrangeiroResidente
  | estrangeiroNaoResidente
  deriving DecidableEq, Repr, BEq

/-- Destinatários nomeados no caput. -/
def destinatarioDoCaput : Pessoa → Bool
  | .brasileiro | .estrangeiroResidente => true
  | .estrangeiroNaoResidente => false

/--
O caput lista brasileiros e estrangeiros residentes. O inciso LXI diz "ninguém".
As duas leituras divergem para o estrangeiro não residente.
-/
inductive LeituraAlcanceLXI where
  | somenteDestinatariosDoCaput
  | ninguemDoInciso
  deriving DecidableEq, Repr, BEq

inductive FundamentoDaPrisao where
  | flagrante
  | ordemJudicial (escrita fundamentada competente : Bool)
  | militar (transgressao crimeProprio definidaEmLei : Bool)
  | semFundamento
  deriving DecidableEq, Repr, BEq

def ordemValida (escrita fundamentada competente : Bool) : Bool :=
  escrita && fundamentada && competente

/-- A exceção militar só abre se o caso for de transgressão ou crime militar e estiver definido em lei. -/
def excecaoMilitar (transgressao crimeProprio definidaEmLei : Bool) : Bool :=
  (transgressao || crimeProprio) && definidaEmLei

/--
O que o inciso decide, dados os fatos classificatórios. "Flagrante delito",
"autoridade judiciária competente" e "fundamentada" continuam cláusulas abertas:
entram como booleanos fornecidos, não como teoremas.
-/
def prisaoPermitidaPeloInciso : FundamentoDaPrisao → Bool
  | .flagrante => true
  | .ordemJudicial escrita fundamentada competente =>
      ordemValida escrita fundamentada competente
  | .militar transgressao crimeProprio definidaEmLei =>
      excecaoMilitar transgressao crimeProprio definidaEmLei
  | .semFundamento => false

/--
`true` significa: esta leitura diz que o inciso proíbe a prisão.
Na leitura do caput, o inciso não é aplicado a quem o caput não nomeia;
isso não afirma que a prisão seja lícita por outro fundamento.
-/
def prisaoProibida (l : LeituraAlcanceLXI) (pessoa : Pessoa) (f : FundamentoDaPrisao) : Bool :=
  let alcancado :=
    match l with
    | .somenteDestinatariosDoCaput => destinatarioDoCaput pessoa
    | .ninguemDoInciso => true
  alcancado && !prisaoPermitidaPeloInciso f

theorem prisaoSemFlagranteNemOrdemEProibida :
    prisaoProibida .ninguemDoInciso .brasileiro .semFundamento = true ∧
    prisaoProibida .ninguemDoInciso .brasileiro .flagrante = false := by fecha

theorem ordemEscritaSemFundamentacaoNaoBasta :
    prisaoProibida .ninguemDoInciso .brasileiro (.ordemJudicial true false true) = true ∧
    prisaoProibida .ninguemDoInciso .brasileiro (.ordemJudicial true true false) = true ∧
    prisaoProibida .ninguemDoInciso .brasileiro (.ordemJudicial false true true) = true ∧
    prisaoProibida .ninguemDoInciso .brasileiro (.ordemJudicial true true true) = false := by fecha

theorem excecaoMilitarExigeLei :
    prisaoProibida .ninguemDoInciso .brasileiro (.militar true false false) = true ∧
    prisaoProibida .ninguemDoInciso .brasileiro (.militar false true true) = false ∧
    prisaoProibida .ninguemDoInciso .brasileiro (.militar false false true) = true := by fecha

theorem caputENinguemDivergem :
    prisaoProibida .somenteDestinatariosDoCaput .estrangeiroNaoResidente .semFundamento = false ∧
    prisaoProibida .ninguemDoInciso .estrangeiroNaoResidente .semFundamento = true ∧
    prisaoProibida .somenteDestinatariosDoCaput .estrangeiroResidente .semFundamento = true := by fecha

/-- "definidos em lei": o inciso não nomeia a lei. -/
def remissaoDefinidosEmLei : RemissaoVaga where
  origem := art "5" none (some "LXI")
  trecho := "definidos em lei"
  nota := "Remissão externa, sem número. Não é dispositivo constitucional citado."

/-! ## Inciso LXII -/

structure Comunicacao where
  comunicouPrisao : Bool
  comunicouLocal : Bool
  aoJuiz : Bool
  aFamilia : Bool
  aPessoaIndicada : Bool
  horas : Nat
  deriving DecidableEq, Repr, BEq

/-- Juiz competente e, em alternativa, família ou pessoa indicada. Os dois conteúdos: prisão e local. -/
def conteudoEDestinatarios (c : Comunicacao) : Bool :=
  c.comunicouPrisao && c.comunicouLocal && c.aoJuiz && (c.aFamilia || c.aPessoaIndicada)

/--
O inciso diz "imediatamente" e não fixa hora. `none` é o texto.
`some n` é leitura externa que importa um prazo máximo de n horas.
O número 24 não está no inciso.
-/
def tempestividade (leitura : Option Nat) (horas : Nat) : Option Bool :=
  match leitura with
  | none => none
  | some maximo => some (horas.ble maximo)

theorem imediatamenteNaoFixaPrazo :
    tempestividade none 24 = none := rfl

theorem leiturasNumericasDeImediataDivergem :
    tempestividade (some 24) 24 = some true ∧
    tempestividade (some 0) 24 = some false := by fecha

def comunicacaoCompleta : Comunicacao where
  comunicouPrisao := true
  comunicouLocal := true
  aoJuiz := true
  aFamilia := true
  aPessoaIndicada := false
  horas := 24

theorem comunicacaoExigeJuizEFamiliaOuIndicada :
    conteudoEDestinatarios comunicacaoCompleta = true ∧
    conteudoEDestinatarios { comunicacaoCompleta with aFamilia := false } = false ∧
    conteudoEDestinatarios { comunicacaoCompleta with aFamilia := false, aPessoaIndicada := true } = true ∧
    conteudoEDestinatarios { comunicacaoCompleta with aoJuiz := false } = false ∧
    conteudoEDestinatarios { comunicacaoCompleta with comunicouLocal := false } = false := by fecha

/--
O dever de comunicação não recebe a licitude da prisão. O inciso LXII fala em
"qualquer pessoa". Uma prisão sem fundamento no LXI ainda tem o dever do LXII
quando os fatos da comunicação se cumprem.
-/
theorem comunicacaoNaoDependeDaLicitude :
    prisaoProibida .ninguemDoInciso .brasileiro .semFundamento = true ∧
    conteudoEDestinatarios comunicacaoCompleta = true := by fecha

def provenienciasPrisao : List Proveniencia := [provCaput, provLxi, provLxii]

end Constitution.Rights.Prisao
