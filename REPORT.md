# agent77 (DIDY): Go RAT distributed through Minecraft mod scenes

The sample is a native Windows remote-access tool written in Go, built as a multi-tenant
malware-as-a-service product with affiliate `user_id` fields and builder configuration. Its C2 and
brand domain is `https://agent77.cc/`. It spreads through fake Minecraft clients, trojanized copies
of cheat clients like **Anubis** and **Kuzi**, so the Minecraft branding is only the delivery lure.
The internal codename is **DIDY**: source paths under `didyagent/`, config keys named `DIDY_*`,
filenames like `didy_*`, and a Telegram alert that reads `New victim%s - DIDY`.

All of the analysis below is static. The sample was never executed, never loaded into a runtime, and
never given network access. Every tool used here read the file as plain data: a PE parser,
`strings`, GoReSym for symbol recovery, and a call graph builder. Raw proof for each claim is in
`evidence/`, and disassembly excerpts of the key functions are in `analysis/code_samples/` (see
`analysis/WARNING.md` first).

---

## summary

- A Go 1.26.5 x64 implant, 12,584,448 bytes. It isn't obfuscated, just stripped, yet GoReSym still
  recovered **1,012 `main.*` function names**, all with real, descriptive identifiers.
- The source module is **`didyagent`**; 79 `.go` files were recovered by name.
- The C2 is hardcoded to `https://agent77.cc`, using WebSocket path `/agentWS` and header
  `X-Agent-Auth`, plus a raw TCP channel. Commands are JSON objects with an `action` field.
- Over **200 actions** were recovered.
- Capabilities include a bootkit, kernel driver, process hollowing, AMSI/ETW patching, ntdll
  unhooking, an SMB + USB worm, a miner, a crypto clipper, a BSOD trigger, self-destruct, and a
  "gravedigger" component.
- It installs **9 persistence mechanisms** in a single call (`persistenceInstall` makes 11 calls:
  9 persistence mechanisms, plus marker adoption and an elevation check).
- It's multi-tenant: every operator URL carries a `user_id=<reseller>` field. No concrete value baked
  into this build was recovered, because the URLs use `%d`/`%s` placeholders.

---

## sample identification

| | |
|---|---|
| SHA-256 | `55c9a263ab0dc4587552ec6aa6f895db2e12324c91fa86883b38157a5f3a87f7` |
| MD5 | `ff4282a46634fe2878fc9c376fe676e0` |
| file | `minecraft.DONOTRUN` (name it was given; the hash is the real identifier) |
| size | 12,584,448 bytes |
| type | PE32+ GUI, x86-64, 8 sections |
| signature | none (no certificate table) |
| PE timestamp | 2021-04-26 00:45:02 UTC, inconsistent with a Go 1.26 link date; the timestamp is forged (timestomp) |
| Go version | go1.26.5 |
| image base | 0x140000000 |

Sections: `.text .rdata .data .pdata .xdata .idata .reloc .symtab`. The `.symtab` section is only
4 bytes: the Go symbol table was stripped.

---

## build info / attribution

Extracted from the Go build-info blob embedded in the binary:

- **Module path: `didyagent`** is a private module with no VCS or domain prefix, so the source isn't
  published under a standard Go module path.
- **79 source files** recovered by name (full list in `evidence/08_source_files.txt`): `actions.go
  advanced.go antikill.go appbound.go asar.go audiostream.go beacon.go bootkit.go bootloader.go
  browser.go buildinfo.go chat.go config.go creds.go dbread.go defender.go defender_kit.go diag.go
  discord_diag.go discord_inject.go discordlive.go discord_recon.go dropsites.go dshow.go dxgi.go
  email.go email_sweep.go extragrabs.go features.go firefox.go gaming.go h264stream.go hollow.go
  hunt.go input.go keylog.go location.go mailtap.go main.go media.go messengers.go mft.go
  minecraft.go miner.go mutex.go perf.go persist_full.go persist.go pro_bulk.go pro_inject.go
  recon_actions.go reg.go respawn.go retire.go roblox.go rootkit_deploy.go rootkit.go scarelock.go
  screen.go scripts.go sessionrelay.go shared_util.go spread_extra.go stealer.go steal.go stealth.go
  steam_sessions.go sysinfo.go tcp.go tgnotify.go tiktok.go tools.go twofa.go vmcheck.go websteal.go
  windowwatch.go worm.go ws.go xstr.go`
- **Build flags:** `-buildmode=exe -compiler=gc -trimpath=true`; `CGO_ENABLED=0 GOAMD64=v1
  GOARCH=amd64 GOOS=windows`. The `trimpath` flag is why only relative `didyagent/...` paths appear.
- **No VCS stamp** (no `vcs.revision` / `vcs.time`), so it was either built outside a git repo or the
  stamp was stripped; no commit hash is recoverable.
