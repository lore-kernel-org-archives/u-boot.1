Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C73606A334
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 14:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ylphW4c1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWPsJdvu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11C9C608AF;
	Wed,  9 Dec 2026 14:00:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 68i1p0jkvxiG; Wed,  9 Dec 2026 14:00:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0E4356085A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796824815;
	b=EOklf6g3e3YZIfKGMstMPbf04dEFJQPA10Zl60q69IQVExvnD+AW4Dd+XaGhRRiiCUqU
	 mfrc3yCwFcLxf/DL3ujGxW169+7pCHnbB/lHPeTlkbLgRjwtJ+KcJ3sC5RuXGMyg1+FlN
	 EZ1E/pAeSCH2VcVqvYykgvD2L4ZNRGd+UrjyDai7jeFxa18/AmoG6BWVzqipCB1t3kWCI
	 lVmgsN/9Kupho/opIW+McJnBvoYtaJlXHznymaHOYD3zPMFrkn6/hs92gUwSd/u6TBaHD
	 34yfOLtrvOAPfW1Gg+5F8uVAszRBdaVr7/rsNi8Bdc3LAeghxGAMsc0rE7jpc7Box8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796824815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jdlBpmpUQFYjbOsxojgQJOM92vVEGbgkF3+A9XmjTQY=;
	b=d320ARr4IPTglep84mkHZ/dPXNdZwAL7VUn1z18yxiKRlaNXtxxbuX/wteTMNvsO4BDr
	 5PlpmgD9qhWKzrKc4yn0VgLOF4TGYjFV2vYZcNlfws1Vy1Yu3B2nPJSxD8MsdZgq3Saho
	 TeFDB31TiKX/mu39WJLVH9NPIqwEGonXpKCnfBLldTyKoIJjefPQGgOvNCm0qEZB/aDs0
	 uHg9yOkCprowD2svufpxf3eduD511HSuaZ1pJyUHWcx1eWJgoV6+oHfRoRHJuxy8JMu9P
	 iOWvznXg/zbikRZTIfP8sJbj/N9pe8cFPYCWcnlPMKz2w9eKA//N072KHocGC+m9mUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796824815;
	bh=jdlBpmpUQFYjbOsxojgQJOM92vVEGbgkF3+A9XmjTQY=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ylphW4c1Z8OVyaKItvFac83Abjgr9dDIqpsnuSWNCPIWBtSi5Vd+RL1u3EnpzZ9oO
	 Xrf98d2uUrPbCmAFQWRsaYCB0ACFPvII5Yx0abArqp5pKpReS72k1etkCh2jBvhbHR
	 08cpARI6A1BkbQPiQPqw/bnTzwOiekwO1jN1pDvbRucuMuIGLgjNN2eVP0dm1V5k7i
	 KWaK/OA8V3MpdorUpVN6ByB5D8dpiDvYCJAjfKf1ht8Z9ZrEAiXKsRX4kbUDs5rA99
	 Dq4B1wh7j5fA6wA4xoUP0RJR11q/CHG4okH74z826TIonQQ1x9isJX5iGYa5L4JnJQ
	 1O1Q78YL8W+og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E4356085A;
	Wed,  9 Dec 2026 14:00:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BF5E59E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:47:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A4C5580EF4
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:47:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IxWzbxiTpE6M for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 08:47:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A48FE80C84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1033"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com;
 envelope-from=gigadevice2025@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=rWPsJdvu
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com
 [IPv6:2607:f8b0:4864:20::1033])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A48FE80C84
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:47:01 +0000 (UTC)
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso441002a91.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 00:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796806021; x=1797410821;
 darn=lists.u-boot-project.org; 
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jdlBpmpUQFYjbOsxojgQJOM92vVEGbgkF3+A9XmjTQY=;
 b=rWPsJdvuZJdokpEX1JPpy6qOo8OsVZsOW0AHFNhNV7SQ2IXTXc4YXJnJf6raaNu37x
 84efMe8bkNJu9tPIuP+ybK0+Px2aIYtW/TXCvJ8mUm13yowtabV7AWvi6ekzk43h0Un9
 vAn8oQleyVSClMpsTJZxar6eCFB2YKgGlpWZI8sNgTKsxXusYMzELUFe0yEnWZQXrPtP
 m8PAYonK4Vq/kSmCyBnmDvVchoMaaXJGxb/nxOIS7tU7FFzj6lROgb3ySvyM8AbpB6q5
 W1H6ksAQmfufCQi0m9+QY0VNWpo3IDX6OxDIcDPli9aLEAs0LHUunb4u0VAS0oI09EJN
 uYbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806021; x=1797410821;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jdlBpmpUQFYjbOsxojgQJOM92vVEGbgkF3+A9XmjTQY=;
 b=Xv0hTb1Z5OSqgeat1+msFaYil+zo/fXlNZZE/2o8QvRqJtKzfu/2dnMghZOPo5a1/K
 xQPOkklGcPnJTFQvorsbUTwnEmoL8jAec0Podt8YtBOm+KDK8ZDAlc3GW6qd4VstZ+Ui
 7E3/5zaICwvlqws1bwzCtna2K73s0PXw05Mu4vYN3sfug4/zkJiZDqYwms4VFViCyEVs
 TZg3+FiaPeYPBxMldAogQsetDTYeaOkeh5IWwWt0M0RtmJCduHZccysT1pkai/kvJSKs
 c3jMoxDz5BhpxBWKpYnzlXWN7pe1RxLw7En5s7X1RUq2KIeLcVXeNY1YkvQVMmxmqKqS
 UPHw==
