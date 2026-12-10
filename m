Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD23D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gw+00GAg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/siFMna
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB06382051;
	Thu, 10 Dec 2026 23:09:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k1xJ6ZeUOS1X; Thu, 10 Dec 2026 23:09:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6047282016
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944178;
	b=jRJ7Nf51X+wnvj8SLvaGnSi2A8BFleLgQJk4JSBz34IaMbPyTOXOYYXTAy9zR0Zo6hu7
	 LTexSFPWa6/3AtsLGeR8F48sLUhPnUiU7619lyVxNjEV4Qpq3e0Bx3oGGE9SbH5igEXQJ
	 hsqUctezJ+tzdxVsydMxgKCpV/b18OtiJ4rxGBmQA75fT99XRub8hZWcps0gP+EJVvtqb
	 7/ZmCyAgufVL7+25FhFrzxZuQfSmNnaaOW+uanE3NCq9tGrck9zGbLAzXAtluYkAJKc/n
	 R0yS98WlbGor00+yrXkdP0n6gZVj8U67Zw4mPmfP856fZ5VXmUybzQ9+CwzwbXjXCOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=V3GiYnIqHyEfWXjfNK5HCjKcQJvD/f568NYT2N1+6zk=;
	b=fC7TrA91XL1mivtkdfs8vx6EsqPOhG54+uciINhnbw+djgTuTWd4j620YCIsCWhJSfI9
	 xoALVcWottHeyw8yx50xd4dKOk0h4V26nKzb4isEnhNYADRB0tqgLPA1UqD0nOYBW1U85
	 UmAD1GG1Ame+XNauVnqAxPwwHRj7C4PwmWegErYmw22H+Vki1qrPAb96LdZEzAnJ3F+/r
	 XXRL8fZPuPcWCm2wNrW1gcFf1FQzy/0S8GvrqUJhNEum53vw9pbXoNSNwx9yQTz7sYQrb
	 3j/QE6T12EfDzCOYktfMI0cLqACgTGGM61aEB/FZZSONH0sscvhk4RxDjJWWgwq1/QA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944178;
	bh=V3GiYnIqHyEfWXjfNK5HCjKcQJvD/f568NYT2N1+6zk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gw+00GAg3ZYddXyyLLcfGUo7VVbaBrW3wiCM07Vbl9Y1rUNJ4+vk7FXmRSl3UMBFl
	 qlpMwHA8pbsWRzcrNo7KTC7+JzICTxf5gZJo9xkLZoIewS2GGwd3+KctUQ/MFno8WV
	 cOhD5o+WD5JhPx5mdFxJIKbYhfAfvDS7nANQrP+BUgdNLFRSAidcSrXgBvPZorCls2
	 7OBkQ3DhLGPqGIbHsP/IbNax1cmrDSOSvdJc1qY4G4HvipTu1zbB26p6/kJDP5zOvc
	 i68tv8JPfhA2EFw2I/0sIoAB4mTzXtHLHp/81t28OV/86geNiWhFcNJcFO5qzXKAxf
	 2s5LdevYf5ZcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6047282016;
	Thu, 10 Dec 2026 23:09:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C93F325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6221A60B8E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eUbls8tLDlKw for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 99ECC60B7B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=W/siFMna
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 99ECC60B7B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:26 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-4b8587b395aso77589fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944165; x=1797548965;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=V3GiYnIqHyEfWXjfNK5HCjKcQJvD/f568NYT2N1+6zk=;
 b=W/siFMnadEamEGCdvLMTYsmo+F5ub4iEznIAX9P6KwwnqSurN2d22Px/Ee79oW2SGf
 WmGlZdPSXNGBAEW6nqDOLi16sr0iGqJj2iKMXrw323xHJTeBVnDNljWDO4Yhn9TjIlK0
 4wozISwEiEsAR3FZ/Q3/WgXDyfWVkDCFCukxPj2+GFN4hCQ2b7Oza+djqAuKTSV9/QA0
 sec78rd8JvDx637CEpBGjA04dcPx+5CFucrh7H3tTGtVJ9zyrYDrFRgjfIU6onRUf3gG
 ZaKDwMxHeNxMVteO4XRbdK8dyT1Ad0ISneNGjQJ4GN6J2xT7R+dxYH7Ss6DKzrpLZKJX
 kJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944165; x=1797548965;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V3GiYnIqHyEfWXjfNK5HCjKcQJvD/f568NYT2N1+6zk=;
 b=iSiwj13WRZHlNcaHx/W74tuyUSaBDp2fGRAoDRpVQjfQWHS8J+xWMKeNofjoo35chT
 FfFB3BANbJEkrgzlqQBt3D17BtW704ZkghIx1lmHVi/rLFya7TjPHZufeyAb3V0pYMFD
 JUuL5gCha3BiP+kukGwf0gvVFM12BV3dbz+lVbiCzNED46SLJAQ70QP+jxPGMCxVnbHb
 2agHIER9e6RuCD4z+NN8/nJswZcAe65aeXX46LIzF757OUIcPrOk6vBk9m34IAuLC0Vk
 YMmTGRyno3crMsfX+xkpenul9IEewudn8gx6S5eIoRco93c9j+JsgiJlJXgTZB2mkSoj
 rnQA==