- **All dependencies are legitimate libraries**: `go-humanize`, `go-isatty`, `go-strftime`, `bigfft`,
  `golang.org/x/crypto`, `golang.org/x/sys`, `modernc.org/libc`, `modernc.org/mathutil`,
  `modernc.org/memory`, `modernc.org/sqlite`. There's no malicious third-party code; the implant is
  fully self-contained. `modernc.org/sqlite` is a pure-Go SQLite driver, which is how it reads
  browser databases with real SQL and without needing a system SQLite DLL.

---

## bootstrap

`main.main` call order:

```
acquireMutex            single-instance lock (Local\DIDY_MUTEX style)
installBootloader       drops a second copy into a hidden dir, sets +H
bootloaderRun           the copy's own launcher path, acquireBootMutex
ghostRespawnInit        isGhost / respawn twin support
rootkitInit             hideFromDebugger, patchETW, stealthInit, setHiddenAttr
armAntiKill             initDisarmEvent + startGuard  (guard process)
workerPersist           --persist-worker mode
wormInit                worm subsystem init, keyed on machineID
vmCheck                 vmSignals -> bail out on a sandbox
isAdmin / persist       elevate + persistence
tgNotifyOnce            one-shot Telegram "New victim" alert
buildStealerVault       first credential sweep
discordTokens / liveDiscordTokens / discordDiag
runGravedigger          see below
miningDisabledByFile
captureFrame / dxgiNewCapture / mustDecodeJPEG / stopDesktop   DXGI screen capture
agentDiag               connectivity self-test
showFakeError           fake error dialog
scheduleRetireOlder     kill older copies of the family
register                C2 handshake
dial -> readLoop        connect and dispatch
runGuard                guard/anti-kill loop
sessionRelay
sleepReconnect          reconnect loop
```

On first run it installs a bootloader copy, arms a guard process, initializes its rootkit/stealth
primitives, starts the worm, checks that it isn't in a VM, establishes persistence, alerts the
operator on Telegram, runs one credential sweep, and only then connects out.

`main.register` sends `machineID`, `osInfo`, and `sendMsg`. `main.readLoop` reads a line, parses the
JSON, and if the object carries the action key it calls `main.handleCmd`; everything else is
dispatched on a goroutine via `safeGo`.

---

## command and control

| element | value |
|---|---|
| base | `https://agent77.cc` (hardcoded) |
| transport | WebSocket over TLS, path `/agentWS` (`/agentWS/TLS` in the string pool) |
| auth | header `X-Agent-Auth` |
| second channel | raw TCP (`main.tcpConn`, `DIDY_TCP`) |
| identity | `machine_id` per victim, `user_id` per reseller |
| build id | `X-Build-Id` header, `DIDY_BUILD_ID` |
| beacon | `beacon interval %ds, jitter +/-%.0f%%`; remotely changeable via `set_sleep` |
| self-update | `GET /api/agent/update?user_id=%d&machine_id=%s` -> `agent_update.exe`, `agentUpdateSeamless` |
| extra fetches | `GET /api/dl/spread?user_id=%d&auth=%s`, `GET /api/dl/defender-remover?user_id=%d` |
| fallback hosts | hardcoded `www.agent77.cc,104.21.29.190,172.67.149.168` (`DIDY_FALLBACK_HOSTS`) |

The `user_id` in every operator URL identifies the affiliate; a seized sample literally names its
tenant.

When a connection fails, `main.agentDiag` runs `diagDNS`, `diagTCP`, `diagDial`, `diagProxy`, and
`diagFirewall`, then uploads an `AGENT DIAGNOSTIC` report. The baked-in support text reads:
`Usual causes: DNS sinkhole, 443 blocked, TLS inspection, proxy.`

---

## action surface

`main.handleCmd` is 48 KB of code and calls **165 other `main.*` functions**. Tokenizing the string
pool yields **200+ action-like names**. The exact count depends on the tokenizer, but the surface is
unambiguously large. Grouped by category:

**files / shell**
`file_read` `file_write` `file_upload` `file_download` `file_search` `file_watch` `exec_windows`
`run_script` `run_shell` `run_hidden` `run_dot_command` `reg_read` `reg_write` `reg_create`
`reg_delete` `reg_list` `registry_data` `registry_hkcu` `registry_hklm` `folder_common`
`search_files` `download_url` `open_website` `block_site` `unblock_site`

**desktop / sensors**
`screenshot` `desktop_start/stop/delta/state/cursor` `h264_start/status` `webcam_start/capture/stop`
`mic_start/stop` `audio_stream_start/stop` `audio_capture` `play_audio` `stop_audio`
`keylog_start/stop/dump/clear` `clipboard_data/set/change` `clipboard_monitor_start`
`watch_grabs_start/stop` `type_text` `handle_input` `send_mouse` `rotate_screen` `set_wallpaper`
`toggle_desktop_icons` `taskbar_hide/show` `blackout_start/stop` `block_start/stop`
`lock_workstation` `monitor_power` `volume_mute/unmute/up/down` `cd_door`

**recon**
`sysinfo` `installed_software` `startup_data` `startup_list` `network_data` `scan_network_full`
`wifi_data` `wifi_passwords` `product_key` `location` `perf_status` `processes` `proc_kill`
`recon_actions` `scheduled_task` `service_list`

