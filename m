Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B3F606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 00:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h/2Q06wu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVxcvJOq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 57C5040AB8;
	Sat, 26 Dec 2026 00:31:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qHa8hBbheKEn; Sat, 26 Dec 2026 00:31:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 665B240B0C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798245113;
	b=Jlfcn0vMdl9gnwPfMIXlCrTg3qW5jg3rmj5mKDQeMva7gUbqpracEs5m/krWqDNG6xGP
	 ZY5s7aOt1qbGRvLRJcTADqwvm8t/CMSXZyYD2ee699vgky3VQq2y+YBf9gD716GDto78N
	 CdIgP4CPU+6NhOi9j0qygS4Bmg8JWT7NTjZDH7RBFsucn4jyRkOMoklCTOHOcmMya6NRk
	 dqWVMPBVMLIi7qzUO+i+5zTTastqYxP+pDevzVtBNEsbaoeN2AVJg6KqtFlGphLPUpvlm
	 d5gJlNPeuKdM8CVJDeFa3HWYPjiQfaPTMT85wqV+cFfGgPclojCYkpbb8hRvbqYpfOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798245113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=DHr1HAuFUdcj3aL+jWrNqZAUPpzsBO3Ofj7gJDhMvME=;
	b=GAPEEB6nhWyQAW699g0zXIerzmlISke0A0VJNhDw6+zks6C5+URkhCOySKTUI+5mHaEP
	 +YkX53+arS6hdrHvnGvtjtjqJy0iY+ZYBj//uxDm94fTV6d7w9hyxj8ewtXsML3oIQ71v
	 DC8370znuMmrC6yib+pMK+k5bOxf4/lXLoTvvD8v2uG9L1AELoJVmLcGMmVj8NEQpVEf4
	 Xk0zpbeMhJAaDvT0AjrUpOppspFaIlmlXfXHFEv7/f5iRYDOJqRkE4a+aIa8rCNmI3H/X
	 sxuuyOgJbgOr4u1z8hl2gu3mlWH/yS1WIoMO5F9Y4jhX6pP+QmV/fdELGioZlvq6kmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798245113;
	bh=DHr1HAuFUdcj3aL+jWrNqZAUPpzsBO3Ofj7gJDhMvME=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h/2Q06wuLSZMt5OJiwq4ZggSukMZugutC+z1LyCjPm4hkNv+25H4ZgPFzMj5i+jKx
	 oBZBg8TeH9qzUn6xjtrMJjZxNKerl14yA+SVVnMW1bNR7WEVjTZW1RWDG6tIeyj3QI
	 nN4scFya5wsn/JJI8BKNbKUXAKGZBmSVSsTUdNGGGBptOojkJlHIUonUDH9SjQW65x
	 +MWTRPJ+8iPwaexLEF2dH1JgWdNAxFZZuRHoRyi+WW79ghuzlnJpjdA4Qm3sqAflT2
	 hOMF66HkLyGu9CeC3JvNCWNTPPcU3HI/e8t3LEw9Bg34rD6j3+z9zwXSSjw9U8GpdR
	 mGhNeKyYFDoxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 665B240B0C;
	Sat, 26 Dec 2026 00:31:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E52366C
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D6DAC4009D
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ypPTuEPvLWxI for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 00:31:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B255B40042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=uVxcvJOq
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B255B40042
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:31:49 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-71dfc4c7511so3342535eaf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 16:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798245108; x=1798849908;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DHr1HAuFUdcj3aL+jWrNqZAUPpzsBO3Ofj7gJDhMvME=;
 b=uVxcvJOqqP2kDkX0qYMl3YhujzLp3YbjyKPgHmB9u+WhkBaKEqm5czeWi6CBjfT3aw
 SlaTE4IxfrxM0xCZAbz8nP11RFfc8Ps2stqNUptR1+QMFPK1R0MhLqLcIBiSAYU8AKJl
 Osdna0n7WNE8udGLe7i6T9cTQ5g/yf4wkLBViXNoSjjk3jo3gUrqjEf/Chsg34eGUGrs
 hGOno07QTDzigbB5WbqVvX+35EeG7rQ9eQ9sCyFEoYv72jj7m2ifCTAJq5iAmJ5xpmCo
 JMq83GfNdpmZcQ/sq+rAADxsA/Whm4lLZPe6RHX52E9ia++PKiGtqgp1nfT98OpI7KYM
 BahQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798245108; x=1798849908;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DHr1HAuFUdcj3aL+jWrNqZAUPpzsBO3Ofj7gJDhMvME=;
 b=KDiC/VAm7PuNE376Jra+adsdGdLNCrPxh9vXPRB62zUYcMFuEoBf5Ap7s4TrWARt73
 tUN2J0FTyvRJp7i+RrmEKDgccIIsdQmNcJcIeZYo7WGPHIKZGhuUE7Lir5xqrKeHNot0
 vU4473wzFcppCzhbZBiLZgpUBLYHGelob/e6QetSkpyxxfG49U9vdz4+0v/s+okyTpBf
 8sbGW9HVm4ueh0/gO0gqxTsE6iXlF20SyvXpLTcrW+GGgheY5diWUrPZmr5dcNhKG9a9
 vEJYer5M64NJvA/2aN/ym4qXAmdxuxwQ8xaVsjYp/1s+XzVL6I8Rm3WaIhi4TQZiCTKP
 2zeg==