X-Forwarded-Encrypted: i=1;
 AL+hErGHwaNYTToK9me5glnLw4gK8pPehI8nze1UpKpI0pQyGibRwctHHMcfRottGsieTXtU9ZsVAKQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9xAQy5vQIGcXUAPoz5d4MZab0M65i2bNNCzE+bpZIR/qjW08RI
 7Z7sXmxCMp4hP6xYBWLlrj6eV9AXtrjvqVqezHkvvL3VXA+vHXoU1mBd
X-Gm-Gg: AZFdTZetyBFFx7BM1OAEQ8/N0MUAvrDwxixnrhf69N7zzKCkZpdejJuAve8EZcM0o4U
 9tbU9Y+1/j+kCjE8Ny3HSqcBB3wle7yBppcPjMLa/Ks75InsQuozmLTZ5div5D+1rJEnNAVlAvd
 2imMVNKTCrXYYqdfReI39pQPnFLZRDp+O9BoKFxw29/IdsGwMEa8txFG5H5Shxl4V1nvBqFVQ+9
 4HE4pXzTk58aFUxi0KmqHg1LauAKPOO8n/vTZZYBxdPs3ZdKy3sBtv7fnEp+jJO+qYk1zpsOcht
 dsgCxJ8k6+H9ApNOJfCRVrgwzl82Ssm/YWCbyoxxwfoj1ggp+zV8nVegFMBv7baHc4OpST5t3PL
 Hjz8SyHySZ1FfazoYjT9P+LMstMX+DsaFB5lW91YIP74Pl2BOSgrZ5zMeL95vLwC61vgSy9/sB4
 jGcylBjg3QhHZKaXCh0qo3zLXxLdLDQlqSDwwEbWN+egF3XnWTsstmbOgK3Zp+vs9LYgQJZOe4V
 X+9ycvoE2QlKEf6NlWiba1PtYEOb7DzEtvMVWl5vQ5daEVRghU2mkt1lLVysSfpqCIqhZRXHrdb
 Ult8wNLKzHBGTaY4a5uX8Gewo0wuBJOnEJjWm3L/apAUtue3OHNOiIl5b+M/JUvxZgnylKnkzOh
 wYyaEsx7ZskojQV1lxO1ZIxuVgLBdptyrHY2Q5sZ4UWmVCiXiimO5A/hrd1aMxWwiIc+f4ryF5a
 l19Ts/F5DNAeM8jZrZe7CuWvzBuJ2MJDIe1srrZnQ3tDiayPhVz8s0xakLtGHUJE90jrGXtFObd
 Yg=
X-Received: by 2002:a05:6809:581:20b0:57f:bee:8f37 with SMTP id
 5614622812f47-57fc5e86f63mr641474b6e.4.1796944165171; 
 Thu, 10 Dec 2026 15:09:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:12 -0700
Subject: [PATCH v2 10/29] mtd: nand: sunxi: write every protected user-data
 word
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-10-d1da81f81c67@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