**credential theft**
`browser_passwords` `browser_autofill` `browser_cards` `browser_history` `browser_cookies`
`browser_downloads` `browser_extensions` `credentials_data` `collect_creds` `stealer_full`
`gather_data` `discord_data` `discord_tokens` `discord_recon` `discord_diag` `inject_get_token`
`telegram_sessions` `steam_tokens` `steam_sessions` `steam_accounts` `steam_id64` `roblox_data`
`roblox_cookie_report` `game_sessions` `growtopia` `social_sessions_data` `autologin_data`
`email_creds` `email_sweep` `mailtap_status` `mailtap_data` `windows_mail` `twofa_vault`
`authenticator` `otpauth_seeds` `leveldb_files` `ext_wallets_data` `crypto_wallets`
`dpapi_creds` `app_bound_encrypted_key`

**minecraft**
`minecraft_data` `minecraft_full` `mc_names` `modrinth` `technic` `modpacks` `curseforge`
`servers.dat` `launcher_accounts/settings` `zip_b64`

**injection / process**
`proc_inject` `inject_dll` `inject_ping` `inject_status` `discord_inject` `discord_inject_remove`
`exodus_inject` `process_hollow` `hollow_targets` `hollow_enabled` `com_hijack`

**persistence**
`persist_full` `persistence_add/list/remove/remove_all/status/spread/spread_install/spread_remove`
`schtasks_persist` `wmi_persist` `bits_persist` `tpreg_write` `worker_persist`

**evasion / destruction**
`anti_debug` `deescalate` `elevate_self` `request_admin` `uac_bypass` `uac_cmstp` `uac_windir`
`disable_defender` `defender_exclude_data` `defender_remove_full/av/data/files` `defender_kit`
`firewall_on/off` `disable_recovery` `enable_recovery` `recovery_status` `disable_taskmgr`
`enable_taskmgr` `disable_controlpanel` `testsigning` `timestomp` `rootkit_deploy/stop/status/enabled`
`bootkit_status` `remove_bootkit` `drop_driver` `vss_snapshot` `self_destruct` `clear_logs` `disarm`

**impact / monetisation**
`miner_url` `miner_args` `mine_start/stop/status` `crypto_clipper_start` `power_shutdown`
`power_restart` `shutdown /l /f` `bsod` `scare_play` `tts_say` `msgbox` `chat_start/send/status`
`tiktok_comment` `tiktok_grab` `spread_discord` `spread_telegram` `spread_files` `usb_spread`
`drive_spread` `stop_all` `update_op` `update_seamless` `agent_update` `tg_notify`

There's also a small **SQLite inspector**: `table_list` `table_info` `index_list` `index_info`
`pragma_list` `collation_list` `function_list` `database_list` `module_list`. The implant queries
browser SQLite databases (and its own `didy_db_%d_%d.db`) with real SQL through
`modernc.org/sqlite`.

---

## stealer

The chain runs `main.stealerFull` -> `grabNeedsAdmin` / `isAdmin` / `stealViaElevated` ->
`buildStealerVault` -> `sendVault`. `buildStealerVault` assembles a ZIP with this layout:

```
Browser/Passwords.txt      Browser/Credentials.json     Browser/Credit Cards.txt
Browser/Cookies.txt        Browser/Netscape_Cookies.txt Browser/History.txt
Browser/Downloads.txt      Browser/Autofill             Browser/Locked.txt   <- rows it could not decrypt
Discord/Tokens.txt         Telegram/Sessions.txt        WhatsApp/...
Steam/Cookies.txt          steam/dpapi_creds/           steam_reg_export.reg
Roblox/Tokens.txt          System/Screenshot.png        System/Startup.txt
System/System Info.txt     System/Product Key.txt       System/WiFi Passwords.txt
Secrets/  (KeePass, Authy, WinAuth, otpauth seeds, leveldb)
Wallets/  Extras/  Minecraft zip (zipMinecraftShort / zipMinecraftGeneric)
Stealer.zip
```

Decryption is privilege-aware:

- `extractChromeKeys` -> `Local State` `os_crypt` `encrypted_key`, `appBoundKey` /
  `deriveAppBoundKey` for Chromium v20 app-bound encryption, `hasModernChromiumV20`.
- `dpapiDecrypt`, `dpapiDecryptFlags`, `appNCryptDecrypt` (`ncrypt.dll`), `des3CbcDecrypt`,
  `nssPbeDecrypt` / `parsePbeBlob` / `tryDecryptGeckoBlob` for Firefox `key4.db` (`readKey4`).
- `dpapiAsSystem` and `defRunAsSystem`: when DPAPI needs the user's logon session, it runs the decrypt
  as SYSTEM. `appLsassPid` + `SeBackupPrivilege` for the same end.
