/-
ADCT, art. 140, incluído pela EC n.º 142, de 3 de dezembro de 2026.

Texto do consolidado do Planalto em 2026-12-08 (o ADCT fecha essa página).
A página só do ADCT, `Fonte.urlAdctSeparada`, respondeu 404. O enunciado
foi conferido com `Fonte.urlEmenda142`: as palavras coincidem. A nota
"Incluído pela Emenda Constitucional nº 142, de 2026" está em
`Fonte.notasEditoriais` e não entra no `texto`.

O art. 6º da emenda está na página da emenda, não no consolidado.
-/

import Constitution.Basic
import Init.Omega

set_option autoImplicit false


namespace Constitution.ADCT.Art140

open Constitution.Basic
open Constitution.Fonte

/-! ## Identificadores -/

def idCaput : DispositivoId := adct "140"
def idPar1 : DispositivoId := adct "140" (some "1")
def idPar2 : DispositivoId := adct "140" (some "2")
def idArt144Par11 : DispositivoId := art "144" (some "11")
def idArt144Par12 : DispositivoId := art "144" (some "12")
def idArt144Par12i : DispositivoId := art "144" (some "12") (some "I")
def idArt144Par12ii : DispositivoId := art "144" (some "12") (some "II")
def idEc142Art6 : DispositivoId := { ato := "EC-142", artigo := "6" }
def idLei12351 : DispositivoId := { ato := "Lei-12351-2010", artigo := "nao-especificada" }
def idLeiNaoNomeada : DispositivoId := { ato := "lei-nao-nomeada", artigo := "nao-especificada" }

/-! ## Texto -/

/--
Art. 140. Em cada exercício, o montante equivalente a 10% (dez por cento) do
superávit financeiro do Fundo Social, de que trata a Lei nº 12.351, de 22 de
dezembro de 2010, apurado até 31 de dezembro do exercício anterior, será
destinado aos fundos de que trata o § 11 do art. 144 da Constituição Federal
na modalidade não reembolsável.
-/
def provCaput : Proveniencia :=
  prov idCaput
    "Art. 140. Em cada exercício, o montante equivalente a 10% (dez por cento) do superávit financeiro do Fundo Social, de que trata a Lei nº 12.351, de 22 de dezembro de 2010, apurado até 31 de dezembro do exercício anterior, será destinado aos fundos de que trata o § 11 do art. 144 da Constituição Federal na modalidade não reembolsável."
    true "fracaoAplicada"

/--
§ 1º Aplica-se ao montante de que trata o caput deste artigo a transferência
obrigatória prevista no § 12 do art. 144 da Constituição Federal.
-/
def provPar1 : Proveniencia :=
  prov idPar1
    "§ 1º Aplica-se ao montante de que trata o caput deste artigo a transferência obrigatória prevista no § 12 do art. 144 da Constituição Federal."
    true "transferenciaExata"

/--
§ 2º O disposto no caput deste artigo entrará em vigor à proporção de 1/3
(um terço) ao ano, a partir do exercício de 2027, atingindo sua integralidade
no exercício de 2029.
-/
def provPar2 : Proveniencia :=
  prov idPar2
    "§ 2º O disposto no caput deste artigo entrará em vigor à proporção de 1/3 (um terço) ao ano, a partir do exercício de 2027, atingindo sua integralidade no exercício de 2029."
    true "tercos"

/--
§ 11. A União instituirá o Fundo Nacional de Segurança Pública e o Fundo
Penitenciário Nacional, em conformidade com as respectivas políticas de
segurança pública e defesa social, cujos recursos poderão ser distribuídos
entre os Estados, o Distrito Federal e os Municípios, inclusive para fins de
operações de garantia da lei e da ordem, na forma da lei.
-/
def provArt144Par11 : Proveniencia :=
  prov idArt144Par11
    "§ 11. A União instituirá o Fundo Nacional de Segurança Pública e o Fundo Penitenciário Nacional, em conformidade com as respectivas políticas de segurança pública e defesa social, cujos recursos poderão ser distribuídos entre os Estados, o Distrito Federal e os Municípios, inclusive para fins de operações de garantia da lei e da ordem, na forma da lei."
    true "fundosDoParagrafo11"

