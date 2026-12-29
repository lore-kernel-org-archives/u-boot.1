Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F11E606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 14:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TKs5lMp1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfwtwiMf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3BE5F80D7A;
	Tue, 29 Dec 2026 14:25:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1d3u7P3oSLCx; Tue, 29 Dec 2026 14:25:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 79B6C80D3E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554320;
	b=LNT5xi2Eb8gPM1/zIwSuoUt5cG8WGrC6Ml421mpKEAb2/w6uOBd8NEu6k9VWTFA0urEA
	 sb5OJNC4ycuwpdnmwOmgSwZbltb+fKuzuqSdqeF4zDsjciIGbwRUXO5dDNpYNomfgAkHd
	 GGO6Zp1dDn/2fPdjgZhCS23vwvapVZBl+J8WdMESuDxjY4yI9UVU0xREVcu7ekPA3gBRq
	 0RNF9IhPa02NZDiABKeTCaF3qyOew23lCPz0FjwWkNIupNmXcTYH6lb7WFRLi0BoQvcfy
	 o0xifWn/cM+JnySRxvaNvfxOU6+ElmOic84/lOFJZsnVn6bwuS+ASMYsuLZpEeWMZlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554320;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W8sWWx3pwxrbex0eLPF1fkU25G163WHgzRUkauQLKCo=;
	b=i5DbBO7C7cSSY02yz+k2n42e8Z6nbERY6R5EAHO1g0r+3hbgH4yZ2bQ4Ja7z9ZfMVtFp
	 AZt86JtUSNwJDsF1q+TBqpE8CdX+IhOExc6F6kvnQBoS8dE542dHkNwkwj0hGZqUF0ZxR
	 +77HZHsQdlGbwzZaDgLy7PkW3rRJF40n5YkI4Ovhj54pL5teW2dtLLaaWSHM8fCloW1FR
	 ErGoz1TpVlQBPlHnp/5DK+Oi8ZArpB8frFsA34fbqVzph4nAJD1DbyXZ2O/unURV5FahD
	 YuPRBPHSjrzDSs7Kb5sqF1sTn52sV7l/gtFzbrTdufbCuXQ4c0PaaY/ngQ4qwwKc2DQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PfwtwiMf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798554320;
	bh=W8sWWx3pwxrbex0eLPF1fkU25G163WHgzRUkauQLKCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TKs5lMp1nB9c8CKf3KxL75C4Wv+1k1nqzvzaHKQMzLYMJktEF7mS0rtCtAT/epOz4
	 5QVGZ4XrnAvs1NEn3Sc0LP7RNACkvb4xOkktca6J+3P//tNCdhK961Y8juG6YzzFQ1
	 COSvQ3ExezZEfV92AHbak0RMNaax7JWa2gXk1gyk5Ub9OLsF5JxfbnBYXHbsTHjV+E
	 +gcOAomLTHrowDy72aL3fidhGqgUhoFE6xJWKXTLte2vaBjhyjHpDNtCA0ObC6ISA6
	 TAymb/CUrivaWeFsum/cYSsH1DJi8cidspGKyoIPWHYLbyoQLAtoyF4kcH7CZVPYpw
	 E+4JLZIisVbiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 79B6C80D3E;
	Tue, 29 Dec 2026 14:25:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C3DA3C4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2258C80881
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5N9dALaRdrnW for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 08:13:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 78D9680790
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com;
 envelope-from=linchengming884@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=PfwtwiMf
