Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8424E606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=t6wVShvM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xX7dmU+y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61C1C82064;
	Thu, 10 Dec 2026 23:09:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yMB0qbpWTN2Z; Thu, 10 Dec 2026 23:09:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8443C82046
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944181;
	b=cH8SwzMNXLtWh4P3xlt1/HAzU0QhjS+wR5y+Aizk0pmpKlFnHCSZACoXZvJM7aqpvPas
	 D4H5WLHiG+RF9nfh3d5tkPVPNkblsMu/Zv4jfUmN5ky2Tw2wMOb5MJeI0bVU/vFmwVBIf
	 rogqcdE4UIufKTflTafsSdK6Qgh8zXSMsWc9HY2qzzxlo+MR4Ed8Lv1cwY1JDUsCsQpP1
	 DMq1rJsKgQprADuHtk4IDkUOGLo7rTnY4PZt0PHyK2W2/zNtniBYqdL/cyp5KxuELz6g4
	 Eq/RdbKyz0ghPeVeIwSL2vFePS7UIyUoFvfEKCLCpI0voxRESFtAk4J5WWIh+GMqBGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944181;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VNVLGNYQCqsDQS8l9Jsa5twSIv0uApekXu3v8MwRrVM=;
	b=R3GSPEZJwjEAw8NIB537zQWSKmAVkO+xoAvWOP8CpfJ8wAuwFkcXnf80ETGmiaigOuqO
	 9sZrwXq8RdHvayUo9hOEzNm0fnLhmrAxKlkC2gwJRaNnuvksc0oBfO5KxVI8Aj9RwfWyW
	 Gsr/GcMvFl4sjtBy0pd1DYAA9h/FQ7ZeDg6+WyNJy4vwCmTP0rU0mvDwF+8E8d1XkIS/P
	 OFvZQXan3ARTtVcc3JeCWdwUYC1RGwp3p71rqK7sOC8QCW66LKDtqe+/w0VWmsxImxqGE
	 iGYKc/6KTfzzZneV49FO2ggPTYlf06Dsv/RQmFMhc7ibJM0E7lCSxdqz78oN1Y2o41A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944181;
	bh=VNVLGNYQCqsDQS8l9Jsa5twSIv0uApekXu3v8MwRrVM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t6wVShvMbJB7Zz9LUB0LDx0R+YOtw9JA1CxYDNloTcRa/2AYUabu4w9kTlb04YyJq
	 XoTMg1Ay2Tnsw8IRloKKZ25EeYX+rWwF7/0C3HkvxpLsVGMQVOM9WbZDnURSqGrw/s
	 RThXSMZwoasTYQ3b7Y4NP4E4tVOZF4DRd8gZk/muZEKh3eZcMxPZjvkQOYtXS0B+VP
	 sz28Zmt1+Dj98IwYdKpH7u/UZzFZLyLDYqIlT7axm9N2FqGF4hyWQwOF9yO+vHvDPS
	 O8leYnz4zTtC0u0ipBI6/NKCITVb9+oI8vwLOEMVcb6+90fs3OhXU17yNsuQkXDa4g
	 P2orjPlXq+MqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8443C82046;
	Thu, 10 Dec 2026 23:09:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A1586364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9325040149
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vtb8y3VFmkZ4 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D57FD40658
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xX7dmU+y
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D57FD40658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:27 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-85ac281604dso232877a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944166; x=1797548966;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VNVLGNYQCqsDQS8l9Jsa5twSIv0uApekXu3v8MwRrVM=;
 b=xX7dmU+ybhw+I7hoQNrXojEzeqpQ+JpKDW9cgxBEOnGc/0Bz7dDoHLDS5QLXpeVmtH
 52siLW8uVrN2l/UHSuO3bZoNdxYyfDLmycAesbgzt34s4jMZY+WuQR5VLmNYnbhMA9Qr
 Q1Bl0dWwLfkE/vyRUx/Ibo4SsamuGm2Cj3hBff5BdGBwdWDYaE4cDbhvC93xfKD/MyOc
 70KpF+WwxwPF+b+dhQ2u9xPuQSSbUPwLsq8/iH2IG6ARxmloL9S2yk1IE/XqekPTEzx/
 cIHlwUsKWCI5kMcM1pu0J8hQqMEWrseL9OXxn3HKs7GZJYwTqp2JS8lW9JedSZuFohI+
 Crhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944166; x=1797548966;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VNVLGNYQCqsDQS8l9Jsa5twSIv0uApekXu3v8MwRrVM=;
 b=s75WPlGOtmo9mIiIFYtPdu+RnHfaJen997Hp9ZKrvL6XKUdlcSgDT06WR8YMo9qpoa
 kEAFM/RLYhtdf4BjERoQopJIUvLN+fYjqf7hZbqCeNSyaQ8JWWMG6FMH0R2IOd6AqF4e
 ZeH4d4MYSLsb39vSOta1ktq4RnBoEdGRrz81aTzijQmUAP3ZnS+TZCw8SkrRtduEHDiv
 0mJSiLZcyMbbiAV2K/zwgsMGLVKMDSOoBIPPx/wxFAJlgwjuQAbLUZVJB2IYK4jpOee7
 Gf0IDJfteEJbMLy6zZVvT9VeIzB1hd2wC1ud9MQi8dVQAohRtHqHyn6HpWXcKh/rQE95
 pm1A==
X-Forwarded-Encrypted: i=1;
 AL+hErH4wVB3Wm4OLfCVlYAwXyWgGtkIPy4WNTIVyvSMxC2DVSW/9LoHL33rwnVdNYn/ZG7l8LaIrvM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/2LsW4BhIBn7i6TJg9UHTIo8FfFOKWRx90LX9a1GDEChvnHMny
 eQdWeGkO8B8EhV3dwoKvcFjKiQFzJ3FvqHG/qIW1OeiBuwIAOkTgtxbD
