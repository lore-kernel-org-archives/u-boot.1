Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B000E606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hlh/8A7y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bn4d4hQj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60CC040779;
	Mon,  7 Dec 2026 17:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2QwCvWljgqhi; Mon,  7 Dec 2026 17:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C1E0D40785
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663449;
	b=CCUI41AuLVa90tTeWZO/T0FsmBSYDnXmdxDObFO2qyv52E2ahe/7OIhCzrpw26tZsAB8
	 TPwhcrbKdDb1LRs2PYJUpOzgvJS0lF39xdmrtEOm0zLK+rskFicqJmxpJk4WqnFHdOMvy
	 jcHzFOPXLDCcmDoeF10A/GZvNnEtKmS99rq0TkZqDaX9sH3B4/v0HIWIg/OppwwjH9ekZ
	 MryjcPXPz0+TGm12TnF3WDFX1QASUM6oX9Jlggt6ix55Os2rcGvgfmMx+GsODQ452o6oF
	 cLce6uQDFNcgWyKr0PxxYd6eo3y/RbMhAMEunDLlorjlY1dixV/1pAk7vY3K6cq2Zdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ICR+3tWO0Ia9nwsLDT2tCVnB5I6bYQrmKc96z5dRPsg=;
	b=b34jCTrBPexlKGO8CBy6whSFdyg4bBEq0KNol/sWVDADHBDiv0beP6PjgsKlBDGepiIh
	 z10mxerDdpxvVtqhGRN425XIUHF3PHPPT4M/EbFdgIngZQ8rNfhAooQzZ0IKrC7cueg9P
	 bsuq/zXQ4DuN00TNR01gABgL+E8CGa4V+bzOpY72etyhcXbLiiF33WT5GhQkjJ4RoaqC4
	 Odfi6MRKxKN0mK7EN5qt72jnmLYkxq18WJHwVm3XxGyfYFefqeEProg9GZKRrN/fG9cdw
	 W4o+KQXiP0D1gquByLnx3hZxES8SHH78mVkd5WjYq/LBf515Ndv6WeD+r5g5GmvOimQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663448;
	bh=ICR+3tWO0Ia9nwsLDT2tCVnB5I6bYQrmKc96z5dRPsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hlh/8A7ypLQAxFqL7nhvWCCM1T8VxKur446uuAdr2bXhujTaRuoQOLLxy2aMTzoWj
	 urcvHeD4DdHS3JtMtnyp8i43gA/Uhc62XkPJTRSaJFXHe7IrwzpwLqABn7gUYqzOkA
	 LXLx82nSgffbMTUVQxxtTmFr+l2/y1/FrQearoe+kjuuXXjZ7EaTb3gNeoINVxFmJl
	 U3oFACRbjLHEhEpl/MODzpSe+tcU40V9Ga3nS9uLcIoZZOVpl6+SBDTxy1coZjKxmB
	 DGNk0kKDtYIdGD1CIwm1jXJHEbQnzvoObGLDmQmKqyzGFHgkql7r+J8OEeIDFt2Me4
	 lNSBj5QLkdayw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1E0D40785;
	Mon,  7 Dec 2026 17:10:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 99339B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8AF6180DC7
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SLXElh2ooLr4 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38CC680E10
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bn4d4hQj
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 38CC680E10
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so36100035e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663439; x=1797268239;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ICR+3tWO0Ia9nwsLDT2tCVnB5I6bYQrmKc96z5dRPsg=;
 b=bn4d4hQjE9P8s5j1SW5aj2Ttb9fQELuMakp48D13j1Mh3xBXFQZYG5Z9bCvRaYSHcm
 S2MC6ueQTWD5FDeSXbm5bJe+vDLKpIY0YZ2mioiyegNGUQiHnTlxKj38HK7jmEb2OgZ3
 kR69A0nilyE3aR+ojEqLG5a7IDA7I5+vlAh1HeMiUJZJHXXBT6CEJr9OM2RTUTrDeMY2
 iut+rKMOoeHKgpNf3RdPwpkwrfskWvN4ftTWxjhqnkA2VIEalA/THJy75kUkxqN2gQAu
 oip43V00tDtebNxYoRuCsJXSgFy2JZROHTo2LRIL8YAOiQJlBH+66CUtPgSapViaUfQn
 53hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663439; x=1797268239;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ICR+3tWO0Ia9nwsLDT2tCVnB5I6bYQrmKc96z5dRPsg=;
 b=1oSJsqbfoMKPnCwq0aDWmoUdYEkNnHWytDvUyozIYRxqo8kyLLBbuAsSEB3BekOxoD
 /NxuMXmzE3ye+IG2G6BfC+BU04dzdwic0fbXGCeMD4J56qeoRKKckRK1WNhs89CmrjV0
 raoYkcZYooGHE7WRZznRLk/uLRzGL71ohJMMK0SSbBm+eML0o6D0ZXbD3f2alHPViRY5
 8ChqgudgXlrYZYZZ4ukmTBu34I5VZPiN0IGdE07cbmtdVeRHkaZ/ypQ/Y2tyXsX+qhFm
 iRR+Ma3j8VsiF5sZy7U7yCltrBCHmDGavx9weCWtHdFjZ7RkR4dqE4rjM3yV50d3bKWX
 6/4A==
