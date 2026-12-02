Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F14B606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v53AzK0L;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PW3WIKTp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6BAC46082C;
	Wed,  2 Dec 2026 15:57:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lzXK05VTgHAj; Wed,  2 Dec 2026 15:57:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A393A607EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796227045;
	b=FiP18vjzXUGPfazW+2+V9agoEs2R3GEurmmLBsmASPNvCInEt3zVuEnm6yk/upKNiE0i
	 nWP/xwJZ/+khpMwVc36mJQbNjeasJAJLL0pNFvOXIDrtb0jXdKle0olwayFlBCQC0gtLS
	 kkp6d2D80HWw2zvsvPUbvDOUEhROK3r41tLN5JRPehJ5lc5e+n36wgCGWfhnQOB4bHe8H
	 BfUPdNDwwZ5/nVypE/53+Yg/vy9vY/RD7lSfiBCog40VoPJwuNLIQJsgyHeDETnHPYokK
	 iix/ktjGFzW8q/3IoFtOH/RHWI/rtP818o+p6RN2T4wU4MkpQq8UJth0LKCxWGb6gOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5X1K0vS0nvCAr3I4Q/jkJipz8MyPvdYET2ntILSs8UY=;
	b=DmeU2An5JorCtdZ5bI5Y+amKBKnQuAmKV0L35/OeZNhPiVam0gYfqfuUxlyaTLT//fSl
	 YNTK8pW0xLVslsJQNPRfE1g2KCtXtjWscBuWtTbkuI6aRU1hnqS6FOOoH1KcBzlUQRxZU
	 lpo0kaRMDcOVo+QMuijGT07JGSo0kFcNtEoMUVvUNfpji1gGD1Py1S6KHa3qXjJmteLAS
	 Ccgi63PExo1pYDa9nc8PNIclyUPzuK0cbS1Jeai0taPzQ4ZP6WYJAvmvEoJwL1G9dCsKi
	 AgieCZsGMqQHtO+ep0tDI7AquqoOng7Yl2OrUWJqYFTQ5GyP7LHydW+ryf9tpzRGNEg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=PW3WIKTp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796227045;
	bh=5X1K0vS0nvCAr3I4Q/jkJipz8MyPvdYET2ntILSs8UY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v53AzK0LpS/IQ2i/Jgt3NSssoifLcfNubmLz/oDNbq0CUU0FrkGCHEoVjHQhUjJ/Z
	 ji+bx5yFCShp9B/JOS0E5BvV7ndDXABV0giFolA0hlJVXYPFEcDBHxecbHHNHpAKk8
	 cl8H7nlxXnfJajHvKHfstKm5XTSqkUNGpTb4ldZFU4ykNaVLUd5VU4Vy/nhPzBx78h
	 UxFRhpExfd0CSLrWOCsuAV8SkiS62tiT1ui+s1ywhUI4ljr0DeLfzl1Q/5f0rHXLzt
	 pWG4AWudet5S7rz3fqjsJsC7hSR45W576pnDFUnUAIiP2kZ5Lqm8hOhzwzlLTFNMqD
	 Hbwr2FiZp943w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A393A607EA;
	Wed,  2 Dec 2026 15:57:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D1F743D9
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B3B3260826
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3EAYrggH3Rhz for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1DD7607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=PW3WIKTp
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1DD7607D4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C5888C01338;
 Wed,  2 Dec 2026 15:57:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C1C166075F;
 Wed,  2 Dec 2026 15:57:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id AB73F11EA181C; Wed, 02 Dec 2026 16:57:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796227037; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=5X1K0vS0nvCAr3I4Q/jkJipz8MyPvdYET2ntILSs8UY=;
 b=PW3WIKTpf/N3dyPRd5HDGy4WVTd/BkpoKenukXUdK0ApMtechXu/+HyVBgZIZMaKLfmASO
 9pMzjlPE7zc3NJrTGNOrZSBAo0nn4tFbuc50AAbjasp2L+OAXUtEyqqVhCBVEzeOk2KjhH
 CSxzIppxaaVWScinLFJXmNhbbYHbTe/GhUBo3NLrHjUga+tmyj37SAik9LYQGqTqoEal0a
 ePohrazXRJtyiv/NNpvbaJod2gs/Hjo+c0bIOe6f1Ct0yb6/cTvLvfLsvGp84f1WiNRi27
 uip9Kee4Xx9rxL2fWLoAZVXnfzQ1SlHNWIirlz20keBE03KL5A8nHyIK+rT8pQ==
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
Date: Wed, 02 Dec 2026 16:57:08 +0100
Subject: [PATCH 4/5] mtd: spi-nor: add generic SPI-NOR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-spi-nor-sfdp-v1-4-7da74b91566d@bootlin.com>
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

When a SPI-NOR flash isn't listed in one of the manufacturer flash_info
tables, we can't access it while SFDP may provide enough information to
successfully initialize and use it.

Create generic SPI-NOR as fallback when the SPI-NOR's IDs isn't
recognized but an SFDP table is detected.

Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
---
 drivers/mtd/spi/spi-nor-core.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index 4521b1b625b..890545daf5b 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -53,6 +53,12 @@
 
 #define SPI_NOR_SRST_SLEEP_LEN			200
 
+static const struct flash_info spi_nor_generic_flash = {
+#if !CONFIG_IS_ENABLED(SPI_FLASH_TINY)
+	.name = "spi-nor-generic",
+#endif
+};
+
 /**
  * spi_nor_get_cmd_ext() - Get the command opcode extension based on the
  *			   extension type.
@@ -1269,8 +1275,16 @@ static const struct flash_info *spi_nor_read_id(struct spi_nor *nor)
 	if (info)
 		return info;
 
-	dev_err(nor->dev, "unrecognized JEDEC id bytes: %02x, %02x, %02x\n",
-		id[0], id[1], id[2]);
+	dev_warn(nor->dev, "unrecognized JEDEC id bytes: (%02x, %02x, %02x)\n",
+		 id[0], id[1], id[2]);
+
+	if (IS_ENABLED(CONFIG_SPI_FLASH_SFDP_SUPPORT)) {
+		struct sfdp_header header;
+
+		if (!spi_nor_get_sfdp_header(nor, &header))
+			return &spi_nor_generic_flash;
+	}
+
 	return ERR_PTR(-ENODEV);
 }
 
@@ -2849,8 +2863,8 @@ int spi_nor_scan(struct spi_nor *nor)
 #endif /* CONFIG_SPI_FLASH_SOFT_RESET_ON_BOOT */
 
 	info = spi_nor_read_id(nor);
-	if (IS_ERR_OR_NULL(info))
-		return -ENOENT;
+	if (IS_ERR(info))
+		return PTR_ERR(info);
 	nor->info = info;
 
 	spi_nor_set_fixups(nor);

-- 
2.56.1

