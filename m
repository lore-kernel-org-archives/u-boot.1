Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692BA606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RfgvEau/;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Ta4E/jx/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 148C6866F9;
	Thu,  3 Dec 2026 17:20:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 47XgwK-liW0v; Thu,  3 Dec 2026 17:20:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43A39867C6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318407;
	b=q0k1y0wm5vIl7KpuJ/muwzbpOWdyymp+HizJlIt0IPlNDSl+8jxitiFSsOIhRF5No0EH
	 gHjpUlEKet7aXckkv4ptW0qY7J8piXvO4CqiLGkXr+aP0svhQK/r8ZOmaUdkOEwH3VuzE
	 sTVPMUeJ46ac+86ve9bx/k7+QBEest3Z0tojVEFn6+UyPljB9G+kLYXOcqovvNFKhlZT8
	 786z9gfCpgDrRXzU792xDSy0El+m10Dnyy5ksQWijdgIVYvY93Mpp5D5hx36rn+DnQMy/
	 YhVW+atlpho7JVwsFAVIiTsSbKl7DUCcTxqxo9IFczNgFq+ml52DgoMKF2MTeAAbdZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318407;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1N7Ku1hGC4zdwcwn6jcGsbSwzA4IFzBgIxTZoZHwRXA=;
	b=q6Nri+Bv77nEpCiMXf3WvLuOO4M4X7DQni+0XwEaxpLxpMn5ePwUoQSslxsM3sWqtXkd
	 CqV6dK3ErFNncZW9BpWW689/Nz3dgpEFPsFpp3eP+YUI4g+Iurt67PCHYoaYjAh3psWvE
	 kqnRATVxEGIFZ4FG8pBOPyoOpqdp6gqd7gTDcXVjleyJ+bsfx5eUvaXKEJ0dzjozDeLVf
	 dJOPGhfRu5dfRtSHCqx53a4J1IWOQQsWR+WWtgRSEqNQED4pGoO92Rszc3WlgGUb1ZmgO
	 ipZad84Go0Crscp4zbXAWp9Etitw59Nw/gCZXqe6oGRL6AELcL0ng5UBNub3ZW/LNug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="Ta4E/jx/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318407;
	bh=1N7Ku1hGC4zdwcwn6jcGsbSwzA4IFzBgIxTZoZHwRXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RfgvEau/Sj4eF0kw4EFI7PM8wIQvfeRQlEWlUdKCOW0tO98iUGyWJA72RkDAAElvv
	 QM+6kunXzpgjWd5n/OUFyeAgFZLZO0YYyGKX8R/RuLTt5xdNGcHUMCuUjk2Gh+r9i2
	 sNncqY394CnTHJEcb5mAZRVitMdM69Vf1J7pQCFpsAg4h/i+H5h9/MSh8QYvV3hI+u
	 Gy2Ap8wdPxcuiRd/8p1zC1tZ1k5zVaZGhBbVsNRFjId5qTI/DCjl3yO5Kzsdm8OGUL
	 /y6aqbAdsBW2EwIaiNymUemAAIUWEoY51A+iy/rc33Sg1qQRjbsq4eK8m5B+DWNgar
	 5oiEJKeu4qk5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43A39867C6;
	Thu,  3 Dec 2026 17:20:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E4AF109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4CFD9866F9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TYfYKDz8LsjM for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EABFA866E5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Ta4E/jx/
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EABFA866E5
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:39 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso63008f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318378; x=1796923178;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1N7Ku1hGC4zdwcwn6jcGsbSwzA4IFzBgIxTZoZHwRXA=;
 b=Ta4E/jx/2z8HODlW6EGA0uVuGJWMNOdfgmbmfhj5BCBk/InyDaHaGwQbf+hxvPmTCb
 og1a5IPJlDD5Nt/w32iA8RxDYHfcM6IceqZRiYvgBwPhi4BhFuohLBogAPzS7/vE0/jm
 +ryUlQzCpYU2n1ZCPzZ0ekFbK/3tgo2/jaZxg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318378; x=1796923178;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1N7Ku1hGC4zdwcwn6jcGsbSwzA4IFzBgIxTZoZHwRXA=;
 b=alBv1P3usiMCTD4YLIu36Q+TZzeXYyJs52YFh0Jlkc5BVJ+GY2g2Oa1Wqu4zCajjZz
 ujBzCnCTaI5LJEHakWeZVAZlAo1pp4h3oViNn0yjJdfdbtA1O4FgFrXkkiwcwxEHn0UQ
 J2kII7RmbdfHCnd/bLI+Y9YHxHbBMa0+UiYECSnPyKomfiyw81xfp6icuMSbPBb+gR3y
 CHujlDBPed9KCu5LkDV1VgSaE5uKYp+KRg2Kxplsnsppw6UIkSZqWnVGDRydL6VetEHC
 nNq6CfphYK69HAL2uOpHhNiSTSM+x20a8iId9eIkEIET2X6y1/wjXR8Nv0QfvdJjUQp/
 iT4A==
