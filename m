Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13281606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0dTzVtul;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eNiltsHM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 862ED60A5D;
	Mon, 14 Dec 2026 10:56:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cJF-wIR7seZ0; Mon, 14 Dec 2026 10:56:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 644336088E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245761;
	b=SLlgtvy5TVw/c8cCX+yHk8w1zYNxXxGr9QPB67I4guAv3NmutjaJXggG0EX6NY3cc0IG
	 aMrdKgIcd0ZmnbtaGi4ueGIdc7kNFTrNQY9pTY1YUJFBWprYHs6oLIk4WUYPY2jnOTh3Y
	 JSic0my36TlvZ8m8OgYMPXiSRY8atO4zSgBxE4dCFQVK4VPnRpgGQ014jy2kFNsDy2wZo
	 M9sDUUe7QWJfgb/OVCZwyu9BrYngtywrs/lDxgSb39FSiS/C8ER+UKGZ6vdadQxN95Lf6
	 d4y+jS4MLt9N8jzTPDbcNjB3o8kNJRspQtDH/Sa/QPq2NWMJe9zqdNtpJmSgqXraAPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7YbwZXaWR5qY7B8JI3pZYWFLGwnSfkcnDAtgseOToO4=;
	b=gGcLnKF/WcN8hfDym1DWE4KjfrWzovzA5Ufks30CkIu2rvYhcV+EwjYGtUT9cZ2kc0Ju
	 w0Y4IPKHSLBZrBihiZIKEn94a8gdDBloVv3mWT2i7o+rVJm3eUOaQWMySVPr3sdFJ7dcY
	 K94+C9op7YBg8uup1ax6mLzmCctE/IpZTTe8GAEGzcVursnQnjBVHlfEjmF1OV+8STRfx
	 Olf8sQrpY762zO3AOChpv874nZBhaC+X3sU8wzxnous2PpgZUjXfguZ0ez94m53t0hGwr
	 yHJPWzRRMuFnxfK7gUoBafYsNoHtFVMoKQTtiyC9OS+vK9Rgt7l9b97YOFp10ZK40Sw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245761;
	bh=7YbwZXaWR5qY7B8JI3pZYWFLGwnSfkcnDAtgseOToO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0dTzVtulXtqUgN3UK7gb7CFon/tMA6rY1xLoXtgRAvf9cSBbHnLv9xaZEy4Kk+IcJ
	 rhoQnLKgtD2DeoXTbtxs25n+KWQnKOhWbB7XVtq4vmPfj2txY6TF/jbd9eNzjYStTr
	 T57DJsImgQdqXHNoyYrVwfzqgOIcajyvy/sE9i1j70YjTZ5oA9D0CYbhFx4WyqqOD+
	 d1Rrmv9xoUbX9cD9mUKth8S13EAe6OWzDzOAQ6XnjCiElW5A4PAJRQAFeJs5QGRwey
	 7g12XrbHH9JRa+wCGYXzYAvG8O0tiBSSPSQpYj8J9U0iB8VpCkjJBdyJi14YWsiaOT
	 uibVJxxaSR8rA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 644336088E;
	Mon, 14 Dec 2026 10:56:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C9FD111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3DF6740207
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DYse2iLsO5tl for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 33E15401F4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eNiltsHM
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 33E15401F4
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:52 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so2451728f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245751; x=1797850551;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7YbwZXaWR5qY7B8JI3pZYWFLGwnSfkcnDAtgseOToO4=;
 b=eNiltsHMGIIdykshr1IWFkXeA7/FsQ5mwChmpK1raUbncHaTe7YYbGx3RxgptYSfyc
 xd/xhr5UFI8kDpha/zfeVIz4fT8mKE9/6pMRuHZAmuMD22XmooEcp5Da7JSdL5VaDcka
 V8kRHyzAoWx0GSXgMtTivnlxXkptwGYdqFFD4sf7bi7JCpLW2VaydoOgUWPFhoedjI9d
 USf78d+BF+3+IlpFZ4eD6DsEmuvi1ZVdHYN27vsVArc8RIzvaa1ojldxdAJpRQKWYz4M
 ps5pGHwbNikT95BqR+xCR/d3Rn55FA9fgiZdWn0Q/Z+qgzqQ14MSXD02+BTozWnKyf4g
 pmdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245751; x=1797850551;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7YbwZXaWR5qY7B8JI3pZYWFLGwnSfkcnDAtgseOToO4=;
 b=0q3n1tc7KToTMxPsyLTKT8H9jOO6K9OtU1/6YVo7Hux7GBCT4EuS/sCbnF3BV2/m1v
 p+d1mdOVjlkayJKb6p1HYMdRrE6WpHAJtiYQnIk6wvn06FKd7yCcYbIXietU2wgbZbiI
 qelv8EtCNBvBLg8vmI5ZE4jv9H+W4hIdDOWRSkWF6KS9RKf6GY1h113cbpIg7WJrRWg2
 Idb7LMIJ+wjEK1VIHzixTTtbqsH/C6O4ZLJ8aIwkDIZeYjQh9Bqwqla5nBMvqLDvye7M
 3FnkX0BUrFn3SXx3Vtmk9MnAsbab35MR1KhW5PK853pf5FqABrQYdghJCX3sM3qQr0Jl
 0+gg==
