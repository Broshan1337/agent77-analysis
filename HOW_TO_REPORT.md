# how to report agent77

Everything below is passive reporting; none of it requires running the malware. For each target I
list what to send and where to send it. Start with the sample-hash and IOC sections; they're the
fastest wins.

One thing before anything else: keep the sample named `minecraft.DONOTRUN` and never open it outside
an isolated, network-isolated lab you control. The hashes and IOCs are enough for most reports.

---

## 1. submit the sample to scanners (fastest, do first)

Submit the file (or just the hash) so it gets blacklisted everywhere:

- **VirusTotal** (https://www.virustotal.com): upload `minecraft.DONOTRUN`, or search the SHA-256
  `55c9a263ab0dc4587552ec6aa6f895db2e12324c91fa86883b38157a5f3a87f7`. If it's already there, vote
  and add a comment with the IOCs.
- **MalwareBazaar** (https://bazaar.abuse.ch): upload the sample with the tag `agent77`.
- **ratscanner.org / tracejar.eu**: the Minecraft-mod scanners that are already tracking this family.
- Share the SHA-256 and MD5 (`ff4282a46634fe2878fc9c376fe676e0`) in any threat-intel community so
  others can block it.

---

## 2. Cloudflare: the C2 host

`agent77.cc` is registered through Cloudflare Registrar and fronted by Cloudflare (registrar, DNS, and
proxy are all Cloudflare). Report the abuse:

- **form:** https://cloudflare.com/abuse (pick "phishing/malware" or "malicious downloads")
- **email:** abuse@cloudflare.com
- **send:** the SHA-256, the domain `agent77.cc`, the C2 path `/agentWS`, the header `X-Agent-Auth`,
  and the fallback IPs `104.21.29.190` / `172.67.149.168`.
- Note that Cloudflare is only a proxy, but they can still action the account or zone even though the
  origin server stays hidden. The domain registration record (registrar account, payment method) is
  the identifying trail.

---

## 3. Google: the leaked API key

The binary hardcodes a Google API key that it uses for geolocation and geocoding:

```
AIzaSyA8bGwH1frr6CK8kYmlZLSZ1wLh1dQb4VI
```

It's called against `googleapis.com/geolocation/v1/geolocate` and
`maps.googleapis.com/maps/api/geocode`. Report it so Google can revoke or rotate the key:

- There's no single public form for Google API key abuse, so report it through the Google Cloud abuse
  contact, or through the key's owning project if you can identify one. Only Google can resolve which
  record the key belongs to.
- Include the SHA-256 and the exact endpoints so they can tie the key to this malware.

---

## 4. GitHub: the fallback miner account

The binary points at a throwaway GitHub account that hosts a fallback miner:

```
https://raw.githubusercontent.com/braxtonlikesmen576-beep/xmrminerrigtest/refs/heads/main/xmrig.exe
```

- **report:** https://github.com/contact/report-abuse (choose "malware / malicious software") or use
  the "Report abuse" link on the repo `braxtonlikesmen576-beep/xmrminerrigtest`.
- **send:** the repo URL, the SHA-256 of the RAT, and the account name. GitHub can suspend both the
  account and the repo.

---

## 5. Kryptex: the mining wallet

The miner command line hardcodes a Kryptex Monero wallet in the `-u` field, most likely the
operator's payout address:

```
-o xmr-eu.kryptex.network:7029 -u krxX729EZE/worker1 -p x
```

- Report the wallet/worker `krxX729EZE` to Kryptex through their site or abuse contact so they can
  freeze the payout account. This is the one IOC that ties mining revenue directly to the operator.

---

## 6. Telegram: the operator contact

The OSINT pass turned up a Telegram handle, `@agent77` (display name "Agent", personal account, no
public history). It's a contact handle only; don't message it.

- **report:** forward the handle to `@NotSpamBot` (Telegram's abuse bot) with the context.
- The Telegram alert string `New victim%s - DIDY` confirms the operators get notified over Telegram,
  but there's no bot token literal in the binary, so there's no bot to report from the sample itself.

---

## 7. how it spreads: fake Minecraft clients

This doesn't spread through reseller communities. It spreads through fake Minecraft clients,
trojanized copies of cheat clients like **Anubis** and **Kuzi**. Someone hunting for a Minecraft cheat
downloads a fake Anubis or Kuzi client and gets the RAT instead.

Report the fake-client distribution wherever you find it hosted:

- For any sites, Discord servers, YouTube videos, or forums pushing the fake Anubis/Kuzi clients,
  report each one to that platform's abuse or trust-and-safety channel (choose "malware").
- If the fake clients are being pushed through Discord, use Discord Trust & Safety:
  https://support.discord.com
- The `user_id` in the operator URLs is the affiliate identifier. If you can tie a `user_id` to an
  account, that's the strongest attribution you can hand to a platform or to law enforcement.

---

## 8. law enforcement / national CERT

If you want this actioned beyond takedowns:

- Submit the package (hashes, IOCs, this report) to your national CERT, or to **report@ic3.gov**
  (FBI IC3, US) or the equivalent body in your country.
- Include the SHA-256, the C2 domain, the affiliate `user_id` if you recovered it, the Kryptex wallet,
  and the Google API key. Those are the identifiers law enforcement can actually act on.

---

## what to attach to any report

- SHA-256 `55c9a263ab0dc4587552ec6aa6f895db2e12324c91fa86883b38157a5f3a87f7`
- MD5 `ff4282a46634fe2878fc9c376fe676e0`
- C2 `agent77.cc` + `/agentWS` + `X-Agent-Auth`
- fallback IPs `104.21.29.190`, `172.67.149.168`
- miner wallet `krxX729EZE` (Kryptex)
- Google API key `AIzaSyA8bGwH1frr6CK8kYmlZLSZ1wLh1dQb4VI`
- GitHub account `braxtonlikesmen576-beep`
- the YARA rule in `evidence/10_yara.yar`

Don't attach the runnable sample to public issues. Share it hash-first, or via a password-protected
archive only when a platform explicitly asks for the file.