X-Gm-Message-State: AB4q+uEQf/D+mmDZiyfcGiFVsSKsLaFeTpZXObcBCkdiETHNQHVar7u4
 3of7R54EmWp6IJAfR+U9B4heTYA9KKqnuHeZh36u46Quj/LUq3Wbze9u
X-Gm-Gg: AZFdTZe80jWuCLQijXJsZH8k6tLGP77yCoOf0UNxnr2JQ3rSp0xax4T3xhdWvk8t4TW
 7V3vTlVdV9p8MOSnZ9XC72CZIlQvEqf+PlHtS6LVCeHHKnCoGWqSiqBwXSpGJgj72GYpmDpKWM1
 eJcAxDl2MiId03epBEPR3590MzHEX4zcyGQa/oO06ArSHXFWurVMrNsNH+IG6idYkGFy1Fu4rN+
 Zv8TDoGxcsj65D17ZLX5NmCGbzBdGdyqHjo2ZzTgGcN1Vjn3ChyQCbIjqR3r5Gcw0D1eVG0S1er
 LINUQ1dEXlm3d7dLJ5cSL7hjkExUKt0jB/1/wnffTKv8M5uniWqzoQNjtMsiCCGYkdrXUbIY/Gn
 Kh2R937sl61Wso2cfTH8qKzxt+lkQJXQzSBuDxPI2xcUq6Jctvsm4snXvQh+GddUyNY+rK3+F0B
 Vh8TR12pa/Pi6CDPJnxleATprD/3WCOtJLYa8DDmpbRnx1dEn0iaqCV5DmpSXR9XQV/0/DZQTSy
 sFq57lbhEzcqe8XhtHBShK7fB6MOZQoziUJC7UQp3y8Y0F2oYZ12bd2KL6HqKm5slEvLQCyoO/n
 peeHl4fKMtcw352g75696lPHv4o91SxdabK274LaIInIqSnAsdU6F6hPhoGmjtiC8jGvkF5DycC
 1iSSCOMqFqJDt/qRUh6FVTqmyENY/yts/hQV+ZRh0n1U7+XwNxb0lVB079t1XaMyw5POLfQqzG+
 NFJIX0TFBgG6hwYvMq5tV4QYIw01xFKtlvhVJBqWbla1P0yUrYd9pDvitHV3UydBiyZokHz0PxG
 cXj
X-Received: by 2002:a05:6820:3097:b0:72f:c9bb:e1b2 with SMTP id
 006d021491bc7-73ac54338e7mr7691677eaf.28.1798245108546; 
 Fri, 25 Dec 2026 16:31:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e60e175bbsm15711805eaf.2.2026.12.25.16.31.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 16:31:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 25 Dec 2026 17:31:37 -0700
