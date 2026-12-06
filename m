Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EFC606A334
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 09:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vcqgR20f;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mN1ZSns2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9305381095;
	Sun,  6 Dec 2026 09:35:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FiWY25l4FGwz; Sun,  6 Dec 2026 09:35:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C76F381096
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796549735;
	b=dul2HbzbboLyzjbVGYNhwP5/8iRJe4OwYB1AjJxA17lLouj5CJuKC6gJlUVWsB5FBnBt
	 WuqMTE8UpoI8c5WuDcUs3243mm+g2Id9oATyu4MxD2Smu0dgtZfRFVrfom2kShsXtuimM
	 MWdasgdCmEqcbGIQh1os1p6OPONWaLihG28wqVvGoHcK7FE2kkkivSlgvFdWFI1cCphBs
	 l/LGUsnUWwPCy9gvLoKNVoGERm+AmiF75WA0bQHikVIbHjeTB8SokXdnFJIYOTTih30DO
	 bYcnGRBZhe9gZCj2mpSkgGEI61iXewwPZFOn0iQ3ZVFMKcu3bKN+xL504LnEdM2bc4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796549735;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bPwNVfvtoCWcWpiO8dx9r18ZyU940FYuvut6lXEEAas=;
	b=OlEi6f+5ERxtqGDfa4Q7eJzRDTvyd242Hg64nmpI77FNXiF4eEiATCBPj5MuvpEox3Pc
	 DAD4m29b+J1MuRHNRdoh5van6JsFPdkOFSU2+gVhsD8G3BK9UxllwKQ+OmTMAFyFyI6Hi
	 juQ304UdRrqf8BhCmsDCTvW4bfQTQIhVVMM2YQhV6SZbgyG5Kw7oPVkXmRSYIClWafkIq
	 6yMou/iGIkadKrE8gUAiGsFdeM3dimK4KJISWLXGDhfEdsEJuOsDjVPgVl/ODJ4ukJZ5N
	 LzLtsr7QXhdmSlNmufZKnTuMBviapXrAMMOUF8j4Jjwyv2QXa53wk7yN6O+kpupRqDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796549734;
	bh=bPwNVfvtoCWcWpiO8dx9r18ZyU940FYuvut6lXEEAas=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vcqgR20fRqyBbooGHppoDKQfRjUCzcrhU5XqnFfN9sTT+W/brNJuMvi5na1x8h/kY
	 LBHp7941CN7GMXvXoXWWF2KyXcU1HeHGeaVpVwCIjqdSSUW96dp+lUUrjxgbV2LjIw
	 qFHxB+x0RM0AABxge8ZW10zmXhkNxznbqWZZpouu31AjKlP0JRV8oOgvlsofomdTui
	 Dhn1rKJLuwEd8seTRmQt6sNM+NodvIMpPcVaXd2qZtQ3Z0F48jL4ZC1wo6RA+qwM1i
	 1Wgh60bZV+Q3m/UjV4CybFJUSvV3vUdzHYj7ZajKI+04nSKHm2o9ckblld1o0bl+st
	 jLsa/YbviNrdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C76F381096;
	Sun,  6 Dec 2026 09:35:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 64BF02C7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 09:35:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 426E94066C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 09:35:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id negmy59q9Tpm for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 09:35:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 88A9F405C9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mN1ZSns2
