Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C93B606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 09:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=a6dgCAgP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+tNXw45
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31F1785D0B;
	Fri,  4 Dec 2026 09:05:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8oXO6BeNqGok; Fri,  4 Dec 2026 09:05:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 68A1285C4B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796375123;
	b=FAzNBJxdzOCUw2HojjwQcjIjrsSEXhYPhOmI8CABFYvFENqGb9bHQd1JPVD6FHvIrk58
	 VC14Qzq2CRvwPtPgQc6/WhvI3Ve9u+KBsRDlt+kud909o6ySp9nsCHFBRfBGIDpKyVbJZ
	 W7toLfvxM2t+4ixiZh4/3FWCljCu+/jEW3slB64TH/7ygPD7X2XWcnk6QjoAGLTqiAA+5
	 fTHZJibLIHtQ/dQC/FhQMGhjFpxluFt84zmSc5Nm4KyTgLN0QkZyxhVDMbg2id98d3Eyb
	 EMQme6t7Dx/y2EhruTXIAVlIaLNIIlQ1oZvopnJMWTy7Ce8i/hN5EqI2/ac8LNEsy+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796375123;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
	b=P/77X+XhE5g6ui3Y7UbjTESF/8HA1LGUgtpKANto/RBhSjivFFMMygHOTGl9IGRWoXFA
	 pLE5K0uuL7+EchGIOp8YZACRwggY1S3Fd/yLGioSrXqPv6USJuU3HfaFEFSuwk0KKt+Bb
	 hbGYhb69dpp3OEHs2s+EBNP+eRSy1sk5Q3cE4tquOThcnf6YNWGXaAWrLcC6x5g2/5wi8
	 QcMTVkYi0VGxyIYgQuSbquHsPdsC3aKPAlSYKL8JnpMxDQV0usCC889LMkBLf4diRPdgN
	 WU8P1dCcD0p8GHZNy1SD3VdSHTwHfOeqfnosmrstxX8KHB3iUzgZ1P2j3J1IDRCbC6A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796375123;
	bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=a6dgCAgPLzPM4VUEnyxqH3wk4TjMliCs+jF9Ju1nJVFY4PqBU5fe8CngMpp77DX/S
	 XewkdQobzN5FnH4vQUleofqwCgHWrE09uxQaQ5hOhGiuJQaCfSMyE1pfB7wu26vZ8W
	 BuwWL0Pk683K8keYmoo1SgUmZUqkx8x6UJd9o5o42wWJVi22fXFzKw8KNi1BytrWXt
	 XORciH5y4zK+CKWEQU3+eoAByz5Ap0ilBf2kps/7gIb7gnaL+PptG0TUq17w9Y3rMK
	 frOGYREnNk/TWIjqt5sG3OlkwUR+sAaY00vx/2cmQgk3fWv1OUWCziEi/3QQYSLQni
	 f+pHWE2zyNcAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68A1285C4B;
	Fri,  4 Dec 2026 09:05:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E281F2FF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C8C2240D9B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AqahK4Ewrq5T for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 09:05:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D1EB640D78
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=s+tNXw45
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D1EB640D78
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:19 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo459756f8f.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 01:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796375118; x=1796979918;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
 b=s+tNXw45HCV+lL5MiDmTV2GgQruYDeFH1Q8OnRneUdGK89YL4uFSdugCUN9kkW4jRU
 PM1D0huC/eyxAuF1w+ji25Bdl3GZnpAeAXmFz5UixFFUnRbfE1PFVdQKRkJmqx1KAkov
 2dnvQkfQ0JBCG6czHBseIW23QsKXW8RI003Va/6qQtgcJiYIZJUkDaasldrw/3PdPoLX
 EfspKSWVag6Y5NrJ50ThYyCJpJ1WewIIs2RJwmnhoLRaKinqsXLTXxYRBmK7KJN1SZat
 Rf+vlBj7S9XoDr2yfi7lCAa4M/DJLVP0p6FubTvS4VX91SsAUV3LmIezRwZtz5xAR+dg
 gqmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796375118; x=1796979918;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
 b=k5YbmOgrCcdEsJpT4+XgHm8y5pC5H+ro74GUQKwUg0qBmyaF2l0ONLd0xAxA9daPuf
 hfwxtauyGAFtLN8UY2H9URDoAnyyovNf+mxs8A4e8cpFF1MsZFbrmVVBIK6wJmT2KsXc
 +t0YI+rolmuBrjmeTBX8kHvIOu3HQTMg/TG6OeYnIgHb+rtzr1xva8ilpkqUULPcFGoX
 2X7KbGF0JdQfmkJhJR41QbXbQ/gDkyd9q89cTY5p2OHcQ5tsNVvZbmJ4TUwI3ZzG/1TG
 MYOoNvhtV8whKPxOwpuWy/2Xq1ucU92Fg0Iuyp9BH6qKUQoliRCevOfZOu7tBuAfwgzW
 +bvw==
