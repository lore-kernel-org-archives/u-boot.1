Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA74606A323
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 13:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OhWzQgnF;
	dkim=pass (2048-bit key, unprotected) header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=XjHfiX37
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D887280C3D;
	Sun, 29 Nov 2026 13:16:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z6cl3bU1npcf; Sun, 29 Nov 2026 13:16:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A5B380C3F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795958185;
	b=ipnyqM721thFOCyJNYcIJnynFDteB8Z6GFcQxJSSAbL9HOP2Ppqy/J4Ff5T3Y2yqpBFc
	 MhBMgL0SMEnw7IEcO1NbJjrYSBF+p9Is1OAudnFE3qQcNXSqQZPj/kLZYEfECjvcykjXn
	 3Z3cXEzFjw08ZW0snohLzHy/bXEocjZgMWgZxWJ2JGjA/hjxF1lFQfgA9j9ynQH8Sk5XW
	 IrI7lA/6LSIgcuGOTH7QtG8Ah/ZoFYYT5RADJc48Uc9+KSnJTweiukaK+SWaJX0/y7Prl
	 w90bN1C2kR02U7p5HJhqBrVL9+4VG8qcf9s9WVjlC3nXYwfe53FRA2xWQnRQzgPpQ3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795958185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eFCstWf9mmNAQVvqQv0BpuyWGXdohEF8qqCb2/GMczU=;
	b=cKW6SMDvaxQ9WjfSqT2W+OuUCS5FaJV9onHxTBMfi/7ws5cQkkQ/4ccvy/RC7cXmp6Wu
	 42n0FBLEcauDodwJxm8+FW9iVx1iWwrsNWAMioccnhAwRckoj1RX3J7kslGdNtFFSPoWO
	 8sWMb6q5vBR1zslCqkfb/tpM2OyxqCXj4VnPpKAFi6yxK4RoKTWQ6kvtduTxS1J8A36WR
	 d8n0+/xUY6UxuInKRpFXNVJ0Wn/LZrg9IoYkuLtRH2CKI0LDkasuxKHZ+svatK7Y2P6vw
	 LkaLUB3+M1u49hyv6DQMwuVn0d7CbcqjHGj9rsvXNDd0zvXgqZG99sCtuO0xNP/l9dQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795958185;
	bh=eFCstWf9mmNAQVvqQv0BpuyWGXdohEF8qqCb2/GMczU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OhWzQgnFxoFN5o04eXy6hadoPDg0Q+cd+GEJJHChL7GEFzOeBE45/FpwGTHYKkRda
	 eW2QVOTfpUTfM2XbJDI1+7/dA7XEAS5SgYr1vUfjxI2l14cRkDkpz0KTygFLNpLanr
	 oaOx2FCtwdNgWwzWGX+wSXlonIoYFIkV7a7zDWIxBZ/3b1ACQhPt4Xs1qTu5RfdSIr
	 Ny2F+dBG7/c1gppZJEgvC6bIii6EsXGJEnl4buFn6RiznQIlLjchynM58AJ7SAV5yZ
	 QlSUs2co9nAgpWn2O2zQbBxEoKpPLhtOUlMmHDm5DWVY+hv7kPoF70ObwRUuBT1u5q
	 m1r7frvf1qh6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A5B380C3F;
	Sun, 29 Nov 2026 13:16:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CD3972BD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:16:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B34B2400A7
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:16:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rv1ENAWTfdCq for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 13:16:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 191C740068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::103"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::103; helo=mout-p-103.mailbox.org;
 envelope-from=foss@timmermann.space; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=timmermann.space
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=timmermann.space header.i=@timmermann.space
 header.a=rsa-sha256 header.s=MBO0001 header.b=XjHfiX37
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org
 [IPv6:2001:67c:2050:0:465::103])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 191C740068
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:16:23 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jcnV2670zzKmCt;
 Sun, 29 Nov 2026 14:06:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timmermann.space;
 s=MBO0001; t=1795957594;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=eFCstWf9mmNAQVvqQv0BpuyWGXdohEF8qqCb2/GMczU=;
 b=XjHfiX37TRBoqjgPQDwaRlx4nw7tbpzxuEbCP0UHwwCok+fNTuw0EVcC49rwOcuxqG3NN0
 W/WrJih/Y8LBc3uKprias/sG6Rww8PEpbR/9X+i7UpPJNvs174cUi90CbSju6m/UNNxs6k
 yEIpNC7zdZkNYemuDM90uD99UMdC5UC9JUgnfpHPTjlIBc9MhOzKsoa6BBLx+ws1DYRTsa
 0GnbF6oSMG+9YxvM/t++GLH9tJvdAA1np+tQ8+FvYtMBXg9jsxoxiuspokK7yEL0O4kjhC
 vSYjXW1MD5++sohy4vs/5QSvg+dMSIoS3aoykOSa7h58l/a2kHFG1yXkJeayMg==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of foss@timmermann.space designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=foss@timmermann.space