/--
§ 12. A União repassará aos Estados e ao Distrito Federal, a título de
transferência obrigatória, independentemente de convênio ou instrumento congênere:
-/
def provArt144Par12 : Proveniencia :=
  prov idArt144Par12
    "§ 12. A União repassará aos Estados e ao Distrito Federal, a título de transferência obrigatória, independentemente de convênio ou instrumento congênere:"
    true "destinatariosDaTransferenciaObrigatoria"

/--
I - 50% (cinquenta por cento) dos recursos do Fundo Nacional de Segurança
Pública, de que trata o § 11 deste artigo; e
-/
def provArt144Par12i : Proveniencia :=
  prov idArt144Par12i
    "I - 50% (cinquenta por cento) dos recursos do Fundo Nacional de Segurança Pública, de que trata o § 11 deste artigo; e"
    true "aplicarCinquenta"

/--
II - 50% (cinquenta por cento) dos recursos do Fundo Penitenciário Nacional,
de que trata o § 11 deste artigo, excluídas as despesas de custeio e de
investimento do órgão executivo da política penitenciária nacional.
-/
def provArt144Par12ii : Proveniencia :=
  prov idArt144Par12ii
    "II - 50% (cinquenta por cento) dos recursos do Fundo Penitenciário Nacional, de que trata o § 11 deste artigo, excluídas as despesas de custeio e de investimento do órgão executivo da política penitenciária nacional."
    true "baseFunpen"

/--
Art. 6º Esta Emenda Constitucional entra em vigor na data de sua publicação.