- `vssCreateShadow` / `vssCopy` / `vssRemoveShadow`: if the browser DB is locked, it creates a Volume
  Shadow Copy and reads the DB out of the snapshot (`didy_vss_%d_%d.db`). fallback message:
  `Browser data is locked or encrypted - requesting administrator access (accept the prompt to continue)...`
- `scanProcMemory` / `mcGrabTokenFromProcess` pull Minecraft tokens out of live process memory.

Discord gets handled two ways: on disk (`leveldb`, `Local State`, `decryptDiscordToken`,
`validDiscordToken`, `verifyDiscordToken`) and live in memory (`liveDiscordTokens`,
`inject_get_token`).

For 2FA, `collect2FA` calls `collectAuthyDesktop`, `collectKeePassDBs`, `collectWinAuth`,
`collectExtensionSeeds`, and `scanAllOtpSources`. The strings include `winauth.xml`,
`winauth-journal.log`, `itemanager.xml` (KeePass), and `otpauth://` seeds.

---

## additional subsystems (deep pass)

### IMAP email harvesting

A `mailtap` subsystem (`mailtap.go`, `email_sweep.go`, `collectEmailCreds`, `collectOutlook`,
`collectThunderbird`, `collectMailCredman`, `collectIAMAccounts`, `newIMAP`, `imapClient`) polls live
IMAP servers and sweeps mail. The hardcoded IMAP hosts are:

```
imap.gmail.com   imap.mail.yahoo.com   imap.gmx.com   imap.163.com
imap.aol.com     imap.rediffmail.com   imap.protonmail.ch   imap.qq.com
imap.yandex.com  imap.zoho.com         imap.mail.com        imap.mail.me.com
```

It pulls mail straight from the provider, not just saved passwords.

### game-session theft

The functions `collectBattlenetSessions`, `collectEpicSessions`, `collectRiotSessions`,
`collectUplaySessions`, `collectGameSessions`, `collectGrowtopia`, and `gamesSummary` grab Battle.net,
Epic, Riot, Uplay, and Growtopia sessions.

### crypto-wallet theft and app patching

Theft covers `collectWallets`, `collectExtWallets`, `walletVaultFiles`, and `exodusRoots`, plus the
string `%APPDATA%\Exodus\exodus.wallet` (which holds `seed.seco`, the seed). Wallet app targets
include **Exodus, Trust Wallet (`com.trustwallet.app`), Ledger, Blockstack, Phantom, Wombat, and
Argent**, along with generic `xkeyrings` / `mnemonic` / `seed` strings. `injectExodusAsar` +
`patchAsarEntry` + `restoreAsar` patch the Exodus Electron app's asar archive the same way Discord is
patched.

### TikTok theft and posting

The functions `tiktokGrab`, `tiktokFindCookie`, `tiktok_cookies.txt`, `tiktokPostComment`,
`tiktokCleanID`, and `tiktokDetectFromFile` grab TikTok session cookies and can even post comments
using the victim's own session. `spreadDiscord` and `spreadTelegram` do the same thing with the
victim's Discord/Telegram sessions.

### hardcoded miner wallet

The miner command line is baked into the binary:

```
-o xmr-eu.kryptex.network:7029 -u krxX729EZE/worker1 -p x
```

That's Kryptex, a Monero mining pool, with the operator's wallet/worker **`krxX729EZE`**, so mining
revenue goes to the attacker. A fallback miner URL exists on a throwaway GitHub account
(`braxtonlikesmen576-beep/xmrminerrigtest`). `minerWatchdog` relaunches the miner if it dies
(`miner died, relaunching (anti-kill)`), and `perfGPUInfo` picks a profitable target.

### WiFi-based geolocation

The functions `locationGrab`, `locScanWifi`, `locWifiFromInterfaces`, `locReverseGeocode`,
`locGoogleFix`, `locOverpassHouseNumber`, `locPublicIpInfo`, and `locEnableLocation` scan nearby WiFi
networks, resolve a physical address through openstreetmap/nominatim/overpass plus Google geocode,
and flip on the location consent registry key (`CapabilityAccessManager\ConsentStore\location`).

### live video + audio streaming

Live video and audio are supported too: `h264Encoder` / `h264Loop` / `h264Start` handle an H264 live
stream (with `annexBStarts` / `hasAnnexBParams` for framing), `astreamLoop` / `startMic` / `mciRecord`
/ `mixToMonoS16` handle mic streaming, and screen capture goes through DXGI + GDI + DirectShow
(`dshow`, `dsCall`, `dsGrab`) plus VFW.

### Defender-remover kit

The kit functions are `defenderKitFetch` / `defenderKitExtract` / `defenderKitRun` /
`defenderKitRunBatch` / `defenderExclude` / `defenderAutoMarker` / `defenderAutoRun` /
`spreadDefenderExclusions`, with paths `C:\ProgramData\DefenderRemover` and
`defender_remover_kit.zip`. It fetches a kit from the operator's server, runs it to disable Defender,
and adds its own exclusions.

### IFEO hijack and hosts editing

