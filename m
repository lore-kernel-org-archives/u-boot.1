Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFB0606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cdevaeaw;
	dkim=pass (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=BaWAI8x+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8809C4080F;
	Mon,  7 Dec 2026 13:15:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kvTh8CAB1yh9; Mon,  7 Dec 2026 13:15:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 404C0407E4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649339;
	b=N8o+XXvHS4UU9TvNPQf553bWG6f85WJSFB7Vbrcd6iKEP/xNn6jQOmu/Z8UmrfRxrmxR
	 khr3ly4v+6pM29rsGcSuU19LAft1YrdkvIl0YVROywPtq/Vp9KiirVk3GOCn495Tp7wEe
	 92PtZI/FJ2GON5SdszxXs6SbuUb6zrnXui+ctFDYGaDh4DkKO0gpoo02XB7eF7QwloXyW
	 mBvqR0oNSHZwu2Y1yEzgvO3wZyoiGk4wemKGgri9unUq0blJT3O+8PLdyda0fVUmiiSUU
	 n2qZBeXFA0G2NYM6w5c2dm1BmwjiRyAO6GzHXvfkc7Ccl3AzAzf9TvKy2zlYLrVLgNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=apOAyaf79qPZ73HX1MMmgox5Rk2aowBgx3hK0mX5MbY=;
	b=Bwb2fiaot1txVDyGNOZX4L9tsNT6XCrytXlNT53yNDqAcj4WboKpQbt18G5VbLzxS/DV
	 lgvZ3oBIUWJjMz8hJoFUrjKUcdXNqZRbHB0IVdxyqpgrBHuY2qhtQZVxESkHZtch2ciwU
	 Vl2xpksZlV+zKGi2+CakdRP7fOBW+pgAkkmnB87Acp28XY+VOo1UfKZk26wEXXxC3QQt0
	 7NVryaC2/0SWjd5PjyCtJ9MUg6xwu5aX/hG2ivXRb+ctxQ+hSqfLF0gPX9Rpi2Jh+ZLE9
	 oVtNHv/3dloorUN8/Hw6S/3LYV2ZCutVFYcOFrAdGei2yYUsb4NhXPyj14pHl5vAy4g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649339;
	bh=apOAyaf79qPZ73HX1MMmgox5Rk2aowBgx3hK0mX5MbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cdevaeawGJ7GxcCU6L7s15DW8IQSeDYgk/wc/1L1f8YDsTvLRoibHg43LhDe+B1tC
	 j1eJX0gTr0V0BZ+v45zA3kpnX9ZHkusT28J9L2A61R4fjHn7jxc84zbAvQktn+vxnI
	 BFWPklZiLfmYq8birJtfI76T5klF0Zin/EShcfB9e2yh4WHsv/wmDZzpmcruDgbrYa
	 TWExM7NjNL7GiZZUZ0ys7PF6VIkJ+6wtKHk7ReQWjA5ad17RhXx3pecP9i9+NTYZ86
	 axcNppdQ0T6JySEMCcNUwq1ZX7keqOXzB5imuK3GFvUZ9RbTlz8m8el9N+cSJuUw/P
	 5lyRakZpLENYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 404C0407E4;
	Mon,  7 Dec 2026 13:15:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B149436A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A27C880F3D
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CqyBhi-rKDTA for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:51:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B160980F82
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=minimumlaw@rambler.ru; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=rambler.ru
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256
 header.s=mail header.b=BaWAI8x+
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B160980F82
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:51:50 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id A2830844F6; Mon,  7 Dec 2026 10:51:48 +0100 (CET)
Received: from carlos104.mail.rambler.ru (carlos104.mail.rambler.ru
 [81.19.78.7])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id AF88083108
 for <u-boot@lists.denx.de>; Mon,  7 Dec 2026 10:51:41 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=minimumlaw@rambler.ru
Received: from localhost (localhost [127.0.0.1])
 (Authenticated sender: minimumlaw@rambler.ru)
 by carlos104.mail.rambler.ru (Postfix) with ESMTPA id B08B91121A09;
 Mon,  7 Dec 2026 12:51:40 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
 t=1796637100; bh=apOAyaf79qPZ73HX1MMmgox5Rk2aowBgx3hK0mX5MbY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=BaWAI8x+ckX4KZVCVImJBMNA20VmiiPn2i6ZQ/Z5umVXzXwAVNkbBcINf1Kzq6Mxo
 Q0/JRZcc7VwFvc6Ms6calEhyYyEHXb7oYtnzXrgSrI9NGQ7X5o5yC27dxUZlwBFwDp
 0DEMnIcDIgpW6qDPWtI+I0es22mKwYLlZDv66yTM=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: u-boot@lists.denx.de
Cc: kever.yang@rock-chips.com,
	"Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 1/4] phy: rockchip: inno-usb2: enable 480M clock and host mode
 on RK3568 usb2phy1
Date: Mon,  7 Dec 2026 12:51:14 +0300
Message-ID: <20261207095117.236795-2-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207095117.236795-1-minimumlaw@rambler.ru>
References: <20261207095117.236795-1-minimumlaw@rambler.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam: yes
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3568, the second USB 2.0 PHY block (usb2phy1 at 0xfe8b0000) is
wired exclusively to the USB 2.0 EHCI/OHCI host controllers
(usb_host0 and usb_host1). However, two issues prevent devices attached
to the usb_host0 port (wired to usb2phy1_otg) from being enumerated in
U-Boot:

1. The 480 MHz UTMI clock output (clkout_ctl) is not enabled when
   phy_power_on() runs prior to clock consumer initialization.
2. Unlike Linux, U-Boot does not run an OTG state machine, leaving
   usb2phy1_otg in its default OTG/device state without host-mode
   UTMI signaling (utmi_sel, iddig=0, bvalid, vbusvalid, termselect,
   xcvrselect) and port routing enabled in usb2phy1_grf.

Ensure clkout_ctl is enabled during rockchip_usb2phy_power_on() if not
already active, and add declarative register fields (utmi_host, otg_en)
to force host mode on the RK3568 usb2phy1 OTG port.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 drivers/phy/rockchip/phy-rockchip-inno-usb2.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-usb2.c b/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
index f80b278933..74b134cd2a 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-usb2.c
@@ -35,6 +35,8 @@ struct usb2phy_reg {
 
 struct rockchip_usb2phy_port_cfg {
 	struct usb2phy_reg	phy_sus;
+	struct usb2phy_reg	utmi_host;
+	struct usb2phy_reg	otg_en;
 };
 
 struct rockchip_usb2phy_cfg {
@@ -102,8 +104,17 @@ static int rockchip_usb2phy_power_on(struct phy *phy)
 
 	property_enable(priv->reg_base, &port_cfg->phy_sus, false);
 
-	/* waiting for the utmi_clk to become stable */
-	usleep_range(1500, 2000);
+	if (!property_enabled(priv->reg_base, &priv->phy_cfg->clkout_ctl)) {
+		property_enable(priv->reg_base, &priv->phy_cfg->clkout_ctl, true);
+		usleep_range(1200, 1300);
+	}
+
+	/* Force host mode on OTG-capable ports wired strictly as USB hosts */
+	property_enable(priv->reg_base, &port_cfg->utmi_host, true);
+	property_enable(priv->reg_base, &port_cfg->otg_en, true);
+
+	/* waiting for the utmi_clk and port debounce to become stable */
+	usleep_range(15000, 20000);
 
 	return 0;
 }
@@ -472,6 +483,8 @@ static const struct rockchip_usb2phy_cfg rk3568_phy_cfgs[] = {
 		.port_cfgs	= {
 			[USB2PHY_PORT_OTG] = {
 				.phy_sus	= { 0x0000, 1, 0, 2, 1 },
+				.utmi_host	= { 0x0000, 11, 4, 0x00, 0xdd },
+				.otg_en		= { 0x000c, 4, 0, 0x00, 0x19 },
 			},
 			[USB2PHY_PORT_HOST] = {
 				.phy_sus	= { 0x0004, 1, 0, 2, 1 },
-- 
2.53.0

