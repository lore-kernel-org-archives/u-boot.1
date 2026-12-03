Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDF0606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mFclSUKE;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Vk2GpHHG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4B5DB86868;
	Thu,  3 Dec 2026 17:20:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xA-5IMn8I46U; Thu,  3 Dec 2026 17:20:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A195E867D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318413;
	b=gixguNw4Bd0YFyxbAYu1ms7w5yv8Da4gopeoIC0we1cJiiDHCgcIhLBJXFqxlPmpJrfg
	 F035Jc3cmnIjso0nwas5lebkljZiT5QB74wnw4id3L2tSfR1fuKCbYab3f/qdkE9G9y73
	 gKka89TaARdN6gPa6JYht59vcd0YlwJYo6xeOWF42wDoOpk/OTokmnGJVTX8HKyv4Fax3
	 Rgj9951QHP2G21VgWoJToneZb6YxpMeL0TqD4Y0U46n2Vn11o23KdrDrOWRFMAgVy2Nn+
	 wIwcPHnMMcqD/ZkxJ+TVu35fU6C1TXtc7M3FQU48aAShN0wSk2SPYzvpxdaVUJ4PEKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ym5F4m8Brcf8/QeW9ixK8X3p9uSYSzEXMQ7SnGVPCCM=;
	b=pIyxzouQdg7FS+q8fw2fPheUXM2LDnj8i6vIP1sP3B4tById5HaXoNoR9XevONr0h3y4
	 cJ4Sg5JqwyCuaSXvYdgh9DdGX8rRsNFIdPS7BwjribD8zYBGNqyPlmgegRTKPCy394t6H
	 3Fy93D/W0OV1Y+UJF7bP4BdPrdSLpZqrwzlvb7f6926iKJN8FVAMJkB2mO4iwqGLj70ZW
	 1AWMPqWdCCj+KPwcqfQhBTORG2iHd4oW9o2L9pTYq58OJDbpwN4YBLtQKDr0LJZSBl/Wr
	 uLNPtInofnQC6FnD3Od4xECOaMykZOj56/903hlBdKx+XkywpKqNB147u0Mv0IpzEug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318413;
	bh=Ym5F4m8Brcf8/QeW9ixK8X3p9uSYSzEXMQ7SnGVPCCM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mFclSUKEN8K9P+HGz2eW+y48jpTGtMxusWq/3i8Q6BnDo7r/xLPtuqjeeg6ZisU4I
	 YkYzA509x+Dg97YvXkysM3s45PZA1D5LbCxdLBFUpTAU1al7iLyEvdQabHCED+vWTL
	 oqH9aaz1lOg6MfOR3tr6OQiYYjxCc9/5SxHjuTBrpeu/lxhecXYYPds9YAyWV23Jbk
	 4ul9XjzDa68+Yxz0YwImxqtg2Ymy8SdE0cIkV/86Csk1/t1ZA+w9NqKq9dekkM/uqf
	 XGrFDz36hFxbS/Qv1jnCvSpaFuvuk4ZRVvmiQhfmVAo82q6INde/vz2TuPlnYo+VrI
	 EtdWXtelIeJjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A195E867D3;
	Thu,  3 Dec 2026 17:20:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 985AA3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7EA9C40346
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BeOYZ4dzSsIO for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5192040344
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Vk2GpHHG
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5192040344
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:45 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso33135e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318384; x=1796923184;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ym5F4m8Brcf8/QeW9ixK8X3p9uSYSzEXMQ7SnGVPCCM=;
 b=Vk2GpHHGtM1UbcYpw4NuooPGI+6N31Ey8MWVtdLfezvV3844/CTCOX6FAf8zKNzJS/
 bp/8SUC4oZ4zwM6ABSCr1gBFvy4s4TCrevGjOexQdVWn0FIH1sMKvsfiR3SY6feDvCaW
 wMFURGf7wL8vPQNgrnHHvZz1aESF/HjC8LDJs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318384; x=1796923184;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ym5F4m8Brcf8/QeW9ixK8X3p9uSYSzEXMQ7SnGVPCCM=;
 b=2zSbOSu/HlWJtY9lF3ynGG144adG5r4K5rJ0wKeRoXtQTrN0JBSx9GMsoIG+9JRbhl
 uU/iq6hwQe+KZC62/bEmh72u72tN/8piCYA/EcYzj+dfH4DW0KNlx41XVULIU/k0EDkA
 lzQZ50P7rTeYIpzFoV8Ukh5hT6THJa24k8bwTzAe8RWM85GwZLi9igbivxyjVZOtRjdt
 9jeGgep+4E48tyrHz95PP7yyFWVxhY1ZtbAp8ocpiTZH2+V5bhX3nbSVFvteADtUlwIp
 fWO2b7uxsAgNSm1iqntiFW0KnTn7EwB78g2tizei7f01+Q9xtOKalmkT7rst4ixHegoq
 O++w==
