Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E23F606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 05:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MhMMOO08;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=kQHUEabw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DFF0782057;
	Wed, 16 Dec 2026 05:11:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7gefZItyTLoW; Wed, 16 Dec 2026 05:11:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2B1B28208A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797397871;
	b=H6vT6tmKzApxqMLUyhUbhhnWBkZEI8NM5mark9sO59sjAGo3mYXRrnC8wE7G5V9eZZ2g
	 WX7jSq2am7QffuCV3AZXzQqb9Zenzbd5PzNub4VpOeMq56saMXOApTpVPaFI0PbCRnZXq
	 qeR384oUuKycI7m5NzSuIX0xkbYn30qcHzE4lBuu7yxgel3ARsNGLhXuHQoyJMRtYm1Ow
	 kblb63dHaQ2KLohaKWT2v0La6n55Zshe39MA45v/jOgiO+zRmsELqrCU/HQJYFXQrFfpu
	 UQ5alqJXyFrtktyaGd7zBVycwAB6W6pksqs2KOXA2BPYGh0Le9LT8Z8c3LdD8JhwQew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797397871;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PAvlLavrGkKJ0skZXb1mPaDfvOqJkd2oOU07LSdTgeU=;
	b=c6fMwN9Y57NelbafwAqbofxOOLkpOA3c/1iw5R/DyAEx+tqxfN+ztufm7OAOP6NgZgYu
	 MWSXvRanWHug30aOvWa39tnKstZcc/GooRI+ZkFeIy0hyUld1pwV7xW8aXdrfy4EfzX7q
	 EnyWK6QPZ+ODPLGWngQqLpYLdc1YqITFrx7s+oF65o2DhXzamW5Kg4Tk1KOmfMjmAH52Z
	 2QK9XKIDPm1BoYUKrVFY3z9AOGgBF/ENEvByiLIq8AzxXzC7J+UY1d07GEb/IX7EqtoAi
	 UE6g3OMP8C2pHJfdiN/8ICG9oJw9/DigLzEy0mLyiOUpTTvuPhoa1bb3n3LTMzV8akQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797397871;
	bh=PAvlLavrGkKJ0skZXb1mPaDfvOqJkd2oOU07LSdTgeU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MhMMOO08ABObyiHyyNqvxUiJC2hWYiyz4fn6pFSoT4QKpjTY6fgfcKzHUnU7ccZBw
	 UwM/2tKeMEKSUqYL2dtLY45ZlzzWd2iWRQwoSKjRYEof6BeZUd4lFIioYivbSeEYs6
	 NkhZgG7T9CbBFJCfXcJ3YSu9uRfEOudBgZtTsREhHFIeGJ21A+QjpaRs8SJlrg4vAe
	 +gaXH3SaENAmOq4ytR241ndjVVHLVOgUuxOU+s0HsO0fXnkA4L6hHcBn0NeohA6qZr
	 5lNRMtjccn9MEzrN9+m/JH+gN8LAM3Fz4BBLaeBMtaCl07e3XJex1rDmrq+8cjV9Dk
	 kIi3nh3RtnuuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B1B28208A;
	Wed, 16 Dec 2026 05:11:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 72EAEF3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 648C060B1C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m9yOUVT-gW-G for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 05:11:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1405A60B18
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=kQHUEabw
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1405A60B18
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:07 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=kQHUEabwhT25cKAihyNC1tp46Qp2EefsKqqH/w4J2u/9GyWQlu6KI/8U3vKnUWC4txfd0iJGF//LeZx/fb6Qu0ao+JNZ7mQCk2ahxAR0/IdT1G909pZ6b8xmNUyngxaCa24N5TU5CQ3OPp0zJ5QjoUVNUwhB8bGr4BH7xzVqSoM=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=PAvlLavrGkKJ0skZXb1mPaDfvOqJkd2oOU07LSdTgeU=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179739784872041.089100007485854; 
 Tue, 15 Dec 2026 21:10:48 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 13:09:38 +0800
Subject: [PATCH 5/6] riscv: spacemit: k3: Read serial number from TLV
 EEPROM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-k3-fastboot-v1-5-52556f105a5f@pigmoral.tech>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
