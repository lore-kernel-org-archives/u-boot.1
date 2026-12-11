Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42660606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 11:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zehdi7K9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=NPLVbPCE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62E32608EB;
	Fri, 11 Dec 2026 11:42:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EkGCpjwC6mGU; Fri, 11 Dec 2026 11:42:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 358BF60665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796989370;
	b=TmSSCAPRjWA7RpzbVGYIrY1HlVJO8Ues95FrLcl6wc3KdE+uJbaTV5GlXie6lhNUhgg9
	 2rsT6o1oI45ZWQH6KQ4kSZ8XTyRTfkyQW60Lc77x9X8doH10krMhRv8qz2r53qa0YtjUw
	 BpUbFPKrzBozX75ygCPGuZvkf0sHZiHp85BT42cZLfFNGrPbeRWz5Hy2lCB1ch9yAPXOR
	 iwD0tsXNn0GZ3+nxmQ2lVZdNigRCeFGyHDlpGBMbZUs520S02dsmf7i6cOwJfr6hV7rxf
	 HNneoLlChH8zlwW4GNtZ927iqoMV10QjhkPWoTiBwRxK6PSHtU6eeFo61mfjaJyLQcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796989370;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LH8tcm5zzyvT/lDp3VurVGkqMxT5NPF72cpPSYYhzTU=;
	b=NpiAv3qB6qLIRevwHCDDIxzhPBE2LJjCFWm9/0ADa0iyEP6u2zWBt8LoTxL55rWK9bzo
	 BONYzx0pkdSFGJWz6u39kI7izBsprpEwr9o7wD766LegQ32S0Z89lN/drpk+xWi3Bgmje
	 WILYQwCQq3toRPy+CR38IZocO4R/aVJlQygI+o+/MnVZOxDSnaHGZFVBfzyXdndSJCLii
	 WwRAIK6b44szhtbRi5ogyUw9WK2Ln8BDWiTxZTsJf71+Z2C+Ka3YxCCYSgmckfT8CI91j
	 V+fjFAMabNotZGMsj/3hPXPUNjxVrn2l3ilvaYIaLp9xyqlqNIXjWcT8Xa4+TzriHhA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796989370;
	bh=LH8tcm5zzyvT/lDp3VurVGkqMxT5NPF72cpPSYYhzTU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Zehdi7K9jbessxxcDBwnleHkFAnLM7cWwAprHKJdDZJ9+8EEJXJ9YE6+ECnVvMOeE
	 osHa0vC5q3tWNH396pKONOq2VhnbuJlEdD9nRjpKiHXFBtahGDUF5wQDL0pkQClD0C
	 23d4YRK8Z1eETqCTD841B+INr4uRKK2+5op04nZF7X8cjCLbcnj5d4p+jlUizi64JF
	 86ZdB1+gKLNfVuLhcJTPbdSn+mhfAUGfI4J0UiZHBn+5i6Ko1nmYwDoMVEwnjP/ZQQ
	 e1UW17DAokf4or4F1NyVxkmLtaqjvvx6tReh8zDZ5WDJfD4VFc1GLIpfU0ktu4g+YO
	 1hfvC5g7WiQlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 358BF60665;
	Fri, 11 Dec 2026 11:42:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C52CA426
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:42:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B772F40150
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:42:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rUSbNQEXfF1G for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 11:42:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 56B8E400CB
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=46.19.12.180
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.19.12.180;
 helo=cp2.siel.si; envelope-from=primoz.fiser@norik.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256
 header.s=default header.b=NPLVbPCE
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 56B8E400CB
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 11:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
 Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LH8tcm5zzyvT/lDp3VurVGkqMxT5NPF72cpPSYYhzTU=; b=NPLVbPCEr2hlrvQgGGNwnZZ0DP
 j2DMBeu7kefLvD6nLiIshabKGvXmNW0OjItv1AxPGb41+ulzI16FQ2ZlH/WX6v2qw2n3kYTkOJdCE
 z4ajzjeVKC0xY96Fjnpf9AAcftijVrDBEcYtcTsKPWRdyfmBeoq0BBY1+SssOPAcmbq+Uv0lgPUAP
 nvkNg2Y2OVCUGOucf+OdqdHLFcbiGgX2iba3GISyL8Z029+0wXuxlyoHZdDlSCll7STbhO2a3MDCh
 EXjYTTVjXH6t3J2eVECe6LoOppDunlUwleJ/jwzRfEWYWbqXGyvqpvtDwQ2D0UcphDvDbuXBEBc2R
 WcH0lE1w==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:35426
 helo=z840.taila37813.ts.net)
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <primoz.fiser@norik.com>)
 id 1xbz1Q-00000002y9B-0xha; Fri, 11 Dec 2026 12:42:44 +0100
