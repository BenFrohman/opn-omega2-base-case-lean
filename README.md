# Odd Perfect Numbers — ω(N) = 2 Base Case of Steuerwald

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24609380.svg)](https://doi.org/10.5281/zenodo.24609380)

[![Kernel certificate](https://github.com/BenFrohman/opn-omega2-base-case-lean/actions/workflows/kernel-certificate.yml/badge.svg?branch=main)](https://github.com/BenFrohman/opn-omega2-base-case-lean/actions/workflows/kernel-certificate.yml)
[![Lean header](https://github.com/BenFrohman/opn-omega2-base-case-lean/actions/workflows/lean-header.yml/badge.svg?branch=main)](https://github.com/BenFrohman/opn-omega2-base-case-lean/actions/workflows/lean-header.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24609488.svg)](https://doi.org/10.5281/zenodo.24609488)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![ORCID](https://img.shields.io/badge/ORCID-0009--0006--7068--3718-brightgreen.svg)](https://orcid.org/0009-0006-7068-3718)

Lean 4 + Mathlib formalization of the elementary base case: there is no odd perfect number of the form \(p^2 q\) with distinct odd primes \(p, q\).

**Author**: Benjamin Stanley Frohman  
**ORCID**: [0009-0006-7068-3718](https://orcid.org/0009-0006-7068-3718)  
**License**: Apache-2.0  
**Copyright**: (c) 2026 Benjamin Stanley Frohman

## Claim
Machine-checked formalization of the ω(N)=2 base case of Steuerwald’s theorem (the general existence of an odd perfect number remains open).

## What is formalized
All in [`Omega2/Base.lean`](Omega2/Base.lean):

- `sigma_p2_q`: \(σ_1(p^2 q) = (1 + p + p^2)(1 + q)\) for distinct primes \(p, q\)
- `abundancy_bound_nat`: \(15\,σ_1(p^2 q) \le 26\,p^2 q\) for distinct odd primes
- `abundancy_bound`: \(I(p^2 q) = σ_1(p^2 q)/(p^2 q) \le 26/15 < 2\)
- `no_odd_perfect_p2_q`: \(σ_1(p^2 q) \ne 2\,p^2 q\) for distinct odd primes

Kernel status (sorry scan, `#print axioms`, `leanchecker` replay) is reported by the
**Kernel certificate** workflow for each commit; its `kernel-certificate` artifact is the
only certificate of record.

## Reproduce
```bash
# toolchain: lean-toolchain (elan installs it); dependencies pinned by lake-manifest.json
lake exe cache get
lake build
```

## Related Zenodo records

Both records list this repository as a related identifier:

- [10.5281/zenodo.24609488](https://doi.org/10.5281/zenodo.24609488) (concept DOI): Euler's Form for Odd Perfect Numbers: Machine-Verified Statement, Kernel Certificate, and Reproducibility Notes
- [10.5281/zenodo.24608883](https://doi.org/10.5281/zenodo.24608883) (concept DOI): Euler's Form for Odd Perfect Numbers: A Machine-Verified Statement and Reproducibility Notes

## Status
See [docs/STATUS.md](docs/STATUS.md).

## License
Apache License 2.0. Copyright (c) 2026 Benjamin Stanley Frohman.
See [LICENSE](LICENSE).

## Paper

- Published Zenodo paper (10.5281/zenodo.24609380): [opn_euler_form.pdf](paper/opn_euler_form.pdf)
