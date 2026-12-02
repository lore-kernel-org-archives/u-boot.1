Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2026A606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 15:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X0vKRd2r;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rHMDh1kk
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EAEC5810CB;
	Wed,  2 Dec 2026 15:57:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k2KxlxnQQnJT; Wed,  2 Dec 2026 15:57:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 17059810C7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796227044;
	b=PfNRMe3XFi9aJqb0fxovMSZfbVSsSYLLgidTwJ57fljC/Sp2xHnOb9C8/aILv/BhxjYO
	 BdQgbUkCfRLBznfD6xRlRwrf5sW+LRHByhjbJvURvA1RznApDYZvZgsWfJDfYTmEJOLYJ
	 BkIfcVhBBZnWECm8yFVDV6VOxwt6OTXrWHgwKsNK8pgnBrPbrINPU1a/yOwczDEaOnotE
	 o8bwS41rzAW3KEJKc7+m6tFPtDh1jpb2sJfIzKpfm2IhfQjMw6oKgkkZNlvhQa7GPiz1u
	 yq+ruynJR1V+EvS8ms+mhJhwwwvE/9S453Yz/kwC9jILpUOJfe3f1GPWAupaoyv9t0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796227044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8IKWoKKjRnoXtgw3NRbH5bTB8hzDNuEsc3g/egduuiM=;
	b=JlhXVc2A1Se2obD+5fGBSmXLuerKH/Y3Pe76hR3jPCRrxWnvSqVhor9Vj5xAinlnrflT
	 DNI5OVUdTqx5sYqsF5IMkKXLfLjVq1DXSVtN+LbuBU6gQFzOAJmeE5xagHIbMrUUyFq/V
	 R7xkZNNpptU97ZEa7znI3L5GnCb0KafnGUKC5vsRIMGh3+dDuQJ+20t6cV7nLbmYVVQRi
	 hAwNkmiH25LvtYYhwCW1KLCvrhO/KvE2VGNreWJRzoLYevXJ/VUEIA3n01J0Q324YWeje
	 k9WFoqFzzYQSKWn7DGpt4kO61VC0K44H0NweQkAPMeCgkdU3k85Fbge9BfinFJZUg/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rHMDh1kk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796227044;
	bh=8IKWoKKjRnoXtgw3NRbH5bTB8hzDNuEsc3g/egduuiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X0vKRd2r+Vtggm6Vp/YHfmLg1G4dlckEN49T1RV2noPJ8+BhTC2++qsOJzeNilTWN
	 3uAPXSt+zjByTkp1Apr1g2LkESq0TQeV5SVZBDytRtIvh28e64tmURqc8SEuCWJ+9V
	 sb0FU9HqfueXtwwLmbABBqKSZgNndXInKe0EDuV8vmd9JuAMRcHJSCQYgkDu3x0T+6
	 Fy6Mpw31O/SQ8sO5zUItLhU54G+sZG+vcjSlTmKeTNpwmaxI5402ymiczvprApkFNc
	 IbnKDGthOgQQn0ASzoRU/2J+jKSeg/ZtJs49spGdTtKP+XPeOCIqqkS2CYOhrSLXvV
	 PegSiNOBWTJtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17059810C7;
	Wed,  2 Dec 2026 15:57:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F2C4A158
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E1EFC8109A
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3WNGv_SpvCFz for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 15:57:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D09EC810AA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=rHMDh1kk
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D09EC810AA
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 15:57:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7DD3A1A18DF;
 Wed,  2 Dec 2026 15:57:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4C8356075F;
 Wed,  2 Dec 2026 15:57:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5362A11EA1C64; Wed, 02 Dec 2026 16:57:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796227036; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=8IKWoKKjRnoXtgw3NRbH5bTB8hzDNuEsc3g/egduuiM=;
 b=rHMDh1kkdiIZVRB5yIIVtTO/xR+ykcTzeMT9Hv4priRK6FIptceVe2rCAOcCEzLJktk8HK
 CX4wrIMOyFQ3EaYIP9d31GBhbWzVspNBM+1IrxFbxf9TAgodkwpSAxKXh3uXawtqbHOJ/h
 XR27nFJUjnk4vvKE+1q2H+KDMK0xmW+dj0BsmY3H+jjS+UrIQLiEfPag2+ZHQ13Wp1dt36
 qGC1Egb8Ke5sbONkFfsMKB/panChypHAQSf8By/WpyH/8C4TShE02EhhjqH9U0wQfgo5TX
 OKa17rqNkWHA/wjggbE/lm8Q0Y4MTXMyEI5AG2QypYpKq+x07MuTmh948JXV5A==
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
Date: Wed, 02 Dec 2026 16:57:07 +0100
Subject: [PATCH 3/5] mtd: spi-nor: add spi_nor_get_sfdp_header() helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-spi-nor-sfdp-v1-3-7da74b91566d@bootlin.com>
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

