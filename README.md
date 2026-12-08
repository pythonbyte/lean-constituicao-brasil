# Constituição de 1988 em Lean

Formalização parcial, verificável e auditável da Constituição da República
Federativa do Brasil de 1988. O kernel do Lean confere as consequências do
modelo. Ele não transforma um valor aberto, como a dignidade da pessoa humana,
em procedimento, e não substitui a leitura jurídica das escolhas deixadas no código.

O código está sob a licença MIT, no arquivo `LICENSE`. Os enunciados
transcritos são texto oficial, reproduzido para auditoria.

## Como compilar

É preciso o [elan](https://github.com/leanprover/elan). A versão está fixada em
`lean-toolchain`.

```bash
lake build
bash scripts/axiom_audit.sh
```

`lake build` já roda a auditoria: `Constitution.lean` importa
`Constitution.AxiomAudit`, e o comando `auditarProjeto` interrompe a compilação
se algum teorema depender de `sorryAx` ou do axioma `predicadoAberto`. O script
repete essa elaboração e mostra a lista de axiomas. Não há `sorry` no projeto.

A toolchain é a Lean **4.36.0**, estável, publicada em 16 de novembro de 2026.
A 4.37.0 existia, na data deste recorte, só como candidata (`v4.37.0-rc2`, de
2 de dezembro de 2026). A série 4.34 também existe; 4.36.0 é a estável mais
recente consultada.

Não há Mathlib. Quórum, prazos e limiares usam `Nat`. O único apoio fora do
código do projeto é a tática `omega`, da própria toolchain, no teorema que
mostra a unicidade de 26 Estados dado o Senado de 81 cadeiras. Um pacote
externo deixaria a compilação mais lenta sem mudar essas contas.

## Fonte

| | |
| --- | --- |
| Texto consolidado | https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm |
| Quadro de emendas | https://www.planalto.gov.br/ccivil_03/constituicao/Emendas/Emc/quadro_emc.htm |
| Emenda mais recente | EC n.º 142, de 3 de dezembro de 2026, DOU de 3.12.2026, edição extra |
| Obtenção | 8 de dezembro de 2026 |
| Conferência do art. 60 | RTF do Senado, https://legis.senado.leg.br/sdleg-getter/documento?dm=4517823 |

A página consolidada já contém a EC n.º 142: o art. 5º, LXXXI, traz a nota de
inclusão por essa emenda. Os dispositivos operados aqui não têm, nessa página,
nota de redação dada pela EC n.º 142. A EC altera outros pontos do art. 5º
(XLVI-A, LXXX, LXXXI) e não reescreve os incisos LXI e LXII.

A conferência do art. 60 com o RTF do Senado reproduz a mesma redação, inclusive
a grafia **Assembléias**. A página HTML do normas.leg.br pedia JavaScript e não
devolveu o articulado.

A nota editorial do art. 45, § 1º, aponta a Lei Complementar n.º 78, de 1993.
O download dessa lei no Planalto falhou em 8 de dezembro de 2026 (resposta
vazia). O projeto não transcreve a LC n.º 78 e não trata 513 como numeral da
Constituição. O § 1º transcrito não contém "513" nem "quinhentos e treze".

Notas de redação e "vide" da página ficam em `Constitution.Fonte.notasEditoriais`.
Elas não entram no campo `texto`.

## Módulos

| Módulo | Conteúdo |
| --- | --- |
| `Constitution.Fonte` | URL, data da coleta, EC n.º 142, contagem da frase do voto periódico |
| `Constitution.Basic` | `DispositivoId`, `Proveniencia`, `Referencia`, quórum, `predicadoAberto` |
| `Constitution.Art60` | Art. 60, incisos I a III e §§ 1º a 5º |
| `Constitution.Principles` | Arts. 1º a 4º |
| `Constitution.Rights.Prisao` | Art. 5º, caput, LXI e LXII |
| `Constitution.ADCT.Art140` | ADCT, art. 140, caput e §§ 1º e 2º; art. 144, §§ 11 e 12; art. 6º da EC n.º 142 |
| `Constitution.Apoio` | Arts. 14 (caput e I–III), 18 (caput e § 1º), 32 (caput a § 3º), 45, 46, 47 e 57 (caput) |
| `Constitution.CrossRef` | Remissões e o verificador de destino |
| `Constitution.Issues` | Catálogo dos teoremas que merecem leitura jurídica |
| `Constitution.AxiomAudit` | Falha se surgir `sorryAx` ou se um teorema usar `predicadoAberto` |

Cada enunciado operacional tem o texto oficial no comentário imediatamente
acima e de novo em `Proveniencia.texto`, com artigo, parágrafo e inciso.

## Convenções

**Membros, não presentes.** "Três quintos dos votos dos respectivos membros" é
`5 * votos ≥ 3 * membros`, com `membros` igual à composição da Casa. O art. 47,
que exige maioria dos votos presente a maioria absoluta, fica de fora porque ele
mesmo ressalva disposição constitucional em contrário.

**Arredondamento.** O limiar é o menor natural que cumpre a desigualdade.
`quorumMinimo 3 5 513 = 308` e `quorumMinimo 3 5 81 = 49`. Truncar daria 307 e
48, e esses valores ficam abaixo da fração: `307 * 5 = 1535 < 1539 = 3 * 513`
e `48 * 5 = 240 < 243 = 3 * 81`. Um terço de 513 é 171; um terço de 81 é 27.
Não há ponto flutuante.

**513 e 81.** 81 é o parâmetro de composição atual do Senado. O art. 46, § 1º,
dá três senadores a cada Estado e ao Distrito Federal. Com um só Distrito
Federal, `3 * (estados + 1) = 81` força `estados = 26`. 513 é parâmetro da
Câmara atual, não teorema do art. 45.

**Cláusula aberta.** Dignidade, "tendente a abolir", flagrante, autoridade
competente, fundamentação e "imediatamente" não têm instância de `Decidable`.
O predicado `predicadoAberto` é o único axioma do projeto. Os teoremas não o
usam: a auditoria rejeita essa dependência. O que é mecânico (quórum, iniciativa,
regime vigente, destinatários da comunicação) é `Bool`, com `#guard` e teorema.

**Dupla revisão.** Proteger o próprio art. 60 está em `LeituraDuplaRevisao`.
Não é fato do § 4º, que lista quatro incisos. O teorema só diverge quando um
classificador externo marca o procedimento.

**Leitura de trabalho do § 1º.** O verbo do parágrafo é "emendada". A leitura
de trabalho bloqueia a conclusão durante intervenção, estado de defesa ou
estado de sítio, e não bloqueia a deliberação. A outra leitura, que estende o
óbice à deliberação, está no exemplo da PEC de um terço dos deputados.

## Achados

O catálogo com o nome Lean de cada teorema está em `Constitution.Issues.achados`.
Nenhum deles é citação de dispositivo revogado. A fixture do art. 999 só testa
o verificador.

- **§§ 2º e 4º.** Se deliberação for discussão e votação, a leitura plana não
  tem modelo para proposta tendente a abolir (`leituraPlanaParagrafos2e4Inconsistente`).
  A leitura da especialidade tem (`especialidadeNaoDiscutePropostaExcluida`,
  `existeCaminhoValido`).
- **§ 1º.** Durante o estado de sítio as duas leituras impedem a emenda; só uma
  impede a deliberação (`leiturasDoParagrafo1Divergem`,
  `pecDeUmTercoDuranteSitioNaoPodeSerDeliberada`).
- **Inciso III e art. 32.** Treze Assembléias e a Câmara Legislativa do Distrito
  Federal: as leituras divergem (`leiturasDoDistritoFederalDivergem`).
- **Maioria relativa.** Seis a quatro, em casa de 21, separa "mais favoráveis
  do que contrários" de "maioria dos membros" (`leiturasDaMaioriaRelativaDivergem`).
- **Matéria do § 5º.** Mesmo tema e outro identificador ligam ou não a vedação
  (`leiturasDeMateriaDivergem`).
- **Voto periódico.** A frase "voto direto, secreto, universal e periódico"
  aparece uma vez na página consolidada, no § 4º, II. O caput do art. 14 tem
  sufrágio universal e voto direto e secreto, e não a palavra "periódico"
  (`leiturasDeVotoPeriodicoDivergem`).
- **Arts. 1º e 18.** A União está na organização do art. 18 e não está na lista
  da união indissolúvel do art. 1º (`listasDoArtigo1EDoArtigo18Diferem`).
- **Art. 47.** 257 votos, com a maioria absoluta presente, cumprem a leitura
  operada do art. 47 e não cumprem três quintos de 513 (`art47NaoBastaParaOArtigo60`).
- **Art. 46, § 2º.** "Um e dois terços" renova o Senado. O quórum de emenda é
  outro: 54 contra 49 no Senado de 81 (`doisTercosNaoEOQuorumDeEmenda`).
- **Art. 5º, caput e LXI.** "Ninguém" e "estrangeiros residentes" divergem para
  o estrangeiro não residente (`caputENinguemDivergem`).
- **Art. 5º, LXII.** "Imediatamente" não fixa hora. 24 horas e 0 horas são
  leituras externas (`imediatamenteNaoFixaPrazo`, `leiturasNumericasDeImediataDivergem`).
- **Art. 32, §§ 2º e 3º.** Citam os arts. 77 e 27. As âncoras foram vistas; os
  artigos não foram formalizados (`citacoesDoArtigo32NaoEstaoFormalizadas`).
- **ADCT, art. 140, § 2º.** Três passos de um terço, de 2027 a 2029, somam o
  inteiro. O parágrafo não imprime "dois terços": 2028 é a soma de dois passos
  (`passosDeUmTercoSomamAIntegralidade`).
- **Publicação e exercício.** A EC n.º 142 entra em vigor em 3.12.2026. Nesse
  exercício a proporção do caput é zero; o superávit de 31 de dezembro de 2026
  é a base da destinação de 2027. Começar a rampa em 2026 encheria o coeficiente
  já em 2028 (`vigenciaDaEmendaNaoAntecipaOCaput`).
- **Citações do art. 140.** Os §§ 11 e 12 do art. 144 e o art. 6º da emenda
  estão no recorte. A Lei nº 12.351 não tem artigo citado
  (`citacoesDoArt140EstaoFormalizadas`).
- **Cota dos fundos.** O caput não reparte o montante entre os dois fundos do
  § 11. Com exclusão de 30 sobre o montante 60, as cotas 0/60 e 40/20 transferem
  15 e 20. Sem exclusão, as duas transferem a metade
  (`leiturasDaPartilhaDivergem`).
- **Municípios.** O § 11 os nomeia; a transferência obrigatória do § 12 nomeia
  Estados e o Distrito Federal (`paragrafo12NaoNomeiaMunicipio`).
- **Arredondamento do art. 140.** Não há regra no texto. Superávit de uma
  unidade em 2029: a fração exata é 10%, o piso é 0 e o teto é 1
  (`leiturasDeArredondamentoDivergem`).

Há caminho válido de emenda (`existeCaminhoValido`): iniciativa do Presidente,
sem regime excepcional, 308 e 308 na Câmara, 49 e 49 no Senado, sem cláusula
pétrea marcada, promulgação pelas Mesas.

## Axiomas

O único axioma declarado no projeto é `Constitution.Basic.predicadoAberto`.
Nenhum teorema depende dele, e `sorryAx` não aparece.

A auditoria percorre também as definições usadas pelo teorema. Por isso alguns
resultados listam axiomas da biblioteca padrão da Lean, em especial `propext`,
`Quot.sound` e `Classical.choice`. `Classical.choice` chega pelos lemas de
divisão de `Nat` usados em `quorumMinimo_iff` e por instâncias derivadas de
igualdade, não por um raciocínio clássico escrito neste repositório. Vários
teoremas fechados por redução, entre eles `truncamentoNaoAtingeTresQuintos`,
`existeCaminhoValido` e `leituraPlanaParagrafos2e4Inconsistente`, têm lista vazia.

## O que isto não é em relação ao LeanDRO

O [LeanDRO](https://github.com/franklinbaldo/leandro) (Lean para Direito
Racional e Organizado) formaliza, em Lean 4.34.0, o quórum do art. 60, § 2º, e
o art. 2º, § 3º, da LINDB, com premissas nomeadas, vigência e uma ledger. A
ideia de separar texto, instituição e interpretação, e de auditar de qual
premissa cada teorema depende, vem desse desenho. O código daqui não foi copiado.

Este recorte cobre o art. 60 inteiro, os arts. 1º a 4º, os incisos LXI e LXII
do art. 5º e o art. 140 do ADCT, com o art. 144, §§ 11 e 12, e o art. 6º da
EC n.º 142, com predicados decidíveis e leituras em tipos enumerados. Não adota
uma leitura por axioma. Não axiomatiza 513 como teto do art. 45: o consolidado
obtido em 8 de dezembro de 2026 não escreve esse número. Não depende do Leizilla.

## Próximos artigos

1. **Art. 5º, LXV a LXVIII.** Fecham o grupo da prisão: relaxamento imediato,
   liberdade provisória, prisão civil e habeas corpus.
2. **Art. 57, §§ 1º a 8º.** Dão calendário à "sessão legislativa" do art. 60, § 5º,
   hoje um identificador.
3. **Art. 18, §§ 2º a 4º.** Criação e desmembramento de entes, com plebiscito.
   Dão conteúdo operacional à forma federativa do art. 60, § 4º, I.
4. **Art. 14, §§ 1º a 9º.** O calendário eleitoral é o lugar natural para
   decidir se "voto periódico" ganha critério sem leitura extra.
5. **Art. 5º, XLVI-A, LXXX e LXXXI**, da EC n.º 142. São o trecho novo do
   art. 5º e conversam com o LXI e com o § 4º, IV, do art. 60.
6. **Lei Complementar n.º 78/1993**, quando o texto oficial for obtido, para
   o parâmetro 513 deixar de ser externo ao art. 45.

## Limitações

O modelo do art. 60 avalia cada proposta num instante. Não há linha do tempo em
que o regime excepcional começa no meio dos turnos. "Matéria", "tendente a
abolir" e "flagrante delito" entram como classificação externa. O art. 45, § 2º,
foi transcrito e não altera o parâmetro 513: um Território, se existisse,
elegeria quatro deputados por esse parágrafo. O verificador de remissão distingue
destino formalizado, destino visto na página e destino ausente deste recorte.
Ausente não significa revogado.

O art. 140 do ADCT é função do exercício. A proporção é monótona
(`fracaoAplicada_monotona`), não passa de 10% (`fracaoAplicada_naoExcedeDezPorCento`),
é zero antes de 2027 (`fracaoAplicada_zeroAntesDe2027`) e é os 10% de 2029 em
diante (`fracaoAplicada_integralDesde2029`). O montante normativo é a fração
(`montanteEquivalenteSemResto`). O superávit apurado, a cota de cada fundo e as
despesas excluídas do Fundo Penitenciário Nacional entram como dados. A página
`https://www.planalto.gov.br/ccivil_03/constituicao/adct.htm` respondeu 404; o
ADCT foi lido no consolidado e conferido com a EC n.º 142. O art. 71 do ADCT
institui outro fundo, o Fundo Social de Emergência. O art. 140 aponta a Lei
nº 12.351, de 2010. Os arts. 76, § 6º, e 139 do ADCT, também alterados ou
incluídos pela EC n.º 142, não são citados pelo art. 140 e ficaram de fora.
