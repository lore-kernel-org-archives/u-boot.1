Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A89606A330
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 12:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zUaXsAPG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgSRZdPR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03BF781091;
	Sun,  6 Dec 2026 12:43:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XJSJcZNpRnqC; Sun,  6 Dec 2026 12:43:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DC48B80E2D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796561001;
	b=m04aPGLY8yDOU8oEZ0SUGmeJp1oxJ8dnnpUd4PzjRSMBD/0E8UITt25Ln+cIaSkdF68s
	 Fhadxj0JQwPrS9LZTRjtWwkgxTZseT4+CX0gWKPBOtCMoygzFv3esj6B2Zcs5VsBYQrIR
	 +EJv1+2ydc/3fVrvDLxUrtuR3aijORHlkHkRD1sHdsxjFSNzSxVN60OtgSYQuisU82bIv
	 dlzofiIcmkqWXtsi5ZJ6SJ3fra7/tJ6qA/JL5aUj6AboMuDByV8/+xtFtBIQ+/hg7SZrL
	 9nwDvyVgqP9zwl8eY8ldPN68YrsPndtVI9/8k4qOSHCgNxDQf3VK7lr0DtJARmDEMLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796561001;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4uaZG3r8p3WIExNiGQgGiiF9RsUglVzwbigNPBsrG5Q=;
	b=d1YrfNnUU8z45Xtb4EQi6Ydw8OjlBpPfCLSdeRZQt6bLgxJh1zeBXCmZWg/sP4kA2BMW
	 /Uok6y8JHyx22Tnq5XhJ3x/rim/3EXxEZXurDiGlA8KN5NXjJ9BItQS2jtBl9xEdoFzHE
	 10w8q+58y0Q3rqtQV7Ku0+9pIrZAw1941pn51bu9WYaATH37EQxzoj74E6XKx851Dl6jm
	 L8iZ/w+OoZ7EmfQWhj7USKZoLQSg4EU28lnCh5b9Bohn4pTtO3fFfPJNCejFYMVSF2Hd2
	 JYzRxERVl24CWi4vbYdLThAhCJSQax4EU1bFRxrM1I7Y1bYzq1uFfQ0XDa0OlreQ+jw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796561001;
	bh=4uaZG3r8p3WIExNiGQgGiiF9RsUglVzwbigNPBsrG5Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zUaXsAPG73ES40u9JLvhqR7OM6teyVqtSvTEzbDWmIGwHbNSe89QTlDZSzsirWNjv
	 kaC/1hudHNJ6EP5hwMQh6jyPQlwYUDWFGG5jOwU+yJC6AFnW5en07Z3CoWotPOBPX6
	 dC7vSXuKVUz7SrUtf0OSTuo1A4VJiBLxEUUwrHQKu2j07uupsthhBZNhXm8LEHG5O7
	 LlWl8JE5LHdiDFFKf188pgHLJgh/LXaPsSieTmIR8wnKt9TBTitK71vLR+bHDUBL7l
	 ITSrOpUDzM4bIkooB4p68GOBJFTuz+wizWN4Wo3gOKU8wNwdTwKNPv1VHuwRAWIq1W
	 /yOKRYKmoTwuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC48B80E2D;
	Sun,  6 Dec 2026 12:43:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E6392FF
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 006CC6061F
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q5zu77010MIC for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 12:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E98F06061C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zgSRZdPR
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E98F06061C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 12:43:14 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-70bf1671c21so1243780eaf.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 04:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796560993; x=1797165793;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4uaZG3r8p3WIExNiGQgGiiF9RsUglVzwbigNPBsrG5Q=;
 b=zgSRZdPRkIGCNmpONFWRglAk8Df5KGLcCeVJHZ7/PKvsmpoH5nXL01EPpiUEzDUuNr
 RAsfLsIxINTNGGSEftR/27/+TNkSgSy+NzMujdEuHfD4tLDrmvZnj/IYu6pygOrjWjDn
 0jfox2XQa2zx0WIcgFh+Fm1kASPeF1w690qkZvvD+QABfTljDuQSIuUQg6n3axycXmQK
 N9x2QTRz7RV6BYcVilkxEmtMD3rW2dzl2Ga5eoogupZ4kOPQaxaiMNYFyIZZe6s76hmW
 IapqdulsmyIWnM83DmPL8OMsZTiXbSl+47QxPogKol9leNPoZkZRalwJQWP7jSlS3U+2
 Kv6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796560993; x=1797165793;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4uaZG3r8p3WIExNiGQgGiiF9RsUglVzwbigNPBsrG5Q=;
 b=LJXyfB78wkyJre8UqObnUURXnLaM7O84NjFz9cOQqWLRE89LJVnZZEDNXWWxVuWV33
 3l38cYRYw1JjP8Wjin/ebW8VCUYKptUHzhh4WCW6/ff/IaFEeOiuTFghix5qPF128ut6
 8CwcQ8fCLg0JfeHnOxwpICHNCrl6px0DLw0vQVq4yWNtcxZMevi2lZmNV4GL4G35u1UZ
 dPzMJ7AZ/uP10LUpEcWGWiiLt1tdWyjosjZr1OIEJXou5lATCGq8vdcXqZoLDufGtNXf
 ECZJdUgg/NgPzLKP+sCMr5ugvPVvgb+hFDdWrU1mg/tehbkdhyfhxjZZSJN34Ev2iQNJ
 s/IQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFhLfy7ibg5Cjq18yRdIOEVhkH6ctFIsOw7xZoMGq+Ah8t+fX6DFZi3vhTRkODFTcnlKjX997E=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/gpUZ0uIMDBz7CfRfFxrXJLawtgaIMARcuo8AMNyhUDFWFawje
 spJNj18TcI80Nq4BWKT9H2aRe5F60wPeDWslIZEEVNGEkHxGUYuexb4M
