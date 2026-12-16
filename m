Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2F0606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PyEZkejp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE8hrB9A
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7879140F26;
	Wed, 16 Dec 2026 08:35:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0wg1LJqwBN2K; Wed, 16 Dec 2026 08:35:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8647C40EEC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410146;
	b=XMnXM3gPJ84sDczVqWyuViUzYVilspzoxK/7K4bTtnOZE8AISFb7uCbaqh4dsiDifOLf
	 o0wR5cZ6JqCsXr7wLxDF3GnNbgVLIKdjFVt88iNLoY0vsItqPmiOGyx6eyktb85uH568N
	 aoCdoC3Z5g8jkrboO4FDwKBvJVkN0tffG17jwA2lb7qlDo+qwEdDdSOUwS6LLSJSktsbg
	 pN05mGrdgbkGlQQ5lQfoyDULYZgaiDBkEphFqQbK8nj9yCepG5m5x+BNZ7JlVs5qFGxOZ
	 xSAO7nfQfJYHGlYHmdCAazql3hGvqybtX6RcKkRA9RrrOUX6L+CfVDA8e6XiYWT94HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fn/6N2xqA0j05j1kA+45r94j0iM3GeMSJeRgOfzPhSM=;
	b=iAjKSGsU4GPNigNjt8Crg6/PUN/6bWS7Ng4Um3FP8t8w225PAVM/hXiVGUueu7a7/7Zy
	 KDKhq48S9MamHeT8SdW2R3kQ6YeodU/twTW2xj5aUf2A9wIpOLaiqdxlIbiuT/3Np9Rz4
	 rWLkl14oPewDHT9lq1wOlz/GrSXW7A9Wjm+Fj+QqVNci8qSeJxuybDTdAlqgHk5ivkzEM
	 IVyt08Cr7YGa22n0YorgIUgaLj3/lr/l6m6Hq/rz/AlFr58iIw2thbwxAAVimHmaNq27W
	 xT1QvyXc2zlEXBCBOGOU5rv36l0u4ZPeJ+U2NnuKk/Ui2ULtUf4aiTNEsmKmrhZQgvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410146;
	bh=fn/6N2xqA0j05j1kA+45r94j0iM3GeMSJeRgOfzPhSM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PyEZkejpGEkz0e1ix8Msdt42iP4osWB6QiTe+h8bqgTQs8vyyRo5uLYLqRdUtu90H
	 tm9mkx1wKuxpjVdABmWyAwnxLmdkmVyDce5ldiBqdPspIRB87imNeKktTiNTFhXfSN
	 mhlgx+i+d2hUHZm2L9BPgpsyaXLvHfzxIbS5UfKXrAsXa023n18Db9TgC17r7N2xpi
	 lBegiRtyhZJsHnawDrWEJnjZAPsttIcKGnt9ciPnc0Ge/aHTpXu+QPlKjjvf28w0cu
	 eZJzSqOVUw33isoXEBM5Jdo8n6VmHpyF+ZAmDvPuMyv9T+cOADuFqU39ncc8H6WLsL
	 tBwzVZZmeYjww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8647C40EEC;
	Wed, 16 Dec 2026 08:35:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DB258364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C18EE820B5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jIBfkuERNDLR for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A1272820D9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QE8hrB9A
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A1272820D9
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:42 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso1051351f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410140; x=1798014940;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fn/6N2xqA0j05j1kA+45r94j0iM3GeMSJeRgOfzPhSM=;
 b=QE8hrB9A2BvbA6ig1cETgRmB+yGMsElbFvkwq1hiOGw1rcvcO+AOBuJPnaL5Y73YaP
 d5dEkp+h6Wlffs5eH5+KjGJfYlkInZQVCUfP9cQxyu8TK/ufHr6/WbCNUaeSqyx7xSnk
 VhS81Xn11w5QfBtlRo0y1nCPKr5Tt4pE34L+V3TUrmaGHLsnLY2m9GOHVUfeLhWXNzsF
 7RARpyX7GU8Atk9bNXebhAjdvIHFLYBL+vWMZjzUFzWwkWsIeqIFz+8CR/5q/7wScUk9
 baxnDZtg1VTw9Qd+5B1b6UxpQyIUmqpTxe5S+id2UwudrNFTZupcJvsU6fvB8Xih54kJ
 PsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410140; x=1798014940;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fn/6N2xqA0j05j1kA+45r94j0iM3GeMSJeRgOfzPhSM=;
 b=RRZ946ZVvatM73ZEkfz/oKSJL3g0oC1tAFJQVFO6hDmlog9S3c77Cix8JN23tIxn3Q
 w7h+JkXAOy/KtfbkuvCThMpPfhJtGBiRtWUWIK49n1ET/Tl/CAYn4xJ1UrzbkYDM6Bt5
 Admx5r91/KXmFPXJleEJ5IqhPjN4Ak568WyCsgt6YqEhy0HA3w4DqJP6whJFYMG8EFGe
 2sdyIEO2iLL8aat1QEMtD2Z4cFZliQEIlJj+QzYJAe6M/YV1kC8oHNDYcFM/ZYLEPh2r
 V7qsEF8u8c5IuI9kZ8JMSFMIxVmlX990V0SYu4QCv4nXxzlqFPkB4Ng/nr9e93FiLZkF
 ZWSQ==
