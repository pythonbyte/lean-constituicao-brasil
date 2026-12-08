/-
Remissões do recorte e o verificador. Citação textual quebrada, neste arquivo,
é citação cujo destino não está formalizado. Isso não classifica o destino
como revogado: o corpus inteiro não está no projeto.
-/

import Constitution.Art60
import Constitution.Principles
import Constitution.Rights.Prisao

set_option autoImplicit false


namespace Constitution.CrossRef

open Constitution.Basic
open Constitution.Apoio
open Constitution.Art60
open Constitution.Principles
open Constitution.Rights.Prisao

def proveniencias : List Proveniencia :=
  provenienciasArt60 ++ provenienciasPrincipios ++ provenienciasPrisao ++ provenienciasApoio

def modelados : List DispositivoId :=
  proveniencias.map fun p => p.dispositivo

/--
Âncoras vistas na página consolidada em 2026-12-08 e sem `Proveniencia`.
Art. 27 e art. 77 são os alvos das citações do art. 32, §§ 2º e 3º.
-/
def vistos : List DispositivoId := [
  art "27",
  art "77"
]

def refArt32par2Art77 : Referencia where
  origem := art "32" (some "2")
  destino := art "77"
  tipo := .textual
  nota := "O § 2º cita o art. 77. A âncora existe na página; o artigo não foi formalizado."

def refArt32par3Art27 : Referencia where
  origem := art "32" (some "3")
  destino := art "27"
  tipo := .textual
  nota := "O § 3º cita o art. 27. A âncora existe na página; o artigo não foi formalizado."

def refPetreaFormaParaArtigo1 : Referencia where
  origem := art "60" (some "4") (some "I")
  destino := art "1"
  tipo := .semantica
  nota := "O inciso não cita número. A ligação usa a união indissolúvel do art. 1º."

def refPetreaFormaParaArtigo18 : Referencia where
  origem := art "60" (some "4") (some "I")
  destino := art "18"
  tipo := .semantica
  nota := "O inciso não cita número. O art. 18, caput, lista a organização federativa e foi transcrito."

def refPetreaVotoParaArtigo14 : Referencia where
  origem := art "60" (some "4") (some "II")
  destino := art "14"
  tipo := .semantica
  nota := "O inciso não cita número. O art. 14 traz sufrágio universal e voto direto e secreto, e não a palavra periódico."

def refPetreaSeparacao : Referencia where
  origem := art "60" (some "4") (some "III")
  destino := art "2"
  tipo := .semantica
  nota := "O inciso não cita número. O art. 2º nomeia os três Poderes."

def refPetreaDireitos : Referencia where
  origem := art "60" (some "4") (some "IV")
  destino := art "5"
  tipo := .semantica
  nota := "O inciso não cita número. Do art. 5º este recorte formaliza o caput e os incisos LXI e LXII."

def refPar5Sessao : Referencia where
  origem := art "60" (some "5")
  destino := art "57"
  tipo := .semantica
  nota := "O § 5º não cita o art. 57. O caput do art. 57 foi transcrito e não foi operado como calendário."

def refDefinidosEmLei : Referencia where
  origem := art "5" none (some "LXI")
  destino := { ato := "lei-nao-nomeada", artigo := "nao-especificada" }
  tipo := .externa
  nota := "O inciso LXI diz definidos em lei e não indica o diploma."

def refLeiComplementarDoArtigo45 : Referencia where
  origem := art "45" (some "1")
  destino := { ato := "lei-complementar", artigo := "nao-especificada" }
  tipo := .externa
  nota := "O § 1º remete a lei complementar sem número. A nota editorial aponta a LC 78/1993, que não foi obtida."

/-- Fixture. Não é dispositivo da Constituição. Serve para o verificador acusar alvo ausente. -/
def refFicticia : Referencia where
  origem := art "60" (some "2")
  destino := art "999"
  tipo := .textual
  nota := "Fixture do verificador. O art. 999 não foi procurado porque não está no texto."

def referenciasDoRecorte : List Referencia := [
  refArt32par2Art77, refArt32par3Art27,
  refPetreaFormaParaArtigo1, refPetreaFormaParaArtigo18, refPetreaVotoParaArtigo14,
  refPetreaSeparacao, refPetreaDireitos, refPar5Sessao,
  refDefinidosEmLei, refLeiComplementarDoArtigo45
]

def textuais : List Referencia :=
  referenciasDoRecorte.filter fun r => r.tipo == .textual

theorem citacoesDoArtigo32NaoEstaoFormalizadas :
    statusDe modelados vistos refArt32par2Art77 = .destinoNaoFormalizado ∧
    statusDe modelados vistos refArt32par3Art27 = .destinoNaoFormalizado := by fecha

theorem separacaoDosPoderesRemeteAoArtigo2 :
    statusDe modelados vistos refPetreaSeparacao = .resolvida := rfl

theorem formaFederativaRemeteAosArtigos1e18 :
    statusDe modelados vistos refPetreaFormaParaArtigo1 = .resolvida ∧
    statusDe modelados vistos refPetreaFormaParaArtigo18 = .resolvida := by fecha

theorem leiDaExcecaoMilitarNaoEDispositivoDestaConstituicao :
    statusDe modelados vistos refDefinidosEmLei = .externa := rfl

theorem fixtureAusenteDoRecorte :
    statusDe modelados vistos refFicticia = .destinoAusenteDoRecorte := rfl

theorem haDuasCitacoesTextuaisNoRecorte : textuais.length = 2 := rfl

def provenienciasBemFormadas : Bool :=
  proveniencias.all fun p =>
    p.texto != "" &&
      (p.operacional == false || p.nomeLean != "") &&
        p.recuperadoEm == Constitution.Fonte.recuperadoEm &&
          p.url == Constitution.Fonte.urlConsolidada

set_option maxRecDepth 8192 in
theorem provenienciasTemTextoEData : provenienciasBemFormadas = true := rfl

end Constitution.CrossRef
