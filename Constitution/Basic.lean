/-
Tipos compartilhados: dispositivo, proveniência, quórum e o único axioma
do projeto. Identificadores em ASCII; o texto oficial fica nos comentários
e no campo `texto` de cada `Proveniencia`.
-/

import Constitution.Fonte

set_option autoImplicit false


namespace Constitution.Basic

/-! ## Dispositivo e proveniência -/

/-- Identidade estável de um dispositivo, para remissão e auditoria. -/
structure DispositivoId where
  ato : String := "CF/88"
  artigo : String
  paragrafo : Option String := none
  inciso : Option String := none
  alinea : Option String := none
  deriving DecidableEq, Repr, BEq

def art (artigo : String) (paragrafo : Option String := none)
    (inciso : Option String := none) (alinea : Option String := none) : DispositivoId :=
  { artigo, paragrafo, inciso, alinea }

/-- Artigo do Ato das Disposições Constitucionais Transitórias. O `ato` separa do art. homônimo da parte permanente. -/
def adct (artigo : String) (paragrafo : Option String := none)
    (inciso : Option String := none) (alinea : Option String := none) : DispositivoId :=
  { ato := "ADCT", artigo, paragrafo, inciso, alinea }

def DispositivoId.rotulo (d : DispositivoId) : String :=
  let paragrafo := d.paragrafo.elim "" fun p => " § " ++ p
  let inciso := d.inciso.elim "" fun i => " " ++ i
  let alinea := d.alinea.elim "" fun a => " " ++ a
  s!"{d.ato} art. {d.artigo}{paragrafo}{inciso}{alinea}"

/--
Metadado preso a cada regra. `operacional = false` significa que o enunciado
foi transcrito e ainda não virou predicado decidível.
-/
structure Proveniencia where
  dispositivo : DispositivoId
  texto : String
  url : String
  recuperadoEm : String
  operacional : Bool
  nomeLean : String
  deriving DecidableEq, Repr

def prov (dispositivo : DispositivoId) (texto : String) (operacional : Bool := true)
    (nomeLean : String := "") (url : String := Fonte.urlConsolidada) : Proveniencia where
  dispositivo := dispositivo
  texto := texto
  url := url
  recuperadoEm := Fonte.recuperadoEm
  operacional := operacional
  nomeLean := nomeLean

/-- Remissão que o texto faz sem apontar um artigo. -/
structure RemissaoVaga where
  origem : DispositivoId
  trecho : String
  nota : String
  deriving DecidableEq, Repr

inductive TipoReferencia where
  | textual
  | semantica
  | externa
  deriving DecidableEq, Repr

/-- Ligação entre dispositivos. `semantica` não é citação numérica. -/
structure Referencia where
  origem : DispositivoId
  destino : DispositivoId
  tipo : TipoReferencia
  nota : String
  deriving DecidableEq, Repr

inductive StatusReferencia where
  | resolvida
  | destinoNaoFormalizado
  | destinoAusenteDoRecorte
  | externa
  deriving DecidableEq, Repr

/--
`vistos` são âncoras confirmadas na página e ainda sem `Proveniencia`.
`destinoAusenteDoRecorte` não quer dizer "revogado": este recorte não tem
o corpus inteiro. A diferença para `destinoNaoFormalizado` é só se a âncora
entrou na lista conferida.
-/
def statusDe (modelados vistos : List DispositivoId) (r : Referencia) : StatusReferencia :=
  match r.tipo with
  | .externa => .externa
  | .textual | .semantica =>
      if modelados.contains r.destino then .resolvida
      else if vistos.contains r.destino then .destinoNaoFormalizado
      else .destinoAusenteDoRecorte

/-- Busca de trecho. `String.toList` é `noncomputable` nesta toolchain. -/
def contem (haystack needle : String) : Bool :=
  haystack.contains needle

/-! ## Quórum

`atendeFracao votos num den membros` é a leitura adotada de uma fração dos
membros: `votos / membros ≥ num / den`, isto é `votos * den ≥ num * membros`.
A conta é de naturais. Não há ponto flutuante.