X-Forwarded-Encrypted: i=1;
 AL+hErEs2qvIze0qikLmEU0IWehxztLbxf4y5gLuVRpUe2HBHW2E+K0RdINnePPHVoYi1ITxax03OX8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEbDMZqk3wYchTobemr+K9qiKmcn0q27PeDaKI5YU2LhQtLbrMW
 kmN3OnMyyJ6MaUiW14TBklOUb0K3AxlpLmBgd+D1RcUrEYXuOmUbC7ZxAb2so1vs+9w=
X-Gm-Gg: AZFdTZcynmujbNIANoqZrz4axVsFefofgNXABlAdjCiVs3+puUu8i9H1z3wYsxNzLVw
 Xg+PdF++yzrvXn6R941+9J5dfrw888P0yqCcA+TmCT+GPATf4wRIr9fWeoryOAx+ANMX59H6N0z
 H9gbADmj1TnZXInqueiTETM4tobaXovYoVGI/hUX1JX0S71dFTt9E8UECJrEEYLj1wev9swijo+
 epnIBcyJMJGs54GwJVRJIvFC9vK7IIakrwr8kqqZ/NQBn7qJgm3CI7dtOaJI+dvlnmE7z4IvEHf
 XWvc80u2ypIiDVqVWI/gC6pzl9JE9na5c6WOtoJ6BkI24HIj9v0n1XzZujUrd3inE3dCLztiTyz
 ia5mSSCiyEBHlgB5nfadpcu1fwfGhlYiedXLril/aOzDN/Y+fS1m3/AI03t/GZ73MhNUrFv7Cin
 bS8U6i65kL4L24Rhk7x3vQHoxnQ2boRl4wkeVjUF45ccJxCMxp66ygU4MQxoUq86op5g0+aWLb/
 XV9G5Pl1WqNb9nXfKAieUt/V28nFmpjBXthF5F4iIi4ApxZVhKx8jGyCkq1NBZN7I7R5yIOxenS
 aaV1MUUo5Et8l4VD5pXxaFgHsEUK18wi5Cc=
X-Received: by 2002:a05:6000:2210:b0:4ce:2986:5442 with SMTP id
 ffacd0b85a97d-4e559c4f5bfmr11434806f8f.16.1797245750957; 
 Mon, 14 Dec 2026 02:55:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:50 -0800 (PST)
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
Subject: [PATCH v4 6/9] usb: ehci-vf: enable the PHY clock through the clock
 driver
Date: Mon, 14 Dec 2026 11:55:39 +0100
Message-ID: <20261214105542.2553543-7-mehmet.fide@gmail.com>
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

