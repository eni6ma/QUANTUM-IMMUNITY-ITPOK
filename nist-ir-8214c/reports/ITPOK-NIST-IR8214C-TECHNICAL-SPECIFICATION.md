# Technical Specification (draft)

**Document type:** Technical Specification (draft)  
**Context:** NIST First Call for Multi-Party Threshold Schemes, NIST IR 8214C  
**Version:** 0.9 draft  
**Date:** 21 December 2026  
**Team:** ENI6MA / Rosario Cybernetics  
**Team members:** Dr. Lin Wang; Frank Dylan Rosario; Dr. Dawn Lipscomb; Dr. Octavia Sulea; Dr. Francisco Perez; Dr. Lucas Root; Maxwell Calixto; Robert Bloodgood III  

**Proposed crypto-systems**

| Name | Category | Legend |
| --- | --- | --- |
| `RW-S6` | S6 | Conventional designated-verifier statistical ZKPoK (Appendix B.2.2) |
| `RW-S6-DV` | S6 | Threshold distributed verification (Appendix B.2.3), modes DV-1 and DV-2 |
| \(\Pi_{\mathrm{S7\text{-}ITDeal}}\) | S7 | Optional preprocessing gadget, specified only as already demonstrated |

**Document status.** This markdown file is a call-shaped rearrangement of the public candidate paper. Preview writeup and preview talk remain a human NIST step (see the preview-status note at the end of the front matter).

**Licensing.** The twin crate and the view-law crate declare Apache-2.0 and carry LICENSE files. A public repository URL is still unpublished. Document licensing of this draft is not yet declared as CC BY 4.0 in a submitted PDF.

---

## Verso with contacts

This document specifies the proposed crypto-systems for a later NIST IR 8214C package. Companion documents, when they exist, are the reference implementation, the report on experimental evaluation, and the notes on patent claims.

**Team repository URL.** None is published. Absence of a public remote is an open package item.

**Team members (names already public in the candidate paper).**

- Dr. Lin Wang — ENI6MA / Rosario Cybernetics — ORCID not stated in the candidate paper
- Frank Dylan Rosario — ENI6MA / Rosario Cybernetics — ORCID not stated in the candidate paper
- Dr. Dawn Lipscomb — ENI6MA / Rosario Cybernetics — ORCID not stated in the candidate paper
- Dr. Octavia Sulea — ENI6MA / Rosario Cybernetics — ORCID not stated in the candidate paper
- Dr. Francisco Perez — ENI6MA / Rosario Cybernetics — ORCID not stated in the candidate paper
- Dr. Lucas Root — ENI6MA / Rosario Cybernetics — ORCID not stated in the candidate paper
- Maxwell Calixto — ENI6MA / Rosario Cybernetics — ORCID not stated in the candidate paper
- Robert Bloodgood III — ENI6MA / Rosario Cybernetics — ORCID not stated in the candidate paper

**Main contacts.** The candidate paper does not publish a team mailing list, a primary technical contact email, or secondary contact emails. Those fields remain open until the team publishes them.

---

## Abstract

NIST IR 8214C asks for public submissions of multi-party threshold schemes and related crypto-systems. This draft specifies the Information-Theoretic Proof of Knowledge (`ITPoK`) as Category S6. Protocol `RW-S6` is a three-message designated-verifier statistical proof of knowledge over the prime field \(\mathbb{F}_{Q_1}\) with \(Q_1=2^{130}-5\). Split custody keeps the prover mask share \(\mathsf{sh}_P=(u,\mu)\) and the verifier key share \(\mathsf{sh}_V=(\Delta,k)\) in distinct online processes. Finish is the designated-verifier Boolean, orthogonal to `ML-DSA.Verify`. It accepts only when \(U+V\Delta\equiv W(\Delta)\pmod{Q}\) and \(K_{z_\ell}-\mathrm{target}_\ell\Delta\equiv\tau_\ell\pmod{Q}\). Completeness is exact. Knowledge error is \(\kappa_Q=3/Q-2/Q^2\). Simulator privacy is exact (\(\Delta_{\mathrm{TV}}=0\)). The proof is designated-verifier and non-transferable. Extension `RW-S6-DV` covers Appendix B.2.3 distributed verification in modes DV-1 and DV-2. SHA-256 and Ascon appear as Requirement 11.7 S6 / B.2.1 relations compiled into standalone circuit files. They are not Class N threshold hash or threshold AEAD. Optional Category S7 preprocessing is specified for the demonstrated committee exercise. After `ACCEPT`, a later LMS or XMSS receipt binds public fields. That receipt is not Finish and not ML-DSA. Subcategory N1.4 remains OPEN by design: Requirement 10.1 asks for interchangeability with `ML-DSA.Verify`, and this package emits no ML-DSA signature. Counted 20,000-row one-shot evidence uses `derive_chi` from frozen offsets.

**Keywords.** zero-knowledge proof of knowledge; designated-verifier proof; distributed verification; information-theoretic soundness; statistical zero-knowledge; SHA-256; Ascon; LMS; XMSS; NIST IR 8214C

---

## Preface

Authorization of a request often consumes two properties: the accepted artifact is bound to the request, and a party who lacks the witness does not obtain acceptance. A FIPS 204 signature supplies those properties together with public transfer and a NIST wire format. This submission specifies a different mechanism for the first two properties. Finish is the designated check of a split-custody proof of knowledge. Live authorization ends at Finish, then the approval record, then the authorized action.