From: Lukas Timmermann <foss@timmermann.space>
Date: Sun, 29 Nov 2026 14:06:28 +0100
Subject: [PATCH 1/2] clk: exynos: Add support for PLL35XX and PLL36XX
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-exynos5250-clk-v1-1-b5e8a8a46331@timmermann.space>
References: <20261129-exynos5250-clk-v1-0-b5e8a8a46331@timmermann.space>
In-Reply-To: <20261129-exynos5250-clk-v1-0-b5e8a8a46331@timmermann.space>
To: u-boot@lists.u-boot-project.org
Cc: Sam Protsenko <semen.protsenko@linaro.org>, 
 Lukasz Majewski <lukma@denx.de>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Heiko Stuebner <heiko@sntech.de>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Lukas Timmermann <foss@timmermann.space>
X-Mailer: b4 0.15.2
X-Rspamd-Queue-Id: 4jcnV2670zzKmCt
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

Implement PLL35XX and PLL36XX drivers for the exynos5 SoC series based
on the existing PLLs.

Signed-off-by: Lukas Timmermann <foss@timmermann.space>
---
 drivers/clk/exynos/clk-pll.c | 93 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/clk/exynos/clk-pll.h |  2 +
 2 files changed, 95 insertions(+)

diff --git a/drivers/clk/exynos/clk-pll.c b/drivers/clk/exynos/clk-pll.c
index 4b67591af10..656bd171efe 100644
--- a/drivers/clk/exynos/clk-pll.c
+++ b/drivers/clk/exynos/clk-pll.c
@@ -2,10 +2,12 @@
 /*
  * Copyright (C) 2016 Samsung Electronics
  * Copyright (C) 2023 Linaro Ltd.
+ * Copyright (C) 2026 Lukas Timmermann <foss@timmermann.space>
  *
  * Authors:
  *   Thomas Abraham <thomas.ab@samsung.com>
  *   Sam Protsenko <semen.protsenko@linaro.org>
+ *   Lukas Timmermann <foss@timmermann.space>
  *
  * This file contains the utility functions to register the pll clocks.
  */
@@ -18,6 +20,8 @@
 #include <clk.h>
 #include "clk.h"
 
+#define UBOOT_DM_CLK_SAMSUNG_PLL35XX "samsung_clk_pll35xx"
+#define UBOOT_DM_CLK_SAMSUNG_PLL36XX "samsung_clk_pll36xx"
 #define UBOOT_DM_CLK_SAMSUNG_PLL0822X	"samsung_clk_pll0822x"
 #define UBOOT_DM_CLK_SAMSUNG_PLL0831X	"samsung_clk_pll0831x"
 