Enable the clock of the PHY in probe instead of powering PLL3 or PLL7
up through the anatop registers, disable it on failure and in remove,
and drop the anatop lookup.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
---
 drivers/usb/host/Kconfig   |  2 +-
 drivers/usb/host/ehci-vf.c | 68 +++++++++++---------------------------
 2 files changed, 21 insertions(+), 49 deletions(-)

diff --git a/drivers/usb/host/Kconfig b/drivers/usb/host/Kconfig
index ce560a95681..83726154a8b 100644
--- a/drivers/usb/host/Kconfig
+++ b/drivers/usb/host/Kconfig
@@ -246,7 +246,7 @@ config USB_EHCI_OMAP
 
 config USB_EHCI_VF
 	bool "Support for Vybrid on-chip EHCI USB controller"
-	depends on ARCH_VF610
+	depends on ARCH_VF610 && CLK_VF610
 	default y
 	help
 	  Enables support for the on-chip EHCI controller on Vybrid SoCs.
diff --git a/drivers/usb/host/ehci-vf.c b/drivers/usb/host/ehci-vf.c
index f7809a98c88..b99edb2ae6f 100644
--- a/drivers/usb/host/ehci-vf.c
+++ b/drivers/usb/host/ehci-vf.c
@@ -6,13 +6,13 @@
  * Based on ehci-mx6 driver
  */
 
+#include <clk.h>
 #include <dm.h>
 #include <errno.h>
 #include <log.h>
 #include <usb.h>
 #include <asm-generic/gpio.h>
 #include <asm/arch/clock.h>
-#include <asm/arch/crm_regs.h>
 #include <asm/arch/imx-regs.h>
 #include <asm/io.h>
 #include <asm/mach-imx/iomux-v3.h>
@@ -27,8 +27,6 @@
 
 #include "ehci.h"
 
-#define ANADIG_PLL_CTRL_EN_USB_CLKS		(1 << 6)
-
 #define UCTRL_OVER_CUR_POL	(1 << 8) /* OTG Polarity of Overcurrent */
 #define UCTRL_OVER_CUR_DIS	(1 << 7) /* Disable OTG Overcurrent Detection */
 
@@ -42,11 +40,11 @@ struct ehci_vf_priv_data {
 	struct gpio_desc cdet_gpio;
 	enum usb_init_type init_type;
 	enum usb_dr_mode dr_mode;
-	struct anadig_reg __iomem *anatop_addr;
 	void __iomem *phy_addr;
 	void __iomem *misc_addr;
 	struct udevice *dev;
 	struct udevice *vbus_supply;
+	struct clk phy_clk;
 	u32 portnr;
 };
 
@@ -55,31 +53,6 @@ static void usb_internal_phy_clock_gate(struct ehci_vf_priv_data *priv)
 	clrbits_le32(priv->phy_addr + USBPHY_CTRL, USBPHY_CTRL_CLKGATE);
 }
 
