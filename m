Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF8C606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 00:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ddrv2UaP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqlazW+R
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1EA5D40B3E;
	Sat, 26 Dec 2026 00:32:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 44g2xZ5R7Enx; Sat, 26 Dec 2026 00:31:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 29A6440B39
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798245119;
	b=rS/HSGSGLeVGDByR0ZbRhpnkIyxAFY99YEYwrXo862gjoYQ8dVq8c6zyOjq1axG9pynG
	 ZpsTChe6z/grHH2qwJ/6vFfB4q4Pe0J/dyc/btqMZw+JsERh17u2HdCDRbscKTAUfJ9Vh
	 ECASqffxX8UxsCGI8fLuucPXGlTWalw9hhiw25PbPTgRTUJ1wRGvzF4J25ry8epP3cgCK
	 Nf2d6Jx0p5cfXz9N6Cr6ecNndkxh7fDMKMb+Al9F6SXbxvow8bLCBywil7xF1eksFWmBA
	 evnaSyfdMEsQLLBccaGLDEwHVGmX+p3BvCBUAPJVvOAwX6SXUtR88UhmOdLCNrj163A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798245119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=yUfZ0RjwmLpLyqF4fr0VqMV7R2CSne1gfBZ70M4n+5E=;
	b=jL/SznsxA2T4HVE1vpCMgFmMByDeSTYLjujP+HTrqZOP6ma2Y6xWNA/3mTCg+jZLcl7Z
	 3hGu/tCaR3n/bJtyT9QR4iDT2NO1LyV180BOODhPwEVkOGfvB3GIFTxSAtprT1DxopwK8
	 TuFdyv5Cw1z1XtnX6h2xNA2i4LmwAV6bYC88iaWwkKYyTG2ydoVLPkAarQ9pckupUzdns
	 9ViQYxT1shQay4RnAlzpBpgrPzHABHn5qqh90qy9nPs6SLrajrH1XEWrx3O1KJtcrVeq5
	 sjx9xl1S/nVsGI5tTBr55RkZi89z4Mu/pg+3bukowb8puXQp81af1E/160Dn+6y0Kkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798245119;
	bh=yUfZ0RjwmLpLyqF4fr0VqMV7R2CSne1gfBZ70M4n+5E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ddrv2UaPDiD6EysqgA+f4i/U1vYXyA0zQh7FL0OW1/DwnyYgonzX9MAA0MM0z9SPM
	 YR1X6l2zR4H87qDKsQDfK/EGvDKf2TRoLhXUDJhX5Rhtw/hCuvqm5eMdfDUdN4mGbO
	 spsWhAOFYqJOK2oFcsKMgOJoKY65Aji8ZDTfGShqKbCmBnYRIo8tPId/Lx7qZQByl3
	 JLyIpd7FgF9L3dziJjCX+yxomr4OlNg2GTHlwrCo2+wdqTjm0HJu9hpMEGLsUJJKG+
	 xWLSYHkmTZQ/GpWE/5Y4h4u9yiunbYcWb8TXAkIRYQ3uXHyR8YThhdfO8yfT0JtuYl
	 yQ2IsA3o9vIvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29A6440B39;
	Sat, 26 Dec 2026 00:31:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B6E663C4
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B4C2480981
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f6rmF6vKBoTd for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 00:31:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CFAE780993
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=MqlazW+R
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CFAE780993
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:50 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-7309ee564feso2673920eaf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798245109; x=1798849909;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yUfZ0RjwmLpLyqF4fr0VqMV7R2CSne1gfBZ70M4n+5E=;
 b=MqlazW+Rxgf70vRV7/osaJIyA/ds0eQHdZz3lJZK7hJ2H02aLOybS5N+B5onCNas3D
 AyXh50//PKtNIh85Crq120BaSoxClAO7bnijxKn5u4+sWVsbz2adseqrdqADU22hwcx7
 kVwy7mMxzeyfUq0sc9UtJ+S6IRL4mtld4Bjc9g+jplzuCsstNKR/W/rb8fnS+LyniAuX
 21+k2HOhXea3cFhQF2rl4yyi5m9eAae20Z69Am++8sEw9bVsSCyiEcM6Ev+9DIEoG7JY
 NSpMQXnHh2XHt7+j0QjdElV4axpZ14YP3LmF6MKnI8oLDmXCz1ghpXpUecZBPdHed3wX
 xraA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798245109; x=1798849909;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yUfZ0RjwmLpLyqF4fr0VqMV7R2CSne1gfBZ70M4n+5E=;
 b=uLWhcpCiUaKloy0LurrSYKWqWaXeBPOJam1RSqsiLKlsJXc+t+kq8HdB1ciQy0wRfO
 w8KnKniqnfNfS8UgCTZcLoyt6Jh9bu6XQ++iRbEBcSYghegkLVn0XvLm8K3HI+0Dt6UF
 qjFD+wbJ4Jc9QLz/jPZR2V2bml0RTA8mbrmwFErV7BIzzlyinrc9/eGQjRoUi7k99Pgy
 z7OHn227JI/br7c+V8WueshcPR54LKq3lNw0Kcti0VUyr08odcP0tCI/7WWaT0Ty6gpo
 gcqL6xZWXn34bUV9UlTFnFRpZe3i3Gm1ftHnEKA2ULEwt1UnXLDopITSqs58palTHLEa
 Kd0g==