X-Gm-Gg: AZFdTZd4CpjIpdFfO+l3wM1VyB2k4/vThtwcxXpmp+sbdOorT5t2UT3BJjuG4WyHgth
 4123ruV6j/r3BGWOT3HFkcfD+paPpxn40E6jxQJGYbhxaA1KyBwSp2DGX3duH2X7WJn2EcvpAwd
 yU7hBtHMlUTGF1xW5d50zTH77o3T+JSxqW+MG7xXJoA1ZX1WQ42xw/4Iua7EeqfpMvFed+rceSo
 1HAcLs+yRUpL3cNyiD08t97npQxnB3pqIKUBBRCq/yxjyJs6Ng8Um1gX0oZP/1fF/oke83KjPls
 6w/KgyAKKoykPfpk/JEWYCvPr40y83+/kki05k6DBYBA0fbWQ0ijHssLjxrAqDBioyF/ZEAfiK/
 AE3RzXn+sOF8Brcjit/BB1u3zuWiljOEdjI3gyiLR3j8N5jljyLukGf77U3xnskYIrkJFrZVAki
 uSCvgEu/V+q0I3Kqz88/aUSGr7HWJFxt1WwSPwzo/ytZyMmWK9UQzOCPvviOla/t+DSQAXtdv1y
 FM4Rb0/NCTTaNI/fP8dTdvDgPN6HLOvlL1K+A7XPyXVd+nQSVAbet9XgIV+OMsGnXhtOwrshwgc
 GCVMgxIhyG/fl0QEn3JByyse1485007FL6NMtZb9TOOmN/PyIIgIn/zPlQ+AUKs3RCcBfXT/2FB
 HP+zpUJxDy/yBDOYEc0+m82Y6eGtnfETyye+K4c4lePLEm8epEsNWd3KRitNkwWwzAuwtYk1z/l
 Rvx+q5Znw9zGkwaUuQ7R0mBzmer5En4KSxGX/1T0KFh2/ZT5ywNdCo4Q==