It hijacks `Image File Execution Options\notepad.exe` as a launch/persistence vector and edits
`C:\Windows\System32\drivers\etc\hosts`. It also touches `HKLM\SYSTEM\Setup\CmdLine` and `SetupType`,
`HKLM\Winlogon\Shell` and `Userinit`, `HKCU\Software\Classes\CLSID\{...}` (COM hijack),
`Group Policy\Scripts\Logon`, `RunServices` / `RunServicesOnce`, and `Wow6432Node\...\Run` / `Uninstall`.

### markers

There's a GUID in the string pool, sitting near the VM-check and Monero-clipper strings:
`bb926e54-e3ca-40fd-ae90-2764341e779290059c37-1320-41a4-b58d-2b75a9850d2f`. Given `setGUID`,
`adoptMarkerKeys`, and `markerFor`, this is plausibly a build or tenant marker, though that's
unconfirmed. A 16-hex marker, `d877f783d5d3ef8c`, is also present.

### log files

The implant references these log files: `didy_run.log`, `elevation_debug.log`, `sak_debug.log`,
`runtime_broker_download.log`, `journal.log`, `main.log`, `fail.log`, `swsc.log` (WindowsServiceCheck),
and `geopoly_debug`.

---

## persistence

`main.persistenceInstall` makes 11 calls from a single function: 9 persistence mechanisms, plus
`isElevated` (a privilege check) and `adoptMarkerKeys` (marker adoption):

```
registerRunKey            HKCU\...\CurrentVersion\Run            (value "WindowsUpdate")
registerRunOnce           ...\CurrentVersion\RunOnce  (+ Wow6432Node)
registerWinlogon          HKLM\Winlogon\Userinit, \Shell
registerLogonScript       machine logon script
registerScheduledTask     schtasks /create /tn "WindowsUpdateHb" /tr ... /sc minute /mo 10 /f
                          schtasks /create /tn "%s" /tr "%s" /sc onlogon /rl highest /f
registerStartupFolder     WScript.Shell .CreateShortcut(...)  IconLocation=shell32.dll,236
                          WindowStyle=7  (minimised)
registerExplorerPolicyRun \Policies\Explorer\Run
registerIfeoDebugger      Image File Execution Options debugger hijack (notepad.exe)
installService            a Windows service
adoptMarkerKeys           re-adopts markers left by other copies
```

plus separate actions `schtasks_persist`, `wmi_persist` (WMI subscription), `bits_persist`
(`bitsadmin /addfile`), `worker_persist` (`--persist-worker`) and `tpreg_write`.

The masquerade names are `WindowsServiceCheck` (plus `WindowsServiceCheck.exe`, and
`WinServiceCheck.pyw` as the Python watchdog), `WindowsUpdate`, `WindowsUpdateHb`,
`WindowsEssentials`, and `WindowsUpdate.exe`. `main.markerFor` stamps markers so copies of the family
recognize each other, and `scheduleRetireOlder` / `retireOlderFamily` kill off older ones
(`retire: killed %d older process(es)`).

Removal is treated as a first-class feature: `removeFullPersistence`, `persistenceRemoveAll`,
`Winlogon\Userinit cleaned`, `removed HKLM Run`, `1files_removal.bat`, `RestoreApp.cmd`, and
`OEM\ResetConfig.xml`.

---

## elevation, injection, rootkit, bootkit

**Elevation.** The relevant functions are `elevateSelf`, `requestAdmin`, `isElevated`, `isAdmin`,
`isSystemUser`, and `deescalate` (which drops privileges to run as the interactive user), plus
`startInUserSession` + `wtsBestSession`, `RuntimeBroker.exe` token theft,
`allocSid`/`CheckTokenMembership`, and the `SeDebugPrivilege`, `SeBackupPrivilege`, and
`SeIncreaseQuotaPrivilege` privileges.

There are two UAC bypasses, both via self-relaunch: `uacBypass` and `uacCmstp`. The vectors visible
in the strings are `schtasks /run /tn "\Microsoft\Windows\DiskCleanup\SilentCleanup"`,
`HKLM\SYSTEM\Setup\CmdLine`, `uac_cmstp` (CMSTP + INF), and `defRunAsSystem`.

**Injection.** `injectDLL` uses VirtualAllocEx / WriteProcessMemory / CreateRemoteThread.
`processHollow` + `hollowRun` + `hParsePE` + `hollowSelf` hollow out processes, including the implant
itself, so the on-disk file and the running process diverge. `findInjectTargets` looks for
`explorer.exe` / `svchost.exe` / `Discord.exe` / `DiscordPTB.exe` / `DiscordCanary.exe`, with
`DIDY_HOLLOWTARGET`, `comHijack`, and `injPing` / `injectionCallback` / `injectionStatus` around them.
Strings include `Injected %s -> PID %d` and `didy_inject_%d.dll`.

