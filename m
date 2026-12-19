Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209EB606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 04:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W9JWnb7b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RL6LoTvq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B9FD606F1;
	Sat, 19 Dec 2026 04:32:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CDG_CUKn1vgB; Sat, 19 Dec 2026 04:32:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54543606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797654734;
	b=RXzB/NpMuUW/6deN5cnNS56mMgl6Z7OH7fKdJUC8P2p5/O1yQg9/B60A9oU5UVTSDx3+
	 8o5r7yRglZnHbEc5MdOwwzOAkcpOXoIGnKt5QCF53kiiV4SN+rDNpVY+5P4RPIR1sytv8
	 clcUnI4q9HzNZAttWeRRtSjZximCPH+gqE+61kbYwS236Jimxph8zArg6e5OqudIRZWwL
	 jQCsf9ZACbSvnkf9+Ctdtyajz4wtUrmMcGvQIHmVAI1iE9YRy4ys2J5qD48t4uhGwJulR
	 JaHUcyIf3aJy0QdYfKIFAo8MkI2ZCyWvWYs/qOidt0mViOcyvwRmPphRV0jiRMv5FqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797654734;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PmyQCDJXwHK/QwRsayymlDCz8Uv6SSpl/T16djIgAIs=;
	b=U/90xzE0ttab2ad0yDP649o7jHVX9hwmMTd1MeOWax1QwHv2QLMeepTeh1xZZarSAzaC
	 0W0v7AhZX0LOxbGlHcSi+vCmXNxMvD28BZuAOCWb7wY7QjW6stzpgNc483rhByZlP6gY4
	 pkReY1sfZE81EZsmMOc0VbR3IGe1gtMoMpZl/xEgWZXORaoxNlX9VQlwiADMtHgUcihkg
	 D6fqfeJ8nkBj3ikB+lODXMa7kEnRPB9GKsbCWb7OtURqNx6YuM9Fadd9/ykiQeeptDwha
	 uxisZ8mA8uLSocIVD0dgix+KAsTnNx+NcZ+LFFXOx9OaMisWBtCa0j9YdbjEOY2NlLQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797654734;
	bh=PmyQCDJXwHK/QwRsayymlDCz8Uv6SSpl/T16djIgAIs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=W9JWnb7bDtxJo0LcYQ5UgkpP6ld/KIKUzsAQSUSoBOxYLaXEy4489vIk/fkyZy1L2
	 Zc/ke6DR0h/Qoj4xUNnuqGDF7pZK6atoQLORa3ud6acBZDeYvoN6MBTLFAgd5vEKuY
	 sL06jrS1LVxl6xqtl1hyBFn5K+5HnTGByg6Ja9drlKwpiPBh3hbsAPnu6BUXBggmUt
	 oxHwzaSahZS6jKzjQwGOMGiPM3Z0BFnh+8JiejcRoqzHmkNFA/FNTTBJRHJHMcjGz7
	 oSQ7giRqlHNc6Nb4nq7+IPlBFI4NoZpD5eRFmQoK3a7ipMgsYCM3wMs/rjvFOOwfdr
	 h+da5H/V3yf4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54543606A3;
	Sat, 19 Dec 2026 04:32:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 07BA0364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:32:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ED96740070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:32:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oXxO-w4ltEee for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 04:32:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 01A3640082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f2a; helo=mail-qv1-xf2a.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RL6LoTvq
