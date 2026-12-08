/-
Arts. 1º a 4º. A enumeração dos incisos é decidível. O conteúdo dos valores
abertos não é: fica em `predicadoAberto`, sem instância de `Decidable`.
-/

import Constitution.Basic

set_option autoImplicit false


namespace Constitution.Principles

open Constitution.Basic

/-! ## Art. 1º -/

/--
Art. 1º A República Federativa do Brasil, formada pela união indissolúvel dos
Estados e Municípios e do Distrito Federal, constitui-se em Estado Democrático
de Direito e tem como fundamentos:
-/
def provArt1 : Proveniencia :=
  prov (art "1")
    "Art. 1º A República Federativa do Brasil, formada pela união indissolúvel dos Estados e Municípios e do Distrito Federal, constitui-se em Estado Democrático de Direito e tem como fundamentos:"
    true "fundamentos"

def provArt1i : Proveniencia :=
  prov (art "1" none (some "I")) "I - a soberania;" true "fundamentos"

def provArt1ii : Proveniencia :=
  prov (art "1" none (some "II")) "II - a cidadania;" true "fundamentos"

def provArt1iii : Proveniencia :=
  prov (art "1" none (some "III")) "III - a dignidade da pessoa humana;" true "fundamentos"

/--
IV - os valores sociais do trabalho e da livre iniciativa;

A nota "(Vide Lei nº 13.874, de 2019)" não integra o enunciado.
O inciso é um fundamento só e nomeia dois valores, ambos sem critério operacional.
-/
def provArt1iv : Proveniencia :=
  prov (art "1" none (some "IV"))
    "IV - os valores sociais do trabalho e da livre iniciativa;"
    true "fundamentos"

def provArt1v : Proveniencia :=
  prov (art "1" none (some "V")) "V - o pluralismo político." true "fundamentos"

/--
Parágrafo único. Todo o poder emana do povo, que o exerce por meio de
representantes eleitos ou diretamente, nos termos desta Constituição.
-/
def provArt1parUnico : Proveniencia :=
  prov (art "1" (some "unico"))
    "Parágrafo único. Todo o poder emana do povo, que o exerce por meio de representantes eleitos ou diretamente, nos termos desta Constituição."
    true "modosDeExercicio"

inductive Fundamento where
  | soberania
  | cidadania
  | dignidadeDaPessoaHumana
  | valoresSociaisDoTrabalhoEDaLivreIniciativa
  | pluralismoPolitico
  deriving DecidableEq, Repr, BEq

def fundamentos : List Fundamento := [
  .soberania, .cidadania, .dignidadeDaPessoaHumana,
  .valoresSociaisDoTrabalhoEDaLivreIniciativa, .pluralismoPolitico
]

theorem exatamenteCincoFundamentos : fundamentos.length = 5 := rfl

theorem todoFundamentoEstaEnumerado (f : Fundamento) : fundamentos.contains f = true := by
  cases f <;> rfl

def clausulaDoFundamento : Fundamento → List ClausulaAberta
  | .soberania => []
  | .cidadania => []
  | .dignidadeDaPessoaHumana => [.dignidadeDaPessoaHumana]
  | .valoresSociaisDoTrabalhoEDaLivreIniciativa => [.valoresSociaisDoTrabalho, .livreIniciativa]
  | .pluralismoPolitico => []

/-- Soberania, cidadania e pluralismo ficam como incisos nomeados, sem teste de situação. -/
def clausulasAbertasDoArtigo1 : List ClausulaAberta := [
  .uniaoIndissoluvel, .estadoDemocraticoDeDireito, .dignidadeDaPessoaHumana,
  .valoresSociaisDoTrabalho, .livreIniciativa, .poderEmanaDoPovo
]

inductive ModoDeExercicio where
  | representantesEleitos
  | diretamente
  deriving DecidableEq, Repr, BEq

def modosDeExercicio : List ModoDeExercicio :=
  [.representantesEleitos, .diretamente]