@@ -29,6 +33,74 @@ struct samsung_clk_pll {
 
 #define to_clk_pll(_clk) container_of(_clk, struct samsung_clk_pll, clk)
 
+/*
+ * PLL35xx Clock Type
+ */
+
+#define PLL35XX_MDIV_MASK		0x3ff
+#define PLL35XX_PDIV_MASK		0x3f
+#define PLL35XX_SDIV_MASK		0x7
+#define PLL35XX_MDIV_SHIFT		16
+#define PLL35XX_PDIV_SHIFT		8
+#define PLL35XX_SDIV_SHIFT		0
+
+static unsigned long samsung_pll35xx_recalc_rate(struct clk *clk)
+{
+	struct samsung_clk_pll *pll = to_clk_pll(clk);
+	u32 mdiv, pdiv, sdiv, pll_con3;
+	u64 fvco = clk_get_parent_rate(clk);
+
+	pll_con3 = readl_relaxed(pll->con_reg);
+	mdiv = (pll_con3 >> PLL35XX_MDIV_SHIFT) & PLL35XX_MDIV_MASK;
+	pdiv = (pll_con3 >> PLL35XX_PDIV_SHIFT) & PLL35XX_PDIV_MASK;
+	sdiv = (pll_con3 >> PLL35XX_SDIV_SHIFT) & PLL35XX_SDIV_MASK;
+
+	fvco *= mdiv;
+	do_div(fvco, (pdiv << sdiv));
+	return (unsigned long)fvco;
+}
+
+static const struct clk_ops samsung_pll35xx_clk_min_ops = {
+	.get_rate = samsung_pll35xx_recalc_rate,
+};
+
+/*
+ * PLL36xx Clock Type
+ */
+
+#define PLL36XX_KDIV_MASK		0xffff
+#define PLL36XX_MDIV_MASK		0x3ff
+#define PLL36XX_PDIV_MASK		0x3f
+#define PLL36XX_SDIV_MASK		0x7
+#define PLL36XX_MDIV_SHIFT		16
+#define PLL36XX_PDIV_SHIFT		8
+#define PLL36XX_SDIV_SHIFT		0
+
+static unsigned long samsung_pll36xx_recalc_rate(struct clk *clk)
+{
+	struct samsung_clk_pll *pll = to_clk_pll(clk);
+	u32 mdiv, pdiv, sdiv, pll_con0, pll_con1;
+	s16 kdiv;
+	u64 fvco = clk_get_parent_rate(clk);
+
+	pll_con0 = readl_relaxed(pll->con_reg);
+	pll_con1 = readl_relaxed(pll->con_reg + 4);
+	mdiv = (pll_con0 >> PLL36XX_MDIV_SHIFT) & PLL36XX_MDIV_MASK;
+	pdiv = (pll_con0 >> PLL36XX_PDIV_SHIFT) & PLL36XX_PDIV_MASK;
+	sdiv = (pll_con0 >> PLL36XX_SDIV_SHIFT) & PLL36XX_SDIV_MASK;
+	kdiv = (s16)(pll_con1 & PLL36XX_KDIV_MASK);
+
+	fvco *= (mdiv << 16) + kdiv;
+	do_div(fvco, (pdiv << sdiv));
+	fvco >>= 16;
+
+	return (unsigned long)fvco;
+}
+
+static const struct clk_ops samsung_pll36xx_clk_min_ops = {
+	.get_rate = samsung_pll36xx_recalc_rate,
+};
+
 /*
  * PLL0822x Clock Type
  */
@@ -116,6 +188,12 @@ static struct clk *_samsung_clk_register_pll(void __iomem *base,
 	clk->flags = pll_clk->flags;
 
 	switch (pll_clk->type) {
+	case pll_35xx:
+		drv_name = UBOOT_DM_CLK_SAMSUNG_PLL35XX;
+		break;
+	case pll_36xx:
+		drv_name = UBOOT_DM_CLK_SAMSUNG_PLL36XX;
+		break;
 	case pll_0822x:
 	case pll_1417x:
 		drv_name = UBOOT_DM_CLK_SAMSUNG_PLL0822X;
@@ -156,6 +234,20 @@ void samsung_clk_register_pll(struct udevice *dev, void __iomem *base,
 	}
 }
 
+U_BOOT_DRIVER(samsung_pll35xx_clk) = {
+	.name	= UBOOT_DM_CLK_SAMSUNG_PLL35XX,
+	.id	= UCLASS_CLK,
+	.ops	= &samsung_pll35xx_clk_min_ops,
+	.flags	= DM_FLAG_PRE_RELOC,
+};
+
+U_BOOT_DRIVER(samsung_pll36xx_clk) = {
+	.name	= UBOOT_DM_CLK_SAMSUNG_PLL36XX,
+	.id	= UCLASS_CLK,
+	.ops	= &samsung_pll36xx_clk_min_ops,
+	.flags	= DM_FLAG_PRE_RELOC,
+};
+
 U_BOOT_DRIVER(samsung_pll0822x_clk) = {
 	.name	= UBOOT_DM_CLK_SAMSUNG_PLL0822X,
 	.id	= UCLASS_CLK,
@@ -169,3 +261,4 @@ U_BOOT_DRIVER(samsung_pll0831x_clk) = {
 	.ops	= &samsung_pll0831x_clk_min_ops,
 	.flags	= DM_FLAG_PRE_RELOC,
 };
+
diff --git a/drivers/clk/exynos/clk-pll.h b/drivers/clk/exynos/clk-pll.h
index d5dfc8934ba..86dfa1f35e6 100644
--- a/drivers/clk/exynos/clk-pll.h
+++ b/drivers/clk/exynos/clk-pll.h
@@ -18,6 +18,8 @@
 struct samsung_pll_clock;
 
 enum samsung_pll_type {
+	pll_35xx,
+	pll_36xx,
 	pll_0822x,
 	pll_0831x,
 	pll_1417x,

-- 
2.56.1

