# Governance

## Change control

All changes should be made through pull requests. Apply should require environment approval.

## Break-glass controls

Emergency access accounts must be:

- Cloud-only
- Excluded from Conditional Access
- Monitored
- Tested regularly
- Protected with long, vaulted credentials

## Production safeguards

- Never deploy new Conditional Access policies directly enforced.
- Require peer review.
- Export current tenant state before major changes.
- Use separate dev/test/prod tfvars.