theorem doisModosDeExercicio : modosDeExercicio.length = 2 := rfl

def remissaoArt1ParUnico : RemissaoVaga where
  origem := art "1" (some "unico")
  trecho := "nos termos desta Constituição"
  nota := "O parágrafo único não aponta artigo. A remissão não entra no verificador de número."

/-! ## Art. 2º -/

/--
Art. 2º São Poderes da União, independentes e harmônicos entre si, o Legislativo,
o Executivo e o Judiciário.
-/
def provArt2 : Proveniencia :=
  prov (art "2")
    "Art. 2º São Poderes da União, independentes e harmônicos entre si, o Legislativo, o Executivo e o Judiciário."
    true "poderesDaUniao"

inductive Poder where
  | legislativo
  | executivo
  | judiciario
  deriving DecidableEq, Repr, BEq

def poderesDaUniao : List Poder := [.legislativo, .executivo, .judiciario]

theorem exatamenteTresPoderes : poderesDaUniao.length = 3 := rfl

theorem todoPoderEstaEnumerado (p : Poder) : poderesDaUniao.contains p = true := by
  cases p <;> rfl

/-- "Independentes e harmônicos entre si" não é relação decidida por este modelo. -/
def clausulaDoArtigo2 : ClausulaAberta := .poderesIndependentesEHarmonicos

/-! ## Art. 3º -/

/--
Art. 3º Constituem objetivos fundamentais da República Federativa do Brasil:
-/
def provArt3 : Proveniencia :=
  prov (art "3")
    "Art. 3º Constituem objetivos fundamentais da República Federativa do Brasil:"
    true "objetivos"

def provArt3i : Proveniencia :=
  prov (art "3" none (some "I"))
    "I - construir uma sociedade livre, justa e solidária;"
    true "objetivos"

def provArt3ii : Proveniencia :=
  prov (art "3" none (some "II"))
    "II - garantir o desenvolvimento nacional;"
    true "objetivos"

/--
III - erradicar a pobreza e a marginalização e reduzir as desigualdades sociais e regionais;

Um inciso, duas tarefas. Nenhuma das duas é decidível a partir do texto.
-/
def provArt3iii : Proveniencia :=
  prov (art "3" none (some "III"))
    "III - erradicar a pobreza e a marginalização e reduzir as desigualdades sociais e regionais;"
    true "objetivos"

def provArt3iv : Proveniencia :=
  prov (art "3" none (some "IV"))
    "IV - promover o bem de todos, sem preconceitos de origem, raça, sexo, cor, idade e quaisquer outras formas de discriminação."
    true "objetivos"

inductive Objetivo where
  | sociedadeLivreJustaSolidaria
  | desenvolvimentoNacional
  | erradicarPobrezaEReduzirDesigualdades
  | bemDeTodosSemPreconceito
  deriving DecidableEq, Repr, BEq

def objetivos : List Objetivo := [
  .sociedadeLivreJustaSolidaria, .desenvolvimentoNacional,
  .erradicarPobrezaEReduzirDesigualdades, .bemDeTodosSemPreconceito
]

theorem exatamenteQuatroObjetivos : objetivos.length = 4 := rfl

theorem todoObjetivoEstaEnumerado (o : Objetivo) : objetivos.contains o = true := by
  cases o <;> rfl

/-! ## Art. 4º -/

/--
Art. 4º A República Federativa do Brasil rege-se nas suas relações internacionais
pelos seguintes princípios:
-/
def provArt4 : Proveniencia :=
  prov (art "4")
    "Art. 4º A República Federativa do Brasil rege-se nas suas relações internacionais pelos seguintes princípios:"
    true "principiosInternacionais"

def provArt4i : Proveniencia :=
  prov (art "4" none (some "I")) "I - independência nacional;" true "principiosInternacionais"
def provArt4ii : Proveniencia :=
  prov (art "4" none (some "II")) "II - prevalência dos direitos humanos;" true "principiosInternacionais"