X-Forwarded-Encrypted: i=1;
 AL+hErEcb7IyZD21Cuu5pXWFq3JH9tWJU5pGfMFM2C1b+kyeLf9K1cKQDYKfBTjGOVWLG75QGf3oflM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/6gJpe7bGEMsTfQOO2WmHeh2dFErl9axuecTmyeUft3WzNQrC6
 BuD7F3InmrVK4vD0PEgNF/zW++ISM+254GP7YStbaxADfyimsvA+MypvSZ5HHlfmq2Q=
X-Gm-Gg: AZFdTZdB2teRU1BXOQRbh7zkotx7AqudYxOaN1Ld8UMuJ8NKbSM8nb4BQaR3JO2Sc4D
 +EmkTB+cYrBLJYzXUaflbeXEH8R1l6mwKDxJu7/VlMiEc0fnkBJgBiTQuBbO5YbMkGCGD3BawQW
 ctzsvnrOQuLcKU3ktl8A3EsLRPWnqvIU+o7+Wp3RlGfPPahCRd2/pvkzkuv/KMY474WmlYlRama
 bCS4JxBz9BaMKpG0pmE9lbR/D6xG8Z+fI4zEPiSwRku4s4+HOJRHfLTazsuFuNYhE1kmtJ98fci
 FtCRutBY5/7Ov4sGgoxxzZ8MBJvfXzONbnYFfded6kqHHxfigyxCds0JnR4L01l/jkBPBXeu8Tc
 Xwc7fdLwTfp9dlnV8n36bkBLXlaPaDnwD5+wtvDYCe1tfXnItfNqPlOyetWa4DovcNW41uexYmx
 HhzHKxjECzb2XQ4illaQLEpMKGLT1PVTM3D3P+Jle3fY6faKVpH7diIgPIDgqQSLPi7LxA+eFFL
 PAiw9zOWevqFZ7tgP1Ogo/pbMghKtBanPepMoe9D8t2NPz1Gt6F2nRgcGbKFLrqM5mz8PnmGlHo
 d/+88pk+X7zwerp5OPiHSz4wZ6Ke/ARCA02tOKXf+4hdkbBf4/3tFZe8A7MftC6xeJTQxk+gzZ9
 sGpuBk2RAv3rh+QroCovrKkfOHsgo4DEOJYjULeKUjN+5GP132TkSdTqJDV0hRL71WQC81RfgY+
 yb8LK+pmqnIZU/YOzPZF9pak6ucQ==
X-Received: by 2002:adf:e189:0:b0:4b7:6a63:89b2 with SMTP id
 ffacd0b85a97d-4b76a638a20mr63121422f8f.20.1796318377939; 
 Thu, 03 Dec 2026 09:19:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:37 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 23/29] video: stm32: ltdc: select the pixel clock source on
 STM32MP25
Date: Thu,  3 Dec 2026 18:18:08 +0100
Message-ID: <20261203171852.62649-24-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On STM32MP25 the LTDC pixel clock is selected by the SYSCFG DISPLAYCLKCR
mux, referenced by the "ref" clock of the LTDC, whose reset value is the
LVDS PHY clock. As nothing programs it, a panel connected directly to
the LTDC gets no pixel clock.