X-Gm-Message-State: AB4q+uEld/9hnE1tQw+/F7QaCJPgC4N9A0Ca1G4bg4qCYmyl5JEMST5K
 XofmmR+Tm17zwqtGHyheCZO7+KhAlWC6AJk4mCj+ubiKs3ehdu0E9YFs1+X7i4FelOA=
X-Gm-Gg: AZFdTZeqFzVknGNSgueDgdIngikviNr7dKdCk1ptC4KewrFGlbFBWoA7niHluF5ILnd
 b1F+n/2uFTRvV1vQhp+5nbVdCsy5i4Baxs9kfQF0sJ4r0XZ0Sg5DFSrpzsHIdI3oCeo9hUPtMcF
 kZUNCWrGwg8Jz9jsoTeBWXyT8ZRbgd74OwW3oNyBqNldpCpTqysd57qH7tMEUcK+sKu1yY4A/Ly
 VVFDdJciUqajWJ2E89Ato4VeUx+Xo+7ewWPqPfu2QkreflWvahnlX6HySLwnJtqdugLffH5aiM0
 9/dufgq9G9p9QDYij2E3j22DyhJbQZAJyvLeW71YMO1CGlSwHnShBWRR5l/fA/HoO14W+qBhn50
 wdsh6b0QdjAaHPTVAwz1mgqgO69znaAKzvlEHiKeoIRZH46CgguUEGCIYs2A30IJYvJx6VxXA6z
 XHMAmrtRVfvArgSoxH7ehYugwGfWncllXl3CH41Auv7s4wabfHH/xoBXMLoouhe9QH1nc1dcJjH
 A9xnWWWKpbkxy1lkZv75c2uucmaLhV1dG0tQh1A1OEUaeO1GP7X2U4m89rdKSRsK2qYwnLLKnf8
 qBQWmFqaJ1s/E1qZS4HhUcLIHC7bR8p7gCt4V7/eDmskSCOoPOQRmvVoG9fOahUQhngitqJy06w
 NhjyVTTmWbkRXhRDQP0eLz70pvaLQQ1ThYZ3p6IuI1L8Ajzus/QC/XwOjZaso+oiJoVi+Lt8=
X-Received: by 2002:a05:6000:2c0f:b0:4a9:6c58:178a with SMTP id
 ffacd0b85a97d-4ea7cf06bfdmr3196595f8f.12.1797410140374; 
 Wed, 16 Dec 2026 00:35:40 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:40 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v4 13/13] board: CZ.NIC: turris_1x: Fix up MACs and serial
 number from OTP
