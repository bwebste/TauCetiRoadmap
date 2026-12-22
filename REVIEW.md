# Categorification roadmaps for review

These are specifications for mathematics to formalize in Lean. An independent review should ask whether the statements are true with the stated hypotheses and whether a contributor has all the inputs needed to prove them. The Heisenberg roadmap and its bridge to Kac–Moody actions use the papers of Brundan, Savage and Webster most directly.

## Start here

```sh
git clone --single-branch --branch review/heisenberg-categorification https://github.com/bwebste/TauCetiRoadmap.git
cd TauCetiRoadmap
```

| Draft | What to check |
| --- | --- |
| [1. Cyclotomic Hecke algebras](TauCetiRoadmap/CyclotomicHeckeAlgebras/README.md), new material only | §0.5 (the tower and the cyclotomic Mackey decomposition), §1.8 (the completed affine isomorphism, especially its proof and the units `A_r`) and §1.9 (compatibility with the tower). Also the passages marked *Alternative proof* in §0.4 (eigenvalue lemma) and §1.3 (one map and a dimension count), and *Order of evaluation* in §1.2. |
| [2. Heisenberg and Frobenius Heisenberg categories](TauCetiRoadmap/HeisenbergCategories/README.md) | The general Frobenius constructions and their ordinary specializations, especially comultiplication, bases and cyclotomic quotients in §§3.1–4.2. Layer 5 covers only the ordinary case `A = k`. |
| [3. Abelian Kac–Moody categorifications](TauCetiRoadmap/AbelianKacMoodyCategorifications/README.md) | The simple and projective crystals, the tricolore basis and which tensor product each Grothendieck group realizes, including the bar involution in §4.3. |
| [4. Fock spaces and Uglov canonical bases](TauCetiRoadmap/FockSpacesAndUglovCanonicalBases/README.md) | The lower-crystal convention in §§0.1 and 1.2, finite-wedge actions, truncation, the inversion formula, and the comparison with the other Fock space convention in §1.5. |
| [5. From Heisenberg to Kac–Moody categorification](TauCetiRoadmap/HeisenbergKacMoodyCategorification/README.md) | The two directions of the construction, residue-wise bubbles in §3.2, the quantum converse in Layer 5, and restriction on the examples in Layer 6. |

The first row is a proposed addition to a roadmap already merged upstream. The other four are new roadmaps. An earlier version of this branch had a separate roadmap on the Brundan–Kleshchev isomorphism. The merged [CyclotomicHeckeAlgebras](TauCetiRoadmap/CyclotomicHeckeAlgebras/README.md) covers most of it, and the new sections supply the rest.

[MonoidalSupercategories](TauCetiRoadmap/MonoidalSupercategories/README.md) is a new prerequisite, which supplies the supercategory and diagram calculus. [TwoKacMoodyAlgebras](TauCetiRoadmap/TwoKacMoodyAlgebras/README.md) is now merged upstream and appears here in its merged form.

## Prompt for an independent review

> Read the repository's “Writing a roadmap” checklist and its guidance on reviewing a roadmap. Review the linked drafts against their sources. Follow each material dependency to the statement it supplies. Check base rings, sign and grading conventions, boundary cases and the worked examples. Where a proof in the literature is invoked, check its hypotheses and the edition of the paper. Distinguish a counterexample to a statement from a gap in a proposed proof.
>
> Give your findings in order of importance. For each, cite the roadmap and section, the precise source version and theorem or equation, and the computation, missing hypothesis or argument that would resolve it. Record which parts you checked. Please write this first pass before reading the previous reviewer's mathematical questions.

[Writing a roadmap](README.md#writing-a-roadmap) · [Reviewing a roadmap](CONTRIBUTING.md#reviewing-a-roadmap)

After that pass, compare findings with the earlier questions. The first one concerns the endomorphisms of the tensor unit in the graded dual-numbers example. It is now a question about the published paper only, since the roadmap no longer includes the graded Grothendieck ring. The edition notes identify the PDFs behind the comparisons. [Questions on the joint papers](review/BSW-notes.md) · [Source editions](review/source-versions.md)

Markdown findings with file and section references are enough. For proposed edits, a branch on the reviewer's fork can be submitted as a pull request with base repository `bwebste/TauCetiRoadmap` and base branch `review/heisenberg-categorification`.