Received: from mail-pf1-x42e.google.com (mail-pf1-x42e.google.com
 [IPv6:2607:f8b0:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 78D9680790
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:13:20 +0000 (UTC)
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e18ee32ab6so2768739b3a.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 00:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798532000; x=1799136800;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W8sWWx3pwxrbex0eLPF1fkU25G163WHgzRUkauQLKCo=;
 b=PfwtwiMfzRAgpT7zKQgAfBihLsIiljuDN8bxdW9GRT7YTs5mt6Pr2H+SIUhuvJNfGe
 gL+A/iz177sOMcIWQ7adt7ut4CfCFguXO1+L4ZBqn6Fw/14hDBKSiC2pMzC+z12sGcRS
 7MbKt2px8nuHbJ0bn7njDs4dTkcF+4ssw9/Rj1mhx2PGPE/zbv43do1K6aJBq14ttVKk
 pIkl4rJdnmflP7cMj9GfGNBKJA4cLW7ZubMo0As3M+QMKc2+XAoQlt4rrxm0dOjaXWQ7
 yQPI37ip2j3+xIB2yjuTSl061pjnUnWokHegBgAfq/KplZBvRYzqM75TZRjYkoFtupyy
 eejQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798532000; x=1799136800;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=W8sWWx3pwxrbex0eLPF1fkU25G163WHgzRUkauQLKCo=;
 b=R+n4YB/hsGK6+l3Zj3wXcI+ecNiUM8A9noVM3K5hw1iSmZ3qhxw2fbRK1jR3rnrIc4
 tMC1Ni4CEsYY/hkDIqcjLN7IeWvxK9veB5PpkE4pFUN3LV5HcljzVJzN7IsDeDz8INFA
 f20xvRMUV9yX36SjrWUh09lliy7t+lSmfIsxj+eoo6OC49Db+WZbVdXnDLQUZYowChVY
 ShDjIgyGTONH7CFrPayD1qY1BV5zGneTUW+ZGwVTIoM001IceSrAMiceF38dHKClLFCX
 LACFn3L0G2pXh+XxAZ3T8Wr4rjDvakZFccL+obK49/tQb3z5Atvu5ptQEaboh1X+fYh0
 G6gQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHTJDVoj+uMKvPaSTREAYYdHgf5CabALXRg1xUTi6L2UuK+KLeZSFd3AojhyRI7W7S6oQpkYXk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEva2Xepk6Lrtuo3M2YC+1kgDLeBsmDprJa7Df2jVEDZNp0nU38
 CPU4YOymXxB6H9CI3I21L5KOYjXQpPGz3ezfDw24H77QZMNj1fjO5FYN
X-Gm-Gg: AZFdTZf8X7jwrgM+VJ5vmZIbBJ5nlGVok5g0lKT+ek1890L4MW25Z0UGbUsD7LtJBW2
 ZujtnUyRy7hk5SkoLQhAVUwFOxE/d6Py12In6qcnBobugahaO2MrXF9ptSQhLjeSxqaR4z6XovC
 wDRTV+m8rtROc2TRxfEFtE/L0BpmQRw+U3w74mdeYcz+xYCL/ycWKs0WDXxqAKRm3RgecOGmMNH
 FFE4IncHB6pXP1OwEu7bj1me+YGb1JqXJIe3ikZA6dX8aMqYt7FLr51KwA7dSHeqAajbj/oENW+
 nsy82rGetc7z2Cp0tCXeOBjBzpJDNWJPb+o+V26B+mmsdMwdnHXADcpNqJ5tttYGoptql5cYoAI
 kXdAldTC7vM8WsvUQC0LaiA5rKDqBRGoH9yUUVZMxtS2itRQYBbMpRlfvU9kCf5DP9uVDCZNHp/
 hsi8HeGno4jxIZrm+8H4LiMi834t9J8NlXV3h0cOM9kSHMATqOA/ZSzpNqQEJjrntpOnNyePI/D
 xF34MLS2v3QJegBhXFrz+HfePLq4BGiDRN71ow3LaLD5+1J8KMSzKHty8uHfAzpKDWfyHWZRUR2
 AwISBOwQFghQQYZOGzVWOX4NLjADr3MfQpWjLuD+QfqLi8IHfBYKsbeT/ZutOKSq4rLuhdE=
X-Received: by 2002:a17:902:d510:b0:2f7:4a19:f485 with SMTP id
 d9443c01a7336-2f7723867a6mr201609365ad.62.1798532000162; 
 Tue, 29 Dec 2026 00:13:20 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f84100a03bsm17604905ad.61.2026.12.29.00.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 00:13:19 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
 by twhmp6px (Postfix) with ESMTPS id 1633A41654C9;
 Tue, 29 Dec 2026 16:13:17 +0800 (CST)
To: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 =?UTF-8?q?Miqu=C3=A8l=20Raynal?= <miquel.raynal@bootlin.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>
Subject: [PATCH 4/5] mtd: spi-nor: macronix: Use the octal fixups for every
 Macronix flash
Date: Tue, 29 Dec 2026 16:12:38 +0800
Message-Id: <20261229081239.2695753-5-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
References: <20261229081239.2695753-1-chengminglin@mxic.com.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 14:24:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Macronix octal fixups, which install the octal_dtr_enable() hook,
are only used for flashes with SPI_NOR_OCTAL_DTR_READ in their ID table
entry. A Macronix flash whose SFDP tables say that it can do 8D-8D-8D
therefore has no way to be switched to it unless its entry also has the
flag.

Make them the manufacturer fixups, as Linux does for all Macronix
flashes. The hook is only called when 8D-8D-8D was picked for both
reads and writes, which needs the flag or the SFDP tables, so nothing
changes for the other Macronix flashes. The post_sfdp fixup only acts
on a flash that already has 8D-8D-8D reads.

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 drivers/mtd/spi/macronix.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/spi/macronix.c b/drivers/mtd/spi/macronix.c
index 9ca55fc4f99..dc084d61ed2 100644
--- a/drivers/mtd/spi/macronix.c
+++ b/drivers/mtd/spi/macronix.c
@@ -127,28 +127,27 @@ static void macronix_octal_post_sfdp_fixup(struct spi_nor *nor,
 {
 	/*
 	 * Adding SNOR_HWCAPS_PP_8_8_8_DTR in hwcaps.mask when
-	 * SPI_NOR_OCTAL_DTR_READ flag exists.
+	 * SNOR_HWCAPS_READ_8_8_8_DTR is set.
 	 */
 	if (params->hwcaps.mask & SNOR_HWCAPS_READ_8_8_8_DTR)
 		params->hwcaps.mask |= SNOR_HWCAPS_PP_8_8_8_DTR;
 }
 
-static struct spi_nor_fixups macronix_octal_fixups = {
+/*
+ * Used for every Macronix flash: whether a flash can do 8D-8D-8D comes from
+ * SPI_NOR_OCTAL_DTR_READ or its SFDP tables, and without either of them the
+ * hook is never called.
+ */
+static const struct spi_nor_fixups macronix_octal_fixups = {
 	.post_sfdp = macronix_octal_post_sfdp_fixup,
 	.late_init = macronix_octal_late_init,
 };
-
-static void macronix_set_fixups(struct spi_nor *nor)
-{
-	if (nor->info->flags & SPI_NOR_OCTAL_DTR_READ)
-		nor->fixups = &macronix_octal_fixups;
-}
 #endif
 
 const struct spi_nor_manufacturer spi_nor_macronix = {
 	.parts = macronix_nor_parts,
 	.nparts = ARRAY_SIZE(macronix_nor_parts),
 #if !CONFIG_IS_ENABLED(SPI_FLASH_TINY)
-	.set_fixups = macronix_set_fixups,
+	.fixups = &macronix_octal_fixups,
 #endif
 };
-- 
2.25.1