**Rootkit.** `rootkitInit` calls `hideFromDebugger` (PEB hiding), `patchETW`, and `stealthInit`.
`rootkitDeploy` drives `rkInjectOnce`, `rkLocate`, `rkPidsByName`, `rkProcessBitness`, `rkWriteCfg`,
and `rkRootkitSourcesHint`. `driverSysPath` + `dropDriver` install a kernel driver, and strings like
`testsigning on/off`, `nointegritychecks on`, `boot service removed`, `driver dropped:`, and
`boot service: RUNNING` show it will enable test-signing in order to load an unsigned driver.

**Bootkit.** The chain is `installBootkit` -> `isElevated` -> `dropDriver` -> `installBootkitService`
-> `applyBootConfig`, with removal via `removeBootkit`, `removeBootkitService`, `bootloaderCleanup`,
and `restoreBootConfig`. State is exposed through `bootkit_status` and `bootkit_enabled`, and it can
run `bootmenupolicy legacy` / `bcdedit /set {current} bootmenupolicy standard`. The config key is
`DIDY_BOOTKITSYS`.

**The driver isn't in this build.** A scan of the entire file for embedded PE files turned up zero.
The string pool says it outright:

> `driver blob not in build (compile tools/bootkit with WDK), boot chain armed without payload`

So in this build the boot chain is armed, but the driver payload isn't embedded; it's supplied at
runtime. The bootkit code path is real; only the payload is missing.

**AMSI/ETW.** `patchAMSI` (amsi.dll), `patchETW`, and `unhookNtdll` read a clean copy of `ntdll` from
disk (`peTextSection`, `peTextSectionAt`, `readEntireFile`) and restore those bytes over the
in-memory hooked version, which defeats user-mode EDR hooks.

**Anti-analysis.** There's `antiDebug`, `hideFromDebugger`, and a `vmCheck` subsystem with thirteen
separate checks:

```
vmCheckBIOS  vmCheckGuestFiles  vmCheckNamedPipes  vmCheckPortConnectors
vmCheckServices  vmCheckUSBDevices  vmCheckVideoController  vmCheckScreenSize
vmCheckRefreshRate  vmCheckSandboxModules  vmCheckUsername  vmCheckAnyRun  matchVMIndicators
```

