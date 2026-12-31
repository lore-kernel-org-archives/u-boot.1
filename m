Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54573606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vwtYn0yY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWDtQwaQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 320B8406DB;
	Fri,  1 Jan 2027 01:46:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dPMSeHV_BsXi; Fri,  1 Jan 2027 01:46:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DD75F406E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767999;
	b=TwZpQo6LkhGgwk6ND8FbcPvWnubNqO9U3aurGAcOxRXvo1h5glRx6imTUAbzLzrJnO3E
	 hiOvs00BBIk40Tz62b3omFx5eMVV8LIkeP1JO0sz2gOckRBwtT1Nvv1xgAfQNRaVy996w
	 Kz/1Ie9fMzU4RrsYXmp7r+IskFL66C3ggI7cgq4Sr2TXvOSOjON9b+bcUb1wdGJwby+Nj
	 mPyk4+3pDV23zYL5HltX8YKrVFZwj4tDBaNZOjSSV1ufRtWEDOh07EQka/c8aQNev/Kin
	 CNbVb52nT35qhghF32iMfrq77RMVgk59hr8mYtR9Gw0BtYCGJYDXf7a4gPVKj/gOQdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=25n5qoMZgvLOkuqU1E375trtNak5Gw8rniJQhcMRaB0=;
	b=IgLOtP7TWV/nhRvEhIpbpQqQBye/eqe/DnmnOg9p76t3ilcAedtyeSFWGr+coVTcTNck
	 9hdJBeBbdVwAhfb/fittiKvxwvNWlJ/QGY7j9iaXER+YmGKs9f7UhrJLlBFPlPFivXv9p
	 Pno/TYYc90Oe/r0xkQoDvkfFb3GrJfKtIZAYPm14rd4GArGcPtQN8I1cAWGNWhgx1sLZ3
	 EmqDraUKyLYyJc/DdZpSVNJvavnrultTTzwsp4dJGS0rmaOZ6NqNmrerIIddGYDRYTifd
	 gniUBqfO0Hves1yPIVFj+qN8w3DUW5XFpiGW5znfz+0BzsoA7ga8/hAVgwyUPLuNv+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767999;
	bh=25n5qoMZgvLOkuqU1E375trtNak5Gw8rniJQhcMRaB0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=vwtYn0yYJ+nEnT/8JzV+hOJoQzScafezwMIz2xXR3l73si10ELuZWqv3CkTImRpTy
	 ieAY7J7pMd8E07LxPcfbg+W6sR29DhH+tdZIOR3yaEWUOcdLDaNaApk0vsENH/Th54
	 jBRZY2FKsGfsXFhbTnzASatoSnqAiujFpfQZN7E+2EQzo+dPqqzAeq/uTNiO5SnCoy
	 DDfQ9ZUADg5gh5MGkob0O1Mrcck4XHSPD+jJz4DF3kWDmxtHXgCJCs3vPrxSZqFGoH
	 t26gHt31jDlpRPNM62jpyh2azC45srI09tmVx/vfO/ftRHZhQdP8OMCLBSNrTW4zEg
	 QIcTBVsjurV2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD75F406E2;
	Fri,  1 Jan 2027 01:46:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D026143
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C1EF880899
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r17EzczPPwF4 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 27F0380BB5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=NWDtQwaQ
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 27F0380BB5
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD7EC40A30;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2129B1F000CA;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744993;
 bh=25n5qoMZgvLOkuqU1E375trtNak5Gw8rniJQhcMRaB0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=NWDtQwaQpU+gjbbythZ4pYfGg3xb62uP/MKxRYnDetZG+Q5ZcnMPdQ4vI8PHdUQYj
 9gSYxB1+JZnmEA5kTi3fSeiTXiIB9ErQqL+T3HNexNZOQS45JwOClTozMggRLdb9X5
 N52j9GO8TRV5eCYx0jlDnGNps3csuKcC3IhgIoTObrxfuXrTm9vD2Usp16y/FUFldc
 PW6+7y0nb2niFUN1WS82ici9OSZukxwC4IGzXpcWeh6wxJp9amRb7pe2fA1/LX89Fs
 ZXi3Le/VmDGCvSth8CokwYhUOGCOwZ6JvcyzvDYamXHokf6K1rukrpBk8JOrDyTUzH
 nx7FkNNVHA3YA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A926E54E96;
 Thu, 31 Dec 2026 19:23:12 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:10 +0100