The construction is pertinent to Category S6 because Appendix B.2.2 names the conventional designated-verifier form and Appendix B.2.3 names threshold distributed verification. Class S is the correct class: the primitive is a proof of knowledge, not a thresholdization of a NIST-specified signature, hash, or AEAD.

Package development proceeds from specification to a designated-verifier twin demonstration and then to experimental measurement. This draft is the specification rearrangement. The reference implementation is intended for Apache-2.0 release from a public repository that does not yet exist. Preview participation is incomplete. NIST IR 8214C Requirement 4.3 requires a preview writeup and a preview talk before a package submission. ITPoK / RW-S6 is not among the 60 presented previews recorded on the TCall-1 page. Completing that preview remains a human NIST step.

---

## Development context

**Author contributions.** Dr. Lin Wang, Frank Dylan Rosario, Dr. Dawn Lipscomb, Dr. Octavia Sulea, Dr. Francisco Perez, Dr. Lucas Root, Maxwell Calixto, and Robert Bloodgood III are the team members named on the public candidate paper. Differentiated subteams are not declared.

**Acknowledgments.** None beyond the named authors.

**Funding.** No public research grant is declared in the candidate paper.

**Prior work.** The construction uses Shamir secret sharing, Berlekamp–Welch decoding, BGW preprocessing, SHA-256, Ascon, LMS, and XMSS as building blocks. Those primitives are attributed in Related Work. The split-custody proof algebra, Finish, and the designated-verifier twin are the submitted techniques.

---

## Contents

Front matter  
Preliminaries  
&nbsp;&nbsp;P.1 Contents  
&nbsp;&nbsp;P.2 Introduction  
&nbsp;&nbsp;P.3 Notation  
&nbsp;&nbsp;P.4 Related work and design decisions  
&nbsp;&nbsp;P.5 Conventional primitives and building blocks  
Crypto-System I — `RW-S6` / `RW-S6-DV` (Category S6)  
&nbsp;&nbsp;I.1 Cover  
&nbsp;&nbsp;I.2 Contents  
&nbsp;&nbsp;I.3 System model  
&nbsp;&nbsp;I.4 Algorithms and protocols  
&nbsp;&nbsp;I.5 Security analysis, including Requirement 11.5  
&nbsp;&nbsp;I.6 Complexity  
&nbsp;&nbsp;I.7 Deployment  
&nbsp;&nbsp;I.8 Requirement 11.7 relations: SHA-256 and Ascon  
Crypto-System II — optional S7 gadget, as demonstrated  
Complementary composition — N1.5 proof gate and later LMS/XMSS receipt  
N1.4 OPEN — orthogonal Finish refusal  
References  
Preview-status note  

List of tables: crypto-system legend (front matter); field tiers (P.3); circuit pins (I.8).  
List of figures: none in this markdown draft.

---

## Preview-status note

NIST IR 8214C Requirement 4.3 states that each package submission shall be preceded by the submission of a preview writeup and giving a preview talk. The TCall-1 page records that the first three preview phases resulted in 60 presented previews, and that MPTC will consider package submissions corresponding to previously presented previews.

A name search of the mirrored TCall-1 listing on 21 December 2026 found no occurrence of `ITPoK`, `RW-S6`, `ENI6MA`, `Rosario`, or `Rosario-Wang`. ITPoK / RW-S6 is not among the 60 presented previews.

This draft does not claim that a preview writeup was submitted. This draft does not claim that a preview talk was given. Completing Requirement 4.3 remains a human NIST step.

---

# Preliminaries

## P.1 Contents

P.2 Introduction  
P.3 Notation  
P.4 Related work and design decisions  
P.5 Conventional primitives and building blocks  

**Design decisions (index).**

- DD1. Designated-verifier Finish, not a public proof object.
- DD2. Post-commit private-coin challenge on the interactive path; no Fiat–Shamir derivation of \(\Delta\).
- DD3. Split custody of \(\mathsf{sh}_P\) and \(\mathsf{sh}_V\).
- DD4. Circuit-file replacement for Requirement 11.7 relations.
- DD5. SHA-256 and Ascon as S6 relations, not Class N threshold primitives.
- DD6. N1.5 as a proof gate and later LMS/XMSS receipt, not Finish and not ML-DSA.
- DD7. N1.4 OPEN; orthogonal Finish refusal; `NOT_IMPLEMENTED_BAN`.
- DD8. `derive_chi` deterministic derivation from frozen offset bytes.

## P.2 Introduction

Zero-knowledge proofs of knowledge establish that a prover knows a witness for a public statement without transferring the witness to the verifier. NIST IR 8214C Category S6 covers such proofs, including designated-verifier and non-transferable forms, and including distributed verification.

This specification proposes `RW-S6` as the conventional S6 crypto-system and `RW-S6-DV` as the distributed-verifier extension. Class S is the applicable class because the submitted primitive is a proof of knowledge. SHA-256 and Ascon enter as relations that the proof talks about under Requirement 11.7. They do not enter as Class N threshold hash or threshold AEAD submissions.

The high-level structure is: Preliminaries fix notation, related work, and building blocks; Crypto-System I specifies `RW-S6` and `RW-S6-DV`; Crypto-System II records the optional S7 gadget only as already demonstrated; complementary sections record the later LMS/XMSS receipt and the N1.4 OPEN refusal.

## P.3 Notation

Execution occurs over a prime field \(\mathbb{F}_Q=\mathbb{Z}/Q\mathbb{Z}\) with \(Q>3\).

