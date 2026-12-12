# The GritWriter sources format

`gritwriter` is the list of sources a GritWriter document keeps for its citations, written as JSON. It lets GritCite hand references to a GritWriter document and take them back, before any live link between the two apps exists.

- Module: `backend/app/formats/gritwriter.py`, a thin skin over the mapping in `backend/app/record/gritwriter.py`. The mapping, its field table and everything a round trip loses are in [RECORD.md](RECORD.md).
- Reading takes a JSON list of sources, or a JSON object with a `sources` list. Anything else is refused with a plain message.
- Writing gives a JSON list of sources, two-space indent, UTF-8.
- The format has no file extension of its own, because a `.json` file is read as CSL-JSON. Name it: `--format gritwriter`.

```
./gritcite cli export --format gritwriter --out sources.json
./gritcite cli import sources.json --format gritwriter
```

## Limits

- GritWriter has eight source types and GritCite's record has many more, so several types fold into one on the way out. RECORD.md lists each case.
- Nothing writes the list into a GritWriter document for you yet. That is the work of the phases that connect the two apps.
- The output has not been loaded into a real GritWriter document; the shape was read from GritWriter's code.
