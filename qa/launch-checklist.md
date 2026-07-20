# SFMC A/B Test Launch Checklist

## Hypothesis and design

- [ ] Write one falsifiable hypothesis.
- [ ] Choose one primary success metric and an attribution window.
- [ ] Change only the element or treatment being tested.
- [ ] Define the minimum audience size and stopping rule before launch.
- [ ] Record guardrail metrics such as unsubscribe and complaint rate.

## Audience and data

- [ ] Confirm consent and suppression logic.
- [ ] Confirm the source Data Extension contains one current row per SubscriberKey.
- [ ] Verify null and malformed email addresses are excluded.
- [ ] Confirm every target row has a valid `A` or `B` assignment.
- [ ] Compare counts by variant and investigate material imbalance.
- [ ] Confirm deterministic reruns do not move existing subscribers between variants.

## Content and rendering

- [ ] Validate subject line, preheader, from name, and reply-to address.
- [ ] Test AMPscript with populated and empty personalization fields.
- [ ] Confirm tracked links, aliases, and conversion parameters.
- [ ] Check semantic heading order and meaningful link text.
- [ ] Test desktop, mobile, dark-mode, and blocked-image behavior.
- [ ] Review plain-text output.

## Send configuration

- [ ] Keep delivery settings and send timing identical across variants.
- [ ] Confirm exclusion, frequency, and publication-list rules.
- [ ] Send both variants to an internal seed list.
- [ ] Validate the send classification and physical-address requirements.
- [ ] Obtain the required content, legal, and stakeholder approvals.

## Analysis and follow-through

- [ ] Export recipient-level assignment and outcome data.
- [ ] Compare unique, not only total, events.
- [ ] Review the primary metric and all guardrails.
- [ ] Document sample sizes, dates, result, and limitations.
- [ ] State whether the result will be implemented, retested, or rejected.
