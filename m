Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D72606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kRTk9T1X;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=oZALPvkQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EC94740725;
	Mon,  7 Dec 2026 16:55:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lTV5m1dF1IPA; Mon,  7 Dec 2026 16:55:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D2AEC40754
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662524;
	b=QeImV6zuQuaC6k8ojLfk/s9XV+0qWChFvNgyApj51Quo5FnGixBCHhhNp7kLLmCQh0cX
	 /fZ8W6tHm3RJz5+Ust+Q4/Uou6MnCvO4t9dh2dtEk2tXhHa31eXZXQNINlj72aqrSsCTH
	 QJd8HrsLySUyK6XCahwTygTKIz5l3T0zpRmMCQNP0FQnDKHkBA7U7rQuREyUzshHGDmdY
	 H5QbPJaJ/BtZ9BEjtkosaJJm3wvKCGO/RaJj4nYCC87akUsNchf3NlwSc3HUQ+TTVCo5Z
	 m3hrqJNo0Gtv6l/4WHKJYVgO9o9FxNXayViXC5gZxYgrBQK2kjscukchxValHnzV2Ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J99QwT0Si7URCw28Hz0stqxv1m1dAODm+YOn6gAvP1o=;
	b=HuvKA4fNvoV9fli9tCbdy1jiSC1jt3p2jEmNOt9tfB6Txny600qKCJqXfB/nhB5pMbeG
	 qoKK2kuppYXQCoNKNMNtg2i2Rk6YcTyqWHH6kBecl8NeEnclQzlVeVV8HOPBSTpcKlV/O
	 y5p2xJV3xK6n85GWmOFOQV7WmbxKhesN5KCsqJLc6Lu96iD/tHpSLQmC/82fPxjWRNKSi
	 hnHTqNuKZVNcJRKDerbzix9idO08lswPklVm7iSHSm4xIkfGGFfWeGEHfdR1yVr6oTp5B
	 NSVQM4/4ilJenyhv87T9WpZLc7VGMSdFDYcIajMS53Mi9f2+4AUnwznX6OL2sVlht1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662524;
	bh=J99QwT0Si7URCw28Hz0stqxv1m1dAODm+YOn6gAvP1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kRTk9T1Xu5UrIEY280LVTWl6mrDm+jraJ3A1xoo0bf2+LNf2jyAXYhepec4QYRAJO
	 ohRpQWdhIlrRTJutuUa9HQNhwCn/DonvtAjphwd9XPrgIznoKKPzF9itx3gS4e0l/+
	 Cam2dZZpbPZzKbLoHuKuvbZT2iMuzprGr3BWp7RVN9DMNgfWYOnQSL3aws7EQIhX4i
	 ymQBvFqC+CzhLTjnk/g4xcjQrhZxva69YRHANoZblSh/UCXkcVVQZZpwQZod0GEuge
	 KsnYFb1/L9cy81TEBShFwSIPCH95dHnNl+LclAsx52pXSSG4l5AXFtJJ2NaNHHcPdS
	 Fu4BqI/pbtQfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D2AEC40754;
	Mon,  7 Dec 2026 16:55:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D1369372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C2E6A80EF9
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u6eoemZ53p-F for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A734880E12
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=oZALPvkQ
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A734880E12
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:17 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1550130f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662516; x=1797267316;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J99QwT0Si7URCw28Hz0stqxv1m1dAODm+YOn6gAvP1o=;
 b=oZALPvkQpFlJYITQyYTrzDTs+7CTA4pd3foWtsn/By+sICXAUzrq800227dyu+27M+
 8NODoQiuZyarJdsKO4c7gEqjETPiSQ/Ceb2ilKV/ICl3T9saDO2MTnU/h5f7enoiEEwW
 qRDD8cNmDT1iCIM03FRU70fKHwx4TuXR3SWk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662516; x=1797267316;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J99QwT0Si7URCw28Hz0stqxv1m1dAODm+YOn6gAvP1o=;
 b=hfFuBpnqzTo5w3IujFsjZ7XHvIcsda/PcJDj+iCf5SDo6w4da4fl+aA4HeG37CWoDn
 chAQo2nqMmnnQER8/GdURb0KpRt4iOagEEU5OeVmxGgyxTJlhD3g4diJH63C+AOr2Fnx
 wFHIATdD2ZrrtnXw//AcK8CAZhoxasT+s4bG4lB9DRwHgzltYGPWAXCnxvhtbUG6CziF
 LwixDfd3giPK0d0ThbeqnVOj5SW/bTUaXxYw1eJgdQzTtDgTIBexCE+SEgffOjO3Ek0L
 xnLGcHIlHHteh1DZXBTvvctr6CnuBM5hiUWSibOt7R8hwmrYV9wcXtCC3tWLHlKL8rqT
 7E9g==
