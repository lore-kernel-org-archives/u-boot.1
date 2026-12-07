Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E1E606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B2nebsod;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pguxy0vg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0E6A4061A;
	Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PbmxgZ0XIP3a; Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E63DA40672
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663438;
	b=Oj0ojz9g3cUKxmULh5x1p6kifYMb7BpYh+rJJuYNDUaxogtgKsciOY/mj8pIk7IUlx83
	 pqraetOATTr9jsEcfKrsJN9CcaT4teUV6oYVrSB4V5ZVf3db5e+qO4ftDBjfu2AxaELca
	 nMyKrdK8WtyyCw3bGpeevc3JZjRXRxfEicqCZ+9RRglILhdb/JVzxAsHjeJjr6/MGAigC
	 ctYrLR12zIvWqzbmbBJp8IjL7r2ZCLOEckzkBCb5/cKDR+X0FJtxcVB20xKo3ClTp/ky9
	 M2vKa8k577oRDd7E1vbuMPH43dspiR5tlVK37IvnRrGp86Sowf9bvtX1s9jS/sN+wvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663438;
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
	b=QEVU7vE8t4r0drZq/Wtaa5e1L5tR/040e9lwFcIQy4qqr/NiCwqIyngSdc4ki5TcxXOs
	 8806njX+bJups5JDrBq/0GAhNVawl1LhIfH/hAM6eBEAGZ4af3aoiS83bTAkQ3uHMELGs
	 ajroPvqzAnR0H5fAwsYzLcXI/DJwlNCWL+MPJGScEx2hjP+WMTjkXs601NfBRglgEFmuP
	 Jtuvz33qafWe6HJS4owXxZjP0n6gMS5Zyh9ZAvfMT6Ha87+I6BVBNnuo5rziodCDjxgqS
	 jYIkqqZxgmIpOfHiNkMLiozbwbVJOWdeARgZDQN+ljsHfGXvR1SfT1uSHWtbayr06WA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pguxy0vg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663438;
	bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B2nebsodYdoIrUCP/Skm8XvnhXDrjqYzaWRNw23imYZL5hX2OeXexb0MYWXQmoBLp
	 TINHL0uvK0/dbRCIrxkQoel9F9uVIrmP79GSzrF/hbqmVz5O6erha0QgfqXMfCx2EF
	 Z01wey0dVShkg9c1g0Ds36LaSEBgwqXq430kdcsxOP6U6N2aAox2EMMDJSiV/HNaog
	 Ik5I9jLySRoOYpJvOQbfymMSELyUk+VYs6ghZ7ZWp5u2Lvb1F1kJSIlDJZNAVccre4
	 eeRczVTMThFzJ0eDuwIgJfnVouHVkmR6B0385Y39IQidM4Mn7T7Yss2SpVbd07ohnu
	 BjpPSUiWl2QyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E63DA40672;
	Mon,  7 Dec 2026 17:10:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B4AD158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0204E40672
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EKky153t045b for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E472A40732
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pguxy0vg
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E472A40732
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:34 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so36124965e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663433; x=1797268233;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
 b=pguxy0vgAyxF0D3eKDdDeVsNJFZK4kWxTIRXCouUtbpPZt2yFulFn5qyI+YfxX/5JT
 B9oh9NRrpd9RYHDGc9CWA3BznyJXJOMUTEGyAV6g/JVOCUoKsa98U/12ugvBXCg8HZ0k
 MmrK8EWnfnHvN2lOj2zWV70CMOlj9aUcs1Ki5pXoH3jFQWDKLucbUEXrPckULouryVBi
 mEpvUfVmSb8qMTwnIdBLuMgMQVhSkJqhaLCJPW7Fj5r7IpwHqsNtBdy544Mdrq2Aj5pi
 uJeFFZ6NqhF4NQKRpWSnfW99qYFmf+0gBijnD//NpHT0+mLAr4Hry5ovHUApEL8rP9IO
 J0IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663433; x=1797268233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vIdYZr2upKrDeCTZSJRAntS+MuCattPohmPjLkWMxog=;
 b=KZqNN5KNji0kVe5bhBbFzMXaLr5iJtcRnIYiagHs9GugPNL2cBkzZmezlD8NVf0p6k
 CY2IuVqsBc/kni41Q/B/Pcjlps1ImUCxHspndlWa/ComCMjjd4u10X6exfcGfnyp1qVJ
 Vbw7rg/r76eTs+fb8cCUjE+WhGfvt5V5R7Fv1u7qL5tfbpe0dCTd4zi1efXysIuVAZ+w
 c+/QfqLsGfcmsBAmJ/GAgtHd7SrViya81AeipPOezl0HQN6Wu1Z2TibpUc6b06crCZpK
 Yvyx8Z5C/qk4qtEf7g/s5KrTjew+tM0dfMjDOHL6NnnXkTPjG84pvlB3OgUtAu8ZWu58
 Le0g==
X-Forwarded-Encrypted: i=1;
 AL+hErHhfYUHS3gTX66rrG3YOIPJV5cIA9KXuUpYCfYaDLJuzliq5Y+dSeEtMhj4gljiBJYj6oRFNKA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/pCGSJ24lgGyHls7BJ7Uq3+RishUbVC8ataNUdmgkts5OThQ5e
 hEiQ7ck7/svYdjODAGZM2Id+GFNXfTjzBY38VenDLP29PPnrsejQX6SL
X-Gm-Gg: AZFdTZfTpxZUUPgEXtUyshMAPNGAAbeoVBmuHMtSnUnZAVWHTUA86KYe4Vg+lkcm7gG
 UyahbzBbs3RkEJgaULmOjShpwokbgAMJ0e/9Ov8mb+1LvKVRlHAFe8pEr2J55aP2nLXLeYM1nZ0
 KYKHXmIlP9kmO+z1/GYJtSrqcau5I9YeAWAESkEcP+RLkmOvMpQkHxp1y2tFlcx+Q+4Po6V5hgV
 HvzFPoZGrl2mkS2VSrDixH9pkeN9K7o0msUMDs6l92q2rwWXdNMDCR0EdLvqu3Uu9HUmYAxTU7y
 wD4wNp9oyEQbfkIg61qAm/MNoh1PxPwH0K4jc6hkf1VYcmFaAkthrcgIX/L8N9mQsjHyFqA39Y1
 47Hm9kfr0jxFmUo7i9B9g+VLo0DNyfBChp1HlfkkFh8/D9JnwiAcaDPmVTbiBR/kIf0s/M9/Rx2
 up8c2KldVOv/VToT3fbkKfE0962WfsgmrZTrKHOQl41FVz/FLC3lExXoyEfcI13DSgteRHwGQGW
 4kM57Noj9ChdxonCAE9tBN0B0pX4+xxP8XRXNjNgudHQ03elz41cF0604DUafnoFFyoJbDrAsFo
 d6gz9FWRfK0ZWgbGpYmfd4rz8fFZ7cApx08=
X-Received: by 2002:a05:600d:6512:20b0:4bb:ef0d:80ea with SMTP id
 5b1f17b1804b1-4bbef0d8157mr153122385e9.8.1796663432281; 
 Mon, 07 Dec 2026 09:10:32 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:31 -0800 (PST)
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
Subject: [PATCH v3 1/9] clk: imx: pllv3: add the PLL types of the VF610
Date: Mon,  7 Dec 2026 18:10:21 +0100
Message-ID: <20261207171029.3605814-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207171029.3605814-1-mehmet.fide@gmail.com>
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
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

