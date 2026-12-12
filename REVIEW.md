# Five categorification roadmaps for review

These are specifications for mathematics to formalize in Lean. An independent review should ask whether the statements are true with the stated hypotheses and whether a contributor has all the inputs needed to prove them. The Heisenberg roadmap and its bridge to Kac–Moody actions use the papers of Brundan, Savage and Webster most directly.

## Start here

```sh
git clone --single-branch --branch review/heisenberg-categorification https://github.com/bwebste/TauCetiRoadmap.git
cd TauCetiRoadmap
```

| Draft | What to check |
| --- | --- |
| [1. Brundan–Kleshchev isomorphism](TauCetiRoadmap/BrundanKleshchevIsomorphism/README.md) | The affine-to-cyclotomic comparison, tower eigenvalues and the two deformation signs in §3.1 and Layer 4. |
| [2. Heisenberg and Frobenius Heisenberg categories](TauCetiRoadmap/HeisenbergCategories/README.md) | The general Frobenius constructions and their ordinary specializations, especially comultiplication, bases and cyclotomic quotients in §§3.1–4.2, and the graded Grothendieck ring in §5.3. |
| [3. Abelian Kac–Moody categorifications](TauCetiRoadmap/AbelianKacMoodyCategorifications/README.md) | The simple and projective crystals, the tricolore basis and which tensor product each Grothendieck group realizes. |
| [4. Fock spaces and Uglov canonical bases](TauCetiRoadmap/FockSpacesAndUglovCanonicalBases/README.md) | The lower-crystal convention in §§0.1 and 1.2, finite-wedge actions, truncation and the inversion formula. |
| [5. From Heisenberg to Kac–Moody categorification](TauCetiRoadmap/HeisenbergKacMoodyCategorification/README.md) | The two directions of the construction, residue-wise bubbles in §3.2, the quantum converse in Layer 5, and restriction on the examples in Layer 6. |

Two prerequisites are included at the paths the drafts cite. MonoidalSupercategories supplies the supercategory and diagram calculus. TwoKacMoodyAlgebras is the version of kim-em's upstream proposal at `e658392`. [MonoidalSupercategories](TauCetiRoadmap/MonoidalSupercategories/README.md) · [TwoKacMoodyAlgebras](TauCetiRoadmap/TwoKacMoodyAlgebras/README.md) · [Upstream proposal #4043](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4043)

## Prompt for an independent review

> Read the repository's “Writing a roadmap” checklist and its guidance on reviewing a roadmap. Review the five linked drafts against their sources. Follow each material dependency to the statement it supplies. Check base rings, sign and grading conventions, boundary cases and the worked examples. Where a proof in the literature is invoked, check its hypotheses and the edition of the paper. Distinguish a counterexample to a statement from a gap in a proposed proof.
>
> Give your findings in order of importance. For each, cite the roadmap and section, the precise source version and theorem or equation, and the computation, missing hypothesis or argument that would resolve it. Record which parts you checked. Please write this first pass before reading the previous reviewer's mathematical questions.

[Writing a roadmap](README.md#writing-a-roadmap) · [Reviewing a roadmap](CONTRIBUTING.md#reviewing-a-roadmap)

After that pass, compare findings with the earlier questions. The first one concerns the endomorphisms of the tensor unit in the graded dual-numbers example. The edition notes identify the PDFs behind the comparisons. [Questions on the joint papers](review/BSW-notes.md) · [Source editions](review/source-versions.md)

Markdown findings with file and section references are enough. For proposed edits, a branch on the reviewer's fork can be submitted as a pull request with base repository `bwebste/TauCetiRoadmap` and base branch `review/heisenberg-categorification`.