X-Forwarded-Encrypted: i=1;
 AL+hErFHfuShu89MPSc7TsLU+eY26GvKp/jV0drGSq0PagaOYjldUGK+VJbT7432xbyunn/KT+MOjPM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+1Soat284SIoePxmwDhbdhcYk9WcbcRUYotvS9TrutxdVQfUmn
 qpt5BQjrrZ6hapg9XMLGHk7XqPH4t7Md0Oz5fXx17SABY+RlXLhvt9sW
X-Gm-Gg: AZFdTZcZRUQEVJkrozneuS5C6JmIBfMGmOT5GMKI7294msRJtmOWORru0EWLdc4zRxN
 WH10IBG/IcGGgvYDZekOaRqKsuFZIMvD1w0uEgnrfNp5b3U2bsIrwomBf/YzcWYXqYhm2aa6TX8
 169G2DY00Vd6ZzeFZLi19ghhZwxMANi4Hj+ywRVkcEqHMyIcEhGk4sk0SX250V/HJtdkwCFM/cO
 bkDWLtb12/8lqwJhIB5H9L/nBPp1acZbbNlj1JDTuSKY2vI1Bq20isH8DVkL2xbQ09ke7H3sVyI
 aSJRe1YEu7IPlgQOcCa3EhBSALOe7VxZWPZ39pMotL+PlMrWduD1AvCWcdr1/1mOeueVCBX/dzQ
 rX/jj+c0Om0ZqE6SqjKrlnyrTzj9qTVMvtIr434rz32O63EYPtii84ALFcveaJOudaOiheEFRzt
 BBAs3Sol5fXYkBefVKDW/8PQuujVEL4Hjh+4ohCwBpO8s1ID3/JdD7SddLJzYmHTE7rd/HMx3ys
 9MSOWq2HSzLRohG3DdseSKGV8ju75YnD3dmK+gxNE9m3TKGOtKueob78Ew1OuaxtRVoO2LPafaW
 vQy8JPfw/wMuXECZ+NFy7iR5szthyS04uaI=
X-Received: by 2002:a05:6000:18a5:b0:4b8:6c3e:95f5 with SMTP id
 ffacd0b85a97d-4cf4cb7f9fbmr10462632f8f.30.1796375117912; 
 Fri, 04 Dec 2026 01:05:17 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm4087946f8f.7.2026.12.04.01.05.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 01:05:17 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v2 1/8] clk: imx: pllv3: add the PLL types of the VF610
Date: Fri,  4 Dec 2026 10:05:08 +0100
Message-ID: <20261204090515.2230210-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204090515.2230210-1-mehmet.fide@gmail.com>
References: <20261204090515.2230210-1-mehmet.fide@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