X-Gm-Message-State: AB4q+uF9fRfR1gHlAShXDFBSChrwQsgkGJgSNzsnqYpefKoD2/EkNC37
 nYSQxrH/pKjOdyhJVQ6lsr9rSm3e7RLwtJlnjCws2Q082dk3nYxa40dY
X-Gm-Gg: AZFdTZe0IWfRVOMTDFnb1MXyBDDb2Qxvl4cWY/+Wi2V2cYJsjxBXo2b8nf0DkVyksQC
 adbknT0tq+CjHmqSnzWzfr8wOub+vhO1S5d3v9JwpzHDbrHR0pYm1oAGq5DsEJSOLHsQlpLSNzc
 ha8rs9XCxLpKbJgyk1ZgLwirEuYMoYk8o3h2lM7SfDElNfGSJ19Ogf8NYg7MSR7C8cQ7PUzfdD3
 yI/MsRn9I6yBlZPKGtwbTFoXGjZK/AwsllRBU3/lvkUq9y0h0tdtqfbGmu+/FIh0fTel27psmZ1
 3zaecRnGD6/cDfAxE/Bmiv+VUSGstz9t2RIFYoEeJsgusxSufMXx5PjdSjFf/XsvUWt83UjgRqR
 g6eO4dnUGf9u7vKu57cWLQjx42Wt0vVhbEKuXvqV6+VHFyRFo80VuemTLwpLAjazZveuOgKHmNN
 JTcXhs7mX/zCc19Tt71bm4LFJL1iy+bE8TU3uH5hjkzxJAEic0wXR2m80OPaWU5gaUrIMMRng8g
 ZhzIwBXTchgRBI5h3lsq5p5LzpAusAHvQGf3l/XwB7/zxcKzYiy8BLyl62O3U5oR4rpfgTynNtG
 whf1IY8K/+ArdhfzKUNkbVRLTdCDhL4SWR2IA4JyD6t8ClYavKbisRhC0nDDuMtknE24pv4STir
 xV1jXGZAuJC82ba8kGyS4+PXcP64SFcsTEb0j5T5NMWZmZ8LYKaqtXZcfqB0dE59AS0RppmihGV
 8PENUTyseNY5YX1WtLAX+yq9uwrUTelJb6lRVZg8rvRw92qODLGkcBFR7SsI3boMt5smz0Oip0A
 vAZ
X-Received: by 2002:a05:6820:6ae5:b0:71a:d8d7:91aa with SMTP id
 006d021491bc7-73ac40fa2b6mr7480298eaf.17.1798245109611; 
 Fri, 25 Dec 2026 16:31:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60e175bbsm15711805eaf.2.2026.12.25.16.31.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 16:31:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 25 Dec 2026 17:31:38 -0700
Subject: [PATCH 3/5] cmd: lwip: report network boot progress for wget downloads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-submit-lwip-boot-progress-v1-v1-3-3dc5360e24a4@gmail.com>
References: <20261225-submit-lwip-boot-progress-v1-v1-0-3dc5360e24a4@gmail.com>
In-Reply-To: <20261225-submit-lwip-boot-progress-v1-v1-0-3dc5360e24a4@gmail.com>
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Igor Velkov <iav@iav.lv>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Report the result of loading an image into memory with wget. Use the
number of bytes written to memory when decoding a stream, and save
the command name before advancing argv past the options.

Leave certificate management and direct writes to block devices out
of the network boot sequence.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 cmd/lwip/wget.c | 74 +++++++++++++++++++++++++++++++++++----------------------
 1 file changed, 46 insertions(+), 28 deletions(-)

diff --git a/cmd/lwip/wget.c b/cmd/lwip/wget.c
index b348ba8fadb..dafd18a5ad2 100644
--- a/cmd/lwip/wget.c
+++ b/cmd/lwip/wget.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Copyright (C) 2024-2025 Linaro Ltd. */
 
+#include <bootstage.h>
 #include <command.h>
 #include <efi_loader.h>
 #include <env.h>
