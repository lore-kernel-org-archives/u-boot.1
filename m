Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6274A606A32D
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K3V4PQVX;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=FlAIqEyZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3132C40705;
	Sat, 26 Dec 2026 10:35:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eb29k5KufWDg; Sat, 26 Dec 2026 10:35:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5F08B40654
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798281336;
	b=E30TuMt8uYDFLeiOtPgvDn81irncU4gf0gBQJcV9nkkEmtpdNIWi4eYZVb2u06TqngjA
	 W6ZEMKvnbfkl02ufruKrakrDt6rsOdEQXucIA1DCFfvplbEc4ew844t+j6t8SjEuNhOaP
	 JL5gZT60YbfmiE0WLgyC26vbHzA6Fyu4Drr6mq+rp8RmcQQ8ADDIFvhnw4WnQNobBcNFy
	 hXdO7VW7dNM+plqZ0iwpZ907CjO4Qktpo9UoCA9/YPj32qKsaaa2m3ce88oQTy2n5JrW7
	 Dy8VMzyO3xpm0ejZH3J9uP/Uffl9OX1AkAwLDL2vGh+DoLa/c868bk36st2YpCGDxzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281336;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=iQJsIQBbGAICu5JZDF/irFkW5RZ3u05tMCJiGDeGrNQ=;
	b=qCgvPjOxLHFVo+yL02LyVDAkAmnyHI7AbA64oKV3y5nNoVBUroJJO2Zjte14TPY9LZIP
	 e3jHDuKSZk5SomeA3rf2zyHhr9dHac3vTluX0ekTXr6HZwgcC4xqcXurjyu2vLEkpmNpg
	 QxuOa39wNXjKV/UQwSzOhvnUe/v7oBieIEo1rGdEodRcnOjCQ1T90tzECLVDi7TK/soG/
	 kiKsZP/ON1yrYMHN9hHb/ggGn7GpR4Jvvc8o7S/n6elRDLE7fxE/rvSvFWy7uezRmh0tM
	 DCHEz1hQZ7jg0oddGclRpZyGwAHoqKzKl3pQ9E2YNY4qdcjBz6mHdl9T/9yttvr5KeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798281336;
	bh=iQJsIQBbGAICu5JZDF/irFkW5RZ3u05tMCJiGDeGrNQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K3V4PQVXAGeP97WOVJVIIb/8qa33VU/P5Zh63Ys8zIJvIzNS6V197uvlswYBux9OX
	 DuoIeX3aPHvrqLo0ZpeD8HstWRE33uz30V+xP1lTz1Xs2gmeR4Kg5bKZrOgIF6vh4o
	 mTE4sqTsMoDGjj0CvESZSMD8cGQN+2d29SOGrp0S7J9lz0ewjB4TdCDeqD/0ckkgTL
	 Sf3f+L3kMZLPcLAvMSkDqb5CZtLkO7RENuBwzSoGyuPx4eJGzd6/vRQqucDxppPUCu
	 isgh7uciv7wPIOgWvEJnhUZXSzV8/uvwil2q6C6AGPEvQLiN1eaiMJDpNrA9vxPHx6
	 TAJLocWlwlioA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F08B40654;
	Sat, 26 Dec 2026 10:35:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C36B42F5
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B4EB280D07
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o_FyPUPJ4Y8P for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:35:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D7B10809CA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=FlAIqEyZ
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D7B10809CA
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:31 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=FlAIqEyZHw1Tktvk/W3+IYs0au0coAIwz+E8bqybGBr/G43Bls+6WPxQCxj7coO7Orqc61w+hOOSjLmYSKtT3mk4UbBI9OGZXrDUuloDEuZo1Xftpde2Roh8nt8I1ZEH29g6TGpKUkWdq6yga+B3tsAwEeHlfCU71QQ6iyk6I6A=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=iQJsIQBbGAICu5JZDF/irFkW5RZ3u05tMCJiGDeGrNQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798281305275199.87443947394024; 
 Sat, 26 Dec 2026 02:35:05 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Sat, 26 Dec 2026 18:33:18 +0800
Subject: [PATCH v2 5/7] riscv: spacemit: k3: Read serial number from TLV EEPROM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-k3-fastboot-v2-5-9e0ea0249e6a@pigmoral.tech>
References: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
In-Reply-To: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without a device serial number, fastboot still works with a single board
connected, but fastboot devices reports "????????????".

Read the board serial number from the ONIE TLV EEPROM so USB gadget and
fastboot report the actual serial number in both SPL and U-Boot proper.
This also allows selecting a specific board with fastboot -s when
multiple devices are connected.

Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 board/spacemit/k3/board.c | 11 +++++++++++
 board/spacemit/k3/spl.c   | 27 +++++++++++++++++++++------
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/board/spacemit/k3/board.c b/board/spacemit/k3/board.c
index 6fd7414f67a..59fc017cbb4 100644
--- a/board/spacemit/k3/board.c
+++ b/board/spacemit/k3/board.c
@@ -6,12 +6,23 @@
 #include <asm/io.h>
 #include <dm.h>
 #include <event.h>
+#include <init.h>
 #include <linux/bitops.h>
 
 #define PHY_PU_SEL			0x40
 #define  PHY_PU_SEL_CFG_STATUS		BIT(9)
 #define  PHY_PU_SEL_OVRD_STATUS		BIT(10)
 
+static int settings_r(void)
+{
+	if (IS_ENABLED(CONFIG_CMD_TLV_EEPROM))
+		serial_read_from_eeprom(0);
+
+	return 0;
+}
+
+EVENT_SPY_SIMPLE(EVT_SETTINGS_R, settings_r);
+
 /*
  * Port A requires USB3 PHY configuration even for USB2 operation. Provide
  * temporary initialization for fastboot until a USB3 PHY driver is available.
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