PLL1 and PLL2 of the VF610 are fractional PLLs, and PLL3 and PLL7 work
as the USB PLL of the i.MX6. Add both types, as the Linux driver does.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/clk/imx/clk-pllv3.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/clk/imx/clk-pllv3.c b/drivers/clk/imx/clk-pllv3.c
index 4a3f1d088dd..517f4797aea 100644
--- a/drivers/clk/imx/clk-pllv3.c
+++ b/drivers/clk/imx/clk-pllv3.c
@@ -22,9 +22,12 @@
 #define UBOOT_DM_CLK_IMX_PLLV3_AV	"imx_clk_pllv3_av"
 #define UBOOT_DM_CLK_IMX_PLLV3_ENET     "imx_clk_pllv3_enet"
 #define UBOOT_DM_CLK_IMX_PLLV3_GENV2	"imx_clk_pllv3_genericv2"
+#define UBOOT_DM_CLK_IMX_PLLV3_SYS_VF610	"imx_clk_pllv3_sys_vf610"
 
 #define PLL_NUM_OFFSET		0x10
 #define PLL_DENOM_OFFSET	0x20
+#define PLL_VF610_NUM_OFFSET	0x20
+#define PLL_VF610_DENOM_OFFSET	0x30
 
 #define BM_PLL_POWER		(0x1 << 12)
 #define BM_PLL_POWER_V2		(0x1 << 21)
@@ -271,6 +274,27 @@ static const struct clk_ops clk_pllv3_av_ops = {
 	.set_rate	= clk_pllv3_av_set_rate,
 };
 
+static ulong clk_pllv3_vf610_get_rate(struct clk *clk)
+{
+	struct clk_pllv3 *pll = to_clk_pllv3(dev_get_clk_ptr(clk->dev));
+	unsigned long parent_rate = clk_get_parent_rate(clk);
+	u32 mfn = readl(pll->base + PLL_VF610_NUM_OFFSET);
+	u32 mfd = readl(pll->base + PLL_VF610_DENOM_OFFSET);
+	u32 mfi = (readl(pll->base) & pll->div_mask) ? 22 : 20;
+	u64 temp64 = parent_rate;
+
+	temp64 *= mfn;
+	do_div(temp64, mfd);
+
+	return parent_rate * mfi + temp64;
+}
+
+static const struct clk_ops clk_pllv3_vf610_ops = {
+	.enable		= clk_pllv3_generic_enable,
+	.disable	= clk_pllv3_generic_disable,
+	.get_rate	= clk_pllv3_vf610_get_rate,
+};
+
 static ulong clk_pllv3_enet_get_rate(struct clk *clk)
 {
 	struct clk_pllv3 *pll = to_clk_pllv3(clk);
@@ -333,6 +357,12 @@ struct clk *imx_clk_pllv3(struct udevice *dev, enum imx_pllv3_type type,
 		pll->div_shift = 0;
 		pll->powerup_set = false;
 		break;
+	case IMX_PLLV3_SYS_VF610:
+		drv_name = UBOOT_DM_CLK_IMX_PLLV3_SYS_VF610;
+		pll->div_shift = 0;
+		pll->powerup_set = false;
+		break;
+	case IMX_PLLV3_USB_VF610:
 	case IMX_PLLV3_USB:
 		drv_name = UBOOT_DM_CLK_IMX_PLLV3_USB;
 		pll->div_shift = 1;
@@ -389,6 +419,13 @@ U_BOOT_DRIVER(clk_pllv3_sys) = {
 	.flags = DM_FLAG_PRE_RELOC,
 };
 
+U_BOOT_DRIVER(clk_pllv3_sys_vf610) = {
+	.name	= UBOOT_DM_CLK_IMX_PLLV3_SYS_VF610,
+	.id	= UCLASS_CLK,
+	.ops	= &clk_pllv3_vf610_ops,
+	.flags = DM_FLAG_PRE_RELOC,
+};
+
 U_BOOT_DRIVER(clk_pllv3_usb) = {
 	.name	= UBOOT_DM_CLK_IMX_PLLV3_USB,
 	.id	= UCLASS_CLK,
-- 
2.56.0

