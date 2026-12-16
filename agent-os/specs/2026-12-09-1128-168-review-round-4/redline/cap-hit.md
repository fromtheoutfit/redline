Redline stopped at the round cap

Redline reached its cap of 3 revise rounds with correctness findings still open in the latest review, so it has not requested a review. @michaelfromtheoutfit will pick these up.

### Still open

- **R4-1** · correctness · low · confirmed · `scripts/redline-gh.sh:990` · posted-review prints line: null for an outdated comment, which POST_SCHEMA's comment items reject
- **R4-2** · correctness · medium · confirmed · `scripts/redline-gh.sh:1020` · replied counts a teammate's unmarked reply in Redline's shape as the pass's own, and Finish's sweep can then resolve the teammate's thread

### Deferred (1)

- **R1-2** The revise skill still maps findings to threads by the shape of a comment's body: deferred to #169; mitigated in 4c5404a · decided by: redline