X-Forwarded-Encrypted: i=1;
 AL+hErHIHWIB3sqgh+7ORfqJt4vbR8jks83mPM0P9s8jNs3m4A+VgWapiZyElt6n5gC10nKQ3A42FRM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEsFMgEPhsoApLxBjBfzqP6i28XzZ4J7taXiuG43J22tcoiCym7
 xiM8F1chG4gy0GZrudakhk7MYIASsRMHnxhM1++QBwBIPZXa4A/GTaVT
X-Gm-Gg: AZFdTZc2wUMClb3+q/WxCPmac52Vqdx5Bdif5CVB6Ubp+KOaaHWMh9Df++ve494S+0c
 Ue/5VtQRAzgV1QMC1T8kIilNNmhUd/umS/jySnG5jGxPYs7x+iZ/btjdN3FQj6APCPfNS1ulBZg
 ScbyeGMFUeItfSSnAPWd5UTLqG7YheSykH8Ov7nx+BbRyPAc9SNURuxZVImXW3xbdXiHtQo/u/V
 CbzmM+aqMdAClATuhfOMCqVbtGyM4L71gRxTpNEyPQi8LiIWTkHn0iz8UWF73ropHLB25FVgG8q
 AtxW3iwBHcU1qekokz+5OOywr+QiSGhuR4UU3VUQgxOHsB0llcCkFOr0HyChuPQvbIAGAAoZ5dq
 SzGcoquHYF3mdFbOvdR76zXH4VKbvjB0YFFrDQqasPLLs6fVDZypMJuBZAVYBGuRqWBOHVTrIs9
 8AB8OCO/l7FZgMM5uD5SfRz7nsCqdtjvukF+NospNTGMZndAt36sgNcmc9k3mqr0A2lZHxBeeVj
 TaJxkB+yv8k5wNnqOyBHuewiUaVL8IQ9+3tqX22lGjW96CrT7XxGRHf96z7w/VHToKehTnx/EtY
 SC5OZE7RW7JzHvGfYPe7F0ow/7KyNKZa
X-Received: by 2002:a17:90b:4c52:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b86f361747mr2661604a91.19.1796806020695; 
 Wed, 09 Dec 2026 00:47:00 -0800 (PST)
