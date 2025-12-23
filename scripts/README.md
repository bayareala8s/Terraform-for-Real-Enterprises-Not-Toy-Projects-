# Scripts

## Build PDFs for labs

These scripts convert module lab markdown to PDFs.

### Prereqs (recommended)

- `pandoc`
- `tectonic` (recommended PDF engine)

If you don’t have `tectonic`, pandoc may still work if you have a LaTeX distribution installed.

### Build all lab PDFs

```bash
./scripts/build_all_pdfs.sh
```

Outputs go to each module’s `pdfs/` folder (ignored by git).


