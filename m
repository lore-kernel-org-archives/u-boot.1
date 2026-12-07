Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C976C606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EBeg8A7h;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/4fniF3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A872160751;
	Mon,  7 Dec 2026 17:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fhEQRRlzwmMJ; Mon,  7 Dec 2026 17:10:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 13E1D60752
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663447;
	b=syZFiMkoVSGZnzevW9t3gEf8OjOku/E65ho+tPLjiZ/ZZtfVGkPgSV0eoFyD3Gv5j9wC
	 yPF3K+u5ULyN6NM0RbwNYyF1GkoQkcuZ7ODxGY0WqQ0iDKqLkeRi40Zsp789b+07u8Z5y
	 ap2kZ3fa/DXakVM/puGNpfvXh618yb1lqhlkWyxLNoUqKa/AMzrxdlTxvWxytDWzb5xHL
	 4JkFXap/+diXL8hAHeEYhY96sYgtJYl4I7dJJuAs3GJ1W3sZA3SC1um76erouE43r4iD3
	 1WdU+EcbRBPzCoI+Ro6l3G6SAnw+Ymq/86jzVhqJJzkMtF7kk7/uO34a0bEBPsqk2iA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663447;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eJoBdNaW9//ADnmtwFM92nQPXIXb/p8c24HiI+Cnb9M=;
	b=HJn1h9UN0lvh2RUOCsiSP5XAUXtUHRnvz6RiWNUgmjCWMn43ZZrS45NbcGtuf9o18W7+
	 o4d+iY0RTWUuz/Q8loNAxdnx1H2ehEGWLWmMrlB+OACwBHzrZKtYIzO7Q5bSuGRjH2tM7
	 LwhGkhOCrGxctLo0bk/9McmCbEmIz6qIkmGCqPqJxu9cDXRtmbhfI3MpUZWlgpUm8DF40
	 Q4p5W3mPoWILKouuf+foobAKzdIsVgdZDwtVlWsO8zOja8/eNpHpcdvApRyO/j8pgQ4Os
	 ZzkTadth55KOtkzlFKu8bjVAj5SeEeeZ3ghFewjvmRMJ5Srz398MyUMlZQklQEFdK3Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663447;
	bh=eJoBdNaW9//ADnmtwFM92nQPXIXb/p8c24HiI+Cnb9M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EBeg8A7hExm+Nk0mJ+xeR1T6Ku4gzbQaDQAo0olOQJiXiIfqyN0u1n9Nhdsjprj3m
	 9VMsoEi/hG7zMXorxgvheJ0WND3btrSw4Pfo2R13o+a2biyb2SC0uwQVh1+Dt59ng8
	 SprkRqyETBc7iZvAUbc8ptBBAXq0oNbWtHyFuKWu7zq6jT5HUHuAky8++izhesVULl
	 Dd/fpM96oVLruEDeLkaYXBqe5h8AH2sKA8ue6RpejgiyQZimt6C1wVUYdHQDkoCE0Q
	 yi4Qav0aM+E5MZRQSyelU2nIZXYSw5VOU+z6jcWu6AutGS9fB3l9m9p54jN90so0os
	 Owl4lWVYQs3bg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 13E1D60752;
	Mon,  7 Dec 2026 17:10:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D859325C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BDC364070A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SzjSsw9c8H8Y for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 95A0A40738
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Z/4fniF3
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 95A0A40738
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:39 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so23330775e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663437; x=1797268237;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eJoBdNaW9//ADnmtwFM92nQPXIXb/p8c24HiI+Cnb9M=;
 b=Z/4fniF3Is0G2b7QU+gjJzsY7OljE/rFRx+Z36ixWJ2MbQs/5iM5fAFgePqqoPh7J4
 sLvxdgiupmdhyEbPb62bc/jVdaXsdI0R5BRYDb3QixTf62eeV+zoasCyn0H3WDGT54SX
 m9lvTplvEgpvIS54uuAIxBSBeVnulhGfOXAWdvDMs3Nb4ec6wwRsMhu7kKdGuXTV/UhL
 0HRO1XLeaCOjuitlQ5E/OrRNg3Yo/7sTunvSa1sjiMr1cTjWA2N/E1CuK3NPbhTcJ4+f
 zAtr+Scb6zn7STzWhAp5QhfiaRZahaDKVtirlDTletA2WDy5haXOLwj2Th7qmUiE3iGA
 7oqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663437; x=1797268237;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eJoBdNaW9//ADnmtwFM92nQPXIXb/p8c24HiI+Cnb9M=;
 b=StgvsSYhvZJCu1+fnPJshwoQu2Xj3SCOz4MRIeczMHXaaj8eVsZjuZB/lzSvcHO0Wc
 HWGc0kJCRi6pIWhUVNysqJhclY7JH6XY2Ijo/mEQN0kBK+oEjdKzIQiRSgRG6JcZ3PJs
 CRUv2n5tHob38CiY0X0lPmhXeeozwaz17KGQAI0eyunjrpMy7ry7FZjOnjex3f/l218a
 gapgo3KE0HlhGgGp0BhXg4Bqk8rLdYC9IBjR3QEOE7xajvhZy4gn6SPZ2foxe5ZjYKtk
 sdEx/gRkWl/GnLRHc29ZPnS2c1zOu4m+IDa6ckZHQnlLl+UwzfFgczZI7NHgd0JyqhHC
 sL0w==