Received: from gigadevice ([218.17.198.186]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884cfb3b0sm1163684a91.17.2026.12.09.00.46.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 00:47:00 -0800 (PST)
Date: Wed, 9 Dec 2026 16:46:55 +0800
From: Teng Wu <gigadevice2025@gmail.com>
To: Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, teng.wu@gigadevice.com
Subject: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55 series
 flashes
Message-ID: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Mailman-Approved-At: Wed, 09 Dec 2026 14:00:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add flash_info entries for the following GigaDevice GD25/GD55 series
SPI NOR flashes:

  - gd25b512mf  (64 MiB,  3.3V, 0xc8401a)
  - gd55b01gf   (128 MiB, 3.3V, 0xc8401b)
  - gd55b02gf   (256 MiB, 3.3V, 0xc8401c)
  - gd55f01gf   (128 MiB, 3.3V, 0xc8431b)
  - gd25lb512mf (64 MiB,  1.8V, 0xc8601a)
  - gd55lb01gf  (128 MiB, 1.8V, 0xc8601b)
  - gd55lf01gf  (128 MiB, 1.8V, 0xc8631b)

Also enable SPI_NOR_HAS_LOCK on the existing gd55lb02gf (0xc8601c)
entry for consistency with the rest of the family.

Link: https://github.com/WT-886/DATASHEET
Signed-off-by: Teng Wu <gigadevice2025@gmail.com>
---

Tested on ASPEED AST2700 EVB (U-Boot 2027.01-rc3, aspeed_spi_smc):
verified sf probe, sf update, and SPI boot across the GD25/GD55F series
(e.g. gd25b512mf, gd55b01gf, gd55b02gf, gd55f01gf, gd55lb02gf,
gd55lf01gf).

Corresponding Linux SPI NOR patch series:
https://lore.kernel.org/linux-mtd/6377b02c698e42e9b1ffcb92d4d4b367@gmail.com/

 drivers/mtd/spi/gigadevice.c | 37 +++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi/gigadevice.c b/drivers/mtd/spi/gigadevice.c
index b961d9b6c98..cfafc3ad8cb 100644
--- a/drivers/mtd/spi/gigadevice.c
+++ b/drivers/mtd/spi/gigadevice.c
@@ -42,6 +42,21 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	/* adding these 3V QSPI flash parts */
 	{INFO("gd25b256", 0xc84019, 0, 64 * 1024, 512,	SECT_4K |
 	SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)	},
+	{
+		INFO("gd25b512mf", 0xc8401a, 0, 64 * 1024, 1024,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
+	{
+		INFO("gd55b01gf", 0xc8401b, 0, 64 * 1024, 2048,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
+	{
+		INFO("gd55b02gf", 0xc8401c, 0, 64 * 1024, 4096,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
 	{INFO("gd25b512", 0xc8471A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd55b01g", 0xc8471B, 0, 64 * 1024, 2048,	SECT_4K |
@@ -56,6 +71,11 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd55f512", 0xc8431A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
+	{
+		INFO("gd55f01gf", 0xc8431b, 0, 64 * 1024, 2048,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
 	{INFO("gd25t512", 0xc8461A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd55t01g", 0xc8461B, 0, 64 * 1024, 2048,	SECT_4K |
@@ -128,10 +148,25 @@ static const struct flash_info gigadevice_nor_parts[] = {
 		     SECT_4K | SPI_NOR_QUAD_READ |
 		     SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB)
 	},
+	{
+		INFO("gd25lb512mf", 0xc8601a, 0, 64 * 1024, 1024,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
+	{
+		INFO("gd55lb01gf", 0xc8601b, 0, 64 * 1024, 2048,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
 	{
 		INFO("gd55lb02gf", 0xc8601c, 0, 64 * 1024, 4096,
 		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
-		     SPI_NOR_4B_OPCODES)
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
+	},
+	{
+		INFO("gd55lf01gf", 0xc8631b, 0, 64 * 1024, 2048,
+		     SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
+		     SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)
 	},
 };
 
-- 
2.34.1