Subject: [PATCH 2/5] net: lwip: report network boot command progress
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-submit-lwip-boot-progress-v1-v1-2-3dc5360e24a4@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boards that use show_boot_progress() to drive their boot LEDs miss
the network events when using lwIP. Report the same milestones as
netboot_common() for BOOTP, DHCP, DHCPv6, RARP, NFS and TFTP.

Let the outer command report the result after releasing its network
resources. Use the download entry points for nested transfers so a
retry or a handoff to another protocol cannot complete the command
early. Only autostart an image fetched by this command.

Keep the SPL bootfile loader separate: it requires a non-empty image
and leaves the actual boot to its caller.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/net-lwip.h  | 28 ++++++++++++++++++++
 net/lwip/dhcp.c     | 74 ++++++++++++++++++++++++++++++++++-------------------
 net/lwip/dhcp6.c    | 15 ++++++-----
 net/lwip/net-lwip.c | 36 ++++++++++++++++++++++++++
 net/lwip/nfs.c      | 34 ++++++++++++++++--------
 net/lwip/rarp.c     | 24 ++++++++++-------
 net/lwip/tftp.c     | 43 +++++++++++++++++--------------
 7 files changed, 183 insertions(+), 71 deletions(-)

diff --git a/include/net-lwip.h b/include/net-lwip.h
index 5d183e4b556..3cf2141fa48 100644
--- a/include/net-lwip.h
+++ b/include/net-lwip.h
@@ -109,6 +109,34 @@ int net_lwip_ip6_prepare(struct net_lwip_ctx *ctx, ip_addr_t *dest);
 int net_lwip_tftp_download(struct net_lwip_ctx *net, int argc, char *const argv[]);
 int net_lwip_load_bootfile(void);
 
+/**
+ * net_lwip_server_bracket() - Find the end of a bracketed server address
+ *
+ * @arg: Optional [server]:file argument
+ * Return: Offset of ']' if present, 0 if there is no bracketed prefix or
+ * IPv6 is disabled, or -EINVAL if the prefix lacks a closing ']:'
+ */
+int net_lwip_server_bracket(const char *arg);
+
+/**
+ * net_lwip_boot_usage() - Report a syntax error before network boot starts
+ *
+ * Return: CMD_RET_USAGE
+ */
+int net_lwip_boot_usage(void);
+
+/**
+ * net_lwip_boot_finish() - Finish a network boot command after cleanup
+ *
+ * @cmdtp: Command table entry
+ * @cmd: Name to pass to bootm
+ * @ret: Final command status, not a protocol error or a retry request
+ * @loaded: This command loaded a non-empty image into memory
+ * Return: Command status including the result of automatic boot
+ */
+int net_lwip_boot_finish(struct cmd_tbl *cmdtp, const char *cmd, int ret,
+			 bool loaded);
+
 /**
  * wget_validate_uri() - varidate the uri
  *
diff --git a/net/lwip/dhcp.c b/net/lwip/dhcp.c
index a4b1d236f67..b2ae23e15f3 100644
--- a/net/lwip/dhcp.c
+++ b/net/lwip/dhcp.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Copyright (C) 2024 Linaro Ltd. */
 
+#include <bootstage.h>
 #include <command.h>
 #include <console.h>
 #include <efi_loader.h>
@@ -930,36 +931,19 @@ out:
 	return ret;
 }
 
