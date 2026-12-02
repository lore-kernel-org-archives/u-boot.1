Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49A6606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PHP9NNUV;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SAkhffjT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A047D4099C;
	Wed,  2 Dec 2026 15:57:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FNsoODXznM7e; Wed,  2 Dec 2026 15:57:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 482D74095C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796227047;
	b=rvdXrspkGKJBO+E+yMKupaFAeWrNaT/E34H36e7/FS5W00KBZmTRKfN2CGGz5hFolGPf
	 4g6LsVQHn7qUPN2KHHCTBWViqY8faKNC1HAZSGFdbQGbv0PYCZGLcqN8mTnWKyu5OSLcB
	 5UHMC9zSgQkcOMyqd8hkvkq57tEpfVS3Mqnwzmy5xA/BzR8rJIABU4B3WArRHQAzesPsg
	 W9QvaaPyoWmNe9LnHzbec2ZMl2NpayEcgJBflwb/7BTXVUF4xTsXIsw+stcuag7L66G4Z
	 RCWWBd95De2JLfKC0nPG2Apxgt7tnbGXDnCzZuzZYA5HC7La0S6vLiBv4rZSFOWGhQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227047;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=v1zkA+qmkclDr6ypBA3QnRo03TnZD3EZrFFSyXLjkrI=;
	b=ax/cSRjAsK1uHcgRRZiyUEpjjXlJf/uKzd5+yQzgTxod76p3Zj3YxhovkOE1ipq8c4o2
	 hgo6H5gUppU5FKRqTf9rTvTrLsXZo+T1rmwniV0ncORMqj/zazibuNVDMzyglIQEhZWk3
	 krdrsQhj2fsK1+aMIEjL9OkK4Y+mQM8yy6/jYKhPvq+8ZzTdH/FeiTtBFMf6ZgsRtFlBa
	 Nc8edGJ+ji2++N01rT53Gts2+qIAil97WmBJgzZjnuaJHEBlOE/T/6UQheY7Fj+waQk13
	 VE4HR2hpSPK97UapnqUewb30UM+vOXft6wSx4XYHdJDrG4w4a97UreiB/9owBaheZfQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796227047;
	bh=v1zkA+qmkclDr6ypBA3QnRo03TnZD3EZrFFSyXLjkrI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PHP9NNUVY7M1ftzOd8xABV0Ro7BUw9+g0JHK8oAHuNnH3tQihypBIldTssSCey8b4
	 GSR5qR7bnazvMGTLupH6UL+8HSyK3r0at1K/+rtxZK2Jxm/FrCv1ZblaDKf2ex2jAM
	 RB2Ck8XwS5ulEbz4QXcvHC6N7u5ZnRTsrFQuSpXZ6Z0/FfLZ/Wzq9rW814Yye8QzPh
	 QtGctZzaFxh52Dgd56hqAlAYHuJUTZzDp/h0ZwhoZE6tywP4xSiVEd2iHRMUPKLXVN
	 Q03ZPvb67AX1iy4rpOYjHJrJgtFQ7xCuVTqRPHvcTR4wqQ0AWr+AZYVXshr5xZFfzq
	 +gTJ+q5HjujpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 482D74095C;
	Wed,  2 Dec 2026 15:57:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DD697158
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C38E5810C7
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YRGeHFKJGuk8 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4D3E58109A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=SAkhffjT
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4D3E58109A
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 75A021A18CA;
 Wed,  2 Dec 2026 15:57:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4C92F6075F;
 Wed,  2 Dec 2026 15:57:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0E2A511EA1ADA; Wed, 02 Dec 2026 16:57:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796227039; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=v1zkA+qmkclDr6ypBA3QnRo03TnZD3EZrFFSyXLjkrI=;
 b=SAkhffjTAzT/2Azh6O929sgS10TZsT0MWBZAAFzUWcZ2phyju7lG8PBRv7vbrLnAakdFPW
 rZ04lQn8nNYEoVZzY+Q99BanqporfhCOjrn/8XTb3aA2BGLPf/MQRwkUrTsbVgXLGL26W6
 keyRsnQQKUZLkwpKM5GoglvEXyizGPAkTYsISVT3RjM+OIMg3WUkylMpeEzc5j34KxcNlv
 +TCLeRBy8loqkmM/OXj6Jj1S5flfaskdBMv4t9DDP/3I1+zBUcHHDZkidHu+X+o3rtBaPG
 iZXvB2rsbsYtCCYoLRQSkjvHyuidCATrtRBgIMhbG7IA1359qoY2y50l49PtNA==
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
Date: Wed, 02 Dec 2026 16:57:09 +0100
Subject: [PATCH 5/5] mtd: spi-nor: parse SFDP 4BAIT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-spi-nor-sfdp-v1-5-7da74b91566d@bootlin.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
In-Reply-To: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Cheng Ming Lin <chengminglin@mxic.com.tw>, 
 Cheng Ming Lin <linchengming884@gmail.com>, 
 Alvin Zhou <alvinzhou@mxic.com.tw>, 
 Tudor Ambarus <Tudor.Ambarus@microchip.com>, 
 Cyrille Pitchen <Cyrille.Pitchen@microchip.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 4-Bytes Address Instruction Table (4BAIT) is an optional SFDP table
