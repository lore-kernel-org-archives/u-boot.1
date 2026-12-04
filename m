Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386F1606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 09:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QMjJtSYv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tY99FyX+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0438685EB6;
	Fri,  4 Dec 2026 09:05:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V1ZJxP6aAIeF; Fri,  4 Dec 2026 09:05:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB47D85E6B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796375133;
	b=kJ+pvQcEs630Bjbqite5k0pB94ImzgiOH4vitBJbSa8mjStLde+2+f7CidNc/g8ZfmK+
	 +m5DdY6jc29TCM3CtXWbcZrnpvSwt6FTC4kqzfOZdzf/CgVnJhgQYpcs0WHJo1Q7Pexkv
	 tHBpT5zAzw5nH1pUFEXS2fbtuEF6dowlwKIv7brOi7pmLM4mVblXn9luBon2vn8kzQuif
	 2kyxABXZDXJsGNYk+knu4glcwwYyFzIU1bBYO4TsmckIXrnOJ4+Ef3+w4eqMF0yDJ1pem
	 QjMPzQ+MnRceXPKKn7xCYjabYXtgQMRLoxghJQQ60/ebMQilE+i0LBOOFwxbzGm8g+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796375133;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GuHBmuc0VSK0NzJdzP5TXVvUoR508/iQuLvIynXIw1g=;
	b=Z0lYHLWYWfZgvjCzTIetQDnwUnRr77m3D3+pnYDJ2wF/eJ+YJk+botC0+ohP5vu6+K0W
	 r5T8j2xcH85/qBGU0skir5hVzliZINyeuFpKkeEWZGLtwRad/s8onRftLrsWbKHvsjMDt
	 aX9kNpW28GXiuKXxyw33UsQVkri6GFVSh1Yl2jFvgXRvJiLi7K0qY+I2NJgtiMIRAfvr7
	 XAHpzET4QHvRdamSCe3Gy9eFAFnji+NVm46LS/MRYTw6Kt7S/Ym40JW9htEzSsN5v20n4
	 9PmyDJH/sGxv42JxFQ1rDTBfwlRZGq5VWQ0OHIwdoe372xXWeVIgWNbxsRue75OMWQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796375133;
	bh=GuHBmuc0VSK0NzJdzP5TXVvUoR508/iQuLvIynXIw1g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QMjJtSYvkzjxFmDEHrSecmgoYDa2Zf0K9Td4FAAfaNwfC9z80/j1CaXqzdZgvN2X9
	 /ND9csXwtH1QO1qM3CykUk9Q5n3nrG9cWIKBBiN26I/Fyg3sQHmkrKDrf346HnrZYz
	 sjLW9u1vErmg62+Wpx5F7ZIgDKsu6MdZ2RF6qrtrX42eynJDsgmFe1AAzhmI+Qgjgi
	 o+RygLNeHf/DZV9OkRPOOrYSeozUfDk/u/OQoADxr3cgLCBD0HC+XmSRvRK/JrYYu+
	 wvn2SK0RURY7pyi7ez6NAxO3PJJkfs1VcN3kGxUeD7oN/DLS5Ve+9Sra2wGKAsDMQE
	 kbRAFxBEFuHRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB47D85E6B;
	Fri,  4 Dec 2026 09:05:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B451833E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B28040BC1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B_nK_4HV4oY2 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 09:05:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9D26C40BD7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tY99FyX+
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9D26C40BD7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:24 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c5126505cb3so122951166b.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 01:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796375122; x=1796979922;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GuHBmuc0VSK0NzJdzP5TXVvUoR508/iQuLvIynXIw1g=;
 b=tY99FyX+ZhvIXRgELb4Q0riKUhekxfA3DCKNT0/dwdRj1l7VChdihdwonsxAOK4WU2
 RWI3TUQKCLGmHwE57eewdYUSbaGMkBunbPH3hJg3qs2L/TsBA9UfT2IMLyCRz057GDcl
 lWhWPcOhi2tTHIkdEmtmgwP6Igpg6lyUhk7VVUR3RcxJ/xzmLajPDoYWbxjiGZ/YOlZN
 ptOZzcBMBpSCjg9yhMf3mhTCkZPgDVDtGNSQwr9/xY+RCP6IMjtDESe0wfKKSiiRegu1
 U/tDB7O963Hw38s9PjVV+pyBENhRTn3UkskttN9mMx8EZcB5Zuh67ovRcH65NrJs3Pbd
 Ptbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796375122; x=1796979922;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GuHBmuc0VSK0NzJdzP5TXVvUoR508/iQuLvIynXIw1g=;
 b=cgdhnHcmrdr/T2bML4WzA8vMMkMqyQzT5dDKR2NRcj36IDLWPp6qVBB1CEwXnek4vj
 ZvF7amzBglUi+q55Z7wxyC0vjt1mBMyimVwv3sF13jN9gJS0kq9K6NtUNx4mtRrM9TYh
 73v4edaozFzZ9qtlUyGVXxj3nBo8LEBb8M6AoZ8YkNoIba6pneQSPUeW9udHM2i7bE1i
 su6ud1Ok0DFQLQ1TALr3GrwqvWIl1ajJkVhMRCMTHhOTguPk5zvHmc2YMFda8N92l9Q9
 XSb18z2GANw92fUKEH7np+bodPg6KZCg7zjzSs86YL42Cuut4rg8oDtwH9iSmxbkV5Az
 DGQw==