X-Forwarded-Encrypted: i=1;
 AL+hErEfi8vINr1mZBSiaS45RZtpzLMjS661NE/u0A7jQ5iotpN9L08T4bp92UTh2hUNfZDJZWDZPsU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8zO2oEndX6gsJqlVlu1u9oMbas9mbBjWs/x7AOIUWg/e6rkAzM
 +IJV0HGctPIEVvILSKhRmnWfdU5fdVVjDe9uUD8pGLTo4S0/D4UdvLxp
X-Gm-Gg: AZFdTZchcwJ7kN5C3o0TzhZdDmeWfBk82A5wZS5D0P/1o0+kEdY/qVq4vsr6O+pj6Ym
 Ln8qEP6Qhss9SzU2NIKpcDw3HlbJRMhYOt3u7clMbZfDwF8XtDxwe6BG/a5IpNH7tpKv4I2UtYv
 TlVqLsED2jraqUdjCI89B2ZgBNlpQk0Fkv9e6XsDo5O4dG+m80EhvAmG5Pr5QTQwqOPdKqO/G8g
 19QKic4g0rKDYhIoUFEPDJ2i3YBkh7WWLme+zGGSmP20iJhcAym67xMkkmiFZ13d0wWUWiwY4YW
 S4Lx2BXhQLZwt0/cvKln+E2qU47GSA7ebG+j/N15SiN207j1SXcALLP9q4LWjGiFsQvm9rqtSIm
 bBITZjQ7veU9AwhtJoptKGgQd0cCVA3imADOybqT16/CoH9+6Txsx4PT7YqTwaHovGbV6+vnpDm
 WooDfXjnOkvzX83+dDkQr1wOBIUS7yWGeM9Ai60IPyXXj9xjbtDUwVE6hgMtK/JzAClbX9FzP9d
 byPD7UdJPxBBb4a5Y2jMHYevXyq5L21bpJM3fv+tRxFkllVVnopaz3ZFqy1kb6Zr6YqzTINRuHV
 cH8lwKnV0uF1K/V7G0t9SXhKYhoscTYCXH0XGQ9Zkg==
X-Received: by 2002:a05:600c:8b86:b0:4bb:d46d:a400 with SMTP id
 5b1f17b1804b1-4bbeb8df1femr207806685e9.25.1796663438819; 
 Mon, 07 Dec 2026 09:10:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:37 -0800 (PST)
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
Subject: [PATCH v3 7/9] usb: ehci-vf: drop the port number
Date: Mon,  7 Dec 2026 18:10:27 +0100
Message-ID: <20261207171029.3605814-8-mehmet.fide@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The port number is left only to pass to board_ehci_hcd_init(), which no
Vybrid board implements. Drop both, ehci_vf_common_init() cannot fail
then.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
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