X-Gm-Message-State: AB4q+uFfsBiydK3oFEDNAr3Aa1LnzvbdqeyVKcLsAnCjqMSuVddxUqdu
 W0K/td3r9qRz4jmi+bOG4STRiF25w3bNHgZLZOEfLbq8+G9w5VFopR50Mz6sYqkBs54zFRoWnEv
 IpOJP
X-Gm-Gg: AZFdTZfMMwd/2PN//ygOwCKPR+LbvdtfjPnHaktYqikAzMHZ6EwNGXLujYIFSlEFvD7
 bmL9Y9DglFeI3SHv5iIaasqY1knoCyhxgHNf/UScjwqK5CLBPRLxtqZ8hy5qTnU18B/t/VlvD07
 AFCw2EuIyn/jydUQ3vFP3ocIMHwNaY2vLkKa234pEpFPVIImSa2m/34nPsFpDyjgZCf+LeaMt4N
 dG5821eDzh7geohmSlR4gym1jvZlNuLY7Kuyz5Sb0PGYh510VGH+wwDKnDu7BZm9vUI/DZtllqG
 8fajsBlJo5TPE8gnPEGQHVONjiAgbF2sy9iZjEp5LwaN7GlY1zkGaqHkzCQu7Widl9CNlsfHDjd
 sf1ncrmBLnNvUVWpWQ7ZgbXWSAq26PrFqeMbEb5Ud50aH0BV04wBAZfvY73FQg/9ctYtsEpnfjY
 y2o6deIZq9L8r+5RLzLGZDTY6FQgClAFjnUPftwI09qu90G0LD5FkCWk5Yexl0ijRIg8QpIokK7
 kOvLb0lH9eDTJ87BqqLJxwuhHU1DmYlVabdL7vcZa6tNmOXNHUvnu7O7O0HOVvZGjspYzoz62fy
 jMT2zmUxXeAK0lqtOM/Q6ln8XkD6QcjwHKEGgqTiirI0Cai934jpkgWQYOesm+bw3a0+oil2m95
 OyWFktPkuNcXlLkv5Vmw7wtIX6qzcz5bQ0Q8gJ81+4QFHCjiDkSjyCbpdWvA0JkTUe7sHDS3PLp
 3QbawzWQVH651T6nLa0cIwL9sBPg==
X-Received: by 2002:a05:6000:4311:b0:4aa:5396:a7ad with SMTP id
 ffacd0b85a97d-4d1ea1d3e04mr19673853f8f.31.1796662515658; 
 Mon, 07 Dec 2026 08:55:15 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:15 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Ye Li <ye.li@nxp.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 06/12] video: Update mxsfb video drivers for iMX8MM/iMX8MN
 display
Date: Mon,  7 Dec 2026 17:54:53 +0100
Message-ID: <20261207165503.1402830-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
References: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

Update mxsfb for LCD video driver

Signed-off-by: Ye Li <ye.li@nxp.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

Changes in v4:
- Keep the framebuffer size calculation for the legacy display
  binding and reserve the maximum size only with the video link
  framework, as suggested by Fabio Estevam