Select the LVDS PHY clock when the LTDC feeds the LVDS bridge, and the
LTDC kernel clock otherwise.

Co-developed-by: Yannick Fertre <yannick.fertre@foss.st.com>
Signed-off-by: Yannick Fertre <yannick.fertre@foss.st.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v4:
- Select the LTDC kernel clock by default, as it is also needed by
  the DSI bridge
- Add Co-developed-by tag

Changes in v3:
- Select the pixel clock source only on st,stm32mp255-ltdc

 drivers/video/stm32/stm32_ltdc.c | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/video/stm32/stm32_ltdc.c b/drivers/video/stm32/stm32_ltdc.c
index da580a78a5db..0351cd98bc4d 100644
--- a/drivers/video/stm32/stm32_ltdc.c
+++ b/drivers/video/stm32/stm32_ltdc.c
@@ -12,7 +12,9 @@
 #include <dm.h>
 #include <log.h>
 #include <panel.h>
+#include <regmap.h>
 #include <reset.h>
+#include <syscon.h>
 #include <video.h>
 #include <video_bridge.h>
 #include <asm/io.h>
@@ -275,6 +277,12 @@ static const u32 layer_regs_a2[] = {
 #define HWVER_40100 0x040100
 #define HWVER_40101 0x040101
 
+/* STM32MP25 SYSCFG pixel clock mux, described by the "ref" clock */
+#define SYSCFG_DISPLAYCLKCR		0x5000
+#define DISPLAYCLKCR_DPIVSLVDS		GENMASK(1, 0)
+#define DISPLAYCLKCR_LVDS		1
+#define DISPLAYCLKCR_DPI		2
+
 enum stm32_ltdc_pix_fmt {
 	PF_ARGB8888 = 0,	/* ARGB [32 bits] */
 	PF_ABGR8888,		/* ABGR [32 bits] */
@@ -709,6 +717,41 @@ static int stm32_ltdc_of_to_plat(struct udevice *dev)
 	return ret;
 }
 
+/*
+ * On STM32MP25 the LTDC pixel clock is selected in SYSCFG_DISPLAYCLKCR
+ * among the DSI byte lane clock, the LVDS PHY pixel clock (reset value)
+ * and the LTDC kernel clock. Select the LVDS PHY pixel clock when the
+ * LTDC feeds the LVDS bridge, the LTDC kernel clock otherwise.
+ */
+static int stm32_ltdc_set_pixel_clock_source(struct udevice *dev)
+{
+	struct stm32_ltdc_plat *plat = dev_get_plat(dev);
+	struct ofnode_phandle_args args;
+	struct regmap *regmap;
+	u32 src = DISPLAYCLKCR_DPI;
+	int index, ret;
+
+	index = dev_read_stringlist_search(dev, "clock-names", "ref");
+	if (index < 0)
+		return 0;
+
+	if (plat->bridge &&
+	    device_is_compatible(plat->bridge, "st,stm32mp25-lvds"))
+		src = DISPLAYCLKCR_LVDS;
+
+	ret = dev_read_phandle_with_args(dev, "clocks", "#clock-cells", 0,
+					 index, &args);
+	if (ret)
+		return ret;
+
+	regmap = syscon_node_to_regmap(args.node);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	return regmap_update_bits(regmap, SYSCFG_DISPLAYCLKCR,
+				  DISPLAYCLKCR_DPIVSLVDS, src);
+}
+
 static int stm32_ltdc_probe(struct udevice *dev)
 {
 	struct video_uc_plat *uc_plat = dev_get_uclass_plat(dev);
@@ -719,6 +762,15 @@ static int stm32_ltdc_probe(struct udevice *dev)
 	ulong rate;
 	int ret;
 
+	if (device_is_compatible(dev, "st,stm32mp255-ltdc")) {
+		ret = stm32_ltdc_set_pixel_clock_source(dev);
+		if (ret) {
+			dev_err(dev, "pixel clock source selection error %d\n",
+				ret);
+			return ret;
+		}
+	}
+
 	ret = clk_enable(&plat->bclk);
 	if (ret) {
 		dev_err(dev, "bus clock enable error %d\n", ret);
-- 
2.43.0