X-Forwarded-Encrypted: i=1;
 AL+hErEC3eiLhTPQOkZ/rbg8xnj+KoWFVMFiH81VOoPUYJ9YMOP4ZTlpCVttg9seS0t28j17OIrx+SQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+YEhJuTD1KUJA6usCeRCQXTcuxPk/8+4FHwMLij3EswNvEBrnZ
 MqbCpH/P1BNjk9p9Qs1riUlL/Zz2SGqvHoWjXG2OXx27a+g2vh3qGgqS
X-Gm-Gg: AZFdTZf3OOZ6LvOqU5Ixl+K97QHwOLOfsca6q5py6TviomwltJCq8hWloyaiR+gkUfJ
 YwX1e9SR/R7XDwFlDye/5iyVRMrRMUs8TFCKJZXgnrwOa/dvt5j/Mo+Z46kdik6cilOWkqP7n57
 bx+A6pCOW42RH+r1v+6mYP7HzIH56EKBGbdhqQI0qmCVkFVoScD/GQhLTUwxFXCdTfcMVM3G7wN
 TzI/JZ2UWWT314XbYUUqZyuNA+rlm6mWkZntADDC4J0UzuLXziNhk1/I31m+pv8sHCj+wYkTMHb
 MQV2k+JTF2kvPwGNgENVIqL1o1KIuHRVXAou2iwxlWAH2+z8RY0Bi0kYKMtM94C0deRdiHV1Czi
 xJKCnIgnTDukJB0Hj0JevDDABzBKb2CFe5hTjFaOV423pW7chrpXeUsKUygBDdA7ENdAfB99RsK
 p9MzptBXqjColhVKqkrqJeBubIOyrPm8WGZnPf0DxQQS2D5N3w3bnCxEW1w7OJQ2r1bk/PejyC/
 Y6/IVWWcqb0IZVrcRpPkvinEeOLFkc/7jfZ116kqRCpI3wh2/jBFslt44oKvjBOc7k94IqRmWW/
 JiTD0qO6ciXwpaDrlzp66Ccy6AXP1M2D2ZU=
X-Received: by 2002:a05:600c:4f0b:b0:4bb:b0d8:333c with SMTP id
 5b1f17b1804b1-4bbeb90f5demr236418605e9.31.1796663437106; 
 Mon, 07 Dec 2026 09:10:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:36 -0800 (PST)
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
Subject: [PATCH v3 6/9] usb: ehci-vf: enable the PHY clock through the clock
 driver
Date: Mon,  7 Dec 2026 18:10:26 +0100
Message-ID: <20261207171029.3605814-7-mehmet.fide@gmail.com>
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

Enable the clock of the PHY in probe instead of powering PLL3 or PLL7
up through the anatop registers, disable it on failure and in remove,
and drop the anatop lookup.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/usb/host/Kconfig   |  2 +-
 drivers/usb/host/ehci-vf.c | 68 +++++++++++---------------------------
 2 files changed, 21 insertions(+), 49 deletions(-)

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