The first step of the SFDP parsing is to get the SFDP header and check
its validity. In order to add support for a generic NOR using only SFDP
for the initialization, we'll need to do this earlier in the
initialization process.

Extract this SFDP header check in a dedicated helper that will be used
in upcoming patches.

Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>
---
 drivers/mtd/spi/sf_internal.h |  7 +++++++
 drivers/mtd/spi/sfdp.c        | 39 ++++++++++++++++++++++++++++++++-------
 2 files changed, 39 insertions(+), 7 deletions(-)

diff --git a/drivers/mtd/spi/sf_internal.h b/drivers/mtd/spi/sf_internal.h
index ef163122e61..f14bb285f04 100644
--- a/drivers/mtd/spi/sf_internal.h
+++ b/drivers/mtd/spi/sf_internal.h
@@ -193,12 +193,19 @@ static inline void spi_flash_mtd_unregister(struct spi_flash *flash)
 #if CONFIG_IS_ENABLED(SPI_FLASH_SFDP_SUPPORT)
 int spi_nor_parse_sfdp(struct spi_nor *nor,
 		       struct spi_nor_flash_parameter *params);
+int spi_nor_get_sfdp_header(struct spi_nor *nor, struct sfdp_header *header);
 #else
 static inline int spi_nor_parse_sfdp(struct spi_nor *nor,
 				     struct spi_nor_flash_parameter *params)
 {
 	return -EINVAL;
 }
+
+static inline int spi_nor_get_sfdp_header(struct spi_nor *nor,
+					  struct sfdp_header *header)
+{
+	return -EINVAL;
+}
 #endif
 
 #if !CONFIG_IS_ENABLED(SPI_FLASH_TINY)
diff --git a/drivers/mtd/spi/sfdp.c b/drivers/mtd/spi/sfdp.c
index e0bc6ddb444..1598880b297 100644
--- a/drivers/mtd/spi/sfdp.c
+++ b/drivers/mtd/spi/sfdp.c
@@ -587,6 +587,36 @@ out:
 	return ret;
 }
 
+/**
+ * spi_nor_get_sfdp_header() - extract SFDP header
+ * @nor:	pointer to a 'struct spi_nor'
+ * @header:	pointer to a 'struct sfdp_header'
+ *
+ * Used to detect if the flash supports the RDSFDP command as well as the
+ * presence of a valid SFDP table.
+ *
+ * Return: 0 on success, -errno otherwise.
+ */
+int spi_nor_get_sfdp_header(struct spi_nor *nor, struct sfdp_header *header)
+{
+	int err;
+
+	/* Get the SFDP header. */
+	err = spi_nor_read_sfdp_dma_unsafe(nor, 0, sizeof(struct sfdp_header), header);
+	if (err < 0)
+		return err;
+
+	/* Check the SFDP header version. */
+	if (le32_to_cpu(header->signature) != SFDP_SIGNATURE ||
+	    header->major != SFDP_JESD216_MAJOR) {
+		printf("\t invalid signature : %x (major %x)\n", le32_to_cpu(header->signature),
+		       header->major);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 /**
  * spi_nor_parse_sfdp() - parse the Serial Flash Discoverable Parameters.
  * @nor:		pointer to a 'struct spi_nor'
@@ -611,15 +641,10 @@ int spi_nor_parse_sfdp(struct spi_nor *nor,
 	int i, err;
 
 	/* Get the SFDP header. */
-	err = spi_nor_read_sfdp_dma_unsafe(nor, 0, sizeof(header), &header);
-	if (err < 0)
+	err = spi_nor_get_sfdp_header(nor, &header);
+	if (err)
 		return err;
 
-	/* Check the SFDP header version. */
-	if (le32_to_cpu(header.signature) != SFDP_SIGNATURE ||
-	    header.major != SFDP_JESD216_MAJOR)
-		return -EINVAL;
-
 	/*
 	 * Verify that the first and only mandatory parameter header is a
 	 * Basic Flash Parameter Table header as specified in JESD216.

-- 
2.56.1

