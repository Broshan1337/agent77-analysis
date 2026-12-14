# WARNING: read this before opening anything in this folder

What's here is a code sample of real malware. The file these excerpts came from is an active remote-access tool (agent77) that's sold as a service. I'm publishing the excerpts so defenders and researchers can see what the code actually does and learn to detect it.

I don't condone running it, compiling it, or using any of it against anyone.

The `.asm` files in `code_samples/` are disassembly excerpts of individual functions, pulled out of the binary for analysis. They aren't programs and they won't run. They're here so you can read the real machine code behind the behaviors described in the report.

The sample itself is named `minecraft.DONOTRUN` and isn't included in this repo. If you have the original file, don't open it outside an isolated, network-isolated lab you control.

If you aren't a malware researcher, don't try to run any of this. Close the folder.