O artigo não escreve o dia. A data está no fecho ("Brasília, 3 de dezembro de
2026") e no aviso "DOU 3.12.2026 - Edição extra", ambos na página da emenda e
já registrados em `Fonte`.
-/
def provEc142Art6 : Proveniencia :=
  prov idEc142Art6
    "Art. 6º Esta Emenda Constitucional entra em vigor na data de sua publicação."
    true "anoDaPublicacao" Fonte.urlEmenda142

#guard provCaput.texto.contains "10%" = true
#guard provCaput.texto.contains "31 de dezembro" = true
#guard provCaput.texto.contains "não reembolsável" = true
#guard provCaput.texto.contains "Incluído" = false
#guard provPar2.texto.contains "1/3" = true
#guard provPar2.texto.contains "2027" = true
#guard provPar2.texto.contains "2029" = true
#guard provPar2.texto.contains "dois terços" = false
#guard provEc142Art6.texto.contains "publicação" = true
#guard provEc142Art6.url = urlEmenda142

def remissaoFundoSocial : RemissaoVaga where
  origem := idCaput
  trecho := "de que trata a Lei nº 12.351, de 22 de dezembro de 2010"
  nota := "A lei identifica o fundo. O caput não cita artigo dela."

def remissaoFormaDaLei : RemissaoVaga where
  origem := idArt144Par11
  trecho := "na forma da lei"
  nota := "O § 11 não nomeia a lei. Não é o número da Lei nº 12.351."

/-! ## Invariantes

O § 2º dá o passo (um terço ao ano), o exercício inicial (2027) e o exercício
da integralidade (2029). São três exercícios. A conta abaixo prova, para todo
exercício:

* `tercos_monotono`, `fracaoAplicada_monotona`, `montanteMonotonoNoExercicio`:
  a proporção não diminui quando o exercício aumenta.
* `fracaoAplicada_naoExcedeDezPorCento`, `montanteNaoExcedeDezPorCento`:
  a fração não passa de 10% do superávit.
* `fracaoAplicada_integralDesde2029`, `montanteIntegralDesde2029`:
  de 2029 em diante a fração é os 10%.
* `fracaoAplicada_zeroAntesDe2027`, `montanteZeroAntesDe2027`:
  antes de 2027 a proporção do caput é zero. O texto diz "a partir do
  exercício de 2027"; o zero é essa leitura, não um numeral impresso para 2026.
* `passosDeUmTercoSomamAIntegralidade`: os três passos de um terço somam o inteiro.
  O § 2º não imprime "dois terços": 2028 é a soma de dois passos.
* `montanteEquivalenteSemResto`, `fracaoAplicada_emTrintavos`: a obrigação é a
  fração exata. Não há divisão que descarte resto.

"Superávit financeiro" entra como número já apurado. O artigo não define a
apuração. "Modalidade não reembolsável" é qualidade que o caput afirma.
-/

/-- Fração de naturais. A comparação cruza os produtos, sem ponto flutuante. -/
structure Fracao where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr, BEq

namespace Fracao

def mul (a b : Fracao) : Fracao where
  num := a.num * b.num
  den := a.den * b.den

/-- `a` e `b` são a mesma razão quando os produtos cruzados coincidem. -/
def igual (a b : Fracao) : Prop :=
  a.num * b.den = b.num * a.den

def le (a b : Fracao) : Prop :=
  a.num * b.den ≤ b.num * a.den

def igualB (a b : Fracao) : Bool :=
  a.num * b.den == b.num * a.den

def ble (a b : Fracao) : Bool :=
  (a.num * b.den).ble (b.num * a.den)

end Fracao

/-- Exercício em que o § 2º começa a proporção. -/
def exercicioInicial : Nat := 2027

/-- Exercício em que o § 2º atinge a integralidade. -/
def exercicioIntegral : Nat := 2029

/-- Passos de um terço entre o início e a integralidade, inclusive. -/
def passosDaProporcao : Nat := 3

/-- 10% (dez por cento), na fração escrita no caput. -/
def tetoDoCaput : Fracao := { num := 10, den := 100 }

/--
Coeficiente do caput, em terços. Antes de 2027 é 0. Em 2027 é 1, em 2028 é 2
e de 2029 em diante é 3. `exercicio - 2026` é a contagem dos passos: 2027 dá 1.
-/
def tercos (exercicio : Nat) : Nat :=
  if exercicio - 2026 < passosDaProporcao then exercicio - 2026 else passosDaProporcao

def proporcaoDoCaput (exercicio : Nat) : Fracao where
  num := tercos exercicio
  den := passosDaProporcao

/-- (terços / 3) × (10 / 100). -/
def fracaoAplicada (exercicio : Nat) : Fracao :=
  (proporcaoDoCaput exercicio).mul tetoDoCaput

/--
Montante normativo: a fração aplicada vezes o superávit apurado, sem dividir.
`num / den` seria outra leitura, tratada mais abaixo.
-/
def montanteExato (exercicio superavit : Nat) : Fracao where
  num := (fracaoAplicada exercicio).num * superavit
  den := (fracaoAplicada exercicio).den

/-- Quociente inteiro, só para a leitura externa que trunca. -/
def unidadesDaFracao (exercicio superavit : Nat) : Nat :=
  (fracaoAplicada exercicio).num * superavit / (fracaoAplicada exercicio).den

theorem tercos_le_tres (y : Nat) : tercos y ≤ 3 := by
  unfold tercos passosDaProporcao
  split <;> omega

theorem tercos_zero_antes (y : Nat) (h : y < exercicioInicial) : tercos y = 0 := by
  unfold tercos exercicioInicial passosDaProporcao at *
  have hzero : y - 2026 = 0 := by omega
  rw [hzero]
  rfl

theorem tercos_tres_desde (y : Nat) (h : exercicioIntegral ≤ y) : tercos y = passosDaProporcao := by
  unfold tercos
  have hnot : ¬ y - 2026 < passosDaProporcao := by
    unfold exercicioIntegral passosDaProporcao at *
    omega
  rw [ite_eq_right hnot]

theorem tercos_monotono {a b : Nat} (h : a ≤ b) : tercos a ≤ tercos b := by
  unfold tercos
  have hsub : a - 2026 ≤ b - 2026 := by omega
  split <;> split <;> omega

theorem fracaoAplicada_num (y : Nat) : (fracaoAplicada y).num = tercos y * 10 := by
  simp [fracaoAplicada, Fracao.mul, proporcaoDoCaput, tetoDoCaput, passosDaProporcao]

theorem fracaoAplicada_den (y : Nat) : (fracaoAplicada y).den = 300 := by
  simp [fracaoAplicada, Fracao.mul, proporcaoDoCaput, tetoDoCaput, passosDaProporcao]

theorem fracaoAplicada_monotona {a b : Nat} (h : a ≤ b) :
    Fracao.le (fracaoAplicada a) (fracaoAplicada b) := by
  simp only [Fracao.le, fracaoAplicada_num, fracaoAplicada_den]
  have hk := tercos_monotono h
  omega

theorem fracaoAplicada_naoExcedeDezPorCento (y : Nat) :
    Fracao.le (fracaoAplicada y) tetoDoCaput := by
  simp only [Fracao.le, fracaoAplicada_num, fracaoAplicada_den, tetoDoCaput]
  have hk := tercos_le_tres y
  omega

theorem fracaoAplicada_integralDesde2029 (y : Nat) (h : exercicioIntegral ≤ y) :
    Fracao.igual (fracaoAplicada y) tetoDoCaput := by
  simp only [Fracao.igual, fracaoAplicada_num, fracaoAplicada_den, tetoDoCaput]
  rw [tercos_tres_desde y h]
  rfl

theorem fracaoAplicada_zeroAntesDe2027 (y : Nat) (h : y < exercicioInicial) :
    (fracaoAplicada y).num = 0 := by
  unfold fracaoAplicada Fracao.mul proporcaoDoCaput tetoDoCaput
  rw [tercos_zero_antes y h]
  rfl

theorem montanteMonotonoNoExercicio {a b s : Nat} (h : a ≤ b) :
    Fracao.le (montanteExato a s) (montanteExato b s) := by
  simp only [Fracao.le, montanteExato, fracaoAplicada_num, fracaoAplicada_den]
  have hk := tercos_monotono h
  have hmul : (tercos a * 10) * s ≤ (tercos b * 10) * s :=
    Nat.mul_le_mul_right s (Nat.mul_le_mul_right 10 hk)
  have hden : ((tercos a * 10) * s) * 300 ≤ ((tercos b * 10) * s) * 300 :=
    Nat.mul_le_mul_right 300 hmul
  simpa [Nat.mul_assoc] using hden

theorem montanteNaoExcedeDezPorCento (y s : Nat) :
    Fracao.le (montanteExato y s) { num := 10 * s, den := 100 } := by
  simp only [Fracao.le, montanteExato, fracaoAplicada_num, fracaoAplicada_den]
  have hk := tercos_le_tres y
  have hmul : (tercos y * 10) * s ≤ (3 * 10) * s :=
    Nat.mul_le_mul_right s (Nat.mul_le_mul_right 10 hk)
  have hden : ((tercos y * 10) * s) * 100 ≤ ((3 * 10) * s) * 100 :=
    Nat.mul_le_mul_right 100 hmul
  have htopo : ((3 * 10) * s) * 100 = (10 * s) * 300 := by
    simp [Nat.mul_assoc, Nat.mul_comm]
  simpa [Nat.mul_assoc, htopo] using hden

theorem montanteIntegralDesde2029 (y s : Nat) (h : exercicioIntegral ≤ y) :
    Fracao.igual (montanteExato y s) { num := 10 * s, den := 100 } := by
  simp only [Fracao.igual, montanteExato, fracaoAplicada_num, fracaoAplicada_den]
  rw [tercos_tres_desde y h]
  simp [passosDaProporcao, Nat.mul_assoc, Nat.mul_comm]

theorem montanteZeroAntesDe2027 (y s : Nat) (h : y < exercicioInicial) :
    (montanteExato y s).num = 0 := by
  simp [montanteExato, fracaoAplicada_zeroAntesDe2027 y h]

theorem montanteEquivalenteSemResto (y s : Nat) :
    (montanteExato y s).num * (fracaoAplicada y).den =
      (fracaoAplicada y).num * s * (montanteExato y s).den := by
  unfold montanteExato
  rfl

theorem denominadorDaFracaoAplicada (y : Nat) : (fracaoAplicada y).den = 300 :=
  fracaoAplicada_den y

/-- (k / 3) × (10 / 100) = k / 30. -/
theorem fracaoAplicada_emTrintavos (y : Nat) :
    Fracao.igual (fracaoAplicada y) { num := tercos y, den := 30 } := by
  simp only [Fracao.igual, fracaoAplicada_num, fracaoAplicada_den]
  omega

theorem dezPorCentoEUmDecimo :
    Fracao.igual tetoDoCaput { num := 1, den := 10 } := by
  unfold Fracao.igual tetoDoCaput
  rfl

theorem passosDeUmTercoSomamAIntegralidade :
    tercos 2026 = 0 ∧
    tercos 2027 = 1 ∧
    tercos 2028 = 2 ∧
    tercos 2029 = 3 ∧
    tercos 2030 = 3 ∧
    (tercos 2027 - tercos 2026) + (tercos 2028 - tercos 2027) +
        (tercos 2029 - tercos 2028) = 3 ∧
    (tercos 2027 - tercos 2026) + (tercos 2028 - tercos 2027) +
        (tercos 2029 - tercos 2028) = (proporcaoDoCaput 2029).den := by
  fecha

theorem tresExerciciosAteAIntegralidade :
    exercicioIntegral - exercicioInicial + 1 = passosDaProporcao := rfl

/-! ## Exercícios de 2026 a 2030

Superávit de 300 unidades: 300 é múltiplo de 30, então o quociente inteiro
coincide com a fração. 2027 aplica 10, 2028 aplica 20, e 2029 e 2030 aplicam 30,
que são os 10% de 300.
-/

/-- Dado o exercício de 2026. Quando vale o § 2º. Então a proporção é zero. -/
example :
    tercos 2026 = 0 ∧ (fracaoAplicada 2026).num = 0 ∧ unidadesDaFracao 2026 300 = 0 := by
  fecha

/-- Dado o exercício de 2027 e superávit de 300. Quando se aplica um terço de 10%. Então o montante é 10, sem resto. -/
example :
    tercos 2027 = 1 ∧
    (fracaoAplicada 2027).num = 10 ∧
    (fracaoAplicada 2027).num * 300 % (fracaoAplicada 2027).den = 0 ∧
    unidadesDaFracao 2027 300 = 10 := by
  fecha

/-- Dado o exercício de 2028 e superávit de 300. Quando se somam dois passos de um terço. Então o montante é 20. -/
example :
    tercos 2028 = 2 ∧
    (fracaoAplicada 2028).num = 20 ∧
    (fracaoAplicada 2028).num * 300 % (fracaoAplicada 2028).den = 0 ∧
    unidadesDaFracao 2028 300 = 20 := by
  fecha

/-- Dado o exercício de 2029 e superávit de 300. Quando a proporção está na integralidade. Então o montante é 30, os 10%. -/
example :
    tercos 2029 = 3 ∧
    (fracaoAplicada 2029).num = 30 ∧
    unidadesDaFracao 2029 300 = 30 ∧
    30 * 10 = 300 := by
  fecha

/-- Dado o exercício de 2030. Quando a integralidade já foi atingida em 2029. Então a fração permanece a de 2029. -/
example :
    tercos 2030 = 3 ∧
    fracaoAplicada 2030 = fracaoAplicada 2029 ∧
    unidadesDaFracao 2030 300 = 30 := by
  fecha

#guard tercos 2026 = 0
#guard tercos 2027 = 1
#guard tercos 2028 = 2
#guard tercos 2029 = 3
#guard tercos 2030 = 3
#guard (fracaoAplicada 2026).num = 0
#guard (fracaoAplicada 2027).num = 10
#guard (fracaoAplicada 2028).num = 20
#guard (fracaoAplicada 2029).num = 30
#guard (fracaoAplicada 2030).num = 30
#guard (fracaoAplicada 2029).den = 300
#guard unidadesDaFracao 2026 300 = 0
#guard unidadesDaFracao 2027 300 = 10
#guard unidadesDaFracao 2028 300 = 20
#guard unidadesDaFracao 2029 300 = 30
#guard unidadesDaFracao 2030 300 = 30
#guard Fracao.igualB (fracaoAplicada 2027) { num := 1, den := 30 } = true
#guard Fracao.igualB (fracaoAplicada 2028) { num := 2, den := 30 } = true
#guard Fracao.igualB (fracaoAplicada 2029) { num := 1, den := 10 } = true
#guard Fracao.igualB (fracaoAplicada 2030) { num := 1, den := 10 } = true
#guard Fracao.ble (fracaoAplicada 2026) (fracaoAplicada 2027) = true
#guard Fracao.ble (fracaoAplicada 2027) (fracaoAplicada 2028) = true
#guard Fracao.ble (fracaoAplicada 2028) (fracaoAplicada 2029) = true
#guard Fracao.ble (fracaoAplicada 2029) (fracaoAplicada 2030) = true
#guard Fracao.ble (fracaoAplicada 2030) tetoDoCaput = true

/-! ## Publicação e exercício

O art. 6º da EC n.º 142 põe a emenda em vigor na data da publicação. Essa data,
na página da emenda, é 3 de dezembro de 2026. O § 2º do art. 140 conta
exercícios, de 2027 a 2029. O primeiro superávit usado pelo caput é o apurado
até 31 de dezembro do exercício anterior ao da destinação: para 2027, 31 de
dezembro de 2026, depois da publicação.

Uma rampa que tratasse 2026 como o primeiro terço já estaria no coeficiente 3
em 2028. O § 2º reserva a integralidade para 2029.
-/

/-- Ano de "3 de dezembro de 2026" e de "DOU 3.12.2026". -/
def anoDaPublicacao : Nat := 2026

#guard contem emendaMaisRecenteData "2026" = true
#guard contem emendaMaisRecentePublicacao "3.12.2026" = true
#guard anoDaPublicacao = 2026

/-- O caput usa o superávit apurado até 31 de dezembro do exercício anterior. -/
def exercicioDaApuracao (exercicioDaDestinacao : Nat) : Nat :=
  exercicioDaDestinacao - 1

/-- Coeficiente se o primeiro passo fosse o ano da publicação. Não é o § 2º. -/
def tercosDesdeAPublicacao (exercicio : Nat) : Nat :=
  if exercicio - 2025 < 3 then exercicio - 2025 else 3

theorem vigenciaDaEmendaNaoAntecipaOCaput :
    anoDaPublicacao = 2026 ∧
    tercos anoDaPublicacao = 0 ∧
    (fracaoAplicada anoDaPublicacao).num = 0 ∧
    exercicioDaApuracao exercicioInicial = anoDaPublicacao ∧
    tercos exercicioInicial = 1 ∧
    tercosDesdeAPublicacao 2026 = 1 ∧
    tercosDesdeAPublicacao 2028 = 3 ∧
    tercos 2028 = 2 ∧
    tercos exercicioIntegral = 3 ∧
    tercosDesdeAPublicacao 2028 ≠ tercos 2028 := by
  decide

/-! ## Unidade monetária

O caput diz "montante equivalente a". Não há regra de arredondamento. A
obrigação fica na fração. Piso e teto inteiros são leituras de fora. O teto
aqui é o mesmo teto já usado para quórum (`quorumMinimo n den 1`), e não é
norma do art. 140.

Dado o superávit de 1 unidade no exercício de 2029, a fração exata é 10/100.
O piso inteiro é 0. O teto inteiro é 1, e 1 ultrapassa os 10%.
-/

theorem leiturasDeArredondamentoDivergem :
    (fracaoAplicada 2029).num * 1 / (fracaoAplicada 2029).den = 0 ∧
    quorumMinimo ((fracaoAplicada 2029).num * 1) (fracaoAplicada 2029).den 1 = 1 ∧
    (fracaoAplicada 2029).num * 1 % (fracaoAplicada 2029).den ≠ 0 ∧
    (montanteExato 2029 1).num * 100 = 10 * (montanteExato 2029 1).den ∧
    ((fracaoAplicada 2029).num * 1 / (fracaoAplicada 2029).den) * 100 ≤ 1 * 10 ∧
    ¬ (quorumMinimo ((fracaoAplicada 2029).num * 1) (fracaoAplicada 2029).den 1 * 100 ≤ 1 * 10) := by
  decide

/--
Dado o superávit de 300 no exercício de 2029. Quando o denominador divide o
produto. Então piso e teto devolvem 30, e 30 é exatamente 10% de 300.
-/
theorem pisoETetoCoincidemNoSuperavit300 :
    let num := (fracaoAplicada 2029).num * 300
    let den := (fracaoAplicada 2029).den
    num % den = 0 ∧
    num / den = 30 ∧
    quorumMinimo num den 1 = 30 ∧
    30 * 100 = 300 * 10 := by
  decide

/-! ## § 12 sobre o montante do caput

O caput destina o montante "aos fundos" do § 11, no plural, e não fixa a cota
de cada um. O § 1º manda aplicar a esses recursos a transferência do § 12.
O inciso I é 50% dos recursos do Fundo Nacional de Segurança Pública. O inciso
II é 50% dos recursos do Fundo Penitenciário Nacional, excluídas despesas de
custeio e de investimento que o texto não quantifica.

A cota e a exclusão entram como dados. Sem exclusão, a soma transferida é a
metade do montante qualquer que seja a cota. Com exclusão positiva, a cota do
FUNPEN muda o total, porque a exclusão só reduz a base desse fundo.
-/

inductive FundoDoPar11 where
  | segurancaPublica
  | penitenciarioNacional
  deriving DecidableEq, Repr, BEq

def fundosDoParagrafo11 : List FundoDoPar11 :=
  [.segurancaPublica, .penitenciarioNacional]

theorem doisFundosNoParagrafo11 : fundosDoParagrafo11.length = 2 := rfl

theorem todoFundoDoParagrafo11EstaEnumerado (f : FundoDoPar11) :
    fundosDoParagrafo11.contains f = true := by
  cases f <;> rfl

/-- O caput afirma a modalidade. Não há segunda leitura no texto. -/
def modalidadeNaoReembolsavel : Bool := true

inductive DestinatarioFederativo where
  | estados
  | distritoFederal
  | municipios
  deriving DecidableEq, Repr, BEq

/-- "poderão ser distribuídos entre os Estados, o Distrito Federal e os Municípios". -/
def destinatariosPermitidosDoPar11 : List DestinatarioFederativo :=
  [.estados, .distritoFederal, .municipios]

/-- "repassará aos Estados e ao Distrito Federal". -/
def destinatariosDaTransferenciaObrigatoria : List DestinatarioFederativo :=
  [.estados, .distritoFederal]

theorem paragrafo12NaoNomeiaMunicipio :
    destinatariosDaTransferenciaObrigatoria.contains .municipios = false ∧
    destinatariosPermitidosDoPar11.contains .municipios = true ∧
    destinatariosDaTransferenciaObrigatoria.contains .estados = true ∧
    destinatariosDaTransferenciaObrigatoria.contains .distritoFederal = true := by
  fecha

/-- Cota do montante do art. 140. A soma é o montante; o caput não a reparte. -/
structure CotaDosFundos where
  fnsp : Nat
  funpen : Nat
  deriving DecidableEq, Repr, BEq

def cotasFecham (c : CotaDosFundos) (montante : Nat) : Bool :=
  c.fnsp + c.funpen == montante

/--
Base do inciso II. A subtração de `Nat` satura em zero quando a exclusão
excede a cota. Os exemplos usam os dois lados desse limite.
-/
def baseFunpen (cota exclusao : Nat) : Nat :=
  cota - exclusao

/-- 50% (cinquenta por cento) dos recursos indicados. -/
def aplicarCinquenta (recursos : Nat) : Fracao where
  num := 50 * recursos
  den := 100

def transferenciaExata (c : CotaDosFundos) (exclusaoFunpen : Nat) : Fracao where
  num := (aplicarCinquenta c.fnsp).num + (aplicarCinquenta (baseFunpen c.funpen exclusaoFunpen)).num
  den := 100

theorem cinquentaPorCentoEquivalemAUmMeio (n : Nat) :
    Fracao.igual (aplicarCinquenta n) { num := n, den := 2 } := by
  simp only [Fracao.igual, aplicarCinquenta]
  omega

theorem semExclusaoAMetadeNaoDependeDaCota (fnsp funpen : Nat) :
    Fracao.igual (transferenciaExata { fnsp, funpen } 0) { num := fnsp + funpen, den := 2 } := by
  simp only [Fracao.igual, transferenciaExata, aplicarCinquenta, baseFunpen, Nat.sub_zero]
  omega

/-- 10% de 600 no exercício de 2029, já na unidade em que a fração fecha. -/
def montanteDoExemplo : Nat := 60

#guard (fracaoAplicada 2029).num * 600 / (fracaoAplicada 2029).den = montanteDoExemplo

def cotaFunpenIntegral : CotaDosFundos := { fnsp := 0, funpen := 60 }
def cotaFunpenParcial : CotaDosFundos := { fnsp := 40, funpen := 20 }

/-- Despesas excluídas do inciso II, no mesmo exemplo. O texto não dá esse número. -/
def despesasExcluidasDoExemplo : Nat := 30

/--
Dado: montante 60 e exclusão 30.
Quando: a cota do FUNPEN é 60, ou é 20 com o resto no FNSP.
Então: as duas cotas fecham 60 e as transferências são 15 e 20.
Sem a exclusão, as duas cotas transferem a mesma metade.
-/
theorem leiturasDaPartilhaDivergem :
    cotasFecham cotaFunpenIntegral montanteDoExemplo = true ∧
    cotasFecham cotaFunpenParcial montanteDoExemplo = true ∧
    despesasExcluidasDoExemplo ≤ cotaFunpenIntegral.funpen ∧
    baseFunpen cotaFunpenParcial.funpen despesasExcluidasDoExemplo = 0 ∧
    transferenciaExata cotaFunpenIntegral despesasExcluidasDoExemplo = { num := 1500, den := 100 } ∧
    transferenciaExata cotaFunpenParcial despesasExcluidasDoExemplo = { num := 2000, den := 100 } ∧
    1500 / 100 = 15 ∧
    2000 / 100 = 20 ∧
    transferenciaExata cotaFunpenIntegral 0 = transferenciaExata cotaFunpenParcial 0 ∧
    transferenciaExata cotaFunpenIntegral despesasExcluidasDoExemplo ≠
      transferenciaExata cotaFunpenParcial despesasExcluidasDoExemplo := by
  decide

def provenienciasArt140 : List Proveniencia := [
  provCaput, provPar1, provPar2,
  provArt144Par11, provArt144Par12, provArt144Par12i, provArt144Par12ii,
  provEc142Art6
]

end Constitution.ADCT.Art140
