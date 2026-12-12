Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0809E606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XdzrFKq2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VflUv+JD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C6CF681F97;
	Sat, 12 Dec 2026 07:03:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VnDd1SKgipsh; Sat, 12 Dec 2026 07:03:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BAAE781F7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058980;
	b=HFo9P8Tp8++foe/8J2yr4QAB9GrRg+tlBKrBK59ZPlQ1fBaLhMT25rwNfLx9nNu7Za8T
	 R0nZp4oVinr+cSXYsK4OFcgjOWx6+eNl7C9L7NCGbh5KrDMS6+Jjqp1kMqSClmkAhrhlr
	 o4maOUz4IWYtkXtdnptG5Blwgff1lgU6ztMjwMGBos0lTs6iRk3lJgePIBmRqFLvMsVAu
	 0G6qmaWVh+W8ZGi10VkHOfdEjw3uBvanDgFpAKm85ZEXQ7wIUIVyJ4mnv+wyabzlLSxyR
	 rFZyKhMYRs6wFhfTXGCYM7nkGWSvuH/zfFf2hhDlLoJnHn73cXSmAAmy6AbLqX1gZFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058980;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=tWUo60eJFZcZE900JNsdyNX+MjNrBUx5Zdg89jsYBrA=;
	b=Oc6npH9Zm4ZBLDVvqb9MpagzPuyhmHuoHEceDMwGMLi2ZnQnWIhNU4aHbwQQg0KKnm0A
	 rDm+6z2Ccsui+qBJGizqw2lQlehCzfy2yWUIPvE/PjeOCefVJWhkHGqqTXd/m5MoFhfVg
	 n1PYquiiWVRRee15KtaZnsNs+vh/4UDGgFP6GxW1XNxPelqFHFU1k07nWcPXFGC99Ytm3
	 ZUheLOyw2ECIs50O4EQQsRtEenbhUGp8aNyzWSiW9yFYZS+Tx+6h3zB3LeGJbmk4OGpHM
	 23/svoyNswSp+CmHBcfMTOHJPcxWuFfIzXCkuw7dMW/oP1+AZA6InWTz71TWEIPcJIQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058980;
	bh=tWUo60eJFZcZE900JNsdyNX+MjNrBUx5Zdg89jsYBrA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=XdzrFKq2AxwXQUunJL/uv7D22HAWx1v3RtNRuWJv/ut8lxLJnTH9bgmkQiEEwWuyw
	 /+vESorQ0pqW8AWlwppJ0lF+h/vvm8AFXlWrxZgAvMPWFIa+qtq3kMc1SoAfFNmP/C
	 w5Ssd0Pn1Iz16QCC/FdP5nDuP96YOsYP6WOVy8kWLD1x2TCmMQr1bO1PvhTaguKXRP
	 kXNr5ZbbdkUnM4pyOHegtikgKjoGBDolhSf3iL80sN5NX5u4JuzLqeHMiv3VU6Kh7Q
	 gDbQSNxvc9eejkLseTGb0P8Gx6lj2BC7fdDicJvOJ6b57qKRsSxiD5FqjJxoDTS39B
	 6atk3/b3Jmb/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BAAE781F7E;
	Sat, 12 Dec 2026 07:03:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A108372
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 49E60401CE
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OOgMYbQ1zhFz for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 638C34007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VflUv+JD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 638C34007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2E600613FD;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 659881F00936;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046513;
 bh=tWUo60eJFZcZE900JNsdyNX+MjNrBUx5Zdg89jsYBrA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=VflUv+JDUwQfErC2ERH7q0bBwvz6+r/aA69ccLZR67Lrz/N/iXecL3Vu7zkJs82OS
 un8n+dqiYk/3RGqOiYFEX8zbjLC0+HgGX9nu6YOAiE1ZuLCHC/CFme1lFdeWQWLKS1
 mHb99Ot338ha23U/szUkw9rELkv4bGDiF8K5ayhb+srFkE+f/UYMZzKbp3cwEZ0Dgs
 t5g1oDazWKsvj5hy0tgtIho3OigrCKzoRj41VlxuHkjS5V3Tyv4o9FxkQXHqN2z13G
 qYsckuY4nzb93qg/qCewaIW8LDhvq8e+kzkft4zf4NKMK8BtuG/JxgEI+Ir7z5KBoy
 iODBypVwzOlyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C6C8452C3F;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:12 -0800