X-Forwarded-Encrypted: i=1;
 AL+hErEc/xoukSYbsKVZfU4lm6+lRws5wExkoFAtcI8DCLphZfrhxXtrJxGrTXktPMB+Bz0GPTxQRa4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/WLoaTiCPetMpN9h1n7JtN6ALFbxmkvVNUlTB+qOJ+7Ic9kt3m
 aWP0CzJFgX5B3+fpEjXEpR+Rjjog5P3YDq7sl0cHNcJHmCCQptPp1c8VDDKfxpoBrRo=
X-Gm-Gg: AZFdTZfGytvd62swbj6Ino4CvJu7o69UrVlwMTqRFDC0GUdSN1YqvOmM9+GejxDA5tX
 +XEcmb3Fsp3IMsQmqttwA3lL26Mgm3WvaA4OssnEnvL04G5hwOkhzuxV/hiXxyWp2VN1rMlLxUc
 9MVd6vRYvm5fDc0D/ks6ij5eEfL2W0FDJ6IWUuCyLR8B90LeInQ7GjYwQHIVdvMglLZXER5cF71
 m8RgDMBEP5Y5QvV97gSzbNN/cU0fIyy+BcinsVRBiZ2JR7IXcRhCNqUfJd3rSGiyCTdsjuaivJ9
 gq4FbfIdyXFIBnDoGedgZftgR/DJUTpSENx3Two6CHm5P669RMIIuoRD7dmDe3vPXMlE8HkYBHB
 691fKur3xaXYbCvlwxOnGFKOSfPXe4xOrAVBSZlxj5ALxCWTPfc2eOpdYvCHSUtVr4wkaelSDif
 e762z1XfcmcRMOm8Tpb0CsiWUk0ZD3TnkpCylOZi+uDXz83kfcIPTodK6MDuirTPhnzdLhrYvtX
 u3n3SraIgM2eoOVYbGo0o/LBGALFTIRfW2Ube6O2FpehIdnle5nnsBpM1DJlKTpzW1BgycNz20t
 DI/VgIvQA/deNcF8avCi4hK88b4jXidvx0wsdFHoTqMW2qyOlz2FaXW6LSbwPsTDXxOikPHefoa
 j61f/7C1cSp1B4v/OS4SEYDTyNFBD83dZO59a1MB38DuHemAv+hgy5zXKsvXLPHUjQCCwjIkvVo
 UK+OC49af4hqHq5+3Mjz7VI3zltmM=
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id
 5b1f17b1804b1-4bb888284d7mr901089465e9.31.1796318384060; 
 Thu, 03 Dec 2026 09:19:44 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:43 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 27/29] board: engicam: stm32mp2: add splash screen
Date: Thu,  3 Dec 2026 18:18:12 +0100
Message-ID: <20261203171852.62649-28-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The U-Boot devicetree includes the overlays of all the supported
displays. Enable only the one selected by the "display" environment
variable.