Subject: [PATCH v3 05/14] video: rockchip: dw_mipi_dsi: add a
 UCLASS_DISPLAY adapter for rk_vop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-5-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=3146;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=SInD2z2HwPFdGtPmeA6zOg/UW9O1NoYHS5kEejfTviY=;
 b=IKZjU9XaRjjiAYRV5YuQIYoV636MYmXcQjChw9+hAknlQQZik2xhSiBXlSX/sEhu/LBPr4KgV
 A457JZSce+ACDSV9+Q+8+2DN/VF8behRPAIUzvA8IquM0DJUf/EUwNS
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

rk_vop.c only looks for its encoder in UCLASS_DISPLAY and knows
nothing about UCLASS_VIDEO_BRIDGE. Bind a thin display device on the
DSI node that forwards read_timing to the panel and enable to the
bridge. Enable goes through video_bridge_set_backlight() so that
dsi_host_enable() also runs and the controller leaves command mode.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/video/rockchip/dw_mipi_dsi_rockchip.c | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
index 49835587aaf..9d0dda86726 100644
--- a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
+++ b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
@@ -10,6 +10,7 @@
 #define LOG_CATEGORY UCLASS_VIDEO_BRIDGE
 
 #include <clk.h>
+#include <display.h>
 #include <dm.h>
 #include <div64.h>
 #include <dsi_host.h>
@@ -798,6 +799,18 @@ static int dw_mipi_dsi_rockchip_bind(struct udevice *dev)
 		return ret;
 	}
 
+	/*
+	 * Bind a thin UCLASS_DISPLAY adapter at the same node so legacy
+	 * rk_vop.c can drive this bridge without either side needing to
+	 * know about the other's op table.
+	 */
+	ret = device_bind_driver_to_node(dev, "dw-mipi-dsi-rockchip-display",
+					 "display", dev_ofnode(dev), NULL);
+	if (ret) {
+		dev_err(dev, "failed to bind display shim to node\n");
+		return ret;
+	}
+
 	return dm_scan_fdt_dev(dev);
 }
 
@@ -997,3 +1010,57 @@ U_BOOT_DRIVER(dw_mipi_dsi_rockchip) = {
 	.ops			= &dw_mipi_dsi_rockchip_ops,
 	.priv_auto		= sizeof(struct dw_rockchip_dsi_priv),
 };
+
+/*
+ * Forwards the two ops rk_vop.c actually calls (read_timing, enable) onto
+ * the real UCLASS_VIDEO_BRIDGE bridge and its UCLASS_PANEL child, which is
+ * where this hardware's own panel.c-based driver (e.g. himax-hx8394.c)
+ * already does the real work
+ */
+static int dw_mipi_dsi_rockchip_display_read_timing(struct udevice *dev,
+						    struct display_timing *timing)
+{
+	struct udevice *panel;
+	int ret;
+
+	ret = uclass_first_device_err(UCLASS_PANEL, &panel);
+	if (ret)
+		return ret;
+
+	ret = panel_get_display_timing(panel, timing);
+	if (ret)
+		ret = ofnode_decode_display_timing(dev_ofnode(panel), 0, timing);
+
+	return ret;
+}
+
+static int dw_mipi_dsi_rockchip_display_enable(struct udevice *dev,
+					       int panel_bpp,
+					       const struct display_timing *timing)
+{
+	struct udevice *bridge;
+	int ret;
+
+	ret = uclass_first_device_err(UCLASS_VIDEO_BRIDGE, &bridge);
+	if (ret)
+		return ret;
+
+	ret = video_bridge_attach(bridge);
+	if (ret)
+		return ret;
+
+	ret = video_bridge_set_backlight(bridge, 100);
+
+	return ret;
+}
+
+static const struct dm_display_ops dw_mipi_dsi_rockchip_display_ops = {
+	.read_timing	= dw_mipi_dsi_rockchip_display_read_timing,
+	.enable		= dw_mipi_dsi_rockchip_display_enable,
+};
+
+U_BOOT_DRIVER(dw_mipi_dsi_rockchip_display) = {
+	.name			= "dw-mipi-dsi-rockchip-display",
+	.id			= UCLASS_DISPLAY,
+	.ops			= &dw_mipi_dsi_rockchip_display_ops,
+};

-- 
2.56.1