Subject: [PATCH 06/10] video: rockchip: rk_vop: Support UCLASS_VIDEO_BRIDGE
 encoders
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-6-5752d3cc0ed1@gmail.com>
References: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
In-Reply-To: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=6007;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=oq0UVHXoXoWFrtHccVze84ZlYeji0ppH8ugUsKPTRcY=;
 b=Y5/G6iNaSePpQ5xKGOO8mWwvh/iPm+u22lRT7pGlaQIl/JJUZ+0c+oChF1q8h0Z9MiQRAGjG2
 fMWNm/HQrBTDioep4Xr2GDRDEJGCPn6l+oNvcv7xw8JW+ooGaEwkYSA
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

rk_vop only drives UCLASS_DISPLAY encoders. The RK3399 MIPI DSI driver,
dw_mipi_dsi_rockchip, is a UCLASS_VIDEO_BRIDGE device, so it cannot be
used.

If no display device matches the remote endpoint, look for a video
bridge instead, and:

- probe and attach it, then read the panel timings from it
- enable it with video_bridge_set_backlight(), as stm32_ltdc does
- skip it if it is already active, since both VOPs have an endpoint to
  each encoder

The RK3399 GRF selects which VOP feeds each DSI controller and defaults
to VOPB, so add dw_mipi_dsi_rockchip_select_vop() and call it for MIPI
bridges.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 drivers/video/rockchip/dw_mipi_dsi_rockchip.c | 11 ++++
 drivers/video/rockchip/rk_vop.c               | 73 ++++++++++++++++++++-------
 drivers/video/rockchip/rk_vop.h               |  8 +++
 3 files changed, 73 insertions(+), 19 deletions(-)

diff --git a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
index 32fc5617b0b..f7ad21215c5 100644
--- a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
+++ b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
@@ -33,6 +33,8 @@
 #include <asm/arch-rockchip/clock.h>
 #include <asm/arch-rockchip/hardware.h>
 
