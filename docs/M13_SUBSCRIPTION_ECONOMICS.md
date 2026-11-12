# M13 Subscription Economics

Date: 2026-11-12
All prices, usage, and providers are scenarios—not commitments. Taxes, refunds, FX, support, fraud, hosting, retrieval, moderation, observability, and partner royalties are excluded unless stated.

## Illustrative AI unit costs

For a representative answer using 1,500 input and 350 output tokens, current public list prices give these text-only examples:

| Scenario | Input/output price per 1M tokens | Cost/question | 200 questions |
| --- | --- | ---: | ---: |
| Low-cost text model example | USD 0.10 / 0.50 | USD 0.000325 | USD 0.065 |
| Higher-capability text example | USD 2.00 / 10.00 | USD 0.0065 | USD 1.30 |

Source and current prices must be rechecked at implementation: [OpenAI API pricing](https://developers.openai.com/api/docs/pricing). Provider choice is unresolved.

A 30-second generated spoken response at an illustrative USD 0.05/minute costs USD 0.025; 200 responses cost roughly USD 5 before text/backend costs. Existing TTS APIs/models may change or deprecate, voices may not cover every language equally, and AI speech must be disclosed. See [text-to-speech guidance](https://developers.openai.com/api/docs/guides/text-to-speech).

## Store-fee sensitivity

| Product | Gross | Net at 15% fee | Net at 30% fee |
| --- | ---: | ---: | ---: |
| Monthly subscription | 9.99 | 8.4915 | 6.9930 |
| 24-hour pass | 2.99 | 2.5415 | 2.0930 |
| 30-question pack | 3.99 | 3.3915 | 2.7930 |

Actual fees depend on store, developer/program eligibility, transaction type, tenure, market, taxes, and rule changes. Google states subscriptions are generally 15%, subject to program/region rules: [Google Play service fees](https://support.google.com/googleplay/android-developer/answer/112622). Apple terms and Small Business eligibility must be verified in the actual account: [subscriptions](https://developer.apple.com/app-store/subscriptions/) and [Small Business Program](https://developer.apple.com/app-store/small-business-program/).

## Margin stress cases for USD 9.99

- 200 low-cost text answers: model cost USD 0.065; pre-other-cost contribution about USD 8.43 at 15% fee or USD 6.93 at 30%.
- 200 higher-capability text answers: USD 1.30; contribution about USD 7.19 or USD 5.69.
- 200 × 30-second spoken answers plus low-cost text: about USD 5.065; contribution about USD 3.43 or USD 1.93.
- 200 × 30-second spoken answers plus higher-capability text: about USD 6.30; contribution about USD 2.19 or USD 0.69.

These are not profit: backend, retrieval, safety, bandwidth, support, tax, refund, fraud, rights, translation, audio production, partner share, and acquisition can erase the remainder. Spoken responses therefore need separate caps, shorter defaults, on-device/licensed offline assets, or a different product price.

## Commercial validation

Measure questions/user, spoken share and duration, tourist trip frequency, renewal/churn, refund/chargeback, conversion, support cost, bandwidth/pack size, and partner revenue share. Test subscription against pass/pack and B2B museum/school sponsorship. Require contribution-margin guardrails and per-account/provider spend caps before launch.
