# Two-pass example: duplicate delivery

Synthetic example. It teaches how to revise a rule and its test, not how to operate a production queue.

## Pass 1: a useful but conditional rule

- **Question:** How do we suppress retries without dropping distinct items?
- **Baseline:** Deliver every row. In a toy single-feed input with IDs 17, 17, and 18, it emits three rows.
- **Check:** Keep the first occurrence of each ID. Expect one delivery for ID 17 and one for ID 18, in order.
- **Evidence:** The ID-only rule passes in this one feed.
- **Decision:** Keep the rule as a candidate for a single namespace. Do not assume IDs are globally unique. Reopen if ingestion adds sources or the identity contract changes.

## Pass 2: a new case changes both levels

- **New evidence:** Source north sends ID 17 twice; source south sends its own ID 17 and ID 18. ID-only dedup now drops a distinct item.
- **Rule revision:** If the input contract identifies the source reliably, use the pair (source, ID). Preserve both versions of ID 17 and suppress only the north retry. If either identity component is missing, **hold**: do not merge or silently drop rows. A missing source is not a shared namespace.
- **Method revision:** The first test checked retries and distinct IDs, but not collisions across scope boundaries. Before broadening a rule's scope, introduce a counterexample that keeps the key constant and changes the boundary. Here it must reject ID-only dedup and accept the scoped candidate on the same input. This is a proposed change to future checks, not proof that a broader testing policy improves every project.
- **Reopen:** A producer changes the identity contract, retries can span sources, or identity becomes unavailable.

The repository includes an offline replay of this fixture. Replaying it tests the documented inputs and outcomes; it does not show that Claude independently discovers the counterexample or improves over a control.
