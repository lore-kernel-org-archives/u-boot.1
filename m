Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58AB606A326
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 08:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BrrWGnNF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGEzQd5C
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86AB860B57;
	Thu, 24 Dec 2026 08:02:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BU4ouhvqSl7c; Thu, 24 Dec 2026 08:02:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0F96760B19
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798099378;
	b=jVw2ar/65w/kM9oAK3EYpuMY5QO2CjEoxTarl9wLAE91YH7uKPSrYUUW5BR/nzCC2tkH
	 x45H8sNgwTDHl0XgELOar9Zy7O7QlYqfS1cJhSgOSuZHB4QLcTuiHp8H1c5Qzd+PqCNpu
	 EUy7AKq19B0Q3aurPoiPXZIwmlnD6XIY4iw/uhxXu/5fa6C7gLBrT1+ljkPSPxqokdazb
	 uaj83XFngqmh+SvKDlBktwzut+8QgHNLo4hAaIjHGeeiklT9B7hK/FXEnG57gD1CAIKC2
	 RD6xMTIqepMx3IPwkTIC71gNJl/xZMR1d+K7mjNTmXYpkSGyBpqK9Iis8UoeI5AXNCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798099378;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KKBGRXA5T9LHprbMtbH9/5E1T7khk7QvrU0/hWVd3G4=;
	b=AF+RA5HEJk3dRsAnFHOyfokoArpH+0ZEjcLUVLcW8kbMJ3gJWDlZBdTE93C8Qs1K+CrM
	 26YxIw2lmk27oLDjvjDjPGBNOqlc8oIpsFOQlF7tWHgyHmv3iiVUtRpYgErWeDX7LouAd
	 m3POIKnavU0+7ZNDvzkXGEA+WDhRYdM0okBuTP9bbIAoiupaQJhZOCd6xRO9rc7hHspbY
	 4KNkoTgH6mv+sJRR/r9SAE3zmED1Wrw3hybG0hK5NJOuN2L1HCUT6mTrgO7DeSaWakNT1
	 ra9rsSKbS2vDfbd3XEM+1316m94k5LUxTIFIZtIye2/NHulztXt730pleIvn2D12N7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798099378;
	bh=KKBGRXA5T9LHprbMtbH9/5E1T7khk7QvrU0/hWVd3G4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BrrWGnNFDL1cawgEQZyZurmOQIarMzlkpvhu5qvoeojGYo2KYtCNkilFSORiocuOt
	 1IdS3j6Mc/+UcXOwTvMz6brdf2AaVSJgX0TA4Nv1feG5l9pJUSE5Ha2zeu3UzDFbeJ
	 MS+9NeFMaFey/2wSuY0Isf9Al1BUiOMAHExeq368drmkZkzf1tYieZ19YScS7FA+ce
	 3Gs0bN9Is2XBZkXQKNB9xWxrqXVZdrHcaSplvgsBvsBLPkiPjHpsua/lqoevyhS+km
	 V086DQeSMxV0tqEgxPi7EJffCkAudAG2TKo5CMzHMxZKf2nGbudW9wmqhkI8U2yo0n
	 DGgchKrRCinBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F96760B19;
	Thu, 24 Dec 2026 08:02:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F2F236C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 08:02:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D8CFA401F3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 08:02:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cx9QqXrY6Z38 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 08:02:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E1D824008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::536"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::536; helo=mail-pg1-x536.google.com;
 envelope-from=gigadevice2025@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=PGEzQd5C
Received: from mail-pg1-x536.google.com (mail-pg1-x536.google.com
 [IPv6:2607:f8b0:4864:20::536])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E1D824008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 08:02:55 +0000 (UTC)
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-ce15b24ec2fso1041672a12.3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 00:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798099375; x=1798704175;
 darn=lists.u-boot-project.org; 
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KKBGRXA5T9LHprbMtbH9/5E1T7khk7QvrU0/hWVd3G4=;
 b=PGEzQd5CwZFcmqBtAAu5FyM4l1X7kpW98+XiGH9nqF3g3XH0PD5R+nymyRimTAD435
 4zStlN2xUNsvIeHCTiNlBeFs8jwK5rhIrrXEi+6MU6jHyhEt3fzZTWMIzL8s9FAATVO2
 E+ghKOV0YtYjMVZNuIzBNxlpodr+E82K2bWnRIg+72k/1O4wxh7+VSlokp3W2rdNibQV
 3jIzyUHBYNMXK4pfGvlvigcxMooEH4jxb02v4sX7LB0B86okjaQAejc/7hfjLch4yyJ8
 KOGTczw5z2n0yIc0+sSa8tE5QtMl5AVBYghH2iwITQFex+Uwuw8FB98NFpqfJbOK291B
 zr0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798099375; x=1798704175;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KKBGRXA5T9LHprbMtbH9/5E1T7khk7QvrU0/hWVd3G4=;
 b=nPv0+T4U30rZp9WMcRcZQ6CTLrO/t/8zU+88c2jfHhFZ4RSWJPr+kLASYtpLYEZU3D
 f3mJ4T1IKNtwrakn08LC/VMInQdDzORDwyKoGK9f7BRFdwFBclkHWi/8EGloquKl9M6t
 IDBSaZMTsbyrN90/4EQFf9DwRdQPh01nECYMF8H8Dr38He7fm/pUGfBHDSVN56buWQAd
 tC8F/VbETCz2YJFxgknrmOBqgmSP4Ze9mzkp8J/iGHKM63SscmPvhST4wRQ8YheJvwP9
 8nTzc4c73IRDtRvI0YXNiEVW0oEQf1WUsfPhPBViIa3NwR2VyBON+ayfZeDEwMS+aU8A
 Kcog==
