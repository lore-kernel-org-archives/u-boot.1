Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA77606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jDZYntTZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mG/Sybg6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B22F60808;
	Mon, 14 Dec 2026 10:56:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vr9ofWcy6hIu; Mon, 14 Dec 2026 10:56:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B41460A7E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797245764;
	b=lWF8w/JeFub0yCvlf9epw/kkebOfnRp6Tc3VbYGmhzRZERPRLyJFGR6K9H/utpAbYB0Q
	 4Qt6yzSx9X4OJAWpZskTCgKAfmbmPlD4724tMDxf5HDqN5gXy/uz354zBiFSY+KCHp161
	 XJQuh+dUt5aoFQ8MQSEpL/vBzr37fBPsmBm47TldV0gpnhmIJnYomjFLEL+/Gab2UncKe
	 AqCLTcib5TZgLFZS7Zh5DCinvbOwii53PQYem+HfUjN9yODLMZUlaJc+L6ooX3S8+Gdgf
	 MRu4WhkFOUYArq54UU7N56WZ92l/zVMoaK1S5iBTvw5xAJi1GJAG6kjkPTM9mOx+NNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797245764;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kXy5+CKCOKWllIn2VSFF/DjJt+Z7FcNo2Snj5vJXhXo=;
	b=MXBmcuPZ0V2cOWnseYIeYy5oJwjCyIiXr+MT8E7HsqFgwhz8emQvnMD6OEvRZ0aYISfv
	 LdbwB336lZlxOFUh7gcQ49wduI4PA+PNJI5LOZCpuAtjlVgdRYkWZewz6Iyi5eWKFIJHx
	 DUJvyddfYmoFkvcCjSq0tKtd6rTEN4LRNm3zcpbPikYnY5GPNmp1nc2vYdNKKj/rhUdEa
	 BKCo/dgzqgVRevK7MHrDk1MF4+QZfxh0BQa95WTr+z6ZwE4ufewNv7kbJCW5T6jCgSY3D
	 I4OhnMRuilcMRnZ25TMXcmdQxcyVe/hWnuef++SlAz5REXpgFtu9qKK37/40KblF7Iw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797245764;
	bh=kXy5+CKCOKWllIn2VSFF/DjJt+Z7FcNo2Snj5vJXhXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jDZYntTZW7pVPIkBdDgUaJkhCT7ieLdw/W5Fbvk9jrpzth7byHlLVQ+nQE1IrPtMD
	 waVbMMQ/PSYwXVEvcM14wVQV/8iHM6/aqzmxZWM5HHmvVXiDJdN+UmSo6huBVfuyKA
	 k3cn93sm1HeTmsbhv8D7t7LhAuqQ75wwREtDN21nTEk9uPlsuD2K+7aOF2m+HUIG85
	 EqtHk8CuPitJ8CxiPeU2ZLvFMZBIeo9BjOq8VkIJNRsOgYrOhYqNl8Dw6sQH6Fkx38
	 MkEbSJFB319i0Kf8kOgQpe3ln5oTKbd8Gk9XTnDJT6dP4kGuz4OBbLmr+N5H9x8kUP
	 uKUpw6L3oBXIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B41460A7E;
	Mon, 14 Dec 2026 10:56:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 23980372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 09A5B401F4
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2SYzPOSt_768 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:55:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 27B68401D5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mG/Sybg6
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 27B68401D5
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:55:53 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1949678f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797245752; x=1797850552;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kXy5+CKCOKWllIn2VSFF/DjJt+Z7FcNo2Snj5vJXhXo=;
 b=mG/Sybg6wLjb6nm9N5H1WNScgpIFEn1JTYCdmDVHlSVAQSHlqTSCeEFxmsXSJgIN8d
 gK9iPy/cyJdd/oC6YnmEjOZ70FFmk7IBondbfedWvpB73mI5WirpYzCms5KQgiLhodFV
 UgofINw1fn9B7FmvqpiD0MLgX0203e7eHKTNgz0j1i68axLoms8kDDjg/TcYFC6JhzJi
 qh95UI2fdIQgQQW9fi0hUcrzgPOsQGQNjvUM7EG6DQidxLJfRL6/CF2TxGk1c3+0lDt5
 TICWsNLkUb+buCIj0wa3outm8CVFAQTouler8Od89DcAB6XgHksJs3xECTE3qAmryNob
 JX3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797245752; x=1797850552;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kXy5+CKCOKWllIn2VSFF/DjJt+Z7FcNo2Snj5vJXhXo=;
 b=qTQK9hg3ff1bxmYnCxk33smlKhBYd346iAV/Fm+81hSZRM7Q3UTwzEXA7rdlGUJPvM
 gC/QWe/AXRlgVug3LKMRLuaH3qP2mafRp8XgDqufPng3Rz0Z99s4azhtRGgOH4+iYQG4
 Z01ubGhw7+86W2VOL1f2PnQaockqhVhlaF+Vsf/BSsiTucl2tz4OXrcctm79AuCBdrok
 +sk0pDY/eVwuNvJvNmFCQfMKXE0Ba+66aK25d2m8QgkYNwLdL420/cYl+al7+b1Nroxf
 aPGQFm4deTgQlBif7I+0IZdfr+L+rnHufDKuZ6Taku0NPQeaHwP/4wqoBX9STMWWmBsG
 jVBA==
X-Forwarded-Encrypted: i=1;
 AL+hErH/MrStSdYx95MbnK3sWDCawAx9oHLooNtH8Wz8OT5tDPMPIVYNqLyjkwtbwBKwagPJPNnBPaQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGS2XKkLo9D4tdF2EZbuQqFk22KxvWTJyGxhYlmFDs1DYjJyRuA
 FuHYGbSGfvRArW3rO5O+eKjwQFMEPdTzbvlgvk4/JcEalBJZMsu+VchT