From: Primoz Fiser <primoz.fiser@norik.com>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Cc: Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>
Subject: [PATCH RESEND] cmd: tlv_eeprom: fix accessing invalid parameter
Date: Fri, 11 Dec 2026 12:42:43 +0100
Message-Id: <20261211114243.2121502-1-primoz.fiser@norik.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.u-boot-project.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: primoz.fiser@norik.com
X-Authenticated-Sender: cp2.siel.si: primoz.fiser@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Guodong Xu <guodong@riscstar.com>

=> tlv_eeprom dev
Unhandled exception: Load access fault
EPC: 000000007ffb351a RA: 000000007ff7c302 TVAL: 0000000000000000
EPC: 000000000024b51a RA: 0000000000214302 reloc adjusted

SP:  000000007ef3ec90 GP:  000000007ef48e40 TP:  0000000000000000
T0:  000000007ef3eda0 T1:  0000000000000000 T2:  0000000000000000
S0:  0000000000000002 S1:  000000007f05c0a0 A0:  0000000000000000
A1:  0000000000000000 A2:  0000000000000000 A3:  00000000d4017000
A4:  0000000000000002 A5:  00000000d4017000 A6:  0000000000000001
A7:  0000000000000000 S2:  0000000000000001 S3:  000000007f05c0a0
S4:  0000000000000002 S5:  000000007fffbbec S6:  0000000000000000
S7:  000000007f05c080 S8:  000000007f05c0a0 S9:  0000000000000000
S10: 0000000000000000 S11: 000000007f05afa0 T3:  0000000000000005
T4:  0000000000000009 T5:  0000000000000006 T6:  000000007ef3ed80

Code: 0007 3513 0015 70a2 7402 64e2 6145 8082 (4683 0005)

Command "tlv_eeprom dev" should not access argv[2]. argv[2] should be
only accessed by command "tlv_eeprom dev [dev]" command.

So add a guard to prevent this invalid access.

Signed-off-by: Guodong Xu <guodong@riscstar.com>
Signed-off-by: Raymond Mao <raymond.mao@riscstar.com>
Tested-by: Primoz Fiser <primoz.fiser@norik.com> # sandbox, i.MX93
Signed-off-by: Primoz Fiser <primoz.fiser@norik.com>
---
This patch was posted as 8/8 of the SpacemiT K1 SD/eMMC series [1], but
received no review and was dropped from later versions of that series,
which got merged without it. Resending it standalone.

Besides the crash on RISC-V, on sandbox "tlv_eeprom dev" segfaults as
well. On arm64 (i.MX93) it silently selects device 0 instead: argv[2] is
NULL, but reading address 0 (boot ROM) does not fault there and
simple_strtoul() finds no digits. On boards where device 0 is a whole
EEPROM split into partitions, a subsequent "tlv_eeprom write" then
overwrites the data at the beginning of the EEPROM.

[1] https://lore.kernel.org/u-boot/20260612201901.73657-9-raymondmaoca@gmail.com/

 cmd/tlv_eeprom.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/cmd/tlv_eeprom.c b/cmd/tlv_eeprom.c
index 3127660dd9e0..b2b0b5a6fab9 100644
--- a/cmd/tlv_eeprom.c
+++ b/cmd/tlv_eeprom.c
@@ -450,7 +450,7 @@ int do_tlv_eeprom(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 	cmd = argv[1][0];
 
 	// select device
-	if (cmd == 'd') {
+	if (cmd == 'd' && argc > 2) {
 		 /* 'dev' command */
 		unsigned int devnum;
 
-- 
2.34.1