- **Prime modulus \(Q\).** Tier `RW-S6-130`: \(Q_1=2^{130}-5\). Tier `RW-S6-194`: \(Q_2=2^{194}-33\).
- **Decimal \(Q_1\).** `1361129467683753853853498429727072845819`.
- **Decimal \(Q_2\).** `25108406941546723055343157692830665664409421777856138051551`.
- **Canonical wire width.** 17 bytes at \(Q_1\); 25 bytes at \(Q_2\).
- **Knowledge error.** \(\kappa_Q=3/Q-2/Q^2\). At \(Q_1\): \(2.2040519\times 10^{-39}\) (\(\sigma_Q=128.4150\) bits). At \(Q_2\): \(1.1948189\times 10^{-58}\) (\(\sigma_Q=192.4150\) bits).
- **Prover mask share \(\mathsf{sh}_P\).** Pairs \((u_j,\mu_j)\) including blinder \((u_*,\mu_*)\). Custody: prover. Retired after Round 3 or abort.
- **Hidden scalar \(\Delta\).** Uniform element of \(\mathbb{F}_Q\), or degree-\(t\) Shamir shares. Custody: designated verifier or committee. Never transmitted in cleartext.
- **Verifier key share \(\mathsf{sh}_V\).** Tuple \((\Delta,(k_j),k_*)\) with \(k_j=(\mu_j+u_j\Delta)\bmod Q\). Retired at the verdict.
- **Offset commit \(d\).** \(d_j=(v_j-u_j)\bmod Q\). Freezes the wire assignment before the challenge.
- **Challenge \(\chi\).** Uniform vector in \(\mathbb{F}_Q^g\), sampled after the Round 1 freeze on the interactive path.
- **Blinded response \(r\).** Tuple \((U,V,\tau_0,\dots,\tau_{h-1})\).
- **Finish.** \(\mathsf{Finish}(c,\mathsf{sh}_V,d,\chi,U,V,\tau,x)\in\{\mathsf{ACCEPT},\mathsf{REJECT}\}\).
- **Proof transcript \(\tau_{\mathrm{tr}}\).** Ordered sequence \((d,\chi,r)\) bound to the 94-byte context header.
- **Decision flag.** Local `ACCEPT` or `REJECT` after share retirement.
- **Approval record.** Written if and only if Finish returns `ACCEPT`. Distinct from the decision flag, the nonce, and any later signature.
- **Signature \(\sigma\).** Detached LMS or XMSS signature on the later-receipt path. Distinct from Finish.
- **Public verification key \(pk\).** LMS or XMSS public key. Distinct from \(\Delta\) and \(\mathsf{sh}_V\).

The demonstration of this filing uses \(Q_1\).

Context header:

\[
\mathrm{ctx}=\mathrm{pad14}(\mathrm{profile})\parallel\mathrm{sid}\parallel\mathrm{circuit\_id}\parallel\mathrm{stmt\_bind}
\]

(94 bytes). Frames `'D'`, `'C'`, and `'R'` prepend a one-byte phase tag.

## P.4 Related work and design decisions

Interactive proofs of knowledge, designated-verifier proofs, and distributed verification are established techniques. Shamir sharing (1979), Berlekamp–Welch decoding, and BGW multiparty computation (1988) are the threshold building blocks. Pairwise MAC checks of the form \(K=M+X\Delta\) appear in BDOZ-style MPC. VOLE arguments such as QuickSilver and Mac'n'Cheese expand short seeds under computational assumptions. Fiat–Shamir compilation of VOLE (VOLEitH) derives a public challenge from committed messages and produces a transferable transcript.

**DD1.** This specification keeps Finish designated-verifier. Theorem 5.4 and Equation 26 of the candidate paper exclude a public proof object. After the verdict, \(\mathsf{sh}_V\) is retired. A later recipient of the transcript holds no algebraic check that distinguishes an honest proof from a simulated transcript.

**DD2.** Interactive sessions sample \(\chi\) after the commit freeze, independently of \(\Delta\). Theorem 6.1 assumes that sample. The counted 20,000-row one-shot path derives \(\chi\) deterministically from frozen offset bytes by `derive_chi`.

**DD3.** The prover process opens only \(\mathsf{sh}_P\). The verifier process opens only \(\mathsf{sh}_V\). Cross-opening is refused.

**DD4–DD5.** Requirement 11.7 asks that replacing a standalone circuit file switch the proven relation. SHA-256 (FIPS 180-4) and Ascon (NIST SP 800-232) are such relations. Appendix B.2.1 lists hash preimage and Ascon key/plaintext proofs as ZKPoK examples of interest. Class N subcategories N3.3 and N3.2 ask for threshold evaluation of those NIST primitives. This package does not submit a threshold SHA-256 or a threshold Ascon-AEAD. Earlier inventory labels that treated those demonstrations as Class N CLOSED claims are withdrawn.

**DD6.** After `ACCEPT`, a later public receipt may be an LMS or XMSS signature over public fields. That receipt is a second object. It is not Finish. It is not ML-DSA. Theorem 7.2 still holds: the downstream signer receives zero bytes of \((W,\mathsf{sh}_P,\mathsf{sh}_V,\tau_{\mathrm{tr}})\).

**DD7.** Requirement 10.1 asks that a submitted N1 scheme be interchangeable with the standardized verification mechanism of the NIST signature. For N1.4 that mechanism is `ML-DSA.Verify`. This package emits no ML-DSA signature. N1.4 stays OPEN. The live assurance this construction does claim is narrower: a party who does not know \(W\) does not obtain `ACCEPT`, and the designated verifier’s view does not carry \(W\). `NOT_IMPLEMENTED_BAN` is the intended status.

## P.5 Conventional primitives and building blocks

