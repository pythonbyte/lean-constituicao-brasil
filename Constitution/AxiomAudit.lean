/-
Falha a compilação se algum teorema do projeto depender de `sorryAx`
ou de `predicadoAberto`, e se aparecer axioma de projeto além desse.
-/

import Lean
import Constitution.Issues

set_option autoImplicit false


open Lean Elab Command

elab "auditarProjeto" : command => do
  let env ← getEnv
  let mut teos : Array Name := #[]
  for (n, ci) in env.constants do
    if (`Constitution).isPrefixOf n then
      match ci with
      | .thmInfo _ => teos := teos.push n
      | _ => pure ()
  if teos.isEmpty then
    throwError "Nenhum teorema no namespace Constitution."
  for n in teos do
    let axs ← collectAxioms n
    for a in axs do
      if a == ``sorryAx then
        throwError "sorryAx em {n}: {axs.toList}"
      if a == ``Constitution.Basic.predicadoAberto then
        throwError "predicadoAberto em {n}: {axs.toList}"
    let s := toString n
    let gerado := s.contains "sizeOf" || s.contains "decEq" || s.contains "ctorIdx" ||
      s.contains ".inj" || s.contains "_proof_" || s.contains "ofNat_" || s.contains "noConfusion"
    if !gerado || !axs.isEmpty then
      logInfo m!"{n} => {axs.toList}"
  let mut declarados : Array Name := #[]
  for (n, ci) in env.constants do
    if (`Constitution).isPrefixOf n then
      match ci with
      | .axiomInfo _ => declarados := declarados.push n
      | _ => pure ()
  logInfo m!"Axiomas declarados no projeto: {declarados.toList}"
  if !declarados.contains ``Constitution.Basic.predicadoAberto then
    throwError "O axioma predicadoAberto não está declarado."
  for a in declarados do
    if a != ``Constitution.Basic.predicadoAberto then
      throwError "Axioma de projeto não previsto: {a}"
  logInfo m!"Teoremas auditados: {teos.size}"

auditarProjeto