X-Gm-Message-State: AB4q+uHlmWTBZff5IgQl7cjKE9I7pvCRV0KKNhrhkVrQBooS/fE8PWrA
 T/g7M+yn4OiaAD7WDOz0ejRbNNWCujkwvpRvO5Iws9UTJO919ieuTv3h
X-Gm-Gg: AZFdTZd1Y3/CkdVN4JK8gzUMjUxO8JE/38hTVfsVlkwuon9vEJ5AYw2YC10a4L4LLEt
 FrzAdFh5jFN9Vtq541J5/FbXoCphu9MfwCZmWuJ9ImV79mlexeLFRvRwhcNOfqdXu0DgFP6oiKJ
 R7Y/ujK9kWN5PkFQjbtXGympQUAhe4uUrcdKltBa0DCaSbUHxnFg7wf0Lsf2PMHsjjz/2rZ9v6X
 bBFRAt/FyblNhsVY0XIcORuJWZnbkAoNtWHaBWMLfcLoEuyfptGpTWbpCtaKPC737ScKTL6nPON
 Rl97AnYOSU9YcBgTbkWtqZXtxmt741G9PqSd5RwiSqvRuTCm5InuElCRceodvo6OO6PfQ4tlrV+
 z5geavntsEEBMlBGYe5om2cUgTG/jK4/P+K3Hwuk5vtKmE5sNWhoKxeeQgobhXVhlH77KxYUy1y
 BqTu6PoW2jYvDuqOfiTfOqKyNQUDBQSoGx5JusO/fokNcPfCz2Hw7lHhY9PAFj9lqRmJOjibwVP
 YBRCYprq2861ZatK9F4g8efOYm0NvheMivQuOYqh3Nr8J0o4iwcqDwBfxJLehacggMDS5UodFxW
 f563UFl560Xa13LsvbVxoU4vjdbSjTKI+HftrwZQSWqDdGop7+Y7ONID
X-Received: by 2002:a17:90b:3c41:b0:3bb:7a8b:5374 with SMTP id
 98e67ed59e1d1-3bbbb8dd673mr6671248a91.54.1798099374592; 
 Thu, 24 Dec 2026 00:02:54 -0800 (PST)
Received: from [127.0.1.1] ([218.17.198.186]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb79f00fd9sm21724256a91.14.2026.12.24.00.02.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 00:02:54 -0800 (PST)
From: Teng Wu <gigadevice2025@gmail.com>
To: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
Subject: [PATCH] mtd: spi-nor: gigadevice: Drop SPI_NOR_HAS_LOCK for GD25/GD55
 series
Date: Thu, 24 Dec 2026 16:02:49 +0800
Message-ID: <179809936929.760321.15939541669923047404@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GigaDevice GD25/GD55 series flashes (gd25b512mf, gd55b01gf,
gd55b02gf, gd55f01gf, gd25lb512mf, gd55lb01gf, gd55lb02gf, and
gd55lf01gf) use 4-bit Block Protect (BP0-BP3 at SR1 S2-S5), Top/Bottom
at SR1 bit 6 (BP4), and Complement Protect (CMP).

U-Boot's spi-nor-core currently only implements 3-bit BP (BP0-BP2) and
bit-5 TB locking, so enabling SPI_NOR_HAS_LOCK on these entries causes
miscalculated protection ranges. Drop SPI_NOR_HAS_LOCK from all 8
entries (including reverting it on gd55lb02gf).

Fixes: aced9bfcd330 ("mtd: spi-nor: gigadevice: Add support for GD25/GD55 series flashes")
Reported-by: Takahiro Kuwano <Takahiro.Kuwano@infineon.com>
Closes: https://lore.kernel.org/u-boot/179809757695.756292.10240658252164750726@gmail.com/
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---
 drivers/mtd/spi/gigadevice.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/mtd/spi/gigadevice.c b/drivers/mtd/spi/gigadevice.c
index cfafc3ad8cb..b8eb2cc5a89 100644
--- a/drivers/mtd/spi/gigadevice.c
+++ b/drivers/mtd/spi/gigadevice.c
@@ -45,17 +45,17 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	{
 		INFO("gd25b512mf", 0xc8401a, 0, 64 * 1024, 1024,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+		     SPI_NOR_4B_OPCODES)
 	},
 	{
 		INFO("gd55b01gf", 0xc8401b, 0, 64 * 1024, 2048,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+		     SPI_NOR_4B_OPCODES)
 	},
 	{
 		INFO("gd55b02gf", 0xc8401c, 0, 64 * 1024, 4096,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+		     SPI_NOR_4B_OPCODES)
 	},
 	{INFO("gd25b512", 0xc8471A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
@@ -74,7 +74,7 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	{
 		INFO("gd55f01gf", 0xc8431b, 0, 64 * 1024, 2048,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+		     SPI_NOR_4B_OPCODES)
 	},
 	{INFO("gd25t512", 0xc8461A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
@@ -151,22 +151,22 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	{
 		INFO("gd25lb512mf", 0xc8601a, 0, 64 * 1024, 1024,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+		     SPI_NOR_4B_OPCODES)
 	},
 	{
 		INFO("gd55lb01gf", 0xc8601b, 0, 64 * 1024, 2048,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+		     SPI_NOR_4B_OPCODES)
 	},
 	{
 		INFO("gd55lb02gf", 0xc8601c, 0, 64 * 1024, 4096,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+		     SPI_NOR_4B_OPCODES)
 	},
 	{
 		INFO("gd55lf01gf", 0xc8631b, 0, 64 * 1024, 2048,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+		     SPI_NOR_4B_OPCODES)
 	},
 };
 

base-commit: a66f1ed5866a709e18fa91ce5bef1c00b67fe614
-- 
2.34.1