**Finite-field arithmetic.** Canonical decoding rejects any buffer whose integer value is at least \(Q\). Uniform sampling draws \(w\) bytes, clears the top six bits, and rejects candidates \(\ge Q\). Pseudo-Mersenne reduction uses \(2^b\equiv c_Q\pmod Q\).

**Arithmetic circuits.** Relation \(R(x,\cdot)\) compiles into a topologically ordered circuit. Private inputs occupy \(n_{\mathrm{in}}\) rows. Multiplication gates occupy \(g\) further rows. Affine gates and constants occupy no extra correlation rows. Correlation row count is \(D=n_{\mathrm{in}}+g+1\). The circuit file is pinned by `circuit_id = SHA-256(raw_bytes)` before parsing.

**SHA-256.** FIPS 180-4. Used as a circuit-pin hash, as a request-digest hash, and as the folded preimage relation of Section I.8.

**Ascon.** NIST SP 800-232. Used as the unwitnessed Ascon-128 key relation of Section I.8. The demonstrated path is key knowledge, not AEAD.

**Shamir sharing.** Degree-\(t\) polynomials over \(\mathbb{F}_Q\) distribute \(\Delta\), \(k_j\), and related scalars across verifier nodes.

**Reed–Solomon / Berlekamp–Welch decoding.** Combiner `rs_decode` reconstructs the masked verdict polynomial and identifies up to \(f\) faulty evaluations. This decode is not consensus.

**BGW preprocessing.** Optional S7 gadget, specified in Crypto-System II only as demonstrated.

**LMS and XMSS.** NIST SP 800-208 stateful hash-based signatures. Used only on the later-receipt path after Finish returns `ACCEPT`. EUF-CMA remains with those signers.

**ML-DSA.** FIPS 204. Named only as the N1.4 non-implementation boundary. This package does not implement ML-DSA.

---

# Crypto-System I — `RW-S6` / `RW-S6-DV`

## I.1 Cover

**Crypto-system name:** `RW-S6` / `RW-S6-DV`  
**Version and date:** 0.9 draft, 21 December 2026  
**Algorithms and variants:** `Deal`, `Commit`, `Challenge`, `Respond`, `Finish`; distributed modes DV-1 and DV-2; combiner `rs_decode`  
**Building blocks:** field arithmetic, circuit files, SHA-256 pins, Shamir sharing, Berlekamp–Welch decoding (Preliminaries P.5)  
**Categories:** S6; Appendix B.2.2; Appendix B.2.3  

**Chapter abstract.** `RW-S6` is a conventional designated-verifier statistical ZKPoK. `RW-S6-DV` distributes verification. Requirement 11.6 is met by the conventional protocol. Requirement 11.5 is disclosed in I.5. Requirement 11.7 instantiations occupy I.8.

## I.2 Contents

I.3 System model  
I.4 Algorithms and protocols  
I.5 Security analysis  
I.6 Complexity  
I.7 Deployment  
I.8 Requirement 11.7 relations  

**Algorithms.** `Deal`, `Commit`, `Challenge`, `Respond`, `Finish`, `DV1_Eval`, `DV1_Combine`, `DV2_Eval`, `DV2_Combine`, `rs_decode`.

## I.3 System model

**Participants.** Offline dealer (or, when S7 is used, the demonstrated committee); prover \(\mathcal{P}\); designated verifier \(\mathcal{V}\); in distributed mode, verifier nodes \(\mathcal{V}_1,\dots,\mathcal{V}_n\) and a combiner.

**Activation.** The dealer samples \((\Delta,u,\mu)\) and delivers \(\mathsf{sh}_P\) only to the prover and \(\mathsf{sh}_V\) only to the verifier. Online execution is three messages, then Finish.

**Network.** The demonstrated execution is same-host processes with file-separated custody. Authenticated confidential delivery of shares is a channel premise.

**Adversary.** Knowledge soundness is stated against a computationally unbounded classical prover who does not hold \(\Delta\). Witness privacy is stated against an unbounded designated verifier who holds \(\mathsf{sh}_V\). Distributed soundness holds while at most \(t\) verifiers collude with the prover. Witness privacy of the distributed form holds even if all \(n\) verifiers collude, because pooling verifier shares reconstructs \((\Delta,k)\) and not \(u\).

**Abort.** Format failure, custody failure, replay of a burned allocation, and algebraic mismatch all yield rejection. Replay of a burned payload returns `ERR_ALLOCATION_STATE` without opening \(\Delta\).

**Safety properties.** A party who does not know \(W\) does not obtain `ACCEPT`, except with probability at most \(\kappa_Q\). The designated verifier’s view does not carry \(W\). Finish is not publicly recomputable from circuit plus payload.

## I.4 Algorithms and protocols

### I.4.1 Split-custody deal

The initializer samples \((\Delta,u,\mu)\) uniformly from \(\Omega_{\mathrm{deal}}:=\mathbb{F}_Q\times(\mathbb{F}_Q^D\times\mathbb{F}_Q^D)\). Then \(\mathsf{sh}_P=(u,\mu)\) and \(\mathsf{sh}_V=(\Delta,k)\) with \(k_j=(\mu_j+u_j\Delta)\bmod Q\). After the deal, the dealer drops its copies.

### I.4.2 Conventional `RW-S6` (Appendix B.2.2)

**Round 1 (`'D'`).** The prover transmits \(d_j=(v_j-u_j)\bmod Q\) for \(0\le j\le D-2\).

**Round 2 (`'C'`).** On the interactive path the verifier samples \(\chi\in\mathbb{F}_Q^g\) after the commit is frozen and independently of \(\Delta\).

