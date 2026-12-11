Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0873D606A327
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QQlxCq8d;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=KhP2/+FK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D870940BF0;
	Fri, 11 Dec 2026 13:38:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2B7uFi1w99J0; Fri, 11 Dec 2026 13:38:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 196AD40BD9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996289;
	b=XrUvB5hAS52B4kfGSwHb/gfNiBnF2Yy1aOTfWFiFZJApwWXprAf/KtAT4MgDqNcWHgqV
	 /aunQ+5KgkFYeOrOUVZ0hKddJqpRs3xVxknupqXRGUqz+CjzIN0PxVZzwuTyTD2hqyT7y
	 BjTTeGBLVWAvKMR2JuwBHhhzcBhXvuFUCZxkm+uFCLkkAjqFXI1zWPSVP0ZGskZyTCkJS
	 /zYiV+PvII0lnsnjO/5izQTslVHyuNT6vC4++FMZ/7cGP4V3vhjuV9bqQUUnlzSDFfFPG
	 1qV49YZ1VlJxqKOrrcePBATZ4lEzFktNnJPxeL38wniNzoU6MynqD21EX3SA0BNgR4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996289;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6kpwRYD9VQbInidGR5f064aD36cybooFpPSIm+Df0rw=;
	b=pkjPJ2Z+tKoavFpIYSzsOKjixpSe/qY8MLyAOYiHdOiar3kKeenGsYGhsk8GTP1FKCCC
	 /RcFKhUnT3XoN0SL4l0mZBEX9Nde3sonKPRukTcPjGW7uuhhj1SvoCavsu5SvmS/fTs3L
	 YSDTlxVUJa2h02R1VVc//Eeh3i3OW/AxpuGh1Ow9E27LMDfsnC3pRvdXrGxN/D5eTQURU
	 cC+rU/vSYu5MuN8LteH+gfSyLbPFzua2Fk93j5bbaOPAlWkiTfcxwOAcfHuXIzZu6fBli
	 XCVwfeZsxyzFtUlR7fM19O3K43Kx+v9aljTojzWiP80kePzky3HoECKLP21iEp+Zt0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996289;
	bh=6kpwRYD9VQbInidGR5f064aD36cybooFpPSIm+Df0rw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QQlxCq8d4oOMxsVOSvbx/4puuisuWP3Yzb3KVxndoPRMoO+AWpZfFvhkQSfoYx6t6
	 Ova9sldidiyL4XiavzkJD+6nTvyFmrxvS1ALHyWm/a3R29ceT34dAHQHEJENBfj5xf
	 HGSw8pKhmLZaNcx4MQ6hI3cXqKvezqMHPuyMtshUjnyx4ePwCBZCdbeO3JICYiinrB
	 jwehFS+xmAPRMjlXWPu24z7P3yOiIZmvxPjUdAJaEzxdf3HA5EtgszARIMM98zEM4j
	 Jtqld8kJDr4JsP72QF8ISh3Cww1u2z6r38UYb/ibNSmXmPgaqieEYcK6aTLIQyKhTm
	 US08relAfYeFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 196AD40BD9;
	Fri, 11 Dec 2026 13:38:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 76850325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 68699406A9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5mEDtAPGw5Yr for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 93766406A6
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=KhP2/+FK
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 93766406A6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:56 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bc2e1bbb7dso3990945e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996275; x=1797601075;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6kpwRYD9VQbInidGR5f064aD36cybooFpPSIm+Df0rw=;
 b=KhP2/+FKocNgA8xe3AIUN/kQQUGL033SauFukp1aIjiS5evZ+B5RY7bHipFAqCX71d
 hP9Mb/3VjyHxdpbTZ1uvEAzPV3cI3w2fpMYt+J70R4T3UixnABUjdo+h5gFwG/HLyDCi
 1k8fcsXL4BxWGe7Oojz6YsPZmTyHfm3Bh9gKDpg6KYhu/Ymn6tU47ISwpK6Lp0xG5ha0
 +RrgVx+WFEFz9MWdY8VjRXK74fTvJSRPgbJ/z1QY9OD601ldXzMD5tAzGCNsvF8O5VGL
 ZSsMYG51DatomXJoejSA2ypf1Ao+tNGlx0bDRCyJ9M77O672L6KUqdMmZkIMa87PkJ/d
 ueNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996275; x=1797601075;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6kpwRYD9VQbInidGR5f064aD36cybooFpPSIm+Df0rw=;
 b=vkE70d2nl7/ONQjnyS370o/AqXGyxGJDezJP+OZ6LYaWGsnbG1uJzUqxvIzpJrpuJT
 TFk8tPfeVCiK6DYnjtZVeCFHyfVikSmahPqEgsl0ESUbNR+35hryVBvU06zHAijEh+7n
 v9WKvXeL0da1TmNSf/pLq08bCTxu2scjR1oUWlHjCMm3OFczfKrjj2vbyZ9Ikj0bql6r
 owAgg0iZQpriCnCQ3xWXfIlTxVk1DaUbttgEaNaso0GAI2Ean/HNowhtr5Ibu842xPuP
 0cTuwxwkA0ux7JRbuOeqiJ1YBkCtKZ1mqtoQrH7R26Owh/9bgzhah94MM3F7wFAY2unE
 AQMw==