that gives information about the supported 4-bytes address instructions.

Add support for its parsing. This support is largely inspired from the
Linux support added by Cyrille Pitchen and Tudor Ambarus (cf [1]).
I only made it a bit simpler by using a new NOR flag to trigger the
opcode conversion later in the initialization instead of doing the
conversion at parsing.

[1]: https://elixir.bootlin.com/linux/v7.3.4/source/drivers/mtd/spi-nor/sfdp.c#L992-L1169

Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
---
 drivers/mtd/spi/sfdp.c         | 134 +++++++++++++++++++++++++++++++++++++++++
 drivers/mtd/spi/sfdp.h         |   4 ++
 drivers/mtd/spi/spi-nor-core.c |   3 +-
 include/linux/mtd/spi-nor.h    |   1 +
 4 files changed, 141 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi/sfdp.c b/drivers/mtd/spi/sfdp.c
index 1598880b297..a647b906a89 100644
--- a/drivers/mtd/spi/sfdp.c
+++ b/drivers/mtd/spi/sfdp.c
@@ -16,6 +16,17 @@
 
 #include "sf_internal.h"
 
+struct sfdp_4bait {
+	/* The hardware capability. */
+	u32		hwcaps;
+
+	/*
+	 * The <supported_bit> bit in DWORD1 of the 4BAIT tells us whether
+	 * the associated 4-byte address op code is supported.
+	 */
+	u32		supported_bit;
+};
+
 /*
  * Serial Flash Discoverable Parameters (SFDP) parsing.
  */
@@ -587,6 +598,125 @@ out:
 	return ret;
 }
 
+/**
+ * spi_nor_parse_4bait() - parse the 4-Byte Address Instruction Table
+ * @nor:		pointer to a 'struct spi_nor'.
+ * @param_header:	pointer to the 'struct sfdp_parameter_header' describing
+ *			the 4-Byte Address Instruction Table length and version.
+ * @params:		pointer to the 'struct spi_nor_flash_parameter'
+ *			describing the NOR-flash parameters
+ *
+ * Return: 0 on success, -errno otherwise.
+ */
+static int spi_nor_parse_4bait(struct spi_nor *nor,
+			       const struct sfdp_parameter_header *param_header,
+			       struct spi_nor_flash_parameter *params)
+{
+	static const struct sfdp_4bait reads[] = {
+		{ SNOR_HWCAPS_READ,		BIT(0) },
+		{ SNOR_HWCAPS_READ_FAST,	BIT(1) },
+		{ SNOR_HWCAPS_READ_1_1_2,	BIT(2) },
+		{ SNOR_HWCAPS_READ_1_2_2,	BIT(3) },
+		{ SNOR_HWCAPS_READ_1_1_4,	BIT(4) },
+		{ SNOR_HWCAPS_READ_1_4_4,	BIT(5) },
+		{ SNOR_HWCAPS_READ_1_1_1_DTR,	BIT(13) },
+		{ SNOR_HWCAPS_READ_1_2_2_DTR,	BIT(14) },
+		{ SNOR_HWCAPS_READ_1_4_4_DTR,	BIT(15) },
+		{ SNOR_HWCAPS_READ_1_1_8,	BIT(20) },
+		{ SNOR_HWCAPS_READ_1_8_8,	BIT(21) },
+	};
+	static const struct sfdp_4bait programs[] = {
+		{ SNOR_HWCAPS_PP,		BIT(6) },
+		{ SNOR_HWCAPS_PP_1_1_4,		BIT(7) },
+		{ SNOR_HWCAPS_PP_1_4_4,		BIT(8) },
+	};
+	static const struct sfdp_4bait erases[] = {
+		{ 0u /* not used */,		BIT(9) },
+		{ 0u /* not used */,		BIT(10) },
+		{ 0u /* not used */,		BIT(11) },
+		{ 0u /* not used */,		BIT(12) },
+	};
+	u32 addr, read_hwcaps, pp_hwcaps, erase_mask;
+	u32 *dwords;
+	size_t len;
+	int i, ret;
+
+	if (param_header->major != SFDP_JESD216_MAJOR ||
+	    param_header->length < SFDP_4BAIT_DWORD_MAX)
+		return -EINVAL;
+
+	/* Read the 4-byte Address Instruction Table. */
+	len = sizeof(*dwords) * SFDP_4BAIT_DWORD_MAX;
+
+	/* Use a kmalloc'ed bounce buffer to guarantee it is DMA-able. */
+	dwords = kmalloc(len, GFP_KERNEL);
+	if (!dwords)
+		return -ENOMEM;
+
+	addr = SFDP_PARAM_HEADER_PTP(param_header);
+	ret = spi_nor_read_sfdp(nor, addr, len, dwords);
+	if (ret) {
+		kfree(dwords);
+		return ret;
+	}
+
+	/* Fix endianness of the 4BAIT DWORDs. */
+	le32_to_cpu_array(dwords, SFDP_4BAIT_DWORD_MAX);
+
+	/*
+	 * Compute the subset of (Fast) Read commands for which the 4-byte
+	 * version is supported.
+	 */
+	read_hwcaps = 0;
+	for (i = 0; i < ARRAY_SIZE(reads); i++) {
+		const struct sfdp_4bait *read = &reads[i];
+
+		if ((params->hwcaps.mask & read->hwcaps) &&
+		    (dwords[0] & read->supported_bit))
+			read_hwcaps |= read->hwcaps;
+	}
+
+	/*
+	 * Compute the subset of Page Program commands for which the 4-byte
+	 * version is supported.
+	 */
+	pp_hwcaps = 0;
+	for (i = 0; i < ARRAY_SIZE(programs); i++) {
+		const struct sfdp_4bait *program = &programs[i];
+
+		/*
+		 * The 4 Byte Address Instruction (Optional) Table is the only
+		 * SFDP table that indicates support for Page Program Commands.
+		 * Bypass the params->hwcaps.mask and consider 4BAIT the biggest
+		 * authority for specifying Page Program support.
+		 */
+		if (dwords[0] & program->supported_bit)
+			pp_hwcaps |= program->hwcaps;
+	}
+
+	/*
+	 * Compute the subset of Sector Erase commands for which the 4-byte
+	 * version is supported.
+	 */
+	erase_mask = 0;
+	for (i = 0; i < ARRAY_SIZE(erases); i++) {
+		const struct sfdp_4bait *erase = &erases[i];
+
+		if (dwords[0] & erase->supported_bit)
+			erase_mask |= BIT(i);
+	}
+
+	/*
+	 * We need at least one 4-byte op code per read, program and erase
+	 * operation; the .read(), .write() and .erase() hooks share the
+	 * nor->addr_nbytes value.
+	 */
+	if (read_hwcaps && pp_hwcaps && erase_mask)
+		nor->flags |= SNOR_F_4B_OPCODES;
+
+	return 0;
+}
+
 /**
  * spi_nor_get_sfdp_header() - extract SFDP header
  * @nor:	pointer to a 'struct spi_nor'
@@ -722,6 +852,10 @@ int spi_nor_parse_sfdp(struct spi_nor *nor,
 			err = spi_nor_parse_sccr(nor, param_header);
 			break;
 
+		case SFDP_4BAIT_ID:
+			err = spi_nor_parse_4bait(nor, param_header, params);
+			break;
+
 		default:
 			break;
 		}
diff --git a/drivers/mtd/spi/sfdp.h b/drivers/mtd/spi/sfdp.h
index f85ac71490b..124eda8165d 100644
--- a/drivers/mtd/spi/sfdp.h
+++ b/drivers/mtd/spi/sfdp.h
@@ -32,6 +32,7 @@ struct sfdp_parameter_header {
 					 * Status, Control and Configuration
 					 * Register Map.
 					 */