X-Received: by 2002:a05:6820:83da:10b0:70b:af3d:2b4d with SMTP id
 006d021491bc7-71bf206fcb3mr4359521eaf.22.1796560993594; 
 Sun, 06 Dec 2026 04:43:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef100275sm6725770eaf.6.2026.12.06.04.43.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 04:43:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 05:43:01 -0700
Subject: [PATCH 04/29] mtd: rawnand: sunxi: validate and maximize ECC geometry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-4-0b50b0d379ec@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Genoud <richard.genoud@bootlin.com>

Choose the strongest supported BCH code that fits the requested page
when nand-ecc-maximize is set. Preserve the fixed layout's historical
BBM allowance so U-Boot and Linux select the same on-flash format. On
2 KiB pages with 120 spare bytes this selects BCH28 instead of BCH32.

Check page divisibility, controller step limits and the legacy layout
array sizes before populating them. Use the physical offsets for parity
and preserve the requested correction strength when moving from 512-byte
to 1 KiB ECC steps.

Signed-off-by: Richard Genoud <richard.genoud@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/sunxi_nand.c | 144 ++++++++++++++++++++++++++------------
 1 file changed, 101 insertions(+), 43 deletions(-)

diff --git a/drivers/mtd/nand/raw/sunxi_nand.c b/drivers/mtd/nand/raw/sunxi_nand.c
index 19443020366..5c26167d8c7 100644
--- a/drivers/mtd/nand/raw/sunxi_nand.c
+++ b/drivers/mtd/nand/raw/sunxi_nand.c
@@ -1460,30 +1460,48 @@ static int sunxi_nand_chip_init_timings(struct sunxi_nfc *nfc,
 	return sunxi_nand_chip_set_timings(nfc, chip, timings);
 }
 