Received: from mail-pg1-x52b.google.com (mail-pg1-x52b.google.com
 [IPv6:2607:f8b0:4864:20::52b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 88A9F405C9
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 09:35:32 +0000 (UTC)
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cdece95eca4so1001235a12.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 01:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796549731; x=1797154531;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bPwNVfvtoCWcWpiO8dx9r18ZyU940FYuvut6lXEEAas=;
 b=mN1ZSns2UvD79MZb50H2fpI+LgoJWhrV24uePu66FnU81yYB7MPJHL3ZC63wLeD9AS
 EzQ4kKG2Ojb6gkzhwtl2K+u+KBAi5x7MYdaTVXDUinjaPZ5AQ4OtpDsjL0t3ipSRxeTz
 /+FqPIBWg89GsY7RZv08xwMcrmvduYFxXKJrUCqd+XJDndvet829B+x3PMdz9ht+rHs6
 rXuTk0PPRmthbzg3/PT3P9UAOeyQjD9u5y//VYszu2AYKG9FAdwscga29Clt0WGoX4OZ
 EVoeh0sSpsJTRJQFjQs8cHBWeHqBIlPjHwKQzju18EayizpfN1u+o3YjiC4PU06Zj4AG
 R3ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796549731; x=1797154531;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bPwNVfvtoCWcWpiO8dx9r18ZyU940FYuvut6lXEEAas=;
 b=krvxB6xsrX3SnxfNSOZX0e9sU7ZrCEXn+zhzk49pFQxUsjuuRVh3wWPaIMYG1VnQ1M
 le4ul7QaJzkMsNlwvdxJHrGiBaHNGRMNOFZSLhswmq76G1P/LEoYEcP4Xn1q32ZvFG7/
 Dn163RfW2TAf7kKSUWoUX/kYo8DXk9AHjCF6kWCQMvaDvR0azfv7mP1ydi2g9Dc83mRZ
 V/YZVGJRH/H7MnfM3A/PFzgyqisqvWOXGjROQBOK5jUNXDniOQcwRRA5ezniDXQjZ887
 t6P+bk2TbCeMkhIuVKFgwg+nT7gXEWZdQKx16kyxbJbCS0bD0TSITruDq8J1TmA6vBf4
 wfTA==
X-Gm-Message-State: AB4q+uHNH3fqkWPH3Ik3Cpl8cFGASJv3OcRyqEr4chQK9fOTlQjfd62S
 tjovu6dFKeMy4PjKhYBw0Au6RhAhXjRQQGULVn58tR6SOFtrNaZMwKoUDi2Of4RJ
X-Gm-Gg: AZFdTZdFyTPeSPj3K8/PPzLm3JAVycS1YO7j2X8D3vBPsGCIMgRT9mspqBsrvY9Ljfn
 VLU4AJMyY3DfD45tvG/qRTtxWhSM/Ev/Arel26MjPn9CnEQCRpqiWlm1tUepsxXQFSBiyCV7Hrn
 6J9oa4g1OAMwsk9sd8oMtU8JIaeJBtc2XtrlhCaqIgiPZZQLuodQxsztgsLKD5JTKSvR9NGT4zm
 +bLPzGDlCHFeuubg7zi8OB0qtElKkuhwVSSLqwfT01quqoc5SRicR6CLgdtOF5B18Mv/VAfoAzO
 ATKE4/tgEEx10HlXE4dlDH6HAHpMVP3sqXgJPvX9FqFl6T/rOCuDFzU/2luwBv+cq4PDFqWoZmL
 iS1nFhC7nJJDErpq9AosecW1NIikdF6Td0D4f8SP0Q8NqJFkxK7AWhGpT1DNG0K78j+6Ak0agAS
 zCowx7XBEB4yCDWXj6qHMsPTS9V0D1bIWLo0MlpdG+FFBxvY5KOBAfoV/iwAl0kLd38Bt7ND0Ds
 1b2KlUoatQeH6y6INy3xImjmj4w+uMLsSuo9G4vQirFyiFEhuo2vegLdC3SHdyTh2Cv8qZzoWsB
 yOKIfjzhXZnaHHlw3L7x6hX074OvWSnPEZ/55+8O5+fhRltjfaeuNQPDMPuTPYL2S7gRUrTWtw=
 =
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id
 98e67ed59e1d1-3b5e0622dc2mr5946779a91.28.1796549731447; 
 Sun, 06 Dec 2026 01:35:31 -0800 (PST)
Received: from intel-VirtualBox.. ([187.15.121.197])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d486efsm17523418a91.9.2026.12.06.01.35.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 01:35:31 -0800 (PST)
From: Brian Sune <briansune@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tom Rini <trini@konsulko.com>, Yuho Choi <oss.patchbox@gmail.com>,
 Marek Vasut <marex@nabladev.com>, Alexander Koch <akoch@initse.com>,
 Aristo Chen <aristo.chen@canonical.com>, Brian Sune <briansune@gmail.com>
Subject: [PATCH v1] MTD: SPI: Fix quirk on GigaDevice 128/127 variant
Date: Sun,  6 Dec 2026 17:35:24 +0800
Message-Id: <20261206093524.3693-1-briansune@gmail.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GigaDevice Nor-Flash have a quirk on registers access SR2.
Instead of 0x01 it split into 0x01 0x31 on RD/WR - SR2.

Hardware shows GD25Q128 with same JDID 0xC8 0x40 0x18 have no issue
on RX(x4) while GD25Q127 fail on RX(x4).

This quirk on GD25Q127 require individual RDSR2 WRSR2 to ensure QE=1
is properly setup for "rx-bus-wdith = <4>;".

Signed-off-by: Brian Sune <briansune@gmail.com>
---
 drivers/mtd/spi/spi-nor-core.c | 71 ++++++++++++++++++++++++++++++++++
 include/linux/mtd/spi-nor.h    |  2 +
 2 files changed, 73 insertions(+)

diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index 7bc889c9629..fff1d38cd5b 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -594,6 +594,26 @@ static int read_cr(struct spi_nor *nor)
 }
 #endif
 
+/**
+ * read_sr2() - Read status register 2 unique to GIGADEVICE flashes
+ * @nor:	pointer to a 'struct spi_nor'
+ */
+#if defined(CONFIG_SPI_FLASH_GIGADEVICE)
+static int read_sr2(struct spi_nor *nor)
+{
+	int ret;
+	u8 val;
+
+	ret = nor->read_reg(nor, SPINOR_OP_RDSR2_QUIRK, &val, 1);
+	if (ret < 0) {
+		dev_dbg(nor->dev, "error %d reading SR2\n", ret);
+		return ret;
+	}
+
+	return val;
+}
+#endif
+
 /**
  * read_sr3() - Read status register 3 unique to newer Winbond flashes
  * @nor:	pointer to a 'struct spi_nor'
@@ -622,6 +642,16 @@ static int write_sr(struct spi_nor *nor, u8 val)
 	return nor->write_reg(nor, SPINOR_OP_WRSR, nor->cmd_buf, 1);
 }
 
+/*
+ * Write status register 2 (1 byte)
+ * Returns negative if error occurred.
+ */
+static int write_sr2_quirk(struct spi_nor *nor, u8 val)
+{
+	nor->cmd_buf[0] = val;
+	return nor->write_reg(nor, SPINOR_OP_WRSR2_QUIRK, nor->cmd_buf, 1);
+}
+
 /**
  * write_sr3() - Write status register 3 unique to newer Winbond flashes
  * @nor:	pointer to a 'struct spi_nor'
@@ -2210,6 +2240,40 @@ static int spansion_quad_enable_volatile(struct spi_nor *nor, u32 addr_base,
 }
 #endif
 
+#ifdef CONFIG_SPI_FLASH_GIGADEVICE
+static int gigadevice_sr2_quad_enable(struct spi_nor *nor)
+{
+	int ret;
+
+	ret = read_sr2(nor);
+	if (ret < 0)
+		return ret;
+
+	if (ret & CR_QUAD_EN_SPAN)
+		return 0;
+
+	write_enable(nor);
+
+	ret = write_sr2_quirk(nor, ret | CR_QUAD_EN_SPAN);
+	if (ret < 0) {
+		dev_dbg(nor->dev, "error %d writing SR2\n", ret);
+		return ret;
+	}
+
+	ret = spi_nor_wait_till_ready(nor);
+	if (ret)
+		return ret;
+
+	ret = read_sr2(nor);
+	if (!(ret > 0 && (ret & CR_QUAD_EN_SPAN))) {
+		dev_err(nor->dev, "GIGADEVICE Quad bit not set\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+#endif
+
 #if defined(CONFIG_SPI_FLASH_SPANSION) || defined(CONFIG_SPI_FLASH_WINBOND)
 /*
  * Write status Register and configuration register with 2 bytes
@@ -3161,6 +3225,13 @@ static int spi_nor_init_params(struct spi_nor *nor,
 	if (params->hwcaps.mask & (SNOR_HWCAPS_READ_QUAD |
 				   SNOR_HWCAPS_PP_QUAD)) {
 		switch (JEDEC_MFR(info)) {
+#if defined(CONFIG_SPI_FLASH_GIGADEVICE)
+		case SNOR_MFR_GIGADEVICE:
+			/* Only apply 0x31 DEVICEWRSR2 to GD25Q127/128 (0xc84018) */
+			if (info->id[1] == 0x40 && info->id[2] == 0x18)
+				params->quad_enable = gigadevice_sr2_quad_enable;
+			break;
+#endif
 #if defined(CONFIG_SPI_FLASH_MACRONIX) || defined(CONFIG_SPI_FLASH_ISSI)
 		case SNOR_MFR_MACRONIX:
 		case SNOR_MFR_ISSI:
diff --git a/include/linux/mtd/spi-nor.h b/include/linux/mtd/spi-nor.h
index b427253b910..afc171453aa 100644
--- a/include/linux/mtd/spi-nor.h
+++ b/include/linux/mtd/spi-nor.h
@@ -48,6 +48,8 @@
 #define SPINOR_OP_WRSR		0x01	/* Write status register 1 byte */
 #define SPINOR_OP_RDSR2		0x3f	/* Read status register 2 */
 #define SPINOR_OP_WRSR2		0x3e	/* Write status register 2 */
+#define SPINOR_OP_RDSR2_QUIRK	0x35	/* Read status register 2 - QUIRK on GIGADEVICE */
+#define SPINOR_OP_WRSR2_QUIRK	0x31	/* Write status register 2 - QUIRK on GIGADEVICE */
 #define SPINOR_OP_RDSR3		0x15	/* Read status register 3 */
 #define SPINOR_OP_WRSR3		0x11	/* Write status register 3 */
 #define SPINOR_OP_READ		0x03	/* Read data bytes (low frequency) */
-- 
2.34.1