X-Gm-Gg: AZFdTZe7N0mz1iVDWqJNakrUXPiSoBBcIvsD3tZctn7Mc9ZiYgk0w9vmcrqJ8qQGq45
 4w1Ve2O4y0+E9kQuSktyOSjE8zwcBwjB7klyHGTiv2tfsd4zqUfhTyoGrLB1MgbXFVN/I10TJgN
 NQd0E6jwnMLFFpNTQf2leOtfecGr6z2QiaK+9O6B8LmMqcBuPETjx4kodSAHdwLxvM8uy9nqoU7
 ebRPKWyCWjoAiXBwgNCIzkgfgraq+fmols+L9nAGkX6Hoi5AURxIEWTBG2nJdkySNOsdJYpLHfK
 /gUH3O7snru5m7gzB7HcVbqGG9L7UR55irafTBWpGWERnfdHiJdpkv8ZHRv0OAMDF2brojk58pc
 rYtLjWIuGKD1roGw4X45EIijigjHk6rG3l84Ae8PSAwCzN0RiYeyNMiLyCQRGOsweTdhCOoCA56
 i410MzOk9kNTUSnbdb+vRnP7DxzPl3CZx07QC6p8r9fcfPF6oMttn0ndyKEkpuqBnIAQrBFT5C4
 DRmffrLgDLns15vOldIkz2N3joo8nhuIGNb7Qda+XSTkRE7i621SV6451MnyW3iIOVi7+T+80FG
 aR3448S0ADcjP62LPdwyMoTkWnSTwrrL7CQ=
X-Received: by 2002:a05:6000:2995:20b0:4b2:1d92:211b with SMTP id
 ffacd0b85a97d-4e4b56192c9mr10064259f8f.17.1797245751841; 
 Mon, 14 Dec 2026 02:55:51 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091ecsm9655279f8f.9.2026.12.14.02.55.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 02:55:51 -0800 (PST)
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
Subject: [PATCH v4 7/9] usb: ehci-vf: drop the port number
Date: Mon, 14 Dec 2026 11:55:40 +0100
Message-ID: <20261214105542.2553543-8-mehmet.fide@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The port number is left only to pass to board_ehci_hcd_init(), which no
Vybrid board implements. Drop both, ehci_vf_common_init() cannot fail
then.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
---
 drivers/usb/host/ehci-vf.c | 37 +++----------------------------------
 1 file changed, 3 insertions(+), 34 deletions(-)

diff --git a/drivers/usb/host/ehci-vf.c b/drivers/usb/host/ehci-vf.c
index b99edb2ae6f..c82ce137ba2 100644
--- a/drivers/usb/host/ehci-vf.c
+++ b/drivers/usb/host/ehci-vf.c
@@ -18,7 +18,6 @@
 #include <asm/mach-imx/iomux-v3.h>
 #include <asm/mach-imx/regs-usbphy.h>
 #include <dm/device_compat.h>
-#include <dt-bindings/clock/vf610-clock.h>
 #include <linux/compiler.h>
 #include <linux/delay.h>
 #include <linux/usb/otg.h>
@@ -45,7 +44,6 @@ struct ehci_vf_priv_data {
 	struct udevice *dev;
 	struct udevice *vbus_supply;
 	struct clk phy_clk;
-	u32 portnr;
 };
 
 static void usb_internal_phy_clock_gate(struct ehci_vf_priv_data *priv)
@@ -93,25 +91,11 @@ static void usb_oc_config(struct ehci_vf_priv_data *priv)
 	setbits_le32(priv->misc_addr, UCTRL_OVER_CUR_DIS);
 }
 
-int __weak board_ehci_hcd_init(int port)
+static void ehci_vf_common_init(struct ehci_vf_priv_data *priv)
 {
-	return 0;
-}
-
-static int ehci_vf_common_init(struct ehci_vf_priv_data *priv)
-{
-	int ret;
-
-	/* Do board specific initialisation */
-	ret = board_ehci_hcd_init(priv->portnr);
-	if (ret)
-		return ret;
-
 	usb_oc_config(priv);
 	usb_internal_phy_clock_gate(priv);
 	usb_phy_enable(priv);
-
-	return 0;
 }
 
 static int vf_parse_dt_addrs(struct udevice *dev)
@@ -135,17 +119,6 @@ static int vf_parse_dt_addrs(struct udevice *dev)
 	if (ret)
 		return ret;
 
-	switch (priv->phy_clk.id) {
-	case VF610_CLK_USBPHY0:
-		priv->portnr = 0;
-		break;
-	case VF610_CLK_USBPHY1:
-		priv->portnr = 1;
-		break;
-	default:
-		return -EINVAL;
-	}
-
 	addr = ofnode_get_addr(phy.node);
 	if (addr == FDT_ADDR_T_NONE)
 		return -EINVAL;
@@ -204,9 +177,7 @@ static int vf_init_after_reset(struct ehci_ctrl *dev)
 	struct usb_ehci *ehci = priv->ehci;
 	int ret;
 
-	ret = ehci_vf_common_init(priv);
-	if (ret)
-		return ret;
+	ehci_vf_common_init(priv);
 
 	ret = regulator_set_enable_if_allowed(priv->vbus_supply,
 					      type != USB_INIT_DEVICE);
@@ -267,9 +238,7 @@ static int ehci_usb_probe(struct udevice *dev)
 	if (ret)
 		goto err_gpio;
 
-	ret = ehci_vf_common_init(priv);
-	if (ret)
-		goto err_phy_clk;
+	ehci_vf_common_init(priv);
 
 	if (priv->init_type != plat->init_type) {
 		ret = -ENODEV;
-- 
2.56.0