+#define SFDP_4BAIT_ID		0xff84  /* 4-byte Address Instruction Table */
 
 #define SFDP_SIGNATURE		0x50444653U
 #define SFDP_JESD216_MAJOR	1
@@ -132,6 +133,9 @@ struct sfdp_header {
 #define BFPT_DWORD18_CMD_EXT_RES		(0x2UL << 29) /* Reserved */
 #define BFPT_DWORD18_CMD_EXT_16B		(0x3UL << 29) /* 16-bit opcode */
 
+/* 4-byte Address Instructlion table */
+#define SFDP_4BAIT_DWORD_MAX			2
+
 /* xSPI Profile 1.0 table (from JESD216D.01). */
 #define PROFILE1_DWORD1_RD_FAST_CMD		GENMASK(15, 8)
 #define PROFILE1_DWORD1_RDSR_DUMMY		BIT(28)
diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index 890545daf5b..1c4e1df0965 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -2963,7 +2963,8 @@ int spi_nor_scan(struct spi_nor *nor)
 		/* enable 4-byte addressing if the device exceeds 16MiB */
 		nor->addr_width = 4;
 		if (JEDEC_MFR(info) == SNOR_MFR_SPANSION ||
-		    info->flags & SPI_NOR_4B_OPCODES)
+		    info->flags & SPI_NOR_4B_OPCODES ||
+		    nor->flags & SNOR_F_4B_OPCODES)
 			spi_nor_set_4byte_opcodes(nor, info);
 #else
 	/* Configure the BAR - discover bank cmds and read current bank */
diff --git a/include/linux/mtd/spi-nor.h b/include/linux/mtd/spi-nor.h
index e06ad53a64f..13dc1d948ae 100644
--- a/include/linux/mtd/spi-nor.h
+++ b/include/linux/mtd/spi-nor.h
@@ -313,6 +313,7 @@ enum spi_nor_option_flags {
 	SNOR_F_HAS_STACKED	= 0,
 	SNOR_F_HAS_PARALLEL	= 0,
 #endif
+	SNOR_F_4B_OPCODES	= BIT(11),
 };
 
 struct spi_nor;

-- 
2.56.1

