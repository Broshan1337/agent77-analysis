rule agent77_didy_go_rat
{
    meta:
        description = "agent77 / DIDY Go RAT - distributed via Minecraft mod lures"
        sha256      = "55c9a263ab0dc4587552ec6aa6f895db2e12324c91fa86883b38157a5f3a87f7"
        md5         = "ff4282a46634fe2878fc9c376fe676e0"
        author      = "RE team static analysis"
        date        = "2026-12-13"
        reference   = "https://agent77.cc"
    strings:
        $mod      = "didyagent/" ascii
        $c2       = "agent77.cc" ascii
        $ws       = "/agentWS" ascii
        $auth     = "X-Agent-Auth" ascii
        $buildid  = "X-Build-Id" ascii
        $victim   = "New victim" ascii
        $hollow   = "DIDY_HOLLOWTARGET" ascii
        $inject   = "didy_inject_" ascii
        $masq     = "WindowsServiceCheck" ascii
        $grave    = "gravedigger triggered" ascii
        $defkit   = "defender_remover_kit.zip" ascii
        $gkey     = "AIzaSyA8bGwH1frr6CK8kYmlZLSZ1wLh1dQb4VI" ascii
        $miner    = "xmr-eu.kryptex.network" ascii
        $wallet   = "krxX729EZE" ascii
        $fallback = "www.agent77.cc,104.21.29.190,172.67.149.168" ascii
        $guid     = "bb926e54-e3ca-40fd-ae90-2764341e779290059c37-1320-41a4-b58d-2b75a9850d2f" ascii
    condition:
        uint16(0) == 0x5A4D and 5 of ($*)
}