-static void usb_power_config(struct ehci_vf_priv_data *priv)
-{
-	struct anadig_reg __iomem *anadig = priv->anatop_addr;
-	void __iomem *pll_ctrl;
-
-	switch (priv->portnr) {
-	case 0:
-		pll_ctrl = &anadig->pll3_ctrl;
-		clrbits_le32(pll_ctrl, ANADIG_PLL3_CTRL_BYPASS);
-		setbits_le32(pll_ctrl, ANADIG_PLL3_CTRL_ENABLE
-			 | ANADIG_PLL3_CTRL_POWERDOWN
-			 | ANADIG_PLL_CTRL_EN_USB_CLKS);
-		break;
-	case 1:
-		pll_ctrl = &anadig->pll7_ctrl;
-		clrbits_le32(pll_ctrl, ANADIG_PLL7_CTRL_BYPASS);
-		setbits_le32(pll_ctrl, ANADIG_PLL7_CTRL_ENABLE
-			 | ANADIG_PLL7_CTRL_POWERDOWN
-			 | ANADIG_PLL_CTRL_EN_USB_CLKS);
-		break;
-	default:
-		return;
-	}
-}
-
 static void usb_phy_enable(struct ehci_vf_priv_data *priv)
 {
 	void __iomem *phy_reg = priv->phy_addr;
@@ -134,7 +107,6 @@ static int ehci_vf_common_init(struct ehci_vf_priv_data *priv)
 	if (ret)
 		return ret;
 
-	usb_power_config(priv);
 	usb_oc_config(priv);
 	usb_internal_phy_clock_gate(priv);
 	usb_phy_enable(priv);
@@ -145,8 +117,7 @@ static int ehci_vf_common_init(struct ehci_vf_priv_data *priv)
 static int vf_parse_dt_addrs(struct udevice *dev)
 {
 	struct ehci_vf_priv_data *priv = dev_get_priv(dev);
-	struct ofnode_phandle_args phy, misc, clk;
-	ofnode anatop_node;
+	struct ofnode_phandle_args phy, misc;
 	fdt_addr_t addr;
 	int ret;
 
@@ -159,16 +130,12 @@ static int vf_parse_dt_addrs(struct udevice *dev)
 	if (ret)
 		return ret;
 
-	anatop_node = ofnode_parse_phandle(phy.node, "fsl,anatop", 0);
-	if (!ofnode_valid(anatop_node))
-		return -EINVAL;
-
-	ret = ofnode_parse_phandle_with_args(phy.node, "clocks", "#clock-cells",
-					     0, 0, &clk);
+	/* _nodev, as no U-Boot driver binds to the PHY node */
+	ret = clk_get_by_index_nodev(phy.node, 0, &priv->phy_clk);
 	if (ret)
 		return ret;
 
-	switch (clk.args[0]) {
+	switch (priv->phy_clk.id) {
 	case VF610_CLK_USBPHY0:
 		priv->portnr = 0;
 		break;
@@ -189,11 +156,6 @@ static int vf_parse_dt_addrs(struct udevice *dev)
 		return -EINVAL;
 	priv->misc_addr = (void __iomem *)addr;
 
-	addr = ofnode_get_addr(anatop_node);
-	if (addr == FDT_ADDR_T_NONE)
-		return -EINVAL;
-	priv->anatop_addr = (struct anadig_reg __iomem *)addr;
-
 	return 0;
 }
 
@@ -301,13 +263,17 @@ static int ehci_usb_probe(struct udevice *dev)
 		}
 	}
 
-	ret = ehci_vf_common_init(priv);
+	ret = clk_enable(&priv->phy_clk);
 	if (ret)
 		goto err_gpio;
 
+	ret = ehci_vf_common_init(priv);
+	if (ret)
+		goto err_phy_clk;
+
 	if (priv->init_type != plat->init_type) {
 		ret = -ENODEV;
-		goto err_gpio;
+		goto err_phy_clk;
 	}
 
 	if (priv->init_type == USB_INIT_HOST) {
@@ -324,10 +290,12 @@ static int ehci_usb_probe(struct udevice *dev)
 
 	ret = ehci_register(dev, hccr, hcor, &vf_ehci_ops, 0, priv->init_type);
 	if (ret)
-		goto err_gpio;
+		goto err_phy_clk;
 
 	return 0;
 
+err_phy_clk:
+	clk_disable(&priv->phy_clk);
 err_gpio:
 	if (dm_gpio_is_valid(&priv->cdet_gpio))
 		dm_gpio_free(dev, &priv->cdet_gpio);
@@ -349,7 +317,11 @@ static int ehci_usb_remove(struct udevice *dev)
 	if (dm_gpio_is_valid(&priv->cdet_gpio))
 		dm_gpio_free(dev, &priv->cdet_gpio);
 
-	return ehci_deregister(dev);
+	ehci_deregister(dev);
+
+	clk_disable(&priv->phy_clk);
+
+	return 0;
 }
 
 U_BOOT_DRIVER(ehci_vf) = {
-- 
2.56.0

