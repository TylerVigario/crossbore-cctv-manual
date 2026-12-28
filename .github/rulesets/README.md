# Rulesets

These files are the source of truth for the rules on `main` and on tags. A ruleset lives only on GitHub,
so a rename, a fork or a new copy of the repository loses it without a word. Change the file,
then apply it:

```bash
R=TylerVigario/crossbore-cctv-manual
gh api repos/$R/rulesets --jq '.[] | [.id, .name]'                                  # the ids
gh api repos/$R/rulesets/<id> --method PUT --input .github/rulesets/main.json       # update
gh api repos/$R/rulesets --method POST --input .github/rulesets/main.json           # create
gh api repos/$R/rules/branches/main                                                 # read back
```

## main.json

- **A pull request for every change, and no approvals.** One maintainer cannot approve their
  own, so requiring an approval would stop every merge.
- **Squash only.** The pull request's title becomes the commit, and its title is what is
  checked.
- **Every CI job is required by its name**, on a branch that is up to date with `main`.
  Renaming a job without changing this file fails `Rulesets parse, and require every check`.
  `Lint main` is not required: it runs after a merge and can never report on a pull request.
- **CodeQL's findings hold the merge**, at medium severity and above. The jobs themselves
  pass whenever the analysis ran, so requiring them would prove nothing.

## main-history.json

`main` cannot be deleted, rewritten or merged into. It is a ruleset of its own because a
bypass reaches every rule in the ruleset that lists it, and nobody bypasses these.

## tag.json

A tag, once made, cannot be moved or deleted, whatever its name, and nobody bypasses that. So a
version never comes to mean different files. The pattern is `**/*` because `*` stops at a slash.

## version-tag.json, with the release App

Only a release may make a `v` tag. That rule needs the App's numeric ID as its one exemption, so
the file comes with the App, along with the App's bypass in `main.json`.

## The Actions policy

The API can read an Actions policy but not write one, so this one is set by hand, under
Settings → Actions → Policies: name `workflow-lockfile`, protection *Require lockfile*, all
workflows, active. With it, a workflow that `actions.lock` does not record never starts.