-static int bootp_run(struct cmd_tbl *cmdtp, int flag, int argc,
-		     char *const argv[], bool bootp, bool download_only)
+/* Pass NULL for loaded when the caller requires a file and boots it itself. */
+static int bootp_run(int argc, char *const argv[], bool bootp,
+		     const char *filename, bool *loaded)
 {
 	struct net_lwip_ctx net = {};
 	struct dhcp_options *options;
 	const char *autoload;
-	const char *filename = NULL;
+	bool download_only = !loaded;
 	bool downloaded = false;
 	bool acquisition_timeout;
-	ulong addr;
-	char *end;
 	const char *hostname, *vendor;
 	int ret;
 
-	switch (argc) {
-	case 1:
-		break;
-	case 2:
-		hextoul(argv[1], &end);
-		if (end == argv[1] || *end)
-			filename = argv[1];
-		break;
-	case 3:
-		if (strict_strtoul(argv[1], 16, &addr))
-			return CMD_RET_USAGE;
-		filename = argv[2];
-		break;
-	default:
-		return CMD_RET_USAGE;
-	}
 	copy_filename(net_boot_file_name, filename ?: env_get("bootfile"),
 		      sizeof(net_boot_file_name));
 
@@ -1063,7 +1047,7 @@ static int bootp_run(struct cmd_tbl *cmdtp, int flag, int argc,
 
 	if (ret)
 		return CMD_RET_FAILURE;
-	if (IS_ENABLED(CONFIG_SPL_BUILD) || download_only)
+	if (download_only)
 		return downloaded && net_boot_file_size ? CMD_RET_SUCCESS : CMD_RET_FAILURE;
 	if (!downloaded) {
 		autoload = env_get("autoload");
@@ -1077,22 +1061,60 @@ static int bootp_run(struct cmd_tbl *cmdtp, int flag, int argc,
 		if (ret)
 			return ret;
 	}
-	return net_boot_file_size ? bootm_maybe_autostart(cmdtp, argv[0]) : 0;
+	*loaded = net_boot_file_size != 0;
+
+	return CMD_RET_SUCCESS;
+}
+
+static int bootp_command(struct cmd_tbl *cmdtp, int argc, char *const argv[],
+			 bool bootp)
+{
+	const char *filename = NULL;
+	bool loaded = false;
+	ulong addr;
+	char *end;
+	int ret;
+
+	switch (argc) {
+	case 1:
+		break;
+	case 2:
+		hextoul(argv[1], &end);
+		if (end == argv[1] || *end)
+			filename = argv[1];
+		break;
+	case 3:
+		if (strict_strtoul(argv[1], 16, &addr))
+			return net_lwip_boot_usage();
+		filename = argv[2];
+		break;
+	default:
+		return net_lwip_boot_usage();
+	}
+	if (IS_ENABLED(CONFIG_SPL_BUILD))
+		return bootp_run(argc, argv, bootp, filename, NULL);
+
+	bootstage_mark(BOOTSTAGE_ID_NET_START);
+	ret = bootp_run(argc, argv, bootp, filename, &loaded);
+
+	return net_lwip_boot_finish(cmdtp, argv[0], ret, loaded);
 }
 
 int do_dhcp(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
-	return bootp_run(cmdtp, flag, argc, argv, false, IS_ENABLED(CONFIG_SPL_BUILD));
+	return bootp_command(cmdtp, argc, argv, false);
 }
 
 int do_bootp(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
-	return bootp_run(cmdtp, flag, argc, argv, true, IS_ENABLED(CONFIG_SPL_BUILD));
+	return bootp_command(cmdtp, argc, argv, true);
 }
 
 int net_lwip_load_bootfile(void)
 {
 	char *const argv[] = { "bootp", NULL };
 
-	return bootp_run(NULL, 0, 1, argv, !IS_ENABLED(CONFIG_CMD_DHCP), true) ? -EIO : 0;
+	return bootp_run(1, argv, !IS_ENABLED(CONFIG_CMD_DHCP), NULL, NULL) ?
+		       -EIO :
+		       0;
 }
diff --git a/net/lwip/dhcp6.c b/net/lwip/dhcp6.c
index 034a76442ef..bd99b641123 100644
--- a/net/lwip/dhcp6.c
+++ b/net/lwip/dhcp6.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Copyright 2026 James Hilliard <james.hilliard1@gmail.com> */
 
+#include <bootstage.h>
 #include <command.h>
 #include <console.h>
 #include <env.h>
@@ -865,12 +866,14 @@ static int do_dhcp6(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[
 	int ret;
 
 	if (argc > 3 || (argc > 1 && strict_strtoul(argv[1], 16, &load)))
-		return CMD_RET_USAGE;
+		return net_lwip_boot_usage();
 	if (argc == 3)
 		filename = argv[2];
+	bootstage_mark(BOOTSTAGE_ID_NET_START);
 	client = calloc(1, sizeof(*client));
 	if (!client)
-		return CMD_RET_FAILURE;
+		return net_lwip_boot_finish(cmdtp, argv[0], CMD_RET_FAILURE,
+					    false);
 	ret = net_lwip_start(&net, NET_LWIP_ADDR_ENV_STRICT);
 	if (ret)
 		goto out;
@@ -988,11 +991,11 @@ out:
 	net_lwip_stop(&net);
 	if (ret) {
 		printf("DHCPv6 failed: %d\n", ret);
-		return CMD_RET_FAILURE;
+		ret = CMD_RET_FAILURE;
 	}
-	if (downloaded && net_boot_file_size)
-		return bootm_maybe_autostart(cmdtp, argv[0]);
-	return CMD_RET_SUCCESS;
+
+	return net_lwip_boot_finish(cmdtp, argv[0], ret,
+				    downloaded && net_boot_file_size);
 }
 
 U_BOOT_CMD(dhcp6, 3, 1, do_dhcp6, "boot using DHCPv6",
diff --git a/net/lwip/net-lwip.c b/net/lwip/net-lwip.c
index bf105f4955c..ee3ede52af0 100644
--- a/net/lwip/net-lwip.c
+++ b/net/lwip/net-lwip.c
@@ -2,6 +2,7 @@
 
 /* Copyright (C) 2024 Linaro Ltd. */
 
+#include <bootstage.h>
 #include <command.h>
 #include <asm/unaligned.h>
 #include <console.h>
@@ -1329,6 +1330,41 @@ void net_process_received_packet(uchar *in_packet, int len)
 #endif
 }
 
+int net_lwip_server_bracket(const char *arg)
+{
+	const char *end;
+
+	if (!IS_ENABLED(CONFIG_IPV6) || !arg || *arg != '[')
+		return 0;
+
+	end = strchr(arg, ']');
+	if (!end || end[1] != ':')
+		return -EINVAL;
+
+	return end - arg;
+}
+
+int net_lwip_boot_usage(void)
+{
+	bootstage_error(BOOTSTAGE_ID_NET_START);
+
+	return CMD_RET_USAGE;
+}
+
+int net_lwip_boot_finish(struct cmd_tbl *cmdtp, const char *cmd, int ret,
+			 bool loaded)
+{
+	if (ret) {
+		/* A nested command can report a usage error after NET_START. */
+		bootstage_error(BOOTSTAGE_ID_NET_NETLOOP_OK);
+		return ret;
+	}
+
+	bootstage_mark(BOOTSTAGE_ID_NET_NETLOOP_OK);
+
+	return netboot_autostart(cmdtp, cmd, loaded);
+}
+
 int net_loop(enum proto_t protocol)
 {
 	switch (protocol) {
diff --git a/net/lwip/nfs.c b/net/lwip/nfs.c
index 1f6f84fd24f..64f7da62c74 100644
--- a/net/lwip/nfs.c
+++ b/net/lwip/nfs.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Copyright (C) 2025 Linaro Ltd. */
 
+#include <bootstage.h>
 #include <console.h>
 #include <display_options.h>
 #include <env.h>
@@ -198,7 +199,8 @@ static int nfs_loop(struct net_lwip_ctx *net, ulong addr, char *fname,
 	return ret;
 }
 
-int net_lwip_nfs_download(int argc, char *const argv[], const char *bootserver)
+static int nfs_download(int argc, char *const argv[], const char *bootserver,
+			bool autoload)
 {
 	struct net_lwip_ctx net = {};
 	int ret = CMD_RET_SUCCESS;
@@ -207,6 +209,7 @@ int net_lwip_nfs_download(int argc, char *const argv[], const char *bootserver)
 	char *fname = NULL;
 	const char *server_ip = NULL;
 	char *end;
+	int bracket;
 	ip_addr_t srvip;
 	ulong laddr;
 	ulong addr;
@@ -251,6 +254,12 @@ int net_lwip_nfs_download(int argc, char *const argv[], const char *bootserver)
 	if (!arg)
 		arg = env_get("bootfile");
 
+	bracket = net_lwip_server_bracket(arg);
+	if (bracket < 0)
+		return CMD_RET_USAGE;
+	if (!autoload)
+		bootstage_mark(BOOTSTAGE_ID_NET_START);
+
 	if (arg && *arg) {
 		arg_copy = strdup(arg);
 		if (!arg_copy) {
@@ -262,12 +271,8 @@ int net_lwip_nfs_download(int argc, char *const argv[], const char *bootserver)
 		 * for cleanup, and do not modify argv, bootfile or the global name.
 		 */
 		fname = strchr(arg_copy, ':');
-		if (IS_ENABLED(CONFIG_IPV6) && *arg_copy == '[') {
-			end = strchr(arg_copy, ']');
-			if (!end || end[1] != ':') {
-				ret = CMD_RET_USAGE;
-				goto out;
-			}
+		if (bracket) {
+			end = arg_copy + bracket;
 			*end = '\0';
 			server_ip = arg_copy + 1;
 			fname = end + 2;
@@ -334,10 +339,17 @@ out:
 
 int do_nfs(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
-	int ret = net_lwip_nfs_download(argc, argv, NULL);
+	int ret;
 
-	if (ret || !net_boot_file_size)
-		return ret;
+	ret = nfs_download(argc, argv, NULL, false);
+	if (ret == CMD_RET_USAGE)
+		return net_lwip_boot_usage();
 
-	return bootm_maybe_autostart(cmdtp, argv[0]);
+	return net_lwip_boot_finish(cmdtp, argv[0], ret,
+				    net_boot_file_size != 0);
+}
+
+int net_lwip_nfs_download(int argc, char *const argv[], const char *bootserver)
+{
+	return nfs_download(argc, argv, bootserver, true);
 }
diff --git a/net/lwip/rarp.c b/net/lwip/rarp.c
index 7303f30d8b7..df1e8c699ac 100644
--- a/net/lwip/rarp.c
+++ b/net/lwip/rarp.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0+
 
+#include <bootstage.h>
 #include <command.h>
 #include <console.h>
 #include <env.h>
@@ -135,8 +136,10 @@ static int do_rarpboot(struct cmd_tbl *cmdtp, int flag, int argc, char *const ar
 	bool keep_server = string_to_ip(env_get("serverip")).s_addr;
 	int ret;
 
+	bootstage_mark(BOOTSTAGE_ID_NET_START);
 	if (waiting || net_lwip_start(&net, NET_LWIP_ADDR_NONE))
-		return CMD_RET_FAILURE;
+		return net_lwip_boot_finish(cmdtp, argv[0], CMD_RET_FAILURE,
+					    false);
 	net_try_count = 1;
 	net_restart_wrap = 0;
 	for (;;) {
@@ -166,14 +169,17 @@ static int do_rarpboot(struct cmd_tbl *cmdtp, int flag, int argc, char *const ar
 			break;
 	}
 	net_lwip_stop(&net);
-	if (ret)
-		return CMD_RET_FAILURE;
-	if (nfs)
-		return IS_ENABLED(CONFIG_CMD_NFS) ? do_nfs(cmdtp, flag, argc, argv) :
-		       CMD_RET_FAILURE;
-	if (downloaded && net_boot_file_size)
-		return bootm_maybe_autostart(cmdtp, argv[0]);
-	return CMD_RET_SUCCESS;
+	if (ret) {
+		ret = CMD_RET_FAILURE;
+	} else if (nfs) {
+		ret = IS_ENABLED(CONFIG_CMD_NFS) ?
+			      net_lwip_nfs_download(argc, argv, NULL) :
+			      CMD_RET_FAILURE;
+		downloaded = !ret;
+	}
+
+	return net_lwip_boot_finish(cmdtp, argv[0], ret,
+				    downloaded && net_boot_file_size);
 }
 
 U_BOOT_CMD(rarpboot, 3, 1, do_rarpboot,
diff --git a/net/lwip/tftp.c b/net/lwip/tftp.c
index b80f492afc4..db9b6908228 100644
--- a/net/lwip/tftp.c
+++ b/net/lwip/tftp.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 /* Copyright (C) 2024 Linaro Ltd. */
 
+#include <bootstage.h>
 #include <command.h>
 #include <console.h>
 #include <display_options.h>
@@ -601,17 +602,15 @@ int do_tftpsrv(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 		break;
 	case 2:
 		addr = hextoul(argv[1], &end);
-		if (end == argv[1] || *end) {
-			ret = CMD_RET_USAGE;
-			goto out;
-		}
+		if (end == argv[1] || *end)
+			return net_lwip_boot_usage();
 		laddr = addr;
 		break;
 	default:
-		ret = CMD_RET_USAGE;
-		goto out;
+		return net_lwip_boot_usage();
 	}
 
+	bootstage_mark(BOOTSTAGE_ID_NET_START);
 	if (net_lwip_start(&net, NET_LWIP_ADDR_ENV_STRICT)) {
 		ret = CMD_RET_FAILURE;
 		goto out;
@@ -634,9 +633,9 @@ int do_tftpsrv(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 
 out:
 	net_lwip_stop(&net);
-	if (ret || !net_boot_file_size)
-		return ret;
-	return bootm_maybe_autostart(cmdtp, argv[0]);
+
+	return net_lwip_boot_finish(cmdtp, argv[0], ret,
+				    net_boot_file_size != 0);
 }
 
 static void tftp_default_filename(struct net_lwip_ctx *net, char *fname,
@@ -664,6 +663,7 @@ static int do_tftp(int argc, char *const argv[], enum tftp_operation operation,
 	char *server_port = NULL;
 	char default_fname[sizeof("FFFFFFFF.img")];
 	char *end;
+	int bracket;
 	ip_addr_t srvip;
 	u16 srcport = 0;
 	u16 port = TFTP_PORT;
@@ -718,6 +718,14 @@ static int do_tftp(int argc, char *const argv[], enum tftp_operation operation,
 		}
 	}
 
+	bracket = net_lwip_server_bracket(arg);
+	if (bracket < 0)
+		return CMD_RET_USAGE;
+
+	/* An autoload is part of the command which acquired the address. */
+	if (!parent && operation == TFTP_DOWNLOAD)
+		bootstage_mark(BOOTSTAGE_ID_NET_START);
+
 	if (arg && *arg) {
 		arg_copy = strdup(arg);
 		if (!arg_copy) {
@@ -726,12 +734,8 @@ static int do_tftp(int argc, char *const argv[], enum tftp_operation operation,
 		}
 		fname = arg_copy;
 		end = strchr(fname, ':');
-		if (IS_ENABLED(CONFIG_IPV6) && *fname == '[') {
-			end = strchr(fname, ']');
-			if (!end || end[1] != ':') {
-				ret = CMD_RET_USAGE;
-				goto out;
-			}
+		if (bracket) {
+			end = fname + bracket;
 			*end = '\0';
 			server_ip = fname + 1;
 			fname = end + 2;
@@ -918,10 +922,11 @@ int do_tftpb(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 	int ret;
 
 	ret = do_tftp(argc, argv, TFTP_DOWNLOAD, NULL);
-	if (ret || !net_boot_file_size)
-		return ret;
-	/* The transfer's callbacks and runtime attachment are already gone. */
-	return bootm_maybe_autostart(cmdtp, argv[0]);
+	if (ret == CMD_RET_USAGE)
+		return net_lwip_boot_usage();
+
+	return net_lwip_boot_finish(cmdtp, argv[0], ret,
+				    net_boot_file_size != 0);
 }
 
 int do_tftpput(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])

-- 
2.53.0

