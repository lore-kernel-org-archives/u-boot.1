Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FAB7606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XQHo/1Cr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDsVJA6Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E01E34074F;
	Sun,  6 Dec 2026 12:43:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ol-Fs2k7EjXg; Sun,  6 Dec 2026 12:43:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 36F2A40733
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561024;
	b=TwGm3d9NpZXphZsyYl05X4ay0932cSLYWvvuvLgQvo5fcGu+1Cpf+h3v0x1sLlA67b6y
	 AEK1fsjIqnG1n5tUkopgLFZ9dYS2W37hGSlmt8iJ928ooMNdhM3cILD+Xj3avsbK2AxIa
	 uX7YL7XOnaT75QX/hCziczrOKtYzU0X8snxf8IQSUiTSYiYH5+ZthUSVg0zn8jIZzdGrG
	 N24LJh7TzEKjxP4+NzHlMdFzsOaajDa/O6FuXEEr9tBXYWfiGuyHb9qRDT6TyS4HRHn2N
	 IEr7RM/JJFJfSzJdiYRbbxATYhAcJsQTAKJbsJ5B+XKC7pS+cZqeXux/L5LHhXIC+IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561024;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GG8MRFwm/y9KZzMlWRRKb7uW55EKslAlemKVITcye30=;
	b=F3TqFL0xm+HpvUYf02+BrMa3qqA+slHpxtxRVuv8CnNmlrde3rs0VHH0nBNH7aVLFQxz
	 GAKY0mgMaFPigdwutHvKhGD1uDO7Lqh7XOLr+JTjT4y3DJv7nICZCttBL8RzLz2RUpU6d
	 0+xicjXCO6U09ezB0jk6E0UeRz1DFR52pOM53pez2FvNOAvOSIt7Vjrt7GJ81G7tyTXic
	 cN+pn5FNbLbuMmUUcPKkiK9SRxBX4bFbzEWI5noJofI+7UFknOygIk/DPZnXToVD2KAG0
	 uDPaQ350NA9zBZ3Qh8+xSEHSQ5KYkFwWZdcTrd99QscEdz5DX6W1KaqxWtnHJ9PaHXw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDsVJA6Y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561024;
	bh=GG8MRFwm/y9KZzMlWRRKb7uW55EKslAlemKVITcye30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XQHo/1CrWEdg/iz1qGZBuP5poo8+3MdK2qBY/aiwZtRHit4NkS3JZ6GXtknKqx6P0
	 GppW2lX1hUaU3e/L9zybES5mRzwokiGnoPimTtes1hPJc8Gmy+A4biRt2/Z71kSZgH
	 9Yleh8vWaEnYO9l+svmJptYS4iu8FJQN3WGYwFeyPd6Uu4VPHfaUNOPZslBWCIXl++
	 FQo1Wy1Hx+0HN58j9CsGDO92EfYjSv2eCSUh3CJNyqINNRRh289fUxxpbOiV6X6dwG
	 zfB41g5QtZUoCOD/OOawuRTFPM1mutpqoONJTQU8Ga5kU5UBc3iA/aInKXbJDAcF56
	 ckhmUKpeWGTXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36F2A40733;
	Sun,  6 Dec 2026 12:43:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B2BB72FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8BAB040760
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FaBOdc7RUtUn for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2266640741
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pDsVJA6Y
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2266640741
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:31 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-6b1afdf5196so1061691eaf.2
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796561011; x=1797165811;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GG8MRFwm/y9KZzMlWRRKb7uW55EKslAlemKVITcye30=;
 b=pDsVJA6Y+WTBdvbz3BfFgbXjxY06QY/RX6PPror2iRAbctaeAeDTxNOurD1aNOjafE
 tDnMnpd7sB2qvn+USrBIJmKu62dwE8N9+GkLXjVBzPCHDp7hIRG9nh//nL/tlP8jkog+
 yhJTSo+W0oQin9RuSLZdQ5KDsbwzWX7EioqaDJeaojEcpXS5RvQhx8By7v6IDDg4VZwJ
 cpJTkXhhgVLitpWap5wrFWhs0Qrz0+VEWYmOhS13GhOA3fe/WVeAVSi/aWdumO18b7a9
 AXKf5JLCwwA+oR2XhaRVdK/0O2bevIJ39Yg53Df/4a1gn2dDoD2y96rsA/kTQ3zAMlli
 D/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796561011; x=1797165811;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GG8MRFwm/y9KZzMlWRRKb7uW55EKslAlemKVITcye30=;
 b=C6FiHc1sK90FB1WwxqovpCPRndVzMrF9EwUfVrBfmQZJhuiCkmdwQID/KxOkDxt2en
 5T2ihiRCdtEl7ci3v5zVOw14rQ5Q9dLpciMCeTS5h4XjKKstmCpQDr1CjMR3c/SgaGvu
 Q24/h2xN4P3p0FkftYcf0NKXTQkAG127PadZt3ufntdcfVrlaCyvBBGZ+xSgOp3ppFv8
 W3Ntac7yYLTVDkki+eU/6mN2gE0dzSBJazC1d1T3dZD9anog64eg37QcZP0B0A0es7mG
 k5V7k2gAGcN9Cq6h7R1adWNIZdp8fjXrjjPrRH8nkCb2GqTRw5wYXMd0c08v7Rp/in42
 ftog==