def provArt4iii : Proveniencia :=
  prov (art "4" none (some "III")) "III - autodeterminação dos povos;" true "principiosInternacionais"
def provArt4iv : Proveniencia :=
  prov (art "4" none (some "IV")) "IV - não-intervenção;" true "principiosInternacionais"
def provArt4v : Proveniencia :=
  prov (art "4" none (some "V")) "V - igualdade entre os Estados;" true "principiosInternacionais"
def provArt4vi : Proveniencia :=
  prov (art "4" none (some "VI")) "VI - defesa da paz;" true "principiosInternacionais"
def provArt4vii : Proveniencia :=
  prov (art "4" none (some "VII")) "VII - solução pacífica dos conflitos;" true "principiosInternacionais"
/-- VIII - repúdio ao terrorismo e ao racismo; Um inciso, dois repúdios. -/
def provArt4viii : Proveniencia :=
  prov (art "4" none (some "VIII"))
    "VIII - repúdio ao terrorismo e ao racismo;"
    true "principiosInternacionais"
def provArt4ix : Proveniencia :=
  prov (art "4" none (some "IX"))
    "IX - cooperação entre os povos para o progresso da humanidade;"
    true "principiosInternacionais"
def provArt4x : Proveniencia :=
  prov (art "4" none (some "X")) "X - concessão de asilo político." true "principiosInternacionais"

/--
Parágrafo único. A República Federativa do Brasil buscará a integração econômica,
política, social e cultural dos povos da América Latina, visando à formação de
uma comunidade latino-americana de nações.
-/
def provArt4parUnico : Proveniencia :=
  prov (art "4" (some "unico"))
    "Parágrafo único. A República Federativa do Brasil buscará a integração econômica, política, social e cultural dos povos da América Latina, visando à formação de uma comunidade latino-americana de nações."
    true "diretrizDoParagrafoUnico"

inductive PrincipioInternacional where
  | independenciaNacional
  | prevalenciaDosDireitosHumanos
  | autodeterminacaoDosPovos
  | naoIntervencao
  | igualdadeEntreOsEstados
  | defesaDaPaz
  | solucaoPacificaDosConflitos
  | repudioAoTerrorismoEAoRacismo
  | cooperacaoEntreOsPovos
  | asiloPolitico
  deriving DecidableEq, Repr, BEq

def principiosInternacionais : List PrincipioInternacional := [
  .independenciaNacional, .prevalenciaDosDireitosHumanos, .autodeterminacaoDosPovos,
  .naoIntervencao, .igualdadeEntreOsEstados, .defesaDaPaz, .solucaoPacificaDosConflitos,
  .repudioAoTerrorismoEAoRacismo, .cooperacaoEntreOsPovos, .asiloPolitico
]

theorem exatamenteDezPrincipiosInternacionais : principiosInternacionais.length = 10 := rfl

theorem todoPrincipioInternacionalEstaEnumerado (p : PrincipioInternacional) :
    principiosInternacionais.contains p = true := by
  cases p <;> rfl

/-- O parágrafo único não é o décimo primeiro princípio da lista do caput. -/
def diretrizDoParagrafoUnico : ClausulaAberta := .integracaoLatinoAmericana

theorem paragrafoUnicoNaoEstaNaLista :
    principiosInternacionais.length = 10 ∧
    diretrizDoParagrafoUnico = ClausulaAberta.integracaoLatinoAmericana := by fecha

def provenienciasPrincipios : List Proveniencia := [
  provArt1, provArt1i, provArt1ii, provArt1iii, provArt1iv, provArt1v, provArt1parUnico,
  provArt2,
  provArt3, provArt3i, provArt3ii, provArt3iii, provArt3iv,
  provArt4, provArt4i, provArt4ii, provArt4iii, provArt4iv, provArt4v, provArt4vi,
  provArt4vii, provArt4viii, provArt4ix, provArt4x, provArt4parUnico
]

end Constitution.Principles