X-Forwarded-Encrypted: i=1;
 AL+hErFN2DcQKDICqRX+p388W29as+XLzhB7dNrwt2+Z+EfQ3qn69/ext31pAiCv+xaNofzG2+sfQYY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+dBu/yk90IVcYQKJA0VjVSKVMreVP5VbcnxetcCJC8v/QlbDcQ
 iDDfyTZvmWrpHPaLMzwWPOT1x9I/iPSlYLogKRt+2g9mep+wsa4SZ1vHZGW8mxZ4SzDOx7+2+pG
 /xvmcqOY=
X-Gm-Gg: AZFdTZeLkt0P/voP3al8eGVaZky8m0R7J795UiNvggUphWBFM0jlPZOSd4VhALP2bhY
 x5OPC3RlX4JRMc7+FqjlV/i3yOVINRC1cgMYatIida1oPXCZB2P+SJDxUUGdnXsgAx4RB0WjWcN
 kUcQtFkk4d3oxyprsc00WzoHaOfxUJ6v+65nbQOFcUT0iaIHWV49iqCSyCvTx6OLebb4/Q1YSyS
 zNDB1OQHeXF7KTWNmL/J+CPcJFOgRGoLYR2vA41MNMogqYHmBuhIx+NrG6WZ0S7JoorWU4Nw3Nz
 7kPjbJiLs4E4jf15LDJw3RRTzAHhyGvDE46hw7BWEduDTTOUmHFYu00K8M10jzt3zZrcA7X0gVD
 rUo76ybX8FYtfmW3YkCaQ1cHUeii2eZVERWnG7QjnXlbgFv4DM/fhDTouE/zrpjJAu/3ty37+hP
 05FtBkaK/zSjSDHp5s9R8OJo7x4YZ05Kfps17h93LO9pwVt06AKoa/DKhXo/wZIOSWtTrn4bEo1
 uFAP6xSE1heDEVJHS2Uihl/HzQ15AM534oEyIK//oUbOnszmCEt0jmvFo04oFlMRj+VYfgzG5Rc
 xsgBS2uwAWdZsn7O2gM58Ej/YK7YEfeMtxBWDsDKUMpIzRsGlKQdAx4M0bEVQphlFC96VhZ9H2+
 c8aMFgsmHN6gRrwNBtktvYJGkOIAtNqXmAKaFMse7kyk2s526LrbSimwMz10owDMnK8IkzONgG+
 ZwZrLNhEAXXajc+SjhCUyUFJ9RLSEHYlNFlGC1MsbWcAst
X-Received: by 2002:a05:600c:c168:b0:4bc:231e:bfa3 with SMTP id
 5b1f17b1804b1-4bc27a1b873mr52991275e9.21.1796996274781; 
 Fri, 11 Dec 2026 05:37:54 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:54 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 12/15] spi: atmel-quadspi: add Microchip LAN969x support
Date: Fri, 11 Dec 2026 14:36:30 +0100
Message-ID: <20261211133730.975206-13-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for Microchip LAN969x SoC-s.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Follow the upstream Kconfig change that makes ATMEL_QSPI select
  SPI_MEM.

 drivers/spi/Kconfig         |  2 +-
 drivers/spi/atmel-quadspi.c | 11 +++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 007ad5e7733..791c8c964ea 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -103,7 +103,7 @@ config ATH79_SPI
 
 config ATMEL_QSPI
 	bool "Atmel Quad SPI Controller"
-	depends on ARCH_AT91
+	depends on ARCH_AT91 || ARCH_MICROCHIPSW
 	select SPI_MEM
 	help
 	  Enable the Atmel Quad SPI controller in master mode. This driver
diff --git a/drivers/spi/atmel-quadspi.c b/drivers/spi/atmel-quadspi.c
index b2b96e1c4b9..d830c2cd5bd 100644
--- a/drivers/spi/atmel-quadspi.c
+++ b/drivers/spi/atmel-quadspi.c
@@ -24,7 +24,9 @@
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/ioport.h>
+#if IS_ENABLED(CONFIG_ARCH_AT91)
 #include <mach/clk.h>
+#endif
 #include <spi.h>
 #include <spi-mem.h>
 
@@ -1311,6 +1313,11 @@ static const struct atmel_qspi_caps atmel_sama7g5_qspi_caps = {
 	.has_gclk = true,
 };
 
+static const struct atmel_qspi_caps microchip_lan9691_qspi_caps = {
+	.has_gclk = true,
+	.has_ricr = true,
+};
+
 static const struct udevice_id atmel_qspi_ids[] = {
 	{
 		.compatible = "atmel,sama5d2-qspi",
@@ -1328,6 +1335,10 @@ static const struct udevice_id atmel_qspi_ids[] = {
 		.compatible = "microchip,sama7g5-qspi",
 		.data = (ulong)&atmel_sama7g5_qspi_caps,
 	},
+	{
+		.compatible = "microchip,lan9691-qspi",
+		.data = (ulong)&microchip_lan9691_qspi_caps,
+	},
 	{ /* sentinel */ }
 };
 
-- 
2.56.1