"Dos respectivos membros" é lido como a composição da Casa, não como os
presentes. O mínimo é o menor natural que satisfaz a desigualdade, calculado
por divisão inteira com teto: `(num * membros + den - 1) / den`.
-/

def atendeFracao (votos numerador denominador membros : Nat) : Bool :=
  (numerador * membros).ble (votos * denominador)

def quorumMinimo (numerador denominador membros : Nat) : Nat :=
  if denominador == 0 then 0
  else (numerador * membros + denominador - 1) / denominador

/-- Mais da metade, estrito: metade exata não basta. -/
def maisDaMetade (quantidade total : Nat) : Bool :=
  total.blt (quantidade * 2)

/-- O teto da fração é o menor natural que a satisfaz. -/
theorem quorumMinimo_iff {num den mem v : Nat} (hden : 0 < den) :
    quorumMinimo num den mem ≤ v ↔ num * mem ≤ v * den := by
  unfold quorumMinimo
  have hbeq : (den == 0) = false := by
    cases den with
    | zero => cases hden
    | succ _ => rfl
  rw [hbeq]
  have hnot : ¬ (false = true) := by
    intro h
    cases h
  rw [ite_eq_right hnot]
  rw [Nat.div_le_iff_le_mul hden]
  have h1 : 1 ≤ den := hden
  have lhs : num * mem + den - 1 = num * mem + (den - 1) :=
    Nat.add_sub_assoc h1 (num * mem)
  have rhs : v * den + den - 1 = v * den + (den - 1) :=
    Nat.add_sub_assoc h1 (v * den)
  rw [lhs, rhs]
  exact Nat.add_le_add_iff_right

/-- Fecha uma conjunção de igualdades que já reduzem. -/
syntax "fecha" : tactic

macro_rules
  | `(tactic| fecha) => `(tactic| (repeat constructor) <;> rfl)

inductive Casa where
  | camara
  | senado
  deriving DecidableEq, Repr, BEq

/-! ## Cláusulas sem critério operacional

O texto nomeia esses valores e não entrega um teste finito. O axioma abaixo
é a única asserção não definida do projeto. Nenhum teorema deve depender dele:
a auditoria rejeita essa dependência. Não há instância de `Decidable`.
-/

inductive ClausulaAberta where
  | uniaoIndissoluvel
  | estadoDemocraticoDeDireito
  | dignidadeDaPessoaHumana
  | valoresSociaisDoTrabalho
  | livreIniciativa
  | poderEmanaDoPovo
  | poderesIndependentesEHarmonicos
  | sociedadeLivreJustaSolidaria
  | desenvolvimentoNacional
  | erradicarPobrezaEMarginalizacao
  | reduzirDesigualdadesSociaisERegionais
  | bemDeTodosSemPreconceito
  | independenciaNacional
  | prevalenciaDosDireitosHumanos
  | autodeterminacaoDosPovos
  | naoIntervencao
  | igualdadeEntreOsEstados
  | defesaDaPaz
  | solucaoPacificaDosConflitos
  | repudioAoTerrorismo
  | repudioAoRacismo
  | cooperacaoEntreOsPovos
  | asiloPolitico
  | integracaoLatinoAmericana
  | tendenteAAbolir
  | flagranteDelito
  | autoridadeJudiciariaCompetente
  | fundamentacaoDaOrdem
  | imediatamente
  | definidaEmLei
  deriving DecidableEq, Repr, BEq

/-- Situação à qual uma cláusula aberta poderia aplicar-se. O modelo não a decide. -/
structure Situacao where
  id : Nat
  deriving DecidableEq, Repr

/--
Predicado não interpretado. Afirmar `predicadoAberto c s` não é teorema,
e negar também não é. A Constituição não foi transformada em procedimento
para estas cláusulas.
-/
axiom predicadoAberto : ClausulaAberta → Situacao → Prop

end Constitution.Basic