Received: from mail-qv1-xf2a.google.com (mail-qv1-xf2a.google.com
 [IPv6:2607:f8b0:4864:20::f2a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 01A3640082
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:32:11 +0000 (UTC)
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-92446832f5cso21644396d6.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 20:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797654730; x=1798259530;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PmyQCDJXwHK/QwRsayymlDCz8Uv6SSpl/T16djIgAIs=;
 b=RL6LoTvqEuLDJY+BTvXiCDoFG9dL65uhqxpFLyn5YKIH93iQRf7wQgLzvatD2CjdLt
 XJgySOT7LiC9yVgGZOSQSblGgpabdTKReTqdfOeG5j6SkoEgBMb8boMWk+hnT/JRxmsD
 1JbHVzn3na0S9IGgHPDc982Uff743wDcwMe9qGS7/SIvt1NIqjHM0QbxNoA4kn82cEOK
 Cdefi1CXhrEARgC8aAWZmUckc67u4BDH+w9OzN2MAYZobbWVpPXUXScecdM69k5nRSDC
 kGLPnJrz0cQWCWzDERGswtiThcCFE1WCVO7kLs0IjE35MiYg46hpfwUlwhlG0LBTxcDa
 movg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797654730; x=1798259530;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PmyQCDJXwHK/QwRsayymlDCz8Uv6SSpl/T16djIgAIs=;
 b=s6ouy823QrQmlLDWUeS0HrzYU1F8EFzRQoOnmHHLZ8Cjg2ofG/5Loy0FluPLlUDOky
 vUBMPFRgM6R/U12ts54uF2iLQO0AZ0hXNZejIjByhnXg4UbLuHsKNn+mREl0uRnTuMhm
 oVkB3OE/QPjMl6UnXsl5dgw9OxsuXm1nHb3PtX9zZDcm8vwIYrWrURJqF46HhmRiVNRA
 CovVpgQnoh0qjz+RZZ+Dw288ZUn2aiDP/8kk6L9ous5TC6rxouoI+ObaqN9Uj4ZByXUg
 Mm3qkVLB6Lm0S7MgyELg2mskBWCPpZIHPtED3WYA0iayjET0BJqtWCO/zM6MIhTsubJ9
 dk3Q==
X-Gm-Message-State: AB4q+uFGqwCfgIAruyv6wvPmOjMncn+nqOl+xnYFnwyL/ePdJyvzqXpP
 abDFrAjzDEV2ce2U7UVxS2Nt3cj63whWQZcOnw8fpH8c18NPHaPlQ88cCe8JGT112Mhx3Q==
X-Gm-Gg: AZFdTZdsHjRl9W2pfsmZar7+ZfdQ8HkXkYC/pbCSfLKgiJT99YWuIL/CuowTddRWT5Q
 RX0ca65UrTdF7AQzdy+WH3IiWY7BS3jNiAdNRE0UZha4Cpbh23kwQi/ZTykCoJPjP2V914qFOWB
 ifaQVRvsgpS34V+XNHxW3GblGWQhmfdRnDzpIe0iTW99Q8tbG3X+wNnThFsWDX1fh6lzGutUIy+
 56ncSa9DCSqN/FfTyPZrz3i3FTFctueo4mwwZO5bjLGmpIuRUtkz/w3Reze+GitGeS8IfqwpQBY
 +gI/NnEg3eRGbvZrsPSruH04j7kE0HCB7XUbECZEwkqc5veqf5A+ef4qpkvidpqOeBYySSO1JnU
 DuaBF2liXwVvSsAMsbG5YRJ683F6yzYwpSI/bsClxjcoHrO1gdjxdWb9Z5Hs3QbQEkEiMg54uF+
 tJgAmpMLDUrlMoZs9jwGqvDLVmCFHdEX7pdZnEIACiMchdYeYqgxdAszxrjkbaofqasYg5n19P6
 jhTYD+YAtVDq/fCbYALvdVvlNCKdKbDENT1UTdgVB7HnulkkIB6IGcFN9rdEGntSPhicPc0Co5g
 YgCMy4IgmfKomi9WS5/DTwrjapA0nMgvOU6TKBJYyPG/6Jh25HbPzjssZJnJVtd+ZFIv8TUUEcG
 NvIF+vJQF0i1+6Jff4gwXdnmJg4FuvZAse10com4vjVnupmWVhaQK+6IKvKzbw/eDZIBSwEYj5z
 OKGYQ/H7pQ9u8q+qRbT+altgaTkIxNIDgGBuuWBFdOpkQQqEevjwbeTMtxqA==
X-Received: by 2002:a05:6214:2e48:b0:923:f05d:8e00 with SMTP id
 6a1803df08f44-9246eb95b16mr11835426d6.20.1797654730516; 
 Fri, 18 Dec 2026 20:32:10 -0800 (PST)
Received: from MacBookPro14-2 (ool-944bab15.dyn.optonline.net. [148.75.171.21])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef15f97sm4519126d6.13.2026.12.18.20.32.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 20:32:10 -0800 (PST)
From: Shi Liang <dolphine1209@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut+usb@mailbox.org,
	trini@konsulko.com
Subject: [PATCH v2] usb: storage: support USB drives above 2 TiB
Date: Fri, 18 Dec 2026 23:32:05 -0500
Message-ID: <20261219043206.4129142-1-dolphine1209@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USB_DRIVES,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

READ CAPACITY(10), READ(10) and WRITE(10) use 32-bit LBAs. With
512-byte logical blocks, these commands cannot address the part of
a USB disk beyond 2 TiB.

Issue READ CAPACITY(16) when READ CAPACITY(10) returns 0xffffffff.
Reject a disk if its capacity cannot be read or its block count does
not fit in lbaint_t. This also avoids reporting a fictitious floppy
geometry when READ CAPACITY(10) fails.

Use READ(16) and WRITE(16) for transfers that start above or cross
the 32-bit LBA boundary. Keep the 10-byte commands for transfers
that fit, including those on large disks. Restrict 16-byte commands
to bulk-only devices that can accept them.

Tested in QEMU with a 2200 GiB USB disk on ARM64. Verified reads and
writes above the 32-bit LBA limit and across it, including host
readback. On ARM with CONFIG_SYS_64BIT_LBA disabled, verified I/O on
a 64 MiB disk and rejection of the 2200 GiB disk.

Signed-off-by: Shi Liang <dolphine1209@gmail.com>
---
Changes in v2:
Changes in v2:
- Remove CONFIG_SYS_64BIT_LBA guards to simplify the code and improve readability. Validate capacity against lbaint_t at runtime.
- Remove redundant LBA range checks in usb_read_10() and usb_write_10().
- Drop the legacy floppy geometry fallback on READ CAPACITY(10) failure.

 common/usb_storage.c | 145 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 123 insertions(+), 22 deletions(-)

diff --git a/common/usb_storage.c b/common/usb_storage.c
index ac331f1c1b0..6c8e65373c6 100644
--- a/common/usb_storage.c
+++ b/common/usb_storage.c
@@ -59,7 +59,7 @@
 static const unsigned char us_direction[256/8] = {
 	0x28, 0x81, 0x14, 0x14, 0x20, 0x01, 0x90, 0x77,
 	0x0C, 0x20, 0x00, 0x04, 0x00, 0x00, 0x00, 0x00,
-	0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x01,
+	0x00, 0x01, 0x00, 0x40, 0x00, 0x01, 0x00, 0x01,
 	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
 };
 #define US_DIRECTION(x) ((us_direction[x>>3] >> (x & 7)) & 1)
@@ -1079,8 +1079,33 @@ static int usb_read_capacity(struct scsi_cmd *srb, struct us_data *ss)
 	return -1;
 }
 
+static int usb_read_capacity_16(struct scsi_cmd *srb, struct us_data *ss)
+{
+	int retry = 3;
+
+	if (ss->cmd12 || ss->protocol != US_PR_BULK)
+		return -1;
+
+	do {
+		memset(srb->cmd, 0, sizeof(srb->cmd));
+		memset(srb->pdata, 0, 32);
+
+		srb->cmd[0] = 0x9e;
+		srb->cmd[1] = 0x10;
+		srb->cmd[13] = 32;
+
+		srb->datalen = 32;
+		srb->cmdlen = 16;
+
+		if (ss->transport(srb, ss) == USB_STOR_TRANSPORT_GOOD)
+			return 0;
+	} while (retry--);
+
+	return -1;
+}
+
 static int usb_read_10(struct scsi_cmd *srb, struct us_data *ss,
-		       unsigned long start, unsigned short blocks)
+		       lbaint_t start, unsigned short blocks)
 {
 	memset(&srb->cmd[0], 0, 12);
 	srb->cmd[0] = SCSI_READ10;
@@ -1092,12 +1117,12 @@ static int usb_read_10(struct scsi_cmd *srb, struct us_data *ss,
 	srb->cmd[7] = ((unsigned char) (blocks >> 8)) & 0xff;
 	srb->cmd[8] = (unsigned char) blocks & 0xff;
 	srb->cmdlen = ss->cmd12 ? 12 : 10;
-	debug("read10: start %lx blocks %x\n", start, blocks);
+	debug("read10: start " LBAF " blocks %x\n", start, blocks);
 	return ss->transport(srb, ss);
 }
 
 static int usb_write_10(struct scsi_cmd *srb, struct us_data *ss,
-			unsigned long start, unsigned short blocks)
+			lbaint_t start, unsigned short blocks)
 {
 	memset(&srb->cmd[0], 0, 12);
 	srb->cmd[0] = SCSI_WRITE10;
@@ -1109,10 +1134,68 @@ static int usb_write_10(struct scsi_cmd *srb, struct us_data *ss,
 	srb->cmd[7] = ((unsigned char) (blocks >> 8)) & 0xff;
 	srb->cmd[8] = (unsigned char) blocks & 0xff;
 	srb->cmdlen = ss->cmd12 ? 12 : 10;
-	debug("write10: start %lx blocks %x\n", start, blocks);
+	debug("write10: start " LBAF " blocks %x\n", start, blocks);
 	return ss->transport(srb, ss);
 }
 
+static int usb_rw_16(struct scsi_cmd *srb, struct us_data *ss,
+		     lbaint_t start, unsigned short blocks, bool write)
+{
+	u64 lba = (u64)start;
+	int i;
+
+	if (ss->cmd12 || ss->protocol != US_PR_BULK)
+		return USB_STOR_TRANSPORT_FAILED;
+
+	memset(srb->cmd, 0, sizeof(srb->cmd));
+
+	/* READ(16) = 0x88, WRITE(16) = 0x8a */
+	srb->cmd[0] = write ? 0x8a : 0x88;
+
+	/* 64-bit logical block address */
+	for (i = 0; i < 8; i++)
+		srb->cmd[2 + i] = (u8)(lba >> (56 - 8 * i));
+
+	/* 32-bit transfer length (currently limited to 16 bits by blocks) */
+	srb->cmd[10] = 0;
+	srb->cmd[11] = 0;
+	srb->cmd[12] = (u8)(blocks >> 8);
+	srb->cmd[13] = (u8)blocks;
+
+	srb->cmdlen = 16;
+
+	debug("rw16: start " LBAF " blocks %x write %d\n",
+	      start, blocks, write);
+
+	return ss->transport(srb, ss);
+}
+
+static int usb_read_blocks(struct scsi_cmd *srb, struct us_data *ss,
+			   lbaint_t start, unsigned short blocks)
+{
+	if (!blocks)
+		return USB_STOR_TRANSPORT_FAILED;
+
+	if ((u64)start > 0xffffffffULL ||
+	    (u64)(blocks - 1) > 0xffffffffULL - (u64)start)
+		return usb_rw_16(srb, ss, start, blocks, false);
+
+	return usb_read_10(srb, ss, start, blocks);
+}
+
+static int usb_write_blocks(struct scsi_cmd *srb, struct us_data *ss,
+			    lbaint_t start, unsigned short blocks)
+{
+	if (!blocks)
+		return USB_STOR_TRANSPORT_FAILED;
+
+	if ((u64)start > 0xffffffffULL ||
+	    (u64)(blocks - 1) > 0xffffffffULL - (u64)start)
+		return usb_rw_16(srb, ss, start, blocks, true);
+
+	return usb_write_10(srb, ss, start, blocks);
+}
+
 #ifdef CONFIG_USB_BIN_FIXUP
 /*
  * Some USB storage devices queried for SCSI identification data respond with
@@ -1195,7 +1278,7 @@ retry_it:
 			usb_show_progress();
 		srb->datalen = block_dev->blksz * smallblks;
 		srb->pdata = (unsigned char *)buf_addr;
-		if (usb_read_10(srb, ss, start, smallblks)) {
+		if (usb_read_blocks(srb, ss, start, smallblks)) {
 			debug("Read ERROR\n");
 			ss->flags &= ~USB_READY;
 			usb_request_sense(srb, ss);
@@ -1282,7 +1365,7 @@ retry_it:
 			usb_show_progress();
 		srb->datalen = block_dev->blksz * smallblks;
 		srb->pdata = (unsigned char *)buf_addr;
-		if (usb_write_10(srb, ss, start, smallblks)) {
+		if (usb_write_blocks(srb, ss, start, smallblks)) {
 			debug("Write ERROR\n");
 			ss->flags &= ~USB_READY;
 			usb_request_sense(srb, ss);
@@ -1439,9 +1522,10 @@ int usb_stor_get_info(struct usb_device *dev, struct us_data *ss,
 		      struct blk_desc *dev_desc)
 {
 	unsigned char perq, modi;
-	ALLOC_CACHE_ALIGN_BUFFER(u32, cap, 2);
+	ALLOC_CACHE_ALIGN_BUFFER(u32, cap, 8);
 	ALLOC_CACHE_ALIGN_BUFFER(u8, usb_stor_buf, 36);
-	u32 capacity, blksz;
+	u64 capacity;
+	u32 blksz;
 	struct scsi_cmd *pccb = &usb_ccb;
 
 	pccb->pdata = usb_stor_buf;
@@ -1492,26 +1576,43 @@ int usb_stor_get_info(struct usb_device *dev, struct us_data *ss,
 		return 0;
 	}
 	pccb->pdata = (unsigned char *)cap;
-	memset(pccb->pdata, 0, 8);
+	memset(pccb->pdata, 0, 32);
+
 	if (usb_read_capacity(pccb, ss) != 0) {
 		printf("READ_CAP ERROR\n");
 		ss->flags &= ~USB_READY;
-		cap[0] = 2880;
-		cap[1] = 0x200;
+		return 0;
 	}
-	debug("Read Capacity returns: 0x%08x, 0x%08x\n", cap[0], cap[1]);
-#if 0
-	if (cap[0] > (0x200000 * 10)) /* greater than 10 GByte */
-		cap[0] >>= 16;
 
-	cap[0] = cpu_to_be32(cap[0]);
-	cap[1] = cpu_to_be32(cap[1]);
-#endif
+	if (be32_to_cpu(cap[0]) == 0xffffffffU) {
+		debug("Large USB disk detected, trying READ CAPACITY(16)\n");
+
+		if (usb_read_capacity_16(pccb, ss) != 0) {
+			printf("READ_CAP16 ERROR\n");
+			ss->flags &= ~USB_READY;
+			return 0;
+		}
+
+		capacity = ((u64)be32_to_cpu(cap[0]) << 32) |
+					(u64)be32_to_cpu(cap[1]);
+
+		capacity += 1;
+		blksz = be32_to_cpu(cap[2]);
+
+	} else {
+		capacity = (u64)be32_to_cpu(cap[0]) + 1;
+		blksz = be32_to_cpu(cap[1]);
+	}
+
+	if (!capacity || !blksz ||
+	    (u64)(lbaint_t)capacity != capacity) {
+		printf("Invalid or unsupported USB capacity\n");
+		return 0;
+	}
 
-	capacity = be32_to_cpu(cap[0]) + 1;
-	blksz = be32_to_cpu(cap[1]);
+	debug("USB capacity: %llu blocks, block size: %u bytes\n",
+	      (unsigned long long)capacity, blksz);
 
-	debug("Capacity = 0x%08x, blocksz = 0x%08x\n", capacity, blksz);
 	dev_desc->lba = capacity;
 	dev_desc->blksz = blksz;
 	dev_desc->log2blksz = LOG2(dev_desc->blksz);
-- 
2.53.0