The indicators cover driver names (`vboxsf vmhgfs vmscsi vmxnet netkvm vioser xenbus hv_kvp hv_vss
hv_rdv hv_ide hv_pci hv_acpi hv_time hv_shutdown hv_vmbus vmusb xenvm vmiofs vmcompute prl_tools
vmci.sys vminput.sys vmballoon.sys vmx_svga.sys cmdvrt32/64.sys`), process names (`vmtoolsd qemu-ga
vmware-vmx virtualpc prl_eth SbieDll.dll sandboxie`), install paths (`C:\Program Files\QEMU\`,
`C:\Program Files\VMware\VMware Tools`, `C:\Program Files\VirtualBox`, `C:\Program Files\Parallels`,
`C:\Program Files\RedHat\VirtIO-Win`), named pipes (`\\.\pipe\analysis`, `\\.\pipe\debug`,
`\\.\pipe\cuckoo`, `\\.\pipe\vmware`, `\\.\VBoxMiniRdrDN`, `\\.\HGFS`, `\\.\vmci`), and the string
`firmware strings report a hypervisor`.

Analyst tooling is detected by process name: `x64dbg x32dbg ghidra ida64ollydbg fiddler charles
procmon procexp dumpcap tcpdump wireshark`. The builder switch for all of this is `DIDY_VMCHECK`.

**Anti-kill.** `armAntiKill` calls `initDisarmEvent` + `startGuard`, and a separate guard process
(`--guard`, `guardExePath`, `runGuard`, with strings like `guard started watching pid` and
`guard relaunched main agent`) respawns the implant if it dies. `antiKillDisarmed` gates the
survivors. A deliberate `disarm` action, plus `disarmEventName` / `disarmFileName`, lets the operator
switch the protection off before removal, and `refusing to kill self` stops the guard from fighting
its own commands.

**Ghost respawn.** `ghostRespawnInit` / `isGhost` / `spawnRespawnGhost` copy the implant into
`ghostInstallDir` and call `newMachineID`, so the respawned twin checks in as a completely different
machine. The config keys are `DIDY_RESPAWN`, `DIDY_RESPAWNHOST`, `DIDY_RESPAWNPORT`,
`DIDY_RESPAWNUSER`, and `DIDY_RESPAWNAUTH`.

---

## worm, miner, clipper, destructive

**Worm.** `wormInit` (keyed on `machineID`) drives `wormLoop` and `wormSpreadLAN` -> `wormLocalIPs`,
`wormSMBAlive`, `wormStagePayload`, `wormCred`, `wormExecTimeout`; the removable-media path is
`wormSpreadRemovable` -> `wormRemovableDrives`, `wormDecoyLNK`, `wormMarked`, `wormStagePayload`, with
`autorun.inf` and `$Recycle...` artifacts. The payload comes from the operator via
`GET /api/dl/spread?user_id=%d&auth=%s`. Config keys are `DIDY_WORM`, `DIDY_WORMCRED`,
`DIDY_WORMINT`, and the mutex is `Local\DIDY_WORM_C`.

Non-worm spreading includes `usbSpread` -> `makeUsbLure`, `driveSpreadAll` (every logical drive, via
`getDriveType`), `spreadTelegram`, `spreadDiscord`, and `installFullDropSites` / `fullDropSites` /
`installAntiKillSites`.

**Miner.** `startMiner` downloads the binary via `downloadURL` from the operator's server
(`serverBase`), then uses `minerDir`, `minerFilename`, `spawnMiner`, and `setMiningDisabled`.
`minerWatchdog` relaunches it, and `miningDisabledByFile` acts as a kill-switch file. Related pieces:
`minerPID`, `mine_status`, `perfGPUInfo`, and the config keys `DIDY_MINEURL`, `DIDY_MINEARGS`,
`DIDY_AUTOMINE`. The hardcoded Kryptex wallet is above.

**Clipper.** `cryptoClipperStart`, `detectCoin`, and `setSitesBlocked` watch the clipboard for crypto
addresses: regexes cover Bitcoin (`[13][a-km-zA-HJ-NP-Z1-9]{25,34}` / bech32), Monero
(`4[0-9AB][1-9A-HJ-NP-Za-km-z]{93}`), and Ethereum, plus exchange and payment words like
`binance bitcoin paypal stripe cashapp`.

**Destructive features.** There's `triggerBSOD` (75 bytes of it), and `selfDestruct`, which runs
`clearLogs`, `disarm`, and `removePersistence`, then `runHidden` on its own executable.
`disableRecovery` uses `reagentc /disable`, `bcdedit /set {current} bootmenupolicy standard`, and
`Recovery\OEM`. There's also `powerShutdown`, `powerRestart`, `shutdown /l /f`, `monitorPower`, and
`runBlackout`, which blacks the screen while `blackoutKbdProc` / `blackoutMouseProc` /
`blackoutWndProc` consume all input. Finally, `runScareLocked` + `scarePlay` + `ttsSay`
(`System.Speech.Synthesis ... .Speak(...)`) produce a locked screen with text-to-speech.

**Gravedigger.** `startGravedigger` / `runGravedigger` gate on `antiKillDisarmed` and `guardExePath`.
The strings `gravedigger triggered` and `gravedigger started watching pids` exist, and it's launched
from `main.main` rather than from a command. The surrounding artifacts (`.a77bak` backups,
`--replace`, `.new.exe`, `1files_removal.bat`, `PowerRun.exe`, `snr.cmd`) suggest a staged
replace-and-destroy routine for files the implant has touched. I couldn't fully resolve its semantics
statically; it's the first candidate for dynamic analysis in a controlled sandbox.

**Fake error.** `showFakeError` is called directly from `main.main`, with `DIDY_FAKEERROR` and
`DIDY_FAKEERRMSG` as builder knobs. The binary contains `Invoice 2026`, `billing invoice payment
receipt confirm`, `msgbox`, and `MessageBoxW`, most likely a decoy dialog.

**Interactive chat.** `chatStart`, `chatWindowThread`, `chatWndProc`, `chatReadInput`,
`chatSendInput`, `chatSetInput`, `appendEdit`, and `getWindowTitle` implement a chat window (class
`DidChat77Wnd`) with actions `chat_start/send/status/reply`. The operator can open a window right on
the victim's desktop and talk to them.

---

## builder configuration

The affiliate settings are baked in as `DIDY_*` keys, read through `getEnvInt` / `getEnvFloat` with
compiled-in defaults:

```
DIDY_HOST  DIDY_HOST_HEADER  DIDY_PORT  DIDY_TCP  DIDY_USER  DIDY_AUTH  DIDY_FALLBACK_HOSTS
DIDY_MID  DIDY_BUILD_ID  DIDY_SELF  DIDY_SLEEP  DIDY_SLEEPJITTER  DIDY_DELAY
DIDY_TGENT  DIDY_TG_TOKEN  DIDY_TGCHAT1  DIDY_TGCHAT2
DIDY_MINEURL  DIDY_MINEARGS  DIDY_AUTOMINE
DIDY_WORM  DIDY_WORMCRED  DIDY_WORMINT
DIDY_VMCHECK  DIDY_NOPERSIST  DIDY_STEALTH  DIDY_ROOTKIT  DIDY_RKDIR
DIDY_BOOTKIT  DIDY_BOOTKITSYS  DIDY_BOOTLOADER  DIDY_RESPAWN  DIDY_RESPAWNHOST/PORT/USER/AUTH
DIDY_HOLLOW  DIDY_HOLLOWTARGET  DIDY_INJECTBASE  DIDY_DEFENDERKIT  DIDY_FAKEERROR  DIDY_FAKEERRMSG
DIDY_PERSIST_WORKER  DIDY_MUTEX  DIDY_AGENT_HKLM  DIDY_BOOT_K  DIDY_WORM_C
```

CLI modes include `--guard`, `--persist-worker`, `--bootloader-install`, `--steal-to-disk`,
`--steal-f`, `--discord-grab`, `--gravedigger`, `--replace`, plus `--username` / `--uuid` / `--gameDir`.

Runtime artifacts include: `didy_inject.js`, `didy_inject.json`, `didy_inject_%d.dll`, `didy_db_%d_%d.db`,
`didy_vss_%d_%d.db`, `didy_mtap.json`, `didy_run.log`, `didy_ffplay.exe`, `didy_audio_tmp`,
`klog.dat`, `snr.cmd`, `PowerRun.exe`, `WindowsServiceCheck.exe`, `WinServiceCheck.pyw`,
`defender_remover_kit.zip`, `C:\ProgramData\DefenderRemover\`, `didy_*.txt`, `*.a77bak`,
`agent_self_copy.exe`, `new.exe`, `RestoreApp.cmd`, `1files_removal.bat`, `proxy.reg`,
`registry_export.reg`, `autorun.inf`, `s.lnk`, `session_token.txt`, `auth.json`, `appsession.json`,
`tiktok_cookies.txt`, `vdf.txt`, `yrb.dat`.

---

## minecraft angle

The Minecraft-specific code is actually narrow: `minecraftDirs`, `mcGrabTokens`, `mcGrabCurseForge`,
`mcGrabModrinth`, `mcGrabMultiLaunchers`, `mcGrabServers`, `parseServersNBT`,
`zipMinecraftShort/Generic`, and `mcGrabTokenFromProcess`, with launcher coverage for MultiMC,
LabyMod, Feather, PolyMC, ATLauncher, GDLauncher, Prism, Technic, CurseForge, plus
`launcher_entitlements_microsoft_store.json`, `sfn_files`, `azureToken`, and `curseforge.token`.

So it does steal the Minecraft account and launcher estate, but that's a small fraction of the binary.
This is a general intrusion tool marketed in Minecraft Discords, not a Minecraft-specific RAT.

---

## unresolved

- The exact semantics of **gravedigger**: it's invoked from `main.main`, gated on the anti-kill
  guard, and says "started watching pids"; dynamic analysis is needed to confirm what it does.
- The **`bb926e54-...` GUID** and **`d877f783d5d3ef8c`** markers: plausibly build or tenant markers,
  but unconfirmed.
- The contents of **`defender_remover_kit.zip`**: it's fetched from the operator, not embedded in
  the binary.
- Whether this exe is what the `Spawnerbypass-1.21.11-V2_2.jar` (`3668a65bb52ed229...`) actually drops;
  I don't have the jar, so the delivery chain is assumed, not proven.
- The **`user_id` / `X-Build-Id`** baked into this build: the URLs use `%d`/`%s` placeholders, so the
  real id was set at build time and may sit in a data section I didn't decode.
- There's no **Telegram bot token** literal in the string pool; it's likely fetched from the operator
  or assembled at runtime, and `DIDY_TG_TOKEN` may well be empty in this build.

---

## indicators

**hash** `55c9a263ab0dc4587552ec6aa6f895db2e12324c91fa86883b38157a5f3a87f7`
**md5** `ff4282a46634fe2878fc9c376fe676e0`

**network**

| | |
|---|---|
| C2 | `agent77.cc` (Cloudflare-fronted), WebSocket `/agentWS` |
| headers | `X-Agent-Auth`, `X-Build-Id` |
| URLs | `/api/agent/update?user_id=`, `/api/dl/spread?user_id=`, `/api/dl/defender-remover?user_id=` |
| fallback hosts | `www.agent77.cc`, `104.21.29.190`, `172.67.149.168` |
| miner pool | `xmr-eu.kryptex.network:7029`, wallet `krxX729EZE` |
| miner fallback | `raw.githubusercontent.com/braxtonlikesmen576-beep/xmrminerrigtest/.../xmrig.exe` |
| google api key | `AIzaSyA8bGwH1frr6CK8kYmlZLSZ1wLh1dQb4VI` |
| geolocation | `ip-api.com`, `nominatim.openstreetmap.org`, `overpass-api.de`, google geocode/geolocate |
| IMAP harvest | gmail / yahoo / gmx / 163 / aol / rediffmail / protonmail / qq / yandex / zoho / mail.com / mail.me |
| UA | `Mozilla/5.0 (Windows NT 10.0; Win64; x64) ... Chrome/125.0.0.0 Safari/537.36` |

**host**: persistence masquerade names and artefact filenames above, plus mutexes `Local\DIDY_*`,
`Global\DIDY_TG_is_side_comment`.

the YARA rule is in `evidence/10_yara.yar`.

---

## next steps

1. Obtain the jar; the chain from Minecraft mod to this exe is currently assumed, not demonstrated.
2. Recover the `user_id` / `X-Build-Id` baked into this build; that would name the affiliate.
3. Extract `didy_inject.js` and the Discord/Exodus asar patch to document the injection precisely.
4. Report the Google API key and the GitHub account to their providers (see `HOW_TO_REPORT.md`).
5. Run dynamic analysis of `gravedigger`, in an isolated lab, never on this machine.