**Round 3 (`'R'`).** The prover transmits \((U,V,\tau)\), where

\[
A_{0,i}=\mu_{a_i}\mu_{b_i},\qquad
A_{1,i}=v_{a_i}\mu_{b_i}+v_{b_i}\mu_{a_i}-\mu_{c_i},
\]

\[
U=\bigl(\mu_*+\textstyle\sum_i\chi_i A_{0,i}\bigr)\bmod Q,\qquad
V=\bigl(u_*+\textstyle\sum_i\chi_i A_{1,i}\bigr)\bmod Q,\qquad
\tau_\ell=\mu_{z_\ell}\bmod Q.
\]

The verifier derives \(K_j=(k_j+d_j\Delta)\bmod Q\) and \(W(\Delta)\equiv k_*+\sum_i\chi_i B_i\pmod Q\).

### I.4.3 Finish

\[
\mathsf{Finish}(c,\mathsf{sh}_V,d,\chi,U,V,\tau,x)\in\{\mathsf{ACCEPT},\mathsf{REJECT}\}.
\]

Finish accepts only when \(U+V\Delta\equiv W(\Delta)\pmod{Q}\) and \(K_{z_\ell}-\mathrm{target}_\ell\Delta\equiv\tau_\ell\pmod{Q}\) for every output. Completeness is exact. Knowledge error is \(\kappa_Q=3/Q-2/Q^2\). After the verdict, \(\mathsf{sh}_V\) is retired.

Finish is the designated check of a split-custody proof of knowledge. `ML-DSA.Verify(pk, M, \sigma)` is a public check of a FIPS 204 signature. Those two checks are different objects. Live authorization in this construction ends at Finish, then the approval record, then the authorized action.

Publishing the verifier binary does not publish \(\Delta\). Finish is not publicly recomputable from circuit plus payload.

### I.4.4 Straight-line extraction

The extractor reads \(\mathsf{sh}_P\) and the Round 1 offsets and returns \((w_E)_j=(u_j+d_j)\bmod Q\). Extraction uses one forward execution. The online verifier never receives \(\mathsf{sh}_P\).

### I.4.5 Distributed verification (Appendix B.2.3)

Provisioning degree-\(t\) Shamir shares of \(\Delta\), \(k_j\), and \(\rho\), together with a zero-origin mask \(Z\), realizes distributed verification.

**DV-1.** Broadcast offsets. Byte-identical prover frames with conventional `RW-S6`. Local gate evaluation with zero per-gate inter-verifier messages. Degree of the masked verdict at most \(3t\). Demonstration parameters: \(n=6\), \(t=1\), \(f=1\), so \(n\ge 3t+2f+1\).

**DV-2.** Secret-shared offsets, responses, tags, and private targets. Degree of the masked verdict at most \(5t\). Demonstration parameters: \(n=8\), \(t=1\), \(f=1\), so \(n\ge 5t+2f+1\). A linear Reed–Solomon check rejects non-degree-\(t\) prover shares except with probability at most \(1/Q\).

Each node emits a masked scalar \(\tilde F(\alpha_r)=\rho(\alpha_r)F(\alpha_r)+Z(\alpha_r)\). The combiner runs `rs_decode` and accepts if and only if the reconstructed constant term is zero. Rejection leaks one bit.

### I.4.6 One-shot allocation

The one-shot path burns the nonce before opening \(\Delta\), then writes the verdict. Replay of a burned nonce returns `ERR_ALLOCATION_STATE`, skips the circuit, and does not open \(\Delta\).

## I.5 Security analysis

### I.5.1 Formulation

Protocol `RW-S6` realizes `ITPoK-ZK` with completeness error \(\epsilon_c=0\), \(\Delta_{\mathrm{TV}}=0\), straight-line extractor \((w_E)_j=(u_j+d_j)\bmod Q\), and knowledge error \(\kappa_Q=3/Q-2/Q^2\) (Theorem 6.1 of the candidate paper). Lemma 1.1 supplies dual conditional uniformity of the split shares. Equation 09 equates the designated verifier’s view to a witness-free simulator that holds \(\mathsf{sh}_V\).

### I.5.2 Requirement 11.5 disclosure

Requirement 11.5 asks the submission to clarify soundness type, zero-knowledge properties, and composability.

**Statistical soundness (proof, not argument).** Soundness is statistical. It does not rest on a computational hardness assumption. If the extracted witness fails, either some gate discrepancy is nonzero, giving knowledge error \(3/Q-2/Q^2\), or every gate holds and some output discrepancy is nonzero, giving \(1/Q<\kappa_Q\). Lemma 6.6 records that this bound is tight on an explicit one-gate unsatisfiable circuit. At \(Q_1\), \(\sigma_Q=128.4150\) bits, which meets the call’s first-case soundness-strength profile \((\kappa,\sigma)\gtrsim(128,40)\). The second field \(Q_2\) is specified for the encouraged second profile.

**Statistical zero-knowledge.** Zero-knowledge is statistical, and exact: \(\Delta_{\mathrm{TV}}=0\) between the designated verifier’s view and the witness-free simulator (Equation 09). Pairwise witness hiding \(\Delta_{\mathrm{TV}}=0\) holds on multi-witness fibers. On singleton fibers, simulator privacy is the applicable statement.

**Designated-verifier / non-transferable.** The proof is designated-verifier and non-transferable. Appendix B.2.2 records deniability as a distinguishing feature of some proofs, including designated-verifier proofs. Equation 26 records Bayes factor 1 between an honest transcript and a locally simulated transcript given \(\mathsf{sh}_V\). After Finish, \(\mathsf{sh}_V\) is retired. The transcript is not a public proof object. LIMIT L1 records the complementary fact: a holder of \(\mathsf{sh}_V\) simulates accepting transcripts on false statements.

**Composability.** Sequential composition with fresh allocations yields a union bound \(B\cdot\kappa_Q\) on bad acceptance (Lemma 3.3). Equation 13 states \(I(W;\mathrm{View}^{(1..S)}\mid X,A)=0\) across adaptive sessions under fresh allocations, intact custody, and Equation 09. Exact small-field view-law evidence occupies the F5 and F17 enumerator findings, alongside the \(Q_1\) `CHANNEL_ONLY` channel record. Gate-mediated composition with a later LMS or XMSS receipt is Theorem 7.2: the signer receives zero bytes of \((W,\mathsf{sh}_P,\mathsf{sh}_V,\tau_{\mathrm{tr}})\). Designated-verifier non-transferability means the proof itself does not compose as a publicly verifiable certificate. A later LMS or XMSS receipt is a separate transferable object after `ACCEPT`.

### I.5.3 Assumptions

- Split-custody correlated randomness, with \(\mathsf{sh}_P\) and \(\mathsf{sh}_V\) never occupying the same online process.
- Interactive Theorem 6.1 path: \(\chi\) sampled after the commit freeze, independently of \(\Delta\).
- Single-use shares; retirement of \(\mathsf{sh}_V\) at the verdict.
- For distributed verification: authenticated share delivery; at most \(f\) active verifier corruptions within the stated \(n\).
- For S7 extraction: honest-dealer majority after Round 5 erasure, as in Crypto-System II.

No PRG seed expansion, no Fiat–Shamir derivation of \(\Delta\), and no lattice assumption enter the proof algebra.

### I.5.4 Proof sketch

Simulation uses the bijection that maps uniform masks onto uniform offsets and a free \(V\), with \(U\) and \(\tau\) then fixed by completeness given \(\mathsf{sh}_V\). Soundness uses the quadratic residual \(E(\chi)\Delta^2\) and the root count of a nonzero quadratic over \(\mathbb{F}_Q\). Distributed soundness uses degree bounds, post-response folding that preserves the quadratic coefficient, one-bit rejection masking, and Berlekamp–Welch decoding.

### I.5.5 Deployment consequences

If share delivery is not confidential, LIMIT L2 applies: an adversary who retains \(u_j\) and reads \(d_j\) recovers \(v_j\). If a dishonest prover learns \(\Delta\) before Round 3, LIMIT L3 applies. If \(\mathsf{sh}_P\) is reused, LIMIT L4 applies. Same-host restore of the journal and retired \(\mathsf{sh}_V\) can revive a burned nonce. Those limits remain attached.

## I.6 Complexity

Analytic estimates, not Ubuntu baseline measurements. The experimental evaluation report is a separate package component and is not this draft.

- **Memory.** \(\mathsf{sh}_P\) occupies \(2wD\) bytes. \(\mathsf{sh}_V\) occupies \(w(D+1)\) bytes. S3: \(D=177\). SHA-256 folded: \(D=52{,}368\). Ascon-128: \(D=19{,}595\).
- **Computation.** Prover and verifier each traverse \(g\) multiplication gates. S3: \(g=86\). SHA-256: \(g=52{,}111\). Ascon-128: \(g=19{,}466\).
- **Communication.** Conventional online traffic is one `'D'` frame of length \(95+w(D-1)\), one `'C'` frame of length \(95+wg\), and one `'R'` frame of length \(95+w(2+h)\). DV-1 adds one field scalar per verifier to the combiner.
- **Rounds.** Conventional online execution is three messages, then Finish. DV evaluation is local after the prover broadcast, then one masked-scalar round to the combiner.

Counted 20,000-row one-shot evidence provides throughput and completeness measurements on the `derive_chi` path.

## I.7 Deployment

Intended use is designated-verifier or designated-committee authorization of a request bound to `stmt_bind`. The relying party is the holder of \(\mathsf{sh}_V\), not an absent third party who holds only a transcript.

Deployment requirements: confidential share delivery; single-use allocations; retirement of \(\mathsf{sh}_V\) before the verdict is treated as transferable; no publication of \(\mathsf{sh}_V\), \(W\), or \(\mathsf{sh}_P\).

The twin crate and the view-law crate declare Apache-2.0. A public repository URL and commit hash do not yet exist. Baseline-platform measurement on Ubuntu x86-64 is a separate package item.

## I.8 Requirement 11.7 relations: SHA-256 and Ascon

Requirement 11.7 asks that a ZKPoK showcase an instantiation of interest related to a primitive in another category, and that the statement change by changing a standalone circuit file. Appendix B.2.1 Table 16 lists, under Symmetric, a hash/XOF proof of a secret pre-image and an Ascon-AEAD proof of secret key and plaintext.

This specification instantiates:

1. **SHA-256 preimage relation (FIPS 180-4).** Knowledge of a 32-byte secret preimage hashing to a public 256-bit digest. Folded circuit: \(n_{\mathrm{in}}=256\); \(g=52{,}111\); \(h=512\); \(D=52{,}368\). \(Q_1\) pin: `7e4e4b168ba0792c1a4eec729d93bb65107a20dc433815a0dadebc27aa0098dc`. Demonstrated: one-shot honest `ACCEPT` and digest-bit-flip `REJECT` after burn.
2. **Ascon-128 key relation (NIST SP 800-232).** Knowledge of a 128-bit secret key under the 12-round Ascon-p[12] permutation. Unwitnessed circuit: \(n_{\mathrm{in}}=128\); \(g=19{,}466\); \(h=384\); \(D=19{,}595\). \(Q_1\) pin: `e5649146159d8dc13ce38fd04cdd39f2c380dcd02c32fb56bca60495d0c51e36`. Demonstrated: key-knowledge `ACCEPT` and wrong-statement `REJECT`. The demonstrated path is key knowledge, not AEAD.

These instantiations are S6 / Requirement 11.7 relations. They are not Class N threshold SHA-256 and not Class N threshold Ascon-AEAD. Subcategories N3.3 and N3.2 remain the Class N homes of those threshold primitives. This package does not claim those Class N slots.

The S3 geometry circuit (\(n_{\mathrm{in}}=90\); \(g=86\); \(D=177\); \(Q_1\) pin `3d1912a7fc55f3228d19be0d59311cbb9e83128d1bda68e39184cc2559bb039e`) is the B.2.2, B.2.3, and S7 demonstration relation.

---

# Crypto-System II — optional S7 gadget, as demonstrated

Category S7 covers gadgets that other categories consume. This chapter specifies \(\Pi_{\mathrm{S7\text{-}ITDeal}}\) for the demonstrated cells committee exercise.

**Demonstrated parameters.** \(m=4\) dealers, \(t_D=1\), online DV-1 consuming six committee shares.

**Mechanism.** Dealers sample degree-\(t_D\) sharings of \(\Delta\), of each pair \((u_j,\mu_j)\), of \(\rho\), and of the zero-origin mask coefficients. Degree-reduced multiplication produces \([k_j]_{t_D}=[\mu_j]_{t_D}+[u_j\Delta]_{t_D}\). The prover reconstructs \(\mathsf{sh}_P\) by Berlekamp–Welch decoding. Cross-domain Lagrange resharing delivers degree-\(t\) verifier shares. Round 5 erases transient dealer shares before online proving.

**Demonstrated paths.** Honest committee: provision, Round 5 zeroize \(u\), online DV-1 `ACCEPT` with six committee shares. Dealer-2 corrupt path: reconstruct \(u\) by `rs_decode`, reshare verifier shares, online DV-1 `ACCEPT`.

**Limits.** Bulk 20,000-proof dealing remains single-dealer. Share delivery is a channel premise. Retention of \([u_j]\) by a dealer defeats uniformity (LIMIT L2). Combiner `rs_decode` is not consensus.

Requirement 11.7 circuit-file swapping is an S6 relation rule. It is not S7 preprocessing. Those two mechanisms stay distinct.

---

# Complementary composition — N1.5 proof gate and later LMS/XMSS receipt

Subcategory N1.5 covers hash-based signatures under SP 800-208 (LMS, XMSS) and SLH-DSA under FIPS 205. Requirement 10.1 asks that a submitted N1 threshold scheme be interchangeable with the standardized verification of the NIST signature. This package does not submit a threshold hash-based signature committee. N1.5 is recorded here as a proof gate and later public receipt in front of LMS and XMSS. The CLOSED Class N slot grade is withdrawn.

**Sequence.**

1. Finish returns `ACCEPT` or `REJECT` using \(\mathsf{sh}_V\).
2. On `REJECT`, no receipt is issued.
3. On `ACCEPT`, \(\mathsf{sh}_V\) is retired.
4. A later public receipt, when issued, is an LMS or XMSS signature over public fields only.

**Later receipt message (specified).** After `ACCEPT` and after \(\mathsf{sh}_V\) is wiped, the complementary signer binds

\[
M=\mathrm{circuit\_id}\parallel\mathrm{payload\_digest}\parallel\mathrm{nonce}\parallel\mathrm{stmt\_bind}\parallel\mathrm{transcript\_digest}.
\]

The signer holds an LMS or XMSS private key. A later reader runs `LMS.Verify(pk, M, \sigma)` or `XMSS.Verify(pk, M, \sigma)`. Finish is not reopened. The receipt is not Finish and not ML-DSA. Theorem 7.2: the downstream signer receives zero bytes of \((W,\mathsf{sh}_P,\mathsf{sh}_V,\tau_{\mathrm{tr}})\).

**Stateful-key requirement.** Default one-shot count is 20,000. LMS height 10 yields 1024 one-time keys and cannot cover each `ACCEPT`. The specified later receipt uses RFC 8554 LMS with height sufficient for the requested \(N\) (H15: 32768 leaves) and RFC 8391 XMSS-SHA2_16_256 (65536 leaves), persisting the next unused index and never reusing a one-time key.

**Current twin receipt path.** After `ACCEPT` and after \(\mathsf{sh}_V\) is wiped, the twin signs \(M\) as specified above. `circuit_id`, `stmt_bind`, and `transcript_digest` are 32 bytes each. `payload_digest` is SHA-256 of the payload bytes. `nonce` is the 16-byte big-endian encoding of the allocation nonce. The concatenation is 144 bytes. Default parameter sets are LMS-SHA256-M32-H15-W4 (32768 leaves) and XMSS-SHA2_16_256 (65536 leaves). Both cover default \(N=20000\). The signer persists the next unused index. Files written beside the payload omit \(\mathsf{sh}_V\), \(W\), and \(\mathsf{sh}_P\). `REJECT` writes no receipt. A later reader runs `LMS.Verify` or `XMSS.Verify`. Finish is not reopened.