In-Reply-To: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3448;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=GGCNHCGFpxBnpDTTfw/YI1PJr7AYIWOlUtCJaJkDshI=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVZOUOlPQlfImdENTT2BxpFChY4HvW6w+D1azA7rZZU
 76e3/Gxo5SFQYyLQVZMkYXLX/yftQ7PtyMCrfdh5rAygQxh4OIUgIl8cWL4wxv8avfTCTZHJv36
 orFa5urkR7l8PV+Usq5lXApRLHjRtoKR4dWyPSlOH9Ibc/kY6+R0j8tr28004vr9rLoicpK53Lo
 IdgA=
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the board serial number from the ONIE TLV EEPROM so USB gadget and
fastboot report a valid device serial number in both SPL and U-Boot
proper.

Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 board/spacemit/k3/Makefile |  6 +++++-
 board/spacemit/k3/board.c  | 17 +++++++++++++++++
 board/spacemit/k3/spl.c    | 27 +++++++++++++++++++++------
 3 files changed, 43 insertions(+), 7 deletions(-)

diff --git a/board/spacemit/k3/Makefile b/board/spacemit/k3/Makefile
index 67f30a40e6c..f0345d11290 100644
--- a/board/spacemit/k3/Makefile
+++ b/board/spacemit/k3/Makefile
@@ -2,4 +2,8 @@
 #
 # Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
 
-obj-$(CONFIG_SPL_BUILD) += spl.o
+ifdef CONFIG_SPL_BUILD
+obj-y += spl.o
+else
+obj-y += board.o
+endif
diff --git a/board/spacemit/k3/board.c b/board/spacemit/k3/board.c
new file mode 100644
index 00000000000..d9073926133
--- /dev/null
+++ b/board/spacemit/k3/board.c
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
+ */
+
+#include <event.h>
+#include <init.h>
+
+static int settings_r(void)
+{
+	if (IS_ENABLED(CONFIG_CMD_TLV_EEPROM))
+		serial_read_from_eeprom(0);
+
+	return 0;
+}
+
+EVENT_SPY_SIMPLE(EVT_SETTINGS_R, settings_r);
diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
index 1022a39a8ea..236ac162d72 100644
--- a/board/spacemit/k3/spl.c
+++ b/board/spacemit/k3/spl.c
@@ -12,6 +12,7 @@
 #include <dm/uclass.h>
 #include <errno.h>
 #include <fdt_support.h>
+#include <g_dnl.h>
 #include <linux/bitops.h>
 #include <linux/string.h>
 #include <soc/spacemit/k3-ddr.h>
@@ -41,7 +42,7 @@ void spl_perform_board_fixups(struct spl_image_info *spl_image)
 		fdt_fixup_memory(spl_image->fdt_addr, gd->ram_base, gd->ram_size);
 }
 
-static int read_ddr_part_number(char *part, size_t part_size)
+static int read_tlv_string(u8 type, char *buf, size_t size)
 {
 	struct tlvinfo_header *header;
 	u8 contents[TLV_INFO_MAX_LEN];
@@ -62,12 +63,12 @@ static int read_ddr_part_number(char *part, size_t part_size)
 		if (entry->type == TLV_CODE_CRC_32)
 			break;
 
-		if (entry->type == K3_TLV_CODE_DDR_PART_NUMBER) {
-			if (!entry->length || entry->length >= part_size)
+		if (entry->type == type) {
+			if (!entry->length || entry->length >= size)
 				return -EINVAL;
 
-			memcpy(part, entry->value, entry->length);
-			part[entry->length] = '\0';
+			memcpy(buf, entry->value, entry->length);
+			buf[entry->length] = '\0';
 
 			return 0;
 		}
@@ -92,7 +93,8 @@ static int setup_ddr_plat(void)
 
 	plat = dev_get_plat(dev);
 
-	if (read_ddr_part_number(plat->part_number, sizeof(plat->part_number)))
+	if (read_tlv_string(K3_TLV_CODE_DDR_PART_NUMBER, plat->part_number,
+			    sizeof(plat->part_number)))
 		plat->part_number[0] = '\0';
 
 	return 0;
@@ -117,10 +119,23 @@ int spl_board_init_f(void)
 	return 0;
 }
 
+static void setup_usb_serialno(void)
+{
+	char serialno[33]; /* 32 chars max plus '\0' */
+
+	if (!CONFIG_IS_ENABLED(USB_GADGET))
+		return;
+
+	if (!read_tlv_string(TLV_CODE_SERIAL_NUMBER, serialno, sizeof(serialno)))
+		g_dnl_set_serialnumber(serialno);
+}
+
 void spl_board_init(void)
 {
 	/* Initialize Zicbom block size for SPL cache maintenance */
 	enable_caches();
+
+	setup_usb_serialno();
 }
 
 u32 spl_boot_device(void)

-- 
2.56.1