The customer splash image is loaded from its partition, falling back to
the built-in logo.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

---

(no changes since v3)

Changes in v3:
- Add Reviewed-by tag

Changes in v2:
- Apply the upstream display overlays to the U-Boot devicetree instead
  of describing the displays in the -u-boot.dtsi file
- Do not leave the LTDC RGB pins configured with the LVDS display

 ...m32mp257d-engicam-microgea-rmm-u-boot.dtsi |   5 +
 board/engicam/stm32mp2/microgea-stm32mp2.env  |   4 +
 board/engicam/stm32mp2/stm32mp2.c             | 179 ++++++++++++++++++
 configs/stm32mp25-microgea-rmm_defconfig      |  16 ++
 4 files changed, 204 insertions(+)

diff --git a/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi b/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
index 4cc0d47e999d..8a3723baa116 100644
--- a/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
+++ b/arch/arm/dts/stm32mp257d-engicam-microgea-rmm-u-boot.dtsi
@@ -12,6 +12,11 @@
 	};
 };
 
+&ltdc {
+	clocks = <&rcc CK_KER_LTDC>, <&rcc CK_BUS_LTDC>, <&syscfg>, <&lvds>;
+	bootph-all;
+};
+
 &usart2 {
 	bootph-all;
 };
diff --git a/board/engicam/stm32mp2/microgea-stm32mp2.env b/board/engicam/stm32mp2/microgea-stm32mp2.env
index 1f50f68d4972..cbc0a73f5081 100644
--- a/board/engicam/stm32mp2/microgea-stm32mp2.env
+++ b/board/engicam/stm32mp2/microgea-stm32mp2.env
@@ -7,3 +7,7 @@
 /* Default display of the carrier board */
 display=rk050hr345-ct106a
 extension_overlay_addr=0x90300000
+
+splashfile=splash.bmp
+splashimage=CONFIG_SYS_LOAD_ADDR
+splashpos=m,m
diff --git a/board/engicam/stm32mp2/stm32mp2.c b/board/engicam/stm32mp2/stm32mp2.c
index 5f3afd877a11..64317f271ed7 100644
--- a/board/engicam/stm32mp2/stm32mp2.c
+++ b/board/engicam/stm32mp2/stm32mp2.c
@@ -8,12 +8,23 @@
 
 #include <alist.h>
 #include <config.h>
+#include <dm.h>
 #include <env.h>
+#include <event.h>
 #include <extension_board.h>
 #include <log.h>
+#include <splash.h>
+#include <asm/arch/stm32.h>
+#include <asm/arch/sys_proto.h>
+#include <dm/device-internal.h>
 #include <dm/ofnode.h>
+#include <dm/ofnode_graph.h>
+#include <dm/uclass-internal.h>
 #include <linux/string.h>
 
+#define MICROGEA_RK050HR345 "rk050hr345-ct106a"
+#define MICROGEA_AM1280800W8TZQW "am-1280800w8tzqw-t00h"
+
 int checkboard(void)
 {
 	const char *fdt_compat;
@@ -38,6 +49,174 @@ static const char *microgea_get_display(void)
 	return display;
 }
 