**Earlier recorded exhibit.** The candidate paper retains the earlier LMS-SHA256-M32-H10-W4 / XMSS-SHA2_10_256 verification over the approval record and \(M_{\mathrm{app}}\) only as a labeled proof-gate demonstration. Height 10 yields 1024 one-time keys and cannot cover each `ACCEPT` at \(N=20000\). That earlier exhibit is not the current one-shot receipt. The current receipt is LMS-SHA256-M32-H15-W4, with XMSS-SHA2_16_256 as the alternate, over public \(M\).

Replay of a burned payload still returns `ERR_ALLOCATION_STATE` without opening \(\Delta\) and without issuing a second signature for that nonce.

**Non-claims.** This section does not claim a threshold LMS/XMSS committee. This section does not claim SLH-DSA. EUF-CMA remains with the external LMS and XMSS signers. The 2-of-3 witness-quorum check is not BFT consensus. Restore of stale witnesses remains `CELL_OPEN` at \(f_W=3\).

---

# N1.4 OPEN — orthogonal Finish refusal

Official identifiers: Subcategory N1.4 ML-DSA Signing; Table 6; Appendix A.1.4; ML-DSA under FIPS 204.

Requirement 10.1 states that submitted threshold schemes for signing operations in N1 shall be interchangeable with regard to the standardized verification mechanism of the NIST-standardized signature scheme. For N1.4 that mechanism is `ML-DSA.Verify(pk, M, \sigma)`. Satisfaction of N1.4 therefore requires a signature that an unmodified FIPS 204 verifier accepts.

This package emits no ML-DSA signature. No ML-DSA path is added, called, vendored, or logged as a signature. `NOT_IMPLEMENTED_BAN` is the intended status. N1.4 remains OPEN by design. This draft does not claim N1.4.

**Orthogonal Finish refusal.** Finish is the designated-verifier Boolean of `RW-S6`, orthogonal to `ML-DSA.Verify`. The two checks have different inputs, different custody, and different transfer properties. Finish obtains binding of the session and authorization of the request in the designated-verifier setting: a party who does not know \(W\) does not obtain `ACCEPT`, and the designated verifier’s view does not carry \(W\). Binding comes from Duplex Transaction Binding, Lemma 1.1, Equation 09, and \(\kappa_Q\). Class N measures interchangeability of outputs. This package offers interchangeability of authorization effect in the designated-verifier setting. Transfer of a FIPS 204 signature to an absent third party, and stability of the FIPS 204 wire format, are the N1.4 offers. The orthogonal method does not meet those offers and does not claim to meet them. Leaving N1.4 OPEN is a scope refusal. It is not a claim that FIPS 204 has been satisfied by other means.

Finish does not give a later absent reader a public recompute of the blinded payload from circuit plus payload alone. After retirement, \(\mathsf{sh}_V\) is gone.

A later LMS or XMSS receipt after `ACCEPT` is a second public object for transfer of a hash-based signature. It is not Finish. It is not ML-DSA. It does not close N1.4.

Theorem 7.2 names ML-DSA as one admissible downstream signature in the composition statement. This filing does not implement that named option.

---

# References

1. Brandão, L. T. A. N., and Peralta, R. (2026). *NIST First Call for Multi-Party Threshold Schemes*, NIST IR 8214C. https://csrc.nist.gov/pubs/ir/8214/c/final. DOI: https://doi.org/10.6028/NIST.IR.8214C. PDF: https://nvlpubs.nist.gov/nistpubs/ir/2026/NIST.IR.8214C.pdf.
2. Wang, L., and Rosario, F. D. (2026). Public candidate paper *Information-Theoretic Proof of Knowledge (`ITPoK` / `RW-S6`): A Standalone Candidate for NIST IR 8214C*, 21 December 2026. Source of the restated construction, Finish, and slot boundaries used by this draft.
3. National Institute of Standards and Technology. FIPS 180-4, *Secure Hash Standard*.
4. National Institute of Standards and Technology. NIST SP 800-232, Ascon-based lightweight cryptography.
5. National Institute of Standards and Technology. NIST SP 800-208, *Recommendation for Stateful Hash-Based Signature Schemes*.
6. National Institute of Standards and Technology. FIPS 204, *Module-Lattice-Based Digital Signature Standard* (named only as the N1.4 non-implementation boundary).
7. Shamir, A. (1979). How to Share a Secret. *Communications of the ACM* 22(11), 612–613.
8. Berlekamp, E. R., and Welch, L. R. (1986). Error Correction for Algebraic Block Codes. U.S. Patent 4,633,470.
9. Ben-Or, M., Goldwasser, S., and Wigderson, A. (1988). Completeness Theorems for Non-Cryptographic Fault-Tolerant Distributed Computation. *STOC 1988*.
10. Fortnow, L. (1987). The Complexity of Perfect Zero-Knowledge. *STOC 1987*.
11. Bellare, M., and Goldreich, O. (1992). On Defining Proofs of Knowledge. *CRYPTO 1992*.
12. Canetti, R. (2001). Universally Composable Security: A New Paradigm for Cryptographic Protocols. *FOCS 2001*.
13. NIST MPTC TCall-1 page. https://csrc.nist.gov/projects/threshold-cryptography. First three preview phases: 60 presented previews. Package participation requires a previously presented preview.

---

## Change log

- 21 December 2026. Draft 0.9. Call-shaped rearrangement. Orthogonal Finish. N1.4 OPEN. SHA-256 and Ascon as Requirement 11.7 S6 relations. N1.5 as proof gate and later LMS/XMSS receipt.
- 21 December 2026. N1.5 current receipt named as LMS-SHA256-M32-H15-W4 and XMSS-SHA2_16_256 over public \(M\). Height-10 exhibits labeled as the earlier proof-gate demonstration only.