Date: Wed, 16 Dec 2026 10:35:08 +0200
Message-ID: <20261216083508.51959-14-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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

When the environment is reset with "env default -a" before booting,
the kernel device tree gets no /serial-number and keeps its all-zero
MAC addresses, so Linux reports "Using random MAC address".
misc_init_r() reads both values from the ATSHA204A into the environment
at startup, and the device tree fixups take them from there, so the
reset loses them.

Read the OTP again in ft_board_setup() and repeat these fixups, through
a new weak hook in the shared P1/P2 RDB code next to
p1_p2_rdb_pc_fix_fdt_model(). As in misc_init_r(), a valid MAC address
or a 16-character serial# already in the environment is kept. An
EVT_FT_FIXUP spy would not be called: without OFNODE_MULTI_TREE, which
Turris 1.x does not enable, image_setup_libfdt() sends that event only
for the control device tree.

Tested on CZ.NIC Turris 1.1 with the NOR and the SD card build after
"env default -a".

Fixes: f41582035cf7 ("powerpc: Add support for CZ.NIC Turris 1.x routers")
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
Cc: Marek Mojík <marek.mojik@nic.cz>
Cc: Marek Behún <kabel@kernel.org>
Cc: Priyanka Jain <priyanka.jain@nxp.com>
---
(no changes since v1)
---
 board/CZ.NIC/turris_1x/turris_1x.c    | 20 ++++++++++++++++++++
 board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c |  3 +++
 2 files changed, 23 insertions(+)

diff --git a/board/CZ.NIC/turris_1x/turris_1x.c b/board/CZ.NIC/turris_1x/turris_1x.c
index 32535ed6ee0..8173e021f11 100644
--- a/board/CZ.NIC/turris_1x/turris_1x.c
+++ b/board/CZ.NIC/turris_1x/turris_1x.c
@@ -315,6 +315,26 @@ int misc_init_r(void)
 	return 0;
 }
 
+/*
+ * The generic fixups copy the MAC addresses and the serial number from the
+ * environment into the kernel device tree. misc_init_r() puts them there, but
+ * if the environment is reset before booting, e.g. by "env default -a", they
+ * are gone. Read them from the OTP again and repeat these fixups. Valid MAC
+ * addresses and a 16-character serial# set in the environment are kept.
+ */
+void p1_p2_rdb_pc_fix_fdt_env(void *blob)
+{
+	int ret;
+
+	ret = turris_atsha_otp_init_mac_addresses(0);
+	if (ret)
+		printf("Cannot read MAC addresses from OTP: %d\n", ret);
+	turris_atsha_otp_init_serial_number();
+
+	fdt_fixup_ethernet(blob);
+	fdt_root(blob);
+}
+
 /* This comes from ../../nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c */
 extern int checkboard_p1_p2(void);
 
diff --git a/board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c b/board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c
index 57c355068db..647135e8ec3 100644
--- a/board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c
+++ b/board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c
@@ -371,6 +371,8 @@ int board_early_init_r(void)
 
 __weak void p1_p2_rdb_pc_fix_fdt_model(void *blob) {}
 
+__weak void p1_p2_rdb_pc_fix_fdt_env(void *blob) {}
+
 #if defined(CONFIG_OF_BOARD_SETUP) || defined(CONFIG_OF_BOARD_FIXUP)
 static void fix_max6370_watchdog(void *blob)
 {
@@ -416,6 +418,7 @@ int ft_board_setup(void *blob, struct bd_info *bd)
 
 	p1_p2_rdb_pc_fix_fdt_model(blob);
 	fix_max6370_watchdog(blob);
+	p1_p2_rdb_pc_fix_fdt_env(blob);
 
 #if defined(CONFIG_HAS_FSL_DR_USB)
 	fsl_fdt_fixup_dr_usb(blob, bd);
-- 
2.54.0 (Apple Git-157)