X-Gm-Gg: AZFdTZfj9UPA5amzY8phSV5GE5BKlmHFUcqquGpTd7ra97Uwy8HDBsdffYM84f8NRoV
 Id+fZN8pQ6JNyT+YJxtlWx10q2HT8oo1Agw1y0lmiIdBdiLz87FVjqqPG50MNFgBEXpE6A3yWSR
 pZdSpiqwzwZQGm4e8ovIvWJjYgNCs6pEmMpXyYk/+56f86vEbysl7OWfHz/YPJuY6BBO/w32fta
 qS45w0ux6hyOzoMQ9wMJ7AEuWRsCJc/OfvF8CoB+uM1A66+ijGmPDWR8kCcQyDZi4+uroAWnLYF
 Thn638JeydxMBBDmK42MUXIM4QZ/biRuzGKJG+7DhiGgMQ2NjTM46zqFBH5k6E2cRN97A973oui
 ob5sz+T5w7MSyimMVWprTL+vbc22w0assCHQ2HlZoUB6HrfXq/B+WV3y7dyv+Rpnwb9JGWsCYmS
 AudsEcvmGBl7KnzggtqhrVwVFqeppDUfrYCOB6//V7NaYKrLgZrjxt4wh/N5cnNmi0u5nDzrkwa
 K+6TkBAQL+fSeLPpHXVsfhhvNj3j9lMaSnmKwBFbL4Tr2zFPzE569tT31uER2uXtF5vb5lymIUB
 tx/i3Xtj2C23ZZL7uTak7oHyjyR2lzGlb6r5emS2+clYUEWgxyiuya1alhnvL9FZJ444V8PEh/e
 eZmP+iiLIFAvD0fcy0+7ux6t6BqPzj0h/QR2eskbbBDgtkC9xSZK6+ny9FmvkN6DdxjeWWBO4Xa
 FDePXh9poEHp7WmNhUGN1YPXNzja2CpB14e56bsG1epK1Y8clzbg3majSAO7yI8BeUOQijDHgz9
 SE=
X-Received: by 2002:a05:6808:2f18:b0:4d5:27da:a492 with SMTP id
 5614622812f47-57fc635584dmr920262b6e.44.1796944166590; 
 Thu, 10 Dec 2026 15:09:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:13 -0700
Subject: [PATCH v2 11/29] mtd: nand: sunxi: position spare transfers at the
 physical column
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-11-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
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

Small-page NAND needs a read-area command and a relative column where
large-page NAND can change the column with random output. Select the
right area when moving between data and spare bytes. Compare the
current physical column with the full spare column for tail I/O.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index b7c2dcd3e71..05ca5c1559c 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -980,6 +980,26 @@ static void sunxi_nfc_hw_ecc_get_prot_oob_bytes(struct nand_chip *nand, u8 *oob,
 		sunxi_nfc_randomize_bbm(&nand->mtd, page, oob);
 }
 
+static void sunxi_nfc_read_column(struct mtd_info *mtd, int page, int column)
+{
+	struct nand_chip *nand = mtd_to_nand(mtd);
+	unsigned int cmd = NAND_CMD_READ0;
+
+	if (mtd->writesize > 512) {
+		nand->cmdfunc(mtd, NAND_CMD_RNDOUT, column, -1);
+		return;
+	}
+
+	if (column >= mtd->writesize) {
+		cmd = NAND_CMD_READOOB;
+		column -= mtd->writesize;
+	} else if (column >= 256 && !(nand->options & NAND_BUSWIDTH_16)) {
+		cmd = NAND_CMD_READ1;
+		column -= 256;
+	}
+	nand->cmdfunc(mtd, cmd, column, page);
+}
+
 static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 				       u8 *data, int data_off,
 				       u8 *oob, int oob_off,
@@ -1001,12 +1021,12 @@ static int sunxi_nfc_hw_ecc_read_chunk(struct mtd_info *mtd,
 	const int nfc_step = 0;
 
 	if (*cur_off != data_off)
-		nand->cmdfunc(mtd, NAND_CMD_RNDOUT, data_off, -1);
+		sunxi_nfc_read_column(mtd, page, data_off);
 
 	sunxi_nfc_randomizer_read_buf(mtd, NULL, ecc->size, false, page);
 
 	if (data_off + ecc->size != oob_off)
-		nand->cmdfunc(mtd, NAND_CMD_RNDOUT, oob_off, -1);
+		sunxi_nfc_read_column(mtd, page, oob_off);
 
 	ret = sunxi_nfc_wait_cmd_fifo_empty(nfc);
 	if (ret)
@@ -1116,9 +1136,8 @@ static void sunxi_nfc_hw_ecc_read_extra_oob(struct mtd_info *mtd,
 	if (len <= 0)
 		return;
 
-	if (*cur_off != offset)
-		nand->cmdfunc(mtd, NAND_CMD_RNDOUT,
-			      offset + mtd->writesize, -1);
+	if (*cur_off != offset + mtd->writesize)
+		sunxi_nfc_read_column(mtd, page, offset + mtd->writesize);
 
 	if (!randomize)
 		sunxi_nfc_read_buf(mtd, oob + offset, len);
@@ -1226,7 +1245,7 @@ static void sunxi_nfc_hw_ecc_write_extra_oob(struct mtd_info *mtd,
 	if (len <= 0)
 		return;
 
-	if (*cur_off != offset)
+	if (*cur_off != offset + mtd->writesize)
 		nand->cmdfunc(mtd, NAND_CMD_RNDIN,
 			      offset + mtd->writesize, -1);
 

-- 
2.53.0