@@ -296,15 +297,19 @@ static int wget_stream(const char *ifname, const char *dev_part, u64 offs,
 
 int do_wget(struct cmd_tbl *cmdtp, int flag, int argc, char * const argv[])
 {
+	const char *cmd = argv[0];
+	const char *ifname = NULL;
 	char *end;
 	char *url;
 	ulong dst_addr;
 	char nurl[1024];
+	bool loaded;
+	int ret;
 #if CONFIG_IS_ENABLED(WGET_STREAM)
-	const char *ifname = NULL, *dev_part = NULL;
+	const char *dev_part = NULL;
 	u64 offs = 0, val;
 	ulong wbuf = SZ_1M;
-	bool has_offs = false, has_wbuf = false;
+	bool has_offs = false, has_wbuf = false, has_format = false;
 	int format = -1;
 	u64 written;
 #endif
@@ -331,14 +336,17 @@ int do_wget(struct cmd_tbl *cmdtp, int flag, int argc, char * const argv[])
 			has_wbuf = true;
 			argc -= 2;
 			argv += 2;
-		} else if (!strcmp(argv[1], "-d") && argc > 2 && format < 0) {
-			format = sink_format_parse(argv[2]);
-			if (format < 0)
-				return CMD_RET_USAGE;
+		} else if (!strcmp(argv[1], "-d")) {
+			if (argc < 3)
+				goto usage;
+			/* A later -o can still select a block device. */
+			format = has_format ? -EINVAL :
+					      sink_format_parse(argv[2]);
+			has_format = true;
 			argc -= 2;
 			argv += 2;
 		} else if (!strcmp(argv[1], "-o") || !strcmp(argv[1], "-s") ||
-			   !strcmp(argv[1], "-b") || !strcmp(argv[1], "-d")) {
+			   !strcmp(argv[1], "-b")) {
 			return CMD_RET_USAGE;
 		} else {
 			/* a path that starts with '-' */
@@ -354,9 +362,11 @@ int do_wget(struct cmd_tbl *cmdtp, int flag, int argc, char * const argv[])
 	 * -d downloads a file: it does not go with the cacert subcommand,
 	 * which takes the forms that the checks below take
 	 */
-	if (format >= 0 && (argc == 3 || argc == 4) &&
+	if (has_format && (argc == 3 || argc == 4) &&
 	    !strncmp(argv[1], "cacert", strlen("cacert")))
 		return CMD_RET_USAGE;
+	if (has_format && format < 0)
+		goto usage;
 	/* an empty line must not write the device again */
 	if (ifname && (flag & CMD_FLAG_REPEAT))
 		return CMD_RET_SUCCESS;
@@ -381,45 +391,53 @@ int do_wget(struct cmd_tbl *cmdtp, int flag, int argc, char * const argv[])
 #endif
 
 	if (argc < 2 || argc > 3)
-		return CMD_RET_USAGE;
+		goto usage;
 
 	dst_addr = hextoul(argv[1], &end);
 	if (end == (argv[1] + strlen(argv[1]))) {
 		if (argc < 3)
-			return CMD_RET_USAGE;
+			goto usage;
 		url = argv[2];
 	} else {
 		dst_addr = image_load_addr;
 		url = argv[1];
 	}
 
-	if (parse_legacy_arg(url, nurl, sizeof(nurl)))
-		return CMD_RET_FAILURE;
+	if (!ifname)
+		bootstage_mark(BOOTSTAGE_ID_NET_START);
+	if (parse_legacy_arg(url, nurl, sizeof(nurl))) {
+		if (ifname)
+			return CMD_RET_FAILURE;
+
+		return net_lwip_boot_finish(cmdtp, cmd, CMD_RET_FAILURE, false);
+	}
 
 #if CONFIG_IS_ENABLED(WGET_STREAM)
 	if (ifname)
 		return wget_stream(ifname, dev_part, offs, wbuf,
 				   format < 0 ? SINK_RAW : format, 0, nurl, NULL);
 	if (format >= 0) {
-		if (wget_stream(NULL, NULL, 0, 0, format, dst_addr, nurl,
-				&written))
-			return CMD_RET_FAILURE;
+		ret = wget_stream(NULL, NULL, 0, 0, format, dst_addr, nurl,
+				  &written);
+		loaded = !ret && written;
 		/* the EFI boot device must not describe an earlier download */
-		efi_clear_bootdev();
-		/* nothing to boot, as for an empty plain download */
-		if (!written)
-			return CMD_RET_SUCCESS;
-		image_load_addr = dst_addr;
-		/* argv[0] is past the options here */
-		return bootm_maybe_autostart(cmdtp, cmdtp->name);
+		if (!ret)
+			efi_clear_bootdev();
+		if (loaded)
+			image_load_addr = dst_addr;
+
+		return net_lwip_boot_finish(cmdtp, cmd, ret, loaded);
 	}
 #endif
 
-	if (wget_do_request(dst_addr, nurl))
-		return CMD_RET_FAILURE;
-	if (!wget_info->file_size)
-		return CMD_RET_SUCCESS;
+	ret = wget_do_request(dst_addr, nurl) ? CMD_RET_FAILURE :
+						CMD_RET_SUCCESS;
+	loaded = !ret && wget_info->file_size;
+	if (loaded)
+		image_load_addr = dst_addr;
+
+	return net_lwip_boot_finish(cmdtp, cmd, ret, loaded);
 
-	image_load_addr = dst_addr;
-	return bootm_maybe_autostart(cmdtp, argv[0]);
+usage:
+	return ifname ? CMD_RET_USAGE : net_lwip_boot_usage();
 }

-- 
2.53.0