+/* Disable a node and unbind its device, if any */
+static int microgea_disable_node(ofnode node)
+{
+	struct udevice *dev;
+	int ret;
+
+	if (!ofnode_valid(node))
+		return 0;
+
+	if (!device_find_global_by_ofnode(node, &dev)) {
+		ret = device_unbind(dev);
+		if (ret)
+			return ret;
+	}
+
+	return ofnode_set_enabled(node, false);
+}
+
+static int microgea_ltdc_connect(ofnode ltdc, ofnode ep)
+{
+	u32 ltdc_phandle, phandle;
+	ofnode ltdc_ep;
+	int ret;
+
+	ltdc_ep = ofnode_graph_get_endpoint_by_regs(ltdc, -1, -1);
+	if (!ofnode_valid(ltdc_ep) || !ofnode_valid(ep) ||
+	    ofnode_read_u32(ltdc_ep, "phandle", &ltdc_phandle) ||
+	    ofnode_read_u32(ep, "phandle", &phandle))
+		return -EINVAL;
+
+	ret = ofnode_write_u32(ltdc_ep, "remote-endpoint", phandle);
+	if (ret)
+		return ret;
+
+	return ofnode_write_u32(ep, "remote-endpoint", ltdc_phandle);
+}
+
+static int microgea_disable_compatible(const char *compat)
+{
+	return microgea_disable_node(ofnode_by_compatible(ofnode_null(),
+							  compat));
+}
+
+static const struct microgea_display {
+	const char *name;	/* value of the "display" env variable */
+	const char *compatible;	/* compatible of its panel */
+	const char *bridge;	/* compatible of its bridge, if any */
+} microgea_displays[] = {
+	{
+		.name = MICROGEA_RK050HR345,
+		.compatible = "rocktech," MICROGEA_RK050HR345,
+	},
+	{
+		.name = MICROGEA_AM1280800W8TZQW,
+		.compatible = "ampire," MICROGEA_AM1280800W8TZQW,
+		.bridge = "st,stm32mp25-lvds",
+	},
+};
+
+static bool microgea_uses_bridge(const struct microgea_display *d,
+				 const char *bridge)
+{
+	return d && d->bridge && !strcmp(d->bridge, bridge);
+}
+
+/*
+ * The U-Boot devicetree includes the overlays of all the displays. Keep
+ * only the one in use, or disable the LTDC if it is not supported.
+ */
+static int microgea_settings_r(void)
+{
+	const char *display = microgea_get_display();
+	const struct microgea_display *sel = NULL, *d;
+	struct udevice *video;
+	ofnode ltdc, node, ep;
+	int i, ret;
+
+	if (uclass_find_first_device(UCLASS_VIDEO, &video) || !video)
+		return 0;
+
+	ltdc = dev_ofnode(video);
+
+	for (i = 0; i < ARRAY_SIZE(microgea_displays); i++) {
+		if (display && !strcmp(display, microgea_displays[i].name)) {
+			sel = &microgea_displays[i];
+			break;
+		}
+	}
+
+	for (i = 0; i < ARRAY_SIZE(microgea_displays); i++) {
+		d = &microgea_displays[i];
+		if (d == sel)
+			continue;
+
+		ret = microgea_disable_compatible(d->compatible);
+		if (ret)
+			return ret;
+
+		if (d->bridge && !microgea_uses_bridge(sel, d->bridge)) {
+			ret = microgea_disable_compatible(d->bridge);
+			if (ret)
+				return ret;
+		}
+	}
+
+	if (!sel)
+		return microgea_disable_node(ltdc);
+
+	node = ofnode_by_compatible(ofnode_null(), sel->compatible);
+	if (!ofnode_valid(node))
+		return microgea_disable_node(ltdc);
+
+	/* Connect the RGB panel to the LTDC */
+	if (!sel->bridge) {
+		ep = ofnode_graph_get_endpoint_by_regs(node, -1, -1);
+		return microgea_ltdc_connect(ltdc, ep);
+	}
+
+	/* The bridge does not use the LTDC pins */
+	ret = ofnode_delete_prop(ltdc, "pinctrl-names");
+	if (!ret)
+		ret = ofnode_delete_prop(ltdc, "pinctrl-0");
+	if (!ret)
+		ret = ofnode_delete_prop(ltdc, "pinctrl-1");
+	if (ret)
+		return ret;
+
+	node = ofnode_by_compatible(ofnode_null(), sel->bridge);
+	if (!ofnode_valid(node))
+		return -ENODEV;
+
+	/* Connect the bridge to the LTDC */
+	ep = ofnode_graph_get_endpoint_by_regs(node, 0, -1);
+	return microgea_ltdc_connect(ltdc, ep);
+}
+EVENT_SPY_SIMPLE(EVT_SETTINGS_R, microgea_settings_r);
+
+#if CONFIG_IS_ENABLED(SPLASH_SOURCE)
+static struct splash_location microgea_splash_locations[] = {
+	{
+		.name = "mmc",
+		.storage = SPLASH_STORAGE_MMC,
+		.flags = SPLASH_STORAGE_FS,
+	},
+};
+
+/* Load the customer splash image from its partition, else the built-in logo */
+int splash_screen_prepare(void)
+{
+	static char devpart[8];
+	u32 bootmode = get_bootmode();
+	unsigned int instance = (bootmode & TAMP_BOOT_INSTANCE_MASK) - 1;
+
+	switch (bootmode & TAMP_BOOT_DEVICE_MASK) {
+	case BOOT_FLASH_SD:
+	case BOOT_FLASH_EMMC:
+		snprintf(devpart, sizeof(devpart), "%u:a", instance);
+		microgea_splash_locations[0].devpart = devpart;
+		if (!splash_source_load(microgea_splash_locations,
+					ARRAY_SIZE(microgea_splash_locations)))
+			return 0;
+		break;
+	}
+
+	return splash_video_logo_load();
+}
+#endif
+
 int board_late_init(void)
 {
 	const char *fdt_compat;
diff --git a/configs/stm32mp25-microgea-rmm_defconfig b/configs/stm32mp25-microgea-rmm_defconfig
index 34933f1e7e41..0f1b7db7abc8 100644
--- a/configs/stm32mp25-microgea-rmm_defconfig
+++ b/configs/stm32mp25-microgea-rmm_defconfig
@@ -38,6 +38,7 @@ CONFIG_CMD_PWM=y
 # CONFIG_CMD_LOADB is not set
 CONFIG_CMD_MMC=y
 CONFIG_CMD_MTD=y
+CONFIG_CMD_BMP=y
 CONFIG_CMD_CACHE=y
 CONFIG_CMD_TIME=y
 CONFIG_CMD_RNG=y
@@ -48,6 +49,7 @@ CONFIG_CMD_UBI=y
 CONFIG_OF_LIVE=y
 CONFIG_OF_UPSTREAM_BUILD_VENDOR=y
 CONFIG_OF_UPSTREAM_VENDOR="st"
+CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS="st/stm32mp257d-engicam-microgea-rmm-overlay-rk050hr345-ct106a st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h"
 CONFIG_ENV_IS_NOWHERE=y
 CONFIG_ENV_IS_IN_MMC=y
 CONFIG_ENV_IS_IN_SPI_FLASH=y
@@ -98,6 +100,20 @@ CONFIG_DM_SPI=y
 CONFIG_STM32_OSPI=y
 CONFIG_STM32_SPI=y
 # CONFIG_OPTEE_TA_AVB is not set
+CONFIG_VIDEO=y
+CONFIG_VIDEO_LOGO=y
+CONFIG_SYS_WHITE_ON_BLACK=y
+CONFIG_VIDEO_LCD_ILITEK_ILI9806E=y
+CONFIG_VIDEO_STM32=y
+CONFIG_VIDEO_STM32_LVDS=y
+CONFIG_VIDEO_STM32_MAX_XRES=1280
+CONFIG_VIDEO_STM32_MAX_YRES=854
+CONFIG_SPLASH_SCREEN=y
+CONFIG_SPLASH_SCREEN_ALIGN=y
+CONFIG_SPLASH_SOURCE=y
+CONFIG_BMP_16BPP=y
+CONFIG_BMP_24BPP=y
+CONFIG_BMP_32BPP=y
 CONFIG_WDT=y
 CONFIG_WDT_STM32MP=y
 CONFIG_WDT_ARM_SMC=y
-- 
2.43.0