Changes in v2:
- Move the coding style fix and the DE polarity change to separate
  patches

 drivers/video/mxsfb.c | 132 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 114 insertions(+), 18 deletions(-)

diff --git a/drivers/video/mxsfb.c b/drivers/video/mxsfb.c
index bc082c334577..566aa3217f72 100644
--- a/drivers/video/mxsfb.c
+++ b/drivers/video/mxsfb.c
@@ -21,8 +21,13 @@
 #include <asm/global_data.h>
 #include <asm/mach-imx/dma.h>
 #include <asm/io.h>
+#include <reset.h>
+#include <panel.h>
+#include <video_bridge.h>
+#include <video_link.h>
 
 #include "videomodes.h"
+#include <dm/device-internal.h>
 
 #define	PS2KHZ(ps)	(1000000000UL / (ps))
 #define HZ2PS(hz)	(1000000000UL / ((hz) / 1000))
@@ -30,6 +35,11 @@
 #define BITS_PP		18
 #define BYTES_PP	4
 
+struct mxsfb_priv {
+	fdt_addr_t reg_base;
+	struct udevice *disp_dev;
+};
+
 struct mxs_dma_desc desc;
 
 /**
@@ -56,9 +66,10 @@ __weak void mxsfb_system_setup(void)
  */
 
 static void mxs_lcd_init(struct udevice *dev, u32 fb_addr,
-			 struct display_timing *timings, int bpp)
+			 struct display_timing *timings, int bpp, bool bridge)
 {
-	struct mxs_lcdif_regs *regs = (struct mxs_lcdif_regs *)MXS_LCDIF_BASE;
+	struct mxsfb_priv *priv = dev_get_priv(dev);
+	struct mxs_lcdif_regs *regs = (struct mxs_lcdif_regs *)priv->reg_base;
 	const enum display_flags flags = timings->flags;
 	uint32_t word_len = 0, bus_width = 0;
 	uint8_t valid_data = 0;
@@ -109,7 +120,7 @@ static void mxs_lcd_init(struct udevice *dev, u32 fb_addr,
 	}
 #else
 	/* Kick in the LCDIF clock */
-	mxs_set_lcdclk(MXS_LCDIF_BASE, timings->pixelclock.typ / 1000);
+	mxs_set_lcdclk(priv->reg_base, timings->pixelclock.typ / 1000);
 #endif
 
 	/* Restart the LCDIF block */
@@ -142,9 +153,13 @@ static void mxs_lcd_init(struct udevice *dev, u32 fb_addr,
 		LCDIF_CTRL_BYPASS_COUNT | LCDIF_CTRL_LCDIF_MASTER,
 		&regs->hw_lcdif_ctrl);
 
-	writel(valid_data << LCDIF_CTRL1_BYTE_PACKING_FORMAT_OFFSET,
+	writel((valid_data << LCDIF_CTRL1_BYTE_PACKING_FORMAT_OFFSET) |
+		LCDIF_CTRL1_RECOVER_ON_UNDERFLOW,
 		&regs->hw_lcdif_ctrl1);
 
+	if (bridge)
+		writel(LCDIF_CTRL2_OUTSTANDING_REQS_REQ_16, &regs->hw_lcdif_ctrl2);
+
 	mxsfb_system_setup();
 
 	writel((timings->vactive.typ << LCDIF_TRANSFER_COUNT_V_COUNT_OFFSET) |
@@ -198,10 +213,10 @@ static void mxs_lcd_init(struct udevice *dev, u32 fb_addr,
 }
 
 static int mxs_probe_common(struct udevice *dev, struct display_timing *timings,
-			    int bpp, u32 fb)
+			    int bpp, u32 fb, bool bridge)
 {
 	/* Start framebuffer */
-	mxs_lcd_init(dev, fb, timings, bpp);
+	mxs_lcd_init(dev, fb, timings, bpp, bridge);
 
 #ifdef CONFIG_VIDEO_MXS_MODE_SYSTEM
 	/*
@@ -212,7 +227,8 @@ static int mxs_probe_common(struct udevice *dev, struct display_timing *timings,
 	 * sets the RUN bit, then waits until it gets cleared and repeats this
 	 * infinitelly. This way, we get smooth continuous updates of the LCD.
 	 */
-	struct mxs_lcdif_regs *regs = (struct mxs_lcdif_regs *)MXS_LCDIF_BASE;
+	struct mxsfb_priv *priv = dev_get_priv(dev);
+	struct mxs_lcdif_regs *regs = (struct mxs_lcdif_regs *)priv->reg_base;
 
 	memset(&desc, 0, sizeof(struct mxs_dma_desc));
 	desc.address = (dma_addr_t)&desc;
@@ -229,9 +245,9 @@ static int mxs_probe_common(struct udevice *dev, struct display_timing *timings,
 	return 0;
 }
 
-static int mxs_remove_common(u32 fb)
+static int mxs_remove_common(phys_addr_t reg_base, u32 fb)
 {
-	struct mxs_lcdif_regs *regs = (struct mxs_lcdif_regs *)MXS_LCDIF_BASE;
+	struct mxs_lcdif_regs *regs = (struct mxs_lcdif_regs *)(reg_base);
 	int timeout = 1000000;
 
 	if (!fb)
@@ -251,7 +267,7 @@ static int mxs_remove_common(u32 fb)
 	return 0;
 }
 
-static int mxs_of_get_timings(struct udevice *dev,
+static int mxs_of_get_timings(struct udevice *dev, struct udevice *disp_dev,
 			      struct display_timing *timings,
 			      u32 *bpp)
 {
@@ -278,10 +294,18 @@ static int mxs_of_get_timings(struct udevice *dev,
 		return -EINVAL;
 	}
 
-	ret = ofnode_decode_display_timing(display_node, 0, timings);
-	if (ret) {
-		dev_err(dev, "failed to get any display timings\n");
-		return -EINVAL;
+	if (disp_dev) {
+		ret = video_link_get_display_timings(timings);
+		if (ret) {
+			dev_err(dev, "failed to get any video link display timings\n");
+			return -EINVAL;
+		}
+	} else {
+		ret = ofnode_decode_display_timing(display_node, 0, timings);
+		if (ret) {
+			dev_err(dev, "failed to get any display timings\n");
+			return -EINVAL;
+		}
 	}
 
 	return ret;
@@ -291,20 +315,60 @@ static int mxs_video_probe(struct udevice *dev)
 {
 	struct video_uc_plat *plat = dev_get_uclass_plat(dev);
 	struct video_priv *uc_priv = dev_get_uclass_priv(dev);
+	struct mxsfb_priv *priv = dev_get_priv(dev);
 
 	struct display_timing timings;
 	u32 bpp = 0;
 	u32 fb_start, fb_end;
 	int ret;
+	bool enable_bridge = false;
 
 	debug("%s() plat: base 0x%lx, size 0x%x\n",
 	       __func__, plat->base, plat->size);
 
-	ret = mxs_of_get_timings(dev, &timings, &bpp);
+	priv->reg_base = dev_read_addr(dev);
+	if (priv->reg_base == FDT_ADDR_T_NONE) {
+		dev_err(dev, "lcdif base address is not found\n");
+		return -EINVAL;
+	}
+
+	priv->disp_dev = video_link_get_next_device(dev);
+
+	ret = mxs_of_get_timings(dev, priv->disp_dev, &timings, &bpp);
 	if (ret)
 		return ret;
 
-	ret = mxs_probe_common(dev, &timings, bpp, plat->base);
+	if (priv->disp_dev) {
+		if (IS_ENABLED(CONFIG_VIDEO_BRIDGE)) {
+			if (device_get_uclass_id(priv->disp_dev) == UCLASS_VIDEO_BRIDGE) {
+				ret = video_bridge_attach(priv->disp_dev);
+				if (ret) {
+					dev_err(dev, "fail to attach bridge\n");
+					return ret;
+				}
+
+				ret = video_bridge_set_backlight(priv->disp_dev, 80);
+				if (ret) {
+					dev_err(dev, "fail to set backlight\n");
+					return ret;
+				}
+
+				enable_bridge = true;
+				video_bridge_check_timing(priv->disp_dev, &timings);
+			}
+		}
+
+		if (device_get_uclass_id(priv->disp_dev) == UCLASS_PANEL) {
+			ret = panel_enable_backlight(priv->disp_dev);
+			if (ret) {
+				dev_err(dev, "panel %s enable backlight error %d\n",
+					priv->disp_dev->name, ret);
+				return ret;
+			}
+		}
+	}
+
+	ret = mxs_probe_common(dev, &timings, bpp, plat->base, enable_bridge);
 	if (ret)
 		return ret;
 
@@ -339,6 +403,22 @@ static int mxs_video_probe(struct udevice *dev)
 	return ret;
 }
 
+static bool mxs_of_has_timings(struct udevice *dev)
+{
+	u32 display_phandle;
+	ofnode display_node;
+
+	if (ofnode_read_u32(dev_ofnode(dev), "display", &display_phandle))
+		return false;
+
+	display_node = ofnode_get_by_phandle(display_phandle);
+	if (!ofnode_valid(display_node))
+		return false;
+
+	return ofnode_valid(ofnode_find_subnode(display_node,
+						"display-timings"));
+}
+
 static int mxs_video_bind(struct udevice *dev)
 {
 	struct video_uc_plat *plat = dev_get_uclass_plat(dev);
@@ -347,7 +427,16 @@ static int mxs_video_bind(struct udevice *dev)
 	u32 bytes_pp = 0;
 	int ret;
 
-	ret = mxs_of_get_timings(dev, &timings, &bpp);
+	if (IS_ENABLED(CONFIG_VIDEO_LINK) && !mxs_of_has_timings(dev)) {
+		/*
+		 * Max size supported by LCDIF, because in bind, we can't
+		 * probe panel
+		 */
+		plat->size = 1920 * 1080 * 4 * 2;
+		return 0;
+	}
+
+	ret = mxs_of_get_timings(dev, NULL, &timings, &bpp);
 	if (ret)
 		return ret;
 
@@ -376,8 +465,12 @@ static int mxs_video_bind(struct udevice *dev)
 static int mxs_video_remove(struct udevice *dev)
 {
 	struct video_uc_plat *plat = dev_get_uclass_plat(dev);
+	struct mxsfb_priv *priv = dev_get_priv(dev);
+
+	if (priv->disp_dev)
+		device_remove(priv->disp_dev, DM_REMOVE_NORMAL);
 
-	mxs_remove_common(plat->base);
+	mxs_remove_common(priv->reg_base, plat->base);
 
 	return 0;
 }
@@ -388,6 +481,8 @@ static const struct udevice_id mxs_video_ids[] = {
 	{ .compatible = "fsl,imx6sx-lcdif" },
 	{ .compatible = "fsl,imx7ulp-lcdif" },
 	{ .compatible = "fsl,imxrt-lcdif" },
+	{ .compatible = "fsl,imx8mm-lcdif" },
+	{ .compatible = "fsl,imx8mn-lcdif" },
 	{ /* sentinel */ }
 };
 
@@ -399,4 +494,5 @@ U_BOOT_DRIVER(mxs_video) = {
 	.probe	= mxs_video_probe,
 	.remove = mxs_video_remove,
 	.flags	= DM_FLAG_PRE_RELOC | DM_FLAG_OS_PREPARE,
+	.priv_auto   = sizeof(struct mxsfb_priv),
 };
-- 
2.43.0