-static int sunxi_nfc_maximize_user_data(struct nand_chip *nand, uint32_t oobsize,
-					int ecc_bytes, int nsectors)
+static int sunxi_nfc_ecc_steps(struct mtd_info *mtd, unsigned int step_size)
+{
+	struct sunxi_nfc *nfc = to_sunxi_nfc(mtd_to_nand(mtd)->controller);
+
+	if (!step_size || mtd->writesize < step_size ||
+	    mtd->writesize % step_size ||
+	    mtd->writesize / step_size > nfc->caps->max_ecc_steps)
+		return -EINVAL;
+
+	return mtd->writesize / step_size;
+}
+
+static int sunxi_nfc_init_user_data(struct nand_chip *nand, u32 oobsize,
+				    int ecc_bytes, int nsectors)
 {
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct sunxi_nfc *nfc = to_sunxi_nfc(nand->controller);
-	const struct sunxi_nfc_caps *c = nfc->caps;
+	const struct sunxi_nfc_caps *caps = nfc->caps;
 	int remaining_bytes = oobsize - (ecc_bytes * nsectors);
 	int i, step;
 
+	if (nsectors <= 0)
+		return -EINVAL;
+
 	sunxi_nand->user_data_bytes = devm_kzalloc(nfc->dev, nsectors,
 						   GFP_KERNEL);
 	if (!sunxi_nand->user_data_bytes)
 		return -ENOMEM;
 
 	for (step = 0; (step < nsectors) && (remaining_bytes > 0); step++) {
-		for (i = 0; i < c->nuser_data_tab; i++) {
-			if (c->user_data_len_tab[i] > remaining_bytes)
+		for (i = 0; i < caps->nuser_data_tab; i++) {
+			if (caps->user_data_len_tab[i] > remaining_bytes)
 				break;
-			sunxi_nand->user_data_bytes[step] = c->user_data_len_tab[i];
+			sunxi_nand->user_data_bytes[step] =
+				caps->user_data_len_tab[i];
 		}
 		remaining_bytes -= sunxi_nand->user_data_bytes[step];
 		if (sunxi_nand->user_data_bytes[step] == 0)
 			break;
 	}
+	if (sunxi_nand->user_data_bytes[0] < USER_DATA_SZ)
+		return -EINVAL;
 
 	return 0;
 }
@@ -1496,11 +1514,51 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	struct sunxi_nfc *nfc = to_sunxi_nfc(sunxi_nand->nand.controller);
 	struct sunxi_nand_hw_ecc *data;
 	struct nand_ecclayout *layout;
+	const u8 *strengths = nfc->caps->ecc_strengths;
 	unsigned int total_user_data_sz = 0;
 	int nsectors;
 	int ret;
 	int i;
 
+	if (nand->ecc.options & NAND_ECC_MAXIMIZE) {
+		int bytes = mtd->oobsize;
+
+		ecc->size = 1024;
+		nsectors = sunxi_nfc_ecc_steps(mtd, ecc->size);
+		if (nsectors < 0)
+			return nsectors;
+
+		if (!nfc->caps->reg_user_data_len) {
+			/* Preserve the fixed layout's historical two-byte BBM allowance. */
+			bytes -= nsectors * USER_DATA_SZ + 2;
+		} else {
+			/* Reserve the complete user-data word containing the BBM. */
+			bytes -= USER_DATA_SZ;
+		}
+
+		/*
+		 * Once all user data has been subtracted, the rest can be used
+		 * for ECC bytes
+		 */
+		bytes /= nsectors;
+
+		/* and bytes has to be even. */
+		if (bytes % 2)
+			bytes--;
+
+		ecc->strength = bytes * 8 / fls(8 * ecc->size);
+
+		for (i = 0; i < nfc->caps->nstrengths; i++) {
+			if (strengths[i] > ecc->strength)
+				break;
+		}
+
+		if (!i)
+			ecc->strength = 0;
+		else
+			ecc->strength = strengths[i - 1];
+	}
+
 	data = kzalloc(sizeof(*data), GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
@@ -1543,13 +1601,20 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	ecc->bytes = ALIGN(ecc->bytes, 2);
 
 	layout = &data->layout;
-	nsectors = mtd->writesize / ecc->size;
+	nsectors = sunxi_nfc_ecc_steps(mtd, ecc->size);
+	if (nsectors < 0) {
+		ret = nsectors;
+		goto err;
+	}
 
-	/* Use the remaining OOB space for user data */
-	if (nfc->caps->reg_user_data_len)
-		sunxi_nfc_maximize_user_data(nand, mtd->oobsize, ecc->bytes,
-					     nsectors);
+	if (nfc->caps->reg_user_data_len) {
+		ret = sunxi_nfc_init_user_data(nand, mtd->oobsize,
+					       ecc->bytes, nsectors);
+		if (ret)
+			goto err;
+	}
 
+	total_user_data_sz = 0;
 	for (i = 0; i < nsectors; i++)
 		total_user_data_sz += sunxi_nfc_user_data_sz(sunxi_nand, i);
 
@@ -1559,6 +1624,11 @@ static int sunxi_nand_hw_common_ecc_ctrl_init(struct mtd_info *mtd,
 	}
 
 	layout->eccbytes = (ecc->bytes * nsectors);
+	if (layout->eccbytes > ARRAY_SIZE(layout->eccpos) ||
+	    nsectors + 1 > ARRAY_SIZE(layout->oobfree)) {
+		ret = -EINVAL;
+		goto err;
+	}
 
 	ecc->layout = layout;
 	ecc->priv = data;
@@ -1586,7 +1656,7 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 	struct nand_chip *nand = mtd_to_nand(mtd);
 	struct sunxi_nand_chip *sunxi_nand = to_sunxi_nand(nand);
 	struct nand_ecclayout *layout;
-	unsigned int total_user_data_sz = 0;
+	unsigned int off = 0, nfree = 0;
 	int nsectors;
 	int i, j;
 	int ret;
@@ -1603,38 +1673,23 @@ static int sunxi_nand_hw_ecc_ctrl_init(struct mtd_info *mtd,
 	nsectors = mtd->writesize / ecc->size;
 
 	for (i = 0; i < nsectors; i++) {
-		if (i) {
-			layout->oobfree[i].offset =
-				layout->oobfree[i - 1].offset +
-				layout->oobfree[i - 1].length +
-				ecc->bytes;
-			layout->oobfree[i].length = sunxi_nfc_user_data_sz(sunxi_nand, i);
-		} else {
-			/*
-			 * The first 2 bytes are used for BB markers, hence we
-			 * only have user_data_len(0) - 2 bytes available in the
-			 * first user data section.
-			 */
-			layout->oobfree[i].length = sunxi_nfc_user_data_sz(sunxi_nand, i) - 2;
-			layout->oobfree[i].offset = 2;
-		}
+		unsigned int user_data_sz = sunxi_nfc_user_data_sz(sunxi_nand, i);
+		unsigned int bbm = i ? 0 : 2;
 
+		/* A zero-length entry terminates the legacy free-section array. */
+		if (user_data_sz > bbm) {
+			layout->oobfree[nfree].offset = off + bbm;
+			layout->oobfree[nfree++].length = user_data_sz - bbm;
+		}
+		off += user_data_sz;
 		for (j = 0; j < ecc->bytes; j++)
-			layout->eccpos[(ecc->bytes * i) + j] =
-					layout->oobfree[i].offset +
-					layout->oobfree[i].length + j;
+			layout->eccpos[ecc->bytes * i + j] = off + j;
+		off += ecc->bytes;
 	}
 
-	for (i = 0; i < nsectors; i++)
-		total_user_data_sz += sunxi_nfc_user_data_sz(sunxi_nand, i);
-
-	if (mtd->oobsize > ecc->bytes * nsectors + total_user_data_sz) {
-		layout->oobfree[nsectors].offset =
-				layout->oobfree[nsectors - 1].offset +
-				layout->oobfree[nsectors - 1].length +
-				ecc->bytes;
-		layout->oobfree[nsectors].length = mtd->oobsize -
-				(ecc->bytes * nsectors + total_user_data_sz);
+	if (mtd->oobsize > off) {
+		layout->oobfree[nfree].offset = off;
+		layout->oobfree[nfree].length = mtd->oobsize - off;
 	}
 
 	return 0;
@@ -1653,6 +1708,9 @@ static int sunxi_nand_hw_syndrome_ecc_ctrl_init(struct mtd_info *mtd,
 	ret = sunxi_nand_hw_common_ecc_ctrl_init(mtd, ecc);
 	if (ret)
 		return ret;
+	nsectors = sunxi_nfc_ecc_steps(mtd, ecc->size);
+	if (nsectors < 0)
+		return nsectors;
 
 	for (i = 0; i < nsectors; i++)
 		if (sunxi_nfc_user_data_sz(sunxi_nand, i) !=
@@ -1665,8 +1723,6 @@ static int sunxi_nand_hw_syndrome_ecc_ctrl_init(struct mtd_info *mtd,
 	ecc->write_page = sunxi_nfc_hw_syndrome_ecc_write_page;
 
 	layout = ecc->layout;
-	nsectors = mtd->writesize / ecc->size;
-
 	for (i = 0; i < (ecc->bytes * nsectors); i++)
 		layout->eccpos[i] = i;
 
@@ -1708,8 +1764,10 @@ static int sunxi_nand_ecc_init(struct mtd_info *mtd, struct nand_ecc_ctrl *ecc)
 		return -EINVAL;
 
 	/* If 512B ECC is not supported, switch to 1024 */
-	if (ecc->size == 512 && !nfc->caps->has_ecc_block_512)
+	if (ecc->size == 512 && !nfc->caps->has_ecc_block_512) {
 		ecc->size = 1024;
+		ecc->strength *= 2;
+	}
 
 	switch (ecc->mode) {
 	case NAND_ECC_SOFT_BCH:

-- 
2.53.0