H6-class NAND controllers can protect up to 32 spare bytes in a step.
Writing only the first word leaves the remaining protected bytes stale
when the controller generates parity. Fill all the words selected for
this step and keep the bad-block marker adjustment in the first step.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 50 ++++++++++++++++++++++++++-------------
 drivers/mtd/nand/raw/sunxi_nand.h |  4 +++-
 2 files changed, 36 insertions(+), 18 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 86e7a334c25..b7c2dcd3e71 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1134,6 +1134,36 @@ static inline u32 sunxi_nfc_buf_to_user_data(const u8 *buf)
 	return buf[0] | (buf[1] << 8) | (buf[2] << 16) | (buf[3] << 24);
 }
 
+static void sunxi_nfc_hw_ecc_set_prot_oob_bytes(struct nand_chip *nand,
+						const u8 *oob, int step,
+						bool bbm, int page,
+						unsigned int user_data_sz)
+{
+	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
+	u8 user_data[SUNXI_NFC_MAX_USER_DATA_SZ] = {};
+	unsigned int i;
+
+	if (!user_data_sz)
+		return;
+
+	/* Randomize the Bad Block Marker. */
+	if (bbm && (nand->options & NAND_NEED_SCRAMBLING)) {
+		memcpy(user_data, oob, user_data_sz);
+		sunxi_nfc_randomize_bbm(&nand->mtd, page, user_data);
+		oob = user_data;
+	}
+
+	if (!nfc->caps->reg_user_data_len) {
+		writel(sunxi_nfc_buf_to_user_data(oob),
+		       nfc->regs + NFC_REG_USER_DATA(nfc, step));
+		return;
+	}
+
+	for (i = 0; i < user_data_sz / USER_DATA_SZ; i++, oob += USER_DATA_SZ)
+		writel(sunxi_nfc_buf_to_user_data(oob),
+		       nfc->regs + NFC_REG_USER_DATA(nfc, i));
+}
+
 static int sunxi_nfc_hw_ecc_write_chunk(struct mtd_info *mtd,
 					const u8 *data, int data_off,
 					const u8 *oob, int oob_off,
@@ -1155,23 +1185,9 @@ static int sunxi_nfc_hw_ecc_write_chunk(struct mtd_info *mtd,
 
 	sunxi_nfc_randomizer_write_buf(mtd, data, ecc->size, false, page);
 
-	/* Fill OOB data in */
-	if ((nand->options & NAND_NEED_SCRAMBLING) && bbm) {
-		u8 *user_data;
-
-		user_data = kzalloc(user_data_sz, GFP_KERNEL);
-		if (!user_data)
-			return -ENOMEM;
-
-		memcpy(user_data, oob, user_data_sz);
-		sunxi_nfc_randomize_bbm(mtd, page, user_data);
-		writel(sunxi_nfc_buf_to_user_data(user_data),
-		       nfc->regs + NFC_REG_USER_DATA(nfc, nfc_step));
-		kfree(user_data);
-	} else {
-		writel(sunxi_nfc_buf_to_user_data(oob),
-		       nfc->regs + NFC_REG_USER_DATA(nfc, nfc_step));
-	}
+	/* Fill the protected OOB data registers. */
+	sunxi_nfc_hw_ecc_set_prot_oob_bytes(nand, oob, nfc_step, bbm, page,
+					    user_data_sz);
 
 	if (data_off + ecc->size != oob_off)
 		nand->cmdfunc(mtd, NAND_CMD_RNDIN, oob_off, -1);
diff --git a/drivers/mtd/nand/raw/sunxi_nand.h b/drivers/mtd/nand/raw/sunxi_nand.h
index ad696e8cf1c..bbb7a114ef1 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.h
+++ b/drivers/mtd/nand/raw/sunxi_nand.h
@@ -178,8 +178,10 @@
 
 #define NFC_MAX_CS		7
 
-/* On A10, the user data length register is 4 bytes */
+/* On A10, the user data length register is 4 bytes. */
 #define USER_DATA_SZ 4
+/* H6/H616 support at most 32 protected user-data bytes per ECC step. */
+#define SUNXI_NFC_MAX_USER_DATA_SZ 32
 
 /*
  * NAND Controller capabilities structure: stores NAND controller capabilities

-- 
2.53.0

