# Salesforce Marketing Cloud A/B Testing Starter

A small, implementation-focused companion project for the Blue Bike Consulting article
[A/B Testing Salesforce Marketing Cloud: Boost Your Email Campaigns](https://bluebike.co/ab-testing-salesforce-marketing-cloud-boost-your-email-campaigns/).

The repository shows one practical way to prepare a repeatable two-variant email test in Salesforce Marketing Cloud (SFMC). It includes:

- responsive HTML email variants;
- a deterministic SQL audience split;
- AMPscript for rendering the assigned variant;
- a browser-based comparison demo; and
- a launch and analysis checklist.

This is a reference implementation, not a drop-in production package. Confirm SQL and AMPscript behavior in a test Business Unit, adapt Data Extension names and fields, and complete deliverability and compliance review before sending.

## Test hypothesis

**Hypothesis:** A benefit-led subject line and primary call to action will increase unique click-through rate without materially increasing unsubscribe rate.

Only the headline and CTA treatment differ between variants:

- **Variant A:** direct, action-oriented message;
- **Variant B:** benefit-led message with stronger visual emphasis.

Keeping the rest of the message stable makes the result easier to interpret.

## Suggested Data Extensions

### `AB_Test_Source`

| Field | Type | Notes |
|---|---|---|
| `SubscriberKey` | Text(254) | Primary key |
| `EmailAddress` | EmailAddress | Required |
| `FirstName` | Text(100) | Optional personalization |
| `ConsentStatus` | Text(20) | Example value: `Active` |

### `AB_Test_Audience`

| Field | Type | Notes |
|---|---|---|
| `SubscriberKey` | Text(254) | Primary key |
| `EmailAddress` | EmailAddress | Required |
| `FirstName` | Text(100) | Optional personalization |
| `TestVariant` | Text(1) | `A` or `B` |
| `AssignedAt` | Date | Assignment timestamp |

## Implementation flow

1. Create the source and target Data Extensions.
2. Adapt and run [`sql/build_ab_test_audience.sql`](sql/build_ab_test_audience.sql) as an Automation Studio Query Activity.
3. Confirm the split is approximately even and that every eligible subscriber appears once.
4. Add the AMPscript from [`ampscript/render-variant.ampscript`](ampscript/render-variant.ampscript) to the email.
5. Use the supplied HTML from [`email/variant-a.html`](email/variant-a.html) and [`email/variant-b.html`](email/variant-b.html), or map their content blocks to the AMPscript.
6. Complete the [`qa/launch-checklist.md`](qa/launch-checklist.md).
7. Send to an internal seed list before activating the production journey or user-initiated send.
8. Compare delivery, unique open, unique click, conversion, unsubscribe, and complaint rates using the same attribution window.

## Why the split is deterministic

The SQL assigns the same subscriber to the same variant whenever it is rerun. That makes troubleshooting and repeatable QA easier than a new random assignment on every execution. If the source audience or assignment logic changes, document the change and decide whether the test should restart.

## Local demo

Open [`demo/index.html`](demo/index.html) in a browser. The demo switches between the two treatments and records simulated impressions and clicks in local browser storage. It does not send email or collect personal data.

## Measurement guidance

- Choose one primary success metric before launch.
- Use unique recipient-level metrics rather than total events when possible.
- Keep the send time, audience rules, from name, and deliverability settings identical.
- Avoid declaring a winner solely from a small numerical difference.
- Review guardrail metrics such as unsubscribe and complaint rate.
- Record the hypothesis, dates, sample sizes, result, and implementation decision.

## Repository map

```text
ampscript/render-variant.ampscript
demo/index.html
email/variant-a.html
email/variant-b.html
qa/launch-checklist.md
sql/build_ab_test_audience.sql
```

## Author

Andrew Jacob Lee<br>
[Blue Bike Consulting](https://bluebike.co/) · [LinkedIn](https://www.linkedin.com/in/andrewjacoblee/)

## License

MIT
