# Instructions for `src_/`

This folder is a staging area for candidate code from other repositories. It is not the canonical implementation; accepted and adapted code belongs in `src/`.

- Before importing material, confirm that it is authorized to reuse and record its source repository, original path, revision, and license in a small note beside the staged material.
- Keep imports isolated by source repository or topic. Do not merge unrelated files into one project or copy more than is needed.
- Do not stage credentials, secrets, or private code without clear authorization.
- Inspect imported code before running it. Treat scripts, build steps, and configuration as untrusted until reviewed.
- Compare staged code with `src/` and the teaching goals. Promote one focused, understood piece at a time; adapt it to this repository's style and update the related chapter.
- Build and test promoted code before considering the transfer complete. Keep the staged original and its provenance until the promotion has been verified.
- Use the repository's [CONTRIBUTING.md](../CONTRIBUTING.md) as the source for branch and commit conventions; do not duplicate them here.
- Follow the repository's root `AGENTS.md` for teaching style and code quality.