X-Forwarded-Encrypted: i=1;
 AL+hErGvpDftw87FunNhz7uQ54qHqSIK7rge8tQP0JqDg6/F7yN14meGQt4zcRE7HWGbDs3LZclH1K4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9qICVH91QWe46dVZBsR1clINIzXs3VDEA70c+V0yXJh56COLtF
 gGQqiTSYVnY/Sw+z1yHKugNRL3TTfv484y0B2rLmQH4Jp4RpiB3QwyCM
X-Gm-Gg: AZFdTZf1lURyD/jO5sFxSiMlAXd5IKOcjJFaBvrbaVYiOLUE44IivupbNZ+OcJa7em+
 qYk2L7t5e+6avHNs1yrs1i2DAGrwKuNeM8Fw4xsYyaA8tbSdaAR4JAjggcG9B9gO6V2j0csSO0o
 uN/jJwyzCI0cSSZb8hGhQGOM4N9CVCUwb04KLfhXvmMEtqq9ZSMqb1oDLqz7d2BzG+xTWhtZBzL
 ZPtodaCr7UZvM9hAEZMtkfAvLoXJ+I/rQtO2bekWiWdExskHte38BPYoMzMR0JQsdKsMmjAVImO
 Urg1A3SL7NERn/RCqIiPXF0GMUjIKzfkgqkgmL3+wxzm9s3GvHjB0Ts7+hm+pFgdXpGtok4pWTT
 1ykcY0IqcHKJ4LNCXU9SdeNUDhYAxZo7YkDDGATXVLJWwpRRkRmUour9BrGfuNcDNL+QkF4HIcI
 VAFP0UH8x1PIxJtU3nvuDxgYkAkXqQpl+QYJ/6iqPX8/lFkfH0sJGdWSLouwdjMAOPh2aFoTmSj
 2snW4mNq8BzTDFOC1eHLCBaVb9kNxXa3p5iSBpuyZYzwCFlYqLftusaQ7rdpct1d4bq1dNX+gPi
 gQiSZC6nBsq0XbN4NRUENnGubrqgpsf8nM4eX7c+xNX2kTqyx2dgK5Z7kdHhj0iAFhqCWWYH6P1
 RbqttA8eGSDwhEEIyu+prHsBmWXrWff4QV9ODFFE/dV1s4+ZOqE4hVb/NRrhpHrsYu0eolrVdm9
 LJXdYCtlZerOhm/kn690SLw4sc9kwFCQ7nQ7zi2RG678+hzzA9VOPgxQ==
X-Received: by 2002:a05:6820:a64b:10b0:716:dba8:a185 with SMTP id
 006d021491bc7-71bf21b17ebmr4487128eaf.56.1796561010879; 
 Sun, 06 Dec 2026 04:43:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:13 -0700
Subject: [PATCH 16/29] mtd: nand: sunxi: expose only protected bytes as
 free OOB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-16-0b50b0d379ec@gmail.com>
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the hardware ECC layout, Linux offers only metadata covered by BCH
through AUTO_OOB. U-Boot also offers the unprotected tail. An application
can therefore write metadata that Linux cannot retrieve through the
same interface, or count on protection the controller does not provide.

Keep the protected sections in their existing positions. The extra tail
is still accessible by explicit offset or raw access; it is no longer
part of the automatically placed metadata.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index b6d6ded5ae3..fecc427ebf2 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1883,8 +1883,6 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	layout->eccbytes = ecc->bytes * nsectors;
 	if (ecc->mode == NAND_ECC_HW_SYNDROME)
 		nfree = mtd->oobsize > layout->eccbytes;
-	else if (mtd->oobsize > layout->eccbytes + total_user_data_sz)
-		nfree++;
 
 	/* nand_scan_tail() also needs a zero-length terminating section. */
 	if (layout->eccbytes > ARRAY_SIZE(layout->eccpos) ||
@@ -1956,11 +1954,6 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 		off += ecc->bytes;
 	}
 
-	if (mtd->oobsize > off) {
-		layout->oobfree[nfree].offset = off;
-		layout->oobfree[nfree].length = mtd->oobsize - off;
-	}
-
 	return 0;
 }
 

-- 
2.53.0