X-Forwarded-Encrypted: i=1;
 AL+hErFftBycvE/JP7HrLEt90yS35j/qyP9shmXDkYkN9IKdOg4gKWaVkwJn8SQvG3XBMLBeySa88ms=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9qnyPSjdUzq7+x1pzglMGyfsP58ZbZlYeBGvYENlLSmBNSVads
 AZ4cOtjhJUQaTUSk/Ywp7m+GInckgTMYhJzbI0trAsaUXwizhxCUXesG
X-Gm-Gg: AZFdTZe0L1u9q7E/bF8qD2AJjjAwswF6F+bMgS5xvpd71rWC2MiVdO+0fT3bfa8t5ww
 PXvCsaL2ai2f5bKTDSrTAqYsmKDD4jx9wgw+xxzmBe+rfnupPF3gkO8oF4yHWe7CpaJKWwWT4mO
 wXTP1rD7J9VozNAbJbhJQ5JW8ZCyKVAxFElOlXYc3rLyu1cDNXAcFBFM4j3fP5gTk+i/CwFEd5c
 Vc1bIFt3MwpQw6TKVs1GcZ8SMVYq/u2j6BAA0q5tNABbqGJodZyk2u6q/vy5sX2OtGPJ0nlas50
 CghaPM2ztwG9F0sHlRWpixtr9ZOhTpH28qtd/zkG9dmP6eYjJyf86Cgwyhc4ABeMXuWisbEBqbn
 0XbEaEnn1at/FVVyeranrs/5dEU5eAuLnDIw/7qzIJxefiWXpgXS1B9cE5Au+NZ84uAIveQMT7V
 qLmyxs3Fc4MW/upFhBf1PcXiDgJ10C/8P99AHD9R3njAk0JI9Gde566H9UPf6cd8hUtRImBRCC3
 eGSBP7wJSy1wM5znOgtohKhM/IB0n5Ss8S06ycJRmnqMY/bPeOH0DN1rAqhF7qfxa5lE9dErbui
 OaRaub0fR+TR54eEAMKPUTd90ISsx21nN0CkcRDWjiNnnM/MkiXyC9c7
X-Received: by 2002:a17:907:d86:b0:c51:53bb:8d70 with SMTP id
 a640c23a62f3a-c52621caeb2mr86172966b.16.1796375122020; 
 Fri, 04 Dec 2026 01:05:22 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm4087946f8f.7.2026.12.04.01.05.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 01:05:21 -0800 (PST)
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
Subject: [PATCH v2 5/8] usb: ehci-vf: enable the PHY clock through the clock
 driver
Date: Fri,  4 Dec 2026 10:05:12 +0100
Message-ID: <20261204090515.2230210-6-mehmet.fide@gmail.com>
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

Enable the clock of the PHY instead of powering PLL3 or PLL7 up through
the anatop registers, and drop the anatop lookup.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/usb/host/Kconfig   |  2 +-
 drivers/usb/host/ehci-vf.c | 54 +++++++-------------------------------
 2 files changed, 11 insertions(+), 45 deletions(-)

diff --git a/drivers/usb/host/Kconfig b/drivers/usb/host/Kconfig
index 6bbed9cb513..e92c989288d 100644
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
index f7809a98c88..ba1e8011067 100644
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
@@ -134,7 +107,10 @@ static int ehci_vf_common_init(struct ehci_vf_priv_data *priv)
 	if (ret)
 		return ret;
 
-	usb_power_config(priv);
+	ret = clk_enable(&priv->phy_clk);
+	if (ret)
+		return ret;
+
 	usb_oc_config(priv);
 	usb_internal_phy_clock_gate(priv);
 	usb_phy_enable(priv);
@@ -145,8 +121,7 @@ static int ehci_vf_common_init(struct ehci_vf_priv_data *priv)
 static int vf_parse_dt_addrs(struct udevice *dev)
 {
 	struct ehci_vf_priv_data *priv = dev_get_priv(dev);
-	struct ofnode_phandle_args phy, misc, clk;
-	ofnode anatop_node;
+	struct ofnode_phandle_args phy, misc;
 	fdt_addr_t addr;
 	int ret;
 
@@ -159,16 +134,12 @@ static int vf_parse_dt_addrs(struct udevice *dev)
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
@@ -189,11 +160,6 @@ static int vf_parse_dt_addrs(struct udevice *dev)
 		return -EINVAL;
 	priv->misc_addr = (void __iomem *)addr;
 
-	addr = ofnode_get_addr(anatop_node);
-	if (addr == FDT_ADDR_T_NONE)
-		return -EINVAL;
-	priv->anatop_addr = (struct anadig_reg __iomem *)addr;
-
 	return 0;
 }
 
-- 
2.56.0

