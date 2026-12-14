Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51628606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VbevoIZw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC4jvGU3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76F4560732;
	Mon, 14 Dec 2026 10:55:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MhALEyY6jkPr; Mon, 14 Dec 2026 10:55:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1E5F60714
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245750;
	b=qGgx1dED7AqB8zuuxEja8Mv6+GqmSO4rQzq3KJ04WzPDlnbTR8apd9Y5AvR9bARSM3yA
	 kDA4XA+tjwm90XW5bDwb9gfeaqhEcegre47dH0yz+9eOciL0TxxMmOOwZ93LxEorc8WOZ
	 O94VDf1ZQzKosXYME9D8RJHLxDZKPSMa4gMLv0WvHt0VZRPbfJ4uFAB7y/L9+CtNysksK
	 KcfweMcmm1COMBGKcAHZ2treGNtX2bEx0OxUOFa+jBm+FTFreyWps3zNhdMunqbNnLtKv
	 11erOVEUHG/v96HuZ9rIsCMJnFe0TL2BR2dcyuKGeAK7uxHMDSC9/nmpcsYhjaFzKog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245750;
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
	b=DGGDsYwulrlZj57N8b9bht+F2kJ4eIlykIE15gPSGELRjk8PorVBibxFim0JvLGAzUnK
	 bXqX/OqdGUH2/aiuIFP/Wz2HtA5KEAFf60BaVapZPzDJWIO4VTitITt4zR+UhQl/nQgAO
	 insYwjdnQencFKveJaUGcJq5kaJmUy4LaqxPEO7HTm9srJ1KH0tYEH0Gzk1+c5QUCFc9H
	 4FQ4TnjI7olIahmpce7RaTlugXnW1yZ6VdOJbmIjgfDKaIHg29uAfSJVsJvEm8jaUpHRv
	 RetIltx2ht7Pux23k7ChJZqlFoM0op+vImmWnn64N9rEVYeBRrbyWQdjI/9a3scrUMg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC4jvGU3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245750;
	bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VbevoIZwPTHs5nFFDs3mMW5o5t6+56W4ZWZObvpES9tebGIDy9QHx2lhOlrI2fa8l
	 msKzUYQFCnhlWrupRT9+wciMSTxQ1vVWdsOFEV39oEAI41wNXAUoNyvGq/g8lvKWfY
	 rT9Zp8lSw+bKacVtKqQ00jcAkKd5vTmelzCBJVn+ltPcGllG1CrXy2vImcI5bv75pu
	 oS+V/p/lIn9H5PIRW2PjTnIo+BMC09FIK7EMjoB24Z8Dsr97w8As3q/vqgMbk3P219
	 XqxsZuJ3Dzf2Y5ilt1FexoUDccRQWs5Z46M8ewvTfh50h+opxcm0KXr2vXnp/tY9yP
	 cI0bqDZy3PrCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1E5F60714;
	Mon, 14 Dec 2026 10:55:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F073BD3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E1DF4606EE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VbsoCnWX06m2 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EEF5A606DB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FC4jvGU3
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EEF5A606DB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:46 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso28653405e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245745; x=1797850545;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
 b=FC4jvGU3G5msGykd+2xy5JJOwiArjKopCm5EZ/jOQAuSFCg9u2kMwV24sE0oBnzEDJ
 MnrEGB7TLVu+L5Oeck/33tZTQOwzNAicQSqWULUf9B2dO/nC2lZ/fad0w5ade9h4Bad+
 wXgjqr3of8z46kN3XGxLP9CEKYDSeGNj0SKs3IPJbSGal7DUE/kwMbCI7mIb/yKsgvud
 TjMWbpGx57aPrUFIZ3vy26SRjQHS4vQVu8iQ+FaNDGqT/kyjvum5yyqhadNxyNArXu5l
 sVjepihcX0tjPSvh0ice619WWqoXCLHSAM2ZKyqu/qZNfdh6Yk31e65amwPtgl4/pMUr
 k77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245745; x=1797850545;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
 b=q+0tHyGKH85kh8bBo+qAozLJ2Is/Ez55NjM0zDLq4Oj09ZljCHK78twpN96UUH78kl
 eIyRLPd2UWHx9ltoci47Ntkn2dfl2t4RvfK3Fi8HWs58FZ42IG57b7tX8cFk00qOTTy1
 0bI7HjZIKHYBqRXWBjlpQPtNxLQ1wVR0MklEbBI8mFGh+DsvGb1zuSCpT0XTOF3sb1fi
 LLyOcnfxU6ci/t38PRK6Mww+Mrij+bLwh1TqEJkNTyqbhGtNB8wCsCShDo4bkD8/bxVk
 xFeQCKRvlIP0f/62JmoJLGdRcfMIxJcV6QCUOwKPqLZF71EJkXmqQI7RrUS3dr1LjSZq
 o4ZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgOWCsn+LEBrNYANRYc8sg6sxUnfjBe7mRwllXRf7bp4M5y/rftx/1MC4dVoOvymlssCNTXF4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+IdWbHj357m8HeKuCfF0zG75r4X6YVtv6iUasBX49yPw9y9GbQ
 WMxJyA/z0HvmhTwTITiWzwkaATR3ACeLzO+Kq3gXSA1yx5piUGIBlgTzzO/FFV1dvVY=
X-Gm-Gg: AZFdTZcU70DLexJqrTBDbPSAisPZMCzIRnQjKSmXZ1VNWqDipDSn8mIVS0F8SUNLC0j
 Ndz3+uWPLJhsFXDCb0RtreUjTaln/Pm4WzmsOOmReI24t0bzzSAtImrVO1meOXF1pd7zALgaO3l
 OS6GC7lSdJa11jBjFRo/MqbZSyrzVAmEfBc7ma+UTpJlrWSuF6ZPvrwjJj7/BcDkeoUbdoiAMcc
 ue5aeuY0769hl2FXQkDYYYP4j0wDxubfWUVB3ecH8gcL2/2dcfRnlNGc4U1F2d8cUSEe4HyVhU4
 s6SORoqslxG4fijXPNa3xoq8m00nL4B/sUuzIIq1m1XrCUa+jvek66UiGfn0X/2SwSccZydl8nz
 7jluIbc/5+nD+OPTMOkB5hMxts/sKK3NWtScwtd9mfUmmCEcgYsG8Hd5qifwkzeF4FC5/DEh7ht
 B/gGRnNHgabH+uydcgUI2O99nN1F/esa4cu3F/8aBfgM0KMNZRT54AJPLGxg8Q5WxZhxtg2GWlG
 S+hoiOUIS1WHfhQ3E1ggds5Us1BJNku/j50eRC+21W3BWJjjuXvgrR4Ddz8lhhyhUCqLMsDKjBl
 y2ITRjjHg9pE3jHiUYXuCytR9fqM+Yf8Nu4=
X-Received: by 2002:a05:600c:3e0f:b0:4a3:5991:718 with SMTP id
 5b1f17b1804b1-4bc34d620dcmr114033675e9.16.1797245744703; 
 Mon, 14 Dec 2026 02:55:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:44 -0800 (PST)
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
Subject: [PATCH v4 1/9] clk: imx: pllv3: add the PLL types of the VF610
Date: Mon, 14 Dec 2026 11:55:34 +0100
Message-ID: <20261214105542.2553543-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214105542.2553543-1-mehmet.fide@gmail.com>
References: <20261214105542.2553543-1-mehmet.fide@gmail.com>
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