+#include "rk_vop.h"
+
 /*
  * DSI wrapper registers & bit definitions
  * Note: registers are named as in the Reference Manual
@@ -793,6 +795,15 @@ static int dw_mipi_dsi_rockchip_get_display_timing(struct udevice *dev,
 	return ret;
 }
 
+void dw_mipi_dsi_rockchip_select_vop(struct udevice *dev, int vop_id)
+{
+	struct dw_rockchip_dsi_priv *dsi = dev_get_priv(dev);
+
+	if (dsi->cdata->lcdsel_grf_reg)
+		writel(vop_id ? dsi->cdata->lcdsel_lit : dsi->cdata->lcdsel_big,
+		       dsi->grf + dsi->cdata->lcdsel_grf_reg);
+}
+
 static void dw_mipi_dsi_rockchip_config(struct dw_rockchip_dsi_priv *dsi)
 {
 	if (dsi->cdata->lanecfg1_grf_reg)
diff --git a/drivers/video/rockchip/rk_vop.c b/drivers/video/rockchip/rk_vop.c
index 17dfe62c9da..c7211f49e6a 100644
--- a/drivers/video/rockchip/rk_vop.c
+++ b/drivers/video/rockchip/rk_vop.c
@@ -14,6 +14,7 @@
 #include <reset.h>
 #include <syscon.h>
 #include <video.h>
+#include <video_bridge.h>
 #include <asm/global_data.h>
 #include <asm/gpio.h>
 #include <asm/io.h>
@@ -249,6 +250,7 @@ static int rk_display_init(struct udevice *dev, ulong fbbase, ofnode ep_node)
 	int vop_id, remote_vop_id;
 	struct display_timing timing;
 	struct udevice *disp;
+	struct udevice *bridge = NULL;
 	int ret;
 	u32 remote_phandle;
 	struct display_plat *disp_uc_plat;
@@ -301,6 +303,12 @@ static int rk_display_init(struct udevice *dev, ulong fbbase, ofnode ep_node)
 		uclass_find_device_by_ofnode(UCLASS_DISPLAY, remote, &disp);
 		if (disp)
 			break;
+		if (IS_ENABLED(CONFIG_VIDEO_BRIDGE)) {
+			uclass_find_device_by_ofnode(UCLASS_VIDEO_BRIDGE,
+						     remote, &bridge);
+			if (bridge)
+				break;
+		}
 	};
 	compat = ofnode_get_property(remote, "compatible", NULL);
 	if (!compat) {
@@ -326,27 +334,51 @@ static int rk_display_init(struct udevice *dev, ulong fbbase, ofnode ep_node)
 	}
 	debug("vop_id=%d\n", vop_id);
 
-	disp_uc_plat = dev_get_uclass_plat(disp);
-	debug("Found device '%s', disp_uc_priv=%p\n", disp->name, disp_uc_plat);
-	if (display_in_use(disp)) {
-		debug("   - device in use\n");
-		return -EBUSY;
-	}
+	if (disp) {
+		disp_uc_plat = dev_get_uclass_plat(disp);
+		debug("Found device '%s', disp_uc_priv=%p\n", disp->name,
+		      disp_uc_plat);
+		if (display_in_use(disp)) {
+			debug("   - device in use\n");
+			return -EBUSY;
+		}
 
-	disp_uc_plat->source_id = remote_vop_id;
-	disp_uc_plat->src_dev = dev;
+		disp_uc_plat->source_id = remote_vop_id;
+		disp_uc_plat->src_dev = dev;
 
-	ret = device_probe(disp);
-	if (ret) {
-		debug("%s: device '%s' display won't probe (ret=%d)\n",
-		      __func__, dev->name, ret);
-		return ret;
-	}
+		ret = device_probe(disp);
+		if (ret) {
+			debug("%s: device '%s' display won't probe (ret=%d)\n",
+			      __func__, dev->name, ret);
+			return ret;
+		}
 
-	ret = display_read_timing(disp, &timing);
-	if (ret) {
-		debug("%s: Failed to read timings\n", __func__);
-		return ret;
+		ret = display_read_timing(disp, &timing);
+		if (ret) {
+			debug("%s: Failed to read timings\n", __func__);
+			return ret;
+		}
+	} else {
+		if (device_active(bridge)) {
+			debug("   - bridge in use\n");
+			return -EBUSY;
+		}
+
+		ret = device_probe(bridge);
+		if (ret)
+			return ret;
+
+		if (IS_ENABLED(CONFIG_DISPLAY_ROCKCHIP_DW_MIPI) &&
+		    vop_id == VOP_MODE_MIPI)
+			dw_mipi_dsi_rockchip_select_vop(bridge, remote_vop_id);
+
+		ret = video_bridge_attach(bridge);
+		if (ret)
+			return ret;
+
+		ret = video_bridge_get_display_timing(bridge, &timing);
+		if (ret)
+			return ret;
 	}
 
 	ret = clk_get_by_index(dev, 1, &clk);
@@ -383,7 +415,10 @@ static int rk_display_init(struct udevice *dev, ulong fbbase, ofnode ep_node)
 
 	rkvop_enable(dev, fbbase, 1 << l2bpp, &timing, &dclk_rst);
 
-	ret = display_enable(disp, 1 << l2bpp, &timing);
+	if (disp)
+		ret = display_enable(disp, 1 << l2bpp, &timing);
+	else
+		ret = video_bridge_set_backlight(bridge, 80);
 	if (ret)
 		return ret;
 
diff --git a/drivers/video/rockchip/rk_vop.h b/drivers/video/rockchip/rk_vop.h
index eba68d87c4b..5c163ded21b 100644
--- a/drivers/video/rockchip/rk_vop.h
+++ b/drivers/video/rockchip/rk_vop.h
@@ -67,4 +67,12 @@ int rk_vop_bind(struct udevice *dev);
 void rk_vop_probe_regulators(struct udevice *dev,
 			     const char * const *names, int cnt);
 
+/**
+ * dw_mipi_dsi_rockchip_select_vop() - select the VOP feeding a MIPI DSI bridge
+ *
+ * @dev:	dw-mipi-dsi-rockchip video bridge device
+ * @vop_id:	remote endpoint id of the VOP (0 = VOPB, 1 = VOPL)
+ */
+void dw_mipi_dsi_rockchip_select_vop(struct udevice *dev, int vop_id);
+
 #endif

-- 
2.56.1


