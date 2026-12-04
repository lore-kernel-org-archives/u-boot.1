Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BDB606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 09:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nMsbK2Ua;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tm+H304E
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A477385E5C;
	Fri,  4 Dec 2026 09:05:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CAngI6GvPzLK; Fri,  4 Dec 2026 09:05:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 56F4E85E33
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796375128;
	b=fMoP2rpqTFbI6KAa/LORK9elPO/oRy6LqmvnQOi6yCi35VlqYti9cxrfM9dplnuKkcNy
	 WMv7LAVG7C5jfxH4rymjsApaOfmgw4L+lXUPg4HvWYoZeqZ64ZgitnGR/yJXP19/aewQ7
	 IRTopb3yLZtdBQjC0CD0T4JUTtcvAaqG17l2DiLIM17n3Lbc1vW7DiyVWhxBWW2fS74u7
	 2Rjd3BCeXks3ex+Tk6TR11gvoG6uYIRD01xhMUJa/HS+dNRcuvzRXK2I9FupLGKnnARX1
	 tyAy/BQ+CQSv+Nk8s+yLp71YCx6gcgdquWw3Y9qAY0MBIfahSTm24di2l3O9kD1pXJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796375128;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rrrAB5SyV/uKcfnWDaJInTXTFTNxL4/RStl0q06A62E=;
	b=KQsNewXqClSzG3salsS60dxFD0DkDDoJR49Z6/lTn56luZ3cIUy3uIBjhCOJanWCS5td
	 WhhbgcQoc8SzGrFxsuQlbT50O5XPXKhLIXzFptP68Patscc2i8g1UFFiLqPM68EPJUIXI
	 QjVOz9nudfJx4EpX3lIQDll6uhVqaFV399xRa6irpCbLhLOvDPYyBxx3VA89uD6hQy8h0
	 h1l6Q6b/AKEZwNkrgkn8UYnQHIRezqniEeG7KS+6MzHOoGFKdgbgQTBnkB7/uI3ruG6r8
	 77ZavwMFDKNFPUs9R/W6SlGVKH943C3Dvez40U2kD4TTheEti5S2lX2v0pTbDuQ+1Ug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796375128;
	bh=rrrAB5SyV/uKcfnWDaJInTXTFTNxL4/RStl0q06A62E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nMsbK2UaOr9N6PCZ+YwuGymbWXCiJtRUwqB/Jq1JuazhirFcdGtSWapGP3aplb/He
	 BvBe5yVtnsoplYYYXPxU+JZzdVQv+zsh0pGWlqxspP2qgDz/Q20SnnhgRSH2pVpiXu
	 E56mjm/kCtHyn5xPK0sUnrTG6hQ29Qn98QCxN+f8j5jVsWpvPioqrW6AXi8HOzvyNR
	 sovXe27GhBXFtDetsfsn9QVDnV6vT5A01ZiuUf5t7lgPx4lizJEjx7dtYaCqDkRzEF
	 mJEDnqQCxEwxZIKh5F71DHL5nS+ipalg6wYT/wFdv15L5C+M6tFUCTXvgQAdSTU540
	 9PUzYthaMn2XQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56F4E85E33;
	Fri,  4 Dec 2026 09:05:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CE972A8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7E7CF40D9B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 56ZfZkCL014Y for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 09:05:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C5BE640D91
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Tm+H304E
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C5BE640D91
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:05:21 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso3570705e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 01:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796375119; x=1796979919;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rrrAB5SyV/uKcfnWDaJInTXTFTNxL4/RStl0q06A62E=;
 b=Tm+H304Efp6+Ycf42P8B5hj1RDWAvykin/7zNUjQSERQwWhjJwxiimvBJAy29NHziZ
 frcPLsBon6wipHL1U6ZAVkGfxotYb2f1aEZkB8NqqH+aNToWCxzxKY3MV7DnqJNGvzvi
 zqT8WO/cyfQQUIFwSv1lK/VXiUo0mcm8EVgcJV1PwqP6a6eMMPpj50G1wHaf0unRAoX+
 wCO2ZyH0rFlhJJMylOdreWBnCD+OKwBPZOF9CUF0VqVX2OPeS5xYIpytuJrUtfVY14VJ
 d8oIAPaazrZGXDCOAzHo1cWo+WB9RjV1t0rEQhfn78JHC2D4Z4CW+w38EuOlk1GR/PQM
 /38w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796375119; x=1796979919;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rrrAB5SyV/uKcfnWDaJInTXTFTNxL4/RStl0q06A62E=;
 b=pGqsONsJGtor7Cxdj8hQKOKNz8Fi9XcUnCJcgQbqQJVk9V8OyfEz5g+2TbJFOkFLIL
 usi12Qa9S5hzuahPvCL8oODIU8DYvdOsZ38vqHv/rNN7r6eCsezi1N47X/1BP0zNB9sd
 ma6UdCEG0fBa1A/MlXK4g+l1bB1US2V7mGBDrO2Sj5NLvDOxJzTzeMsZGb2JioYj20L3
 9Umbl+GBbeddzV2q1ypsZSey4tRCb4ihSy9vWPz+Exnrk9qPzSHcPM8eeaF37LFZ9TFp
 7cJAC4uFPTd3gJ8aPiV3zNr6d69lic15Qk5pssgCliGGTlgWcPwJNJFNrs5+52hJS90H
 /BZw==
X-Forwarded-Encrypted: i=1;
 AL+hErGe4mMi3BnDYb8ZZWFkQoQ3f9hDFSkyxNyUWsNjvaTrlyZEBF6tL3azJomxB/ZYiRr1/vxzX58=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/dIgqS2a/yX2BbjdgQrswj2q0MmN74J7mJdSGbeN0aNtX9U1YS
 P6pIMUIS50rvCvsOzp1zRJwEk7pOyu2h90grTkjo51OIc32M/Gq06mqU
X-Gm-Gg: AZFdTZeE9DyoZRNimHadruHSxTT1KNHQ0Nc8hMH7a7ytoneiXBzE0WrO1mWqLLPXoZi
 z9b9KNNEb2xNFav9r8Uun49eMWBDn3+hOXTgUI0BQXV3LhAeAPcUh1OytCwMz/Y2M+CBQ9ochci
 Xn2BZ2mDse1T7Bnvlem/YGWdS9wwWykzJSylZ1ue/f/FcA3mBnmxmZkMNRJDnkS+PWsf0mimAn1
 ad3LvM23tV7PzazmJxQpJJsKPvAtrw8kt9L+7x7vBTXBbG/95h9EDqwc7LLXpA0OWlMqU/grxYl
 4SjzVFA6TTvPjPSAjz9F0QnSmGMfIHYs6EE9kTjvlEXR0nI6hDjS+Tuf0Tsr7M1VcxejymNIYdF
 +/atVNEA9QZufr+dIhaEZFbYibSaffoC885IAJZm0gN6HCze3c77OMgYIPL3LXGufSBrSojMY4l
 ye7QvVH1mRal4s8r4eNVZLAq21vFOr+Ij0mjn3+eLfhxYuzgF6ckReoDmNU3PZwZpnxVxqYizql
 pfoYt8Stx1Pkm8Lxtwb8DEsguTxIImZJ3I34Dfr+T8EweLmAFB62thyI6tmapsyXU+/PdtlMN7h
 FgOWwPdu+yPzPe3r1gL42qtHoSRbb2i0jxE=
X-Received: by 2002:a05:600c:4e42:b0:4bb:875b:f23f with SMTP id
 5b1f17b1804b1-4bbeb90f3c6mr24952435e9.33.1796375118900; 
 Fri, 04 Dec 2026 01:05:18 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e1a59a3sm4087946f8f.7.2026.12.04.01.05.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 01:05:18 -0800 (PST)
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
Subject: [PATCH v2 2/8] clk: imx: add a clock driver for the VF610
Date: Fri,  4 Dec 2026 10:05:09 +0100
Message-ID: <20261204090515.2230210-3-mehmet.fide@gmail.com>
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

The Vybrid has no clock driver. Add one after the Linux driver, with
the clocks of the devices U-Boot drives. Like Linux, it takes the PLLs
out of bypass.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/clk/imx/Kconfig     |   9 +
 drivers/clk/imx/Makefile    |   1 +
 drivers/clk/imx/clk-vf610.c | 400 ++++++++++++++++++++++++++++++++++++
 3 files changed, 410 insertions(+)
 create mode 100644 drivers/clk/imx/clk-vf610.c

diff --git a/drivers/clk/imx/Kconfig b/drivers/clk/imx/Kconfig
index 644ab162af4..9800c0b56f0 100644
--- a/drivers/clk/imx/Kconfig
+++ b/drivers/clk/imx/Kconfig
@@ -29,6 +29,15 @@ config CLK_IMX8
 	help
 	  This enables support clock driver for i.MX8 platforms.
 
+config CLK_VF610
+	bool "Clock support for Vybrid VF610"
+	depends on ARCH_VF610
+	select CLK
+	select CLK_CCF
+	help
+	  This enables the clock driver of the Vybrid VF5xx/VF6xx, with the
+	  PLLs, the bus clocks and the clocks of the devices U-Boot drives.
+
 config SPL_CLK_IMX8MM
 	bool "SPL clock support for i.MX8MM"
 	depends on ARCH_IMX8M && SPL
diff --git a/drivers/clk/imx/Makefile b/drivers/clk/imx/Makefile
index a825ed9988f..b86ade03289 100644
--- a/drivers/clk/imx/Makefile
+++ b/drivers/clk/imx/Makefile
@@ -26,3 +26,4 @@ obj-$(CONFIG_$(PHASE_)CLK_IMXRT1020) += clk-imxrt1020.o
 obj-$(CONFIG_$(PHASE_)CLK_IMXRT1050) += clk-imxrt1050.o
 obj-$(CONFIG_$(PHASE_)CLK_IMXRT1170) += clk-imxrt1170.o
 obj-$(CONFIG_CLK_IMX95_BLKCTRL) += clk-imx95-blkctrl.o
+obj-$(CONFIG_$(PHASE_)CLK_VF610) += clk-vf610.o
diff --git a/drivers/clk/imx/clk-vf610.c b/drivers/clk/imx/clk-vf610.c
new file mode 100644
index 00000000000..2ca11cff660
--- /dev/null
+++ b/drivers/clk/imx/clk-vf610.c
@@ -0,0 +1,400 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Clocks of the Vybrid VF5xx/VF6xx, after the Linux driver: the PLLs, the
+ * bus clocks and the clocks of the devices U-Boot drives.
+ */
+
+#include <clk-uclass.h>
+#include <dm.h>
+#include <log.h>
+#include <asm/io.h>
+#include <dm/ofnode.h>
+#include <dt-bindings/clock/vf610-clock.h>
+#include <linux/clk-provider.h>
+
+#include "clk.h"
+
+#define VF610_CLK_END		196
+
+#define CCM_CCSR		0x08
+#define CCM_CACRR		0x0c
+#define CCM_CSCMR1		0x10
+#define CCM_CSCDR1		0x14
+#define CCM_CSCDR2		0x18
+#define CCM_CSCDR3		0x1c
+#define CCM_CSCMR2		0x20
+#define CCM_CCGR0		0x40
+#define CCM_CCGRx(x)		(CCM_CCGR0 + (x) * 4)
+#define CCM_CCGRx_CGn(n)	((n) * 2)
+
+#define PFD_PLL1_BASE		0x2b0
+#define PFD_PLL2_BASE		0x100
+#define PFD_PLL3_BASE		0xf0
+#define PLL1_CTRL		0x270
+#define PLL2_CTRL		0x30
+#define PLL3_CTRL		0x10
+#define PLL4_CTRL		0x70
+#define PLL5_CTRL		0xe0
+#define PLL6_CTRL		0xa0
+#define PLL7_CTRL		0x20
+#define VF610_PLL_NUM		7
+
+static const char * const fast_sels[] = { "firc", "fxosc", };
+static const char * const slow_sels[] = { "sirc_32k", "sxosc", };
+static const char * const pll1_sels[] = { "pll1_sys", "pll1_pfd1",
+	"pll1_pfd2", "pll1_pfd3", "pll1_pfd4", };
+static const char * const pll2_sels[] = { "pll2_bus", "pll2_pfd1",
+	"pll2_pfd2", "pll2_pfd3", "pll2_pfd4", };
+static const char * const pll_bypass_src_sels[] = { "fast_clk_sel",
+	"lvds1_in", };
+static const char * const pll1_bypass_sels[] = { "pll1", "pll1_bypass_src", };
+static const char * const pll2_bypass_sels[] = { "pll2", "pll2_bypass_src", };
+static const char * const pll3_bypass_sels[] = { "pll3", "pll3_bypass_src", };
+static const char * const pll4_bypass_sels[] = { "pll4", "pll4_bypass_src", };
+static const char * const pll5_bypass_sels[] = { "pll5", "pll5_bypass_src", };
+static const char * const pll6_bypass_sels[] = { "pll6", "pll6_bypass_src", };
+static const char * const pll7_bypass_sels[] = { "pll7", "pll7_bypass_src", };
+static const char * const sys_sels[] = { "fast_clk_sel", "slow_clk_sel",
+	"pll2_pfd_sel", "pll2_bus", "pll1_pfd_sel", "pll3_usb_otg", };
+static const char * const ddr_sels[] = { "pll2_pfd2", "sys_sel", };
+static const char * const rmii_sels[] = { "enet_ext", "audio_ext",
+	"enet_50m", "enet_25m", };
+static const char * const enet_ts_sels[] = { "enet_ext", "fxosc",
+	"audio_ext", "usb", "enet_ts", "enet_25m", "enet_50m", };
+static const char * const nfc_sels[] = { "platform_bus", "pll1_pfd1",
+	"pll3_pfd1", "pll3_pfd3", };
+static const char * const esdhc_sels[] = { "pll3_usb_otg", "pll3_pfd3",
+	"pll1_pfd3", "platform_bus", };
+
+static int vf610_clk_request(struct clk *clk)
+{
+	if (clk->id >= VF610_CLK_END) {
+		printf("%s: Invalid clk ID #%lu\n", __func__, clk->id);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static struct clk_ops vf610_clk_ops = {
+	.request = vf610_clk_request,
+	.set_rate = ccf_clk_set_rate,
+	.get_rate = ccf_clk_get_rate,
+	.enable = ccf_clk_enable,
+	.disable = ccf_clk_disable,
+};
+
+static int vf610_clk_fixed(struct udevice *dev, ulong id, const char *name)
+{
+	struct clk osc;
+	int ret;
+
+	ret = clk_get_by_name(dev, name, &osc);
+	if (ret)
+		return ret;
+
+	clk_dm(id, dev_get_clk_ptr(osc.dev));
+
+	return 0;
+}
+
+static int vf610_clk_probe(struct udevice *dev)
+{
+	void __iomem *ccm, *anatop;
+	struct clk *mux, *pll;
+	fdt_addr_t addr;
+	int i, ret;
+
+	ccm = dev_read_addr_ptr(dev);
+	if (!ccm)
+		return -EINVAL;
+
+	addr = ofnode_get_addr(ofnode_by_compatible(ofnode_null(),
+						    "fsl,vf610-anatop"));
+	if (addr == FDT_ADDR_T_NONE)
+		return -EINVAL;
+	anatop = (void __iomem *)addr;
+
+	clk_dm(VF610_CLK_DUMMY, clk_register_fixed_rate(NULL, "dummy", 0));
+	clk_dm(VF610_CLK_SIRC_128K,
+	       clk_register_fixed_rate(NULL, "sirc_128k", 128000));
+	clk_dm(VF610_CLK_SIRC_32K,
+	       clk_register_fixed_rate(NULL, "sirc_32k", 32000));
+	clk_dm(VF610_CLK_FIRC,
+	       clk_register_fixed_rate(NULL, "firc", 24000000));
+	ret = vf610_clk_fixed(dev, VF610_CLK_SXOSC, "sxosc");
+	if (ret)
+		return ret;
+	ret = vf610_clk_fixed(dev, VF610_CLK_FXOSC, "fxosc");
+	if (ret)
+		return ret;
+	/* not in the device tree of the Colibri: the inputs nothing selects */
+	clk_dm(VF610_CLK_AUDIO_EXT,
+	       clk_register_fixed_rate(NULL, "audio_ext", 0));
+	clk_dm(VF610_CLK_ENET_EXT,
+	       clk_register_fixed_rate(NULL, "enet_ext", 0));
+	clk_dm(VF610_CLK_LVDS1_IN,
+	       clk_register_fixed_rate(NULL, "lvds1_in", 0));
+	clk_dm(VF610_CLK_FXOSC_HALF,
+	       imx_clk_fixed_factor(dev, "fxosc_half", "fxosc", 1, 2));
+
+	clk_dm(VF610_CLK_SLOW_CLK_SEL,
+	       imx_clk_mux(dev, "slow_clk_sel", ccm + CCM_CCSR, 4, 1,
+			   slow_sels, ARRAY_SIZE(slow_sels)));
+	clk_dm(VF610_CLK_FASK_CLK_SEL,
+	       imx_clk_mux(dev, "fast_clk_sel", ccm + CCM_CCSR, 5, 1,
+			   fast_sels, ARRAY_SIZE(fast_sels)));
+
+	clk_dm(VF610_CLK_PLL1_BYPASS_SRC,
+	       imx_clk_mux(dev, "pll1_bypass_src", anatop + PLL1_CTRL, 14, 1, pll_bypass_src_sels,
+			   ARRAY_SIZE(pll_bypass_src_sels)));
+	clk_dm(VF610_CLK_PLL2_BYPASS_SRC,
+	       imx_clk_mux(dev, "pll2_bypass_src", anatop + PLL2_CTRL, 14, 1, pll_bypass_src_sels,
+			   ARRAY_SIZE(pll_bypass_src_sels)));
+	clk_dm(VF610_CLK_PLL3_BYPASS_SRC,
+	       imx_clk_mux(dev, "pll3_bypass_src", anatop + PLL3_CTRL, 14, 1, pll_bypass_src_sels,
+			   ARRAY_SIZE(pll_bypass_src_sels)));
+	clk_dm(VF610_CLK_PLL4_BYPASS_SRC,
+	       imx_clk_mux(dev, "pll4_bypass_src", anatop + PLL4_CTRL, 14, 1, pll_bypass_src_sels,
+			   ARRAY_SIZE(pll_bypass_src_sels)));
+	clk_dm(VF610_CLK_PLL5_BYPASS_SRC,
+	       imx_clk_mux(dev, "pll5_bypass_src", anatop + PLL5_CTRL, 14, 1, pll_bypass_src_sels,
+			   ARRAY_SIZE(pll_bypass_src_sels)));
+	clk_dm(VF610_CLK_PLL6_BYPASS_SRC,
+	       imx_clk_mux(dev, "pll6_bypass_src", anatop + PLL6_CTRL, 14, 1, pll_bypass_src_sels,
+			   ARRAY_SIZE(pll_bypass_src_sels)));
+	clk_dm(VF610_CLK_PLL7_BYPASS_SRC,
+	       imx_clk_mux(dev, "pll7_bypass_src", anatop + PLL7_CTRL, 14, 1, pll_bypass_src_sels,
+			   ARRAY_SIZE(pll_bypass_src_sels)));
+
+	clk_dm(VF610_CLK_PLL1,
+	       imx_clk_pllv3(dev, IMX_PLLV3_SYS_VF610, "pll1",
+			     "pll1_bypass_src", anatop + PLL1_CTRL, 0x1));
+	clk_dm(VF610_CLK_PLL2,
+	       imx_clk_pllv3(dev, IMX_PLLV3_SYS_VF610, "pll2",
+			     "pll2_bypass_src", anatop + PLL2_CTRL, 0x1));
+	clk_dm(VF610_CLK_PLL3,
+	       imx_clk_pllv3(dev, IMX_PLLV3_USB_VF610, "pll3",
+			     "pll3_bypass_src", anatop + PLL3_CTRL, 0x2));
+	clk_dm(VF610_CLK_PLL4,
+	       imx_clk_pllv3(dev, IMX_PLLV3_AV, "pll4",
+			     "pll4_bypass_src", anatop + PLL4_CTRL, 0x7f));
+	clk_dm(VF610_CLK_PLL5,
+	       imx_clk_pllv3(dev, IMX_PLLV3_ENET, "pll5",
+			     "pll5_bypass_src", anatop + PLL5_CTRL, 0x3));
+	clk_dm(VF610_CLK_PLL6,
+	       imx_clk_pllv3(dev, IMX_PLLV3_AV, "pll6",
+			     "pll6_bypass_src", anatop + PLL6_CTRL, 0x7f));
+	clk_dm(VF610_CLK_PLL7,
+	       imx_clk_pllv3(dev, IMX_PLLV3_USB_VF610, "pll7",
+			     "pll7_bypass_src", anatop + PLL7_CTRL, 0x2));
+
+	clk_dm(VF610_PLL1_BYPASS,
+	       imx_clk_mux_flags(dev, "pll1_bypass", anatop + PLL1_CTRL, 16, 1, pll1_bypass_sels,
+				 ARRAY_SIZE(pll1_bypass_sels), CLK_SET_RATE_PARENT));
+	clk_dm(VF610_PLL2_BYPASS,
+	       imx_clk_mux_flags(dev, "pll2_bypass", anatop + PLL2_CTRL, 16, 1, pll2_bypass_sels,
+				 ARRAY_SIZE(pll2_bypass_sels), CLK_SET_RATE_PARENT));
+	clk_dm(VF610_PLL3_BYPASS,
+	       imx_clk_mux_flags(dev, "pll3_bypass", anatop + PLL3_CTRL, 16, 1, pll3_bypass_sels,
+				 ARRAY_SIZE(pll3_bypass_sels), CLK_SET_RATE_PARENT));
+	clk_dm(VF610_PLL4_BYPASS,
+	       imx_clk_mux_flags(dev, "pll4_bypass", anatop + PLL4_CTRL, 16, 1, pll4_bypass_sels,
+				 ARRAY_SIZE(pll4_bypass_sels), CLK_SET_RATE_PARENT));
+	clk_dm(VF610_PLL5_BYPASS,
+	       imx_clk_mux_flags(dev, "pll5_bypass", anatop + PLL5_CTRL, 16, 1, pll5_bypass_sels,
+				 ARRAY_SIZE(pll5_bypass_sels), CLK_SET_RATE_PARENT));
+	clk_dm(VF610_PLL6_BYPASS,
+	       imx_clk_mux_flags(dev, "pll6_bypass", anatop + PLL6_CTRL, 16, 1, pll6_bypass_sels,
+				 ARRAY_SIZE(pll6_bypass_sels), CLK_SET_RATE_PARENT));
+	clk_dm(VF610_PLL7_BYPASS,
+	       imx_clk_mux_flags(dev, "pll7_bypass", anatop + PLL7_CTRL, 16, 1, pll7_bypass_sels,
+				 ARRAY_SIZE(pll7_bypass_sels), CLK_SET_RATE_PARENT));
+
+	/* Do not bypass the PLLs */
+	for (i = 0; i < VF610_PLL_NUM; i++) {
+		ret = clk_get_by_id(VF610_PLL1_BYPASS + i, &mux);
+		if (ret)
+			return ret;
+		ret = clk_get_by_id(VF610_CLK_PLL1 + i, &pll);
+		if (ret)
+			return ret;
+		ret = clk_set_parent(mux, pll);
+		if (ret)
+			return ret;
+	}
+
+	clk_dm(VF610_CLK_PLL1_SYS,
+	       imx_clk_gate(dev, "pll1_sys", "pll1_bypass", anatop + PLL1_CTRL, 13));
+	clk_dm(VF610_CLK_PLL2_BUS,
+	       imx_clk_gate(dev, "pll2_bus", "pll2_bypass", anatop + PLL2_CTRL, 13));
+	clk_dm(VF610_CLK_PLL3_USB_OTG,
+	       imx_clk_gate(dev, "pll3_usb_otg", "pll3_bypass", anatop + PLL3_CTRL, 13));
+	clk_dm(VF610_CLK_PLL4_AUDIO,
+	       imx_clk_gate(dev, "pll4_audio", "pll4_bypass", anatop + PLL4_CTRL, 13));
+	clk_dm(VF610_CLK_PLL5_ENET,
+	       imx_clk_gate(dev, "pll5_enet", "pll5_bypass", anatop + PLL5_CTRL, 13));
+	clk_dm(VF610_CLK_PLL6_VIDEO,
+	       imx_clk_gate(dev, "pll6_video", "pll6_bypass", anatop + PLL6_CTRL, 13));
+	clk_dm(VF610_CLK_PLL7_USB_HOST,
+	       imx_clk_gate(dev, "pll7_usb_host", "pll7_bypass", anatop + PLL7_CTRL, 13));
+
+	clk_dm(VF610_CLK_PLL1_PFD1,
+	       imx_clk_pfd("pll1_pfd1", "pll1_sys", anatop + PFD_PLL1_BASE, 0));
+	clk_dm(VF610_CLK_PLL1_PFD2,
+	       imx_clk_pfd("pll1_pfd2", "pll1_sys", anatop + PFD_PLL1_BASE, 1));
+	clk_dm(VF610_CLK_PLL1_PFD3,
+	       imx_clk_pfd("pll1_pfd3", "pll1_sys", anatop + PFD_PLL1_BASE, 2));
+	clk_dm(VF610_CLK_PLL1_PFD4,
+	       imx_clk_pfd("pll1_pfd4", "pll1_sys", anatop + PFD_PLL1_BASE, 3));
+	clk_dm(VF610_CLK_PLL2_PFD1,
+	       imx_clk_pfd("pll2_pfd1", "pll2_bus", anatop + PFD_PLL2_BASE, 0));
+	clk_dm(VF610_CLK_PLL2_PFD2,
+	       imx_clk_pfd("pll2_pfd2", "pll2_bus", anatop + PFD_PLL2_BASE, 1));
+	clk_dm(VF610_CLK_PLL2_PFD3,
+	       imx_clk_pfd("pll2_pfd3", "pll2_bus", anatop + PFD_PLL2_BASE, 2));
+	clk_dm(VF610_CLK_PLL2_PFD4,
+	       imx_clk_pfd("pll2_pfd4", "pll2_bus", anatop + PFD_PLL2_BASE, 3));
+	clk_dm(VF610_CLK_PLL3_PFD1,
+	       imx_clk_pfd("pll3_pfd1", "pll3_usb_otg", anatop + PFD_PLL3_BASE, 0));
+	clk_dm(VF610_CLK_PLL3_PFD2,
+	       imx_clk_pfd("pll3_pfd2", "pll3_usb_otg", anatop + PFD_PLL3_BASE, 1));
+	clk_dm(VF610_CLK_PLL3_PFD3,
+	       imx_clk_pfd("pll3_pfd3", "pll3_usb_otg", anatop + PFD_PLL3_BASE, 2));
+	clk_dm(VF610_CLK_PLL3_PFD4,
+	       imx_clk_pfd("pll3_pfd4", "pll3_usb_otg", anatop + PFD_PLL3_BASE, 3));
+
+	clk_dm(VF610_CLK_PLL1_PFD_SEL,
+	       imx_clk_mux(dev, "pll1_pfd_sel", ccm + CCM_CCSR, 16, 3,
+			   pll1_sels, ARRAY_SIZE(pll1_sels)));
+	clk_dm(VF610_CLK_PLL2_PFD_SEL,
+	       imx_clk_mux(dev, "pll2_pfd_sel", ccm + CCM_CCSR, 19, 3,
+			   pll2_sels, ARRAY_SIZE(pll2_sels)));
+	clk_dm(VF610_CLK_SYS_SEL,
+	       imx_clk_mux(dev, "sys_sel", ccm + CCM_CCSR, 0, 3, sys_sels, ARRAY_SIZE(sys_sels)));
+	clk_dm(VF610_CLK_DDR_SEL,
+	       imx_clk_mux(dev, "ddr_sel", ccm + CCM_CCSR, 6, 1, ddr_sels, ARRAY_SIZE(ddr_sels)));
+	clk_dm(VF610_CLK_SYS_BUS,
+	       imx_clk_divider(dev, "sys_bus", "sys_sel", ccm + CCM_CACRR, 0, 3));
+	clk_dm(VF610_CLK_PLATFORM_BUS,
+	       imx_clk_divider(dev, "platform_bus", "sys_bus", ccm + CCM_CACRR, 3, 3));
+	clk_dm(VF610_CLK_IPG_BUS,
+	       imx_clk_divider(dev, "ipg_bus", "platform_bus", ccm + CCM_CACRR, 11, 2));
+	clk_dm(VF610_CLK_PLL3_MAIN_DIV,
+	       imx_clk_divider(dev, "pll3_usb_otg_div", "pll3_usb_otg", ccm + CCM_CACRR, 20, 1));
+
+	clk_dm(VF610_CLK_USBPHY0,
+	       imx_clk_gate(dev, "usbphy0", "pll3_usb_otg", anatop + PLL3_CTRL, 6));
+	clk_dm(VF610_CLK_USBPHY1,
+	       imx_clk_gate(dev, "usbphy1", "pll7_usb_host", anatop + PLL7_CTRL, 6));
+	clk_dm(VF610_CLK_USBC0,
+	       imx_clk_gate2(dev, "usbc0", "ipg_bus", ccm + CCM_CCGRx(1), CCM_CCGRx_CGn(4)));
+	clk_dm(VF610_CLK_USBC1,
+	       imx_clk_gate2(dev, "usbc1", "ipg_bus", ccm + CCM_CCGRx(7), CCM_CCGRx_CGn(4)));
+
+	clk_dm(VF610_CLK_ENET_50M,
+	       imx_clk_fixed_factor(dev, "enet_50m", "pll5_enet", 1, 10));
+	clk_dm(VF610_CLK_ENET_25M,
+	       imx_clk_fixed_factor(dev, "enet_25m", "pll5_enet", 1, 20));
+	clk_dm(VF610_CLK_ENET_SEL,
+	       imx_clk_mux(dev, "enet_sel", ccm + CCM_CSCMR2, 4, 2, rmii_sels,
+			   ARRAY_SIZE(rmii_sels)));
+	clk_dm(VF610_CLK_ENET_TS_SEL,
+	       imx_clk_mux(dev, "enet_ts_sel", ccm + CCM_CSCMR2, 0, 3,
+			   enet_ts_sels, ARRAY_SIZE(enet_ts_sels)));
+	clk_dm(VF610_CLK_ENET,
+	       imx_clk_gate(dev, "enet", "enet_sel", ccm + CCM_CSCDR1, 24));
+	clk_dm(VF610_CLK_ENET_TS,
+	       imx_clk_gate(dev, "enet_ts", "enet_ts_sel", ccm + CCM_CSCDR1, 23));
+	clk_dm(VF610_CLK_ENET0,
+	       imx_clk_gate2(dev, "enet0", "ipg_bus", ccm + CCM_CCGRx(9), CCM_CCGRx_CGn(0)));
+	clk_dm(VF610_CLK_ENET1,
+	       imx_clk_gate2(dev, "enet1", "ipg_bus", ccm + CCM_CCGRx(9), CCM_CCGRx_CGn(1)));
+
+	clk_dm(VF610_CLK_PIT,
+	       imx_clk_gate2(dev, "pit", "ipg_bus", ccm + CCM_CCGRx(1), CCM_CCGRx_CGn(7)));
+	clk_dm(VF610_CLK_UART0,
+	       imx_clk_gate2(dev, "uart0", "ipg_bus", ccm + CCM_CCGRx(0), CCM_CCGRx_CGn(7)));
+	clk_dm(VF610_CLK_UART1,
+	       imx_clk_gate2(dev, "uart1", "ipg_bus", ccm + CCM_CCGRx(0), CCM_CCGRx_CGn(8)));
+	clk_dm(VF610_CLK_UART2,
+	       imx_clk_gate2(dev, "uart2", "ipg_bus", ccm + CCM_CCGRx(0), CCM_CCGRx_CGn(9)));
+	clk_dm(VF610_CLK_UART3,
+	       imx_clk_gate2(dev, "uart3", "ipg_bus", ccm + CCM_CCGRx(0), CCM_CCGRx_CGn(10)));
+	clk_dm(VF610_CLK_UART4,
+	       imx_clk_gate2(dev, "uart4", "ipg_bus", ccm + CCM_CCGRx(6), CCM_CCGRx_CGn(9)));
+	clk_dm(VF610_CLK_UART5,
+	       imx_clk_gate2(dev, "uart5", "ipg_bus", ccm + CCM_CCGRx(6), CCM_CCGRx_CGn(10)));
+	clk_dm(VF610_CLK_I2C0,
+	       imx_clk_gate2(dev, "i2c0", "ipg_bus", ccm + CCM_CCGRx(4), CCM_CCGRx_CGn(6)));
+	clk_dm(VF610_CLK_I2C1,
+	       imx_clk_gate2(dev, "i2c1", "ipg_bus", ccm + CCM_CCGRx(4), CCM_CCGRx_CGn(7)));
+	clk_dm(VF610_CLK_I2C2,
+	       imx_clk_gate2(dev, "i2c2", "ipg_bus", ccm + CCM_CCGRx(10), CCM_CCGRx_CGn(6)));
+	clk_dm(VF610_CLK_I2C3,
+	       imx_clk_gate2(dev, "i2c3", "ipg_bus", ccm + CCM_CCGRx(10), CCM_CCGRx_CGn(7)));
+	clk_dm(VF610_CLK_DSPI0,
+	       imx_clk_gate2(dev, "dspi0", "ipg_bus", ccm + CCM_CCGRx(0), CCM_CCGRx_CGn(12)));
+	clk_dm(VF610_CLK_DSPI1,
+	       imx_clk_gate2(dev, "dspi1", "ipg_bus", ccm + CCM_CCGRx(0), CCM_CCGRx_CGn(13)));
+	clk_dm(VF610_CLK_DSPI2,
+	       imx_clk_gate2(dev, "dspi2", "ipg_bus", ccm + CCM_CCGRx(6), CCM_CCGRx_CGn(12)));
+	clk_dm(VF610_CLK_DSPI3,
+	       imx_clk_gate2(dev, "dspi3", "ipg_bus", ccm + CCM_CCGRx(6), CCM_CCGRx_CGn(13)));
+	clk_dm(VF610_CLK_WDT,
+	       imx_clk_gate2(dev, "wdt", "ipg_bus", ccm + CCM_CCGRx(1), CCM_CCGRx_CGn(14)));
+
+	clk_dm(VF610_CLK_ESDHC0_SEL,
+	       imx_clk_mux(dev, "esdhc0_sel", ccm + CCM_CSCMR1, 16, 2,
+			   esdhc_sels, ARRAY_SIZE(esdhc_sels)));
+	clk_dm(VF610_CLK_ESDHC0_EN,
+	       imx_clk_gate(dev, "esdhc0_en", "esdhc0_sel", ccm + CCM_CSCDR2, 28));
+	clk_dm(VF610_CLK_ESDHC0_DIV,
+	       imx_clk_divider(dev, "esdhc0_div", "esdhc0_en", ccm + CCM_CSCDR2, 16, 4));
+	clk_dm(VF610_CLK_ESDHC0,
+	       imx_clk_gate2(dev, "eshc0", "esdhc0_div", ccm + CCM_CCGRx(7), CCM_CCGRx_CGn(1)));
+	clk_dm(VF610_CLK_ESDHC1_SEL,
+	       imx_clk_mux(dev, "esdhc1_sel", ccm + CCM_CSCMR1, 18, 2,
+			   esdhc_sels, ARRAY_SIZE(esdhc_sels)));
+	clk_dm(VF610_CLK_ESDHC1_EN,
+	       imx_clk_gate(dev, "esdhc1_en", "esdhc1_sel", ccm + CCM_CSCDR2, 29));
+	clk_dm(VF610_CLK_ESDHC1_DIV,
+	       imx_clk_divider(dev, "esdhc1_div", "esdhc1_en", ccm + CCM_CSCDR2, 20, 4));
+	clk_dm(VF610_CLK_ESDHC1,
+	       imx_clk_gate2(dev, "eshc1", "esdhc1_div", ccm + CCM_CCGRx(7), CCM_CCGRx_CGn(2)));
+
+	clk_dm(VF610_CLK_NFC_SEL,
+	       imx_clk_mux(dev, "nfc_sel", ccm + CCM_CSCMR1, 12, 2, nfc_sels,
+			   ARRAY_SIZE(nfc_sels)));
+	clk_dm(VF610_CLK_NFC_EN,
+	       imx_clk_gate(dev, "nfc_en", "nfc_sel", ccm + CCM_CSCDR2, 9));
+	clk_dm(VF610_CLK_NFC_PRE_DIV,
+	       imx_clk_divider(dev, "nfc_pre_div", "nfc_en", ccm + CCM_CSCDR3, 13, 3));
+	clk_dm(VF610_CLK_NFC_FRAC_DIV,
+	       imx_clk_divider(dev, "nfc_frac_div", "nfc_pre_div", ccm + CCM_CSCDR2, 4, 4));
+	clk_dm(VF610_CLK_NFC,
+	       imx_clk_gate2(dev, "nfc", "nfc_frac_div", ccm + CCM_CCGRx(10), CCM_CCGRx_CGn(0)));
+
+	clk_dm(VF610_CLK_SNVS,
+	       imx_clk_gate2(dev, "snvs-rtc", "ipg_bus", ccm + CCM_CCGRx(6), CCM_CCGRx_CGn(7)));
+	clk_dm(VF610_CLK_OCOTP,
+	       imx_clk_gate(dev, "ocotp", "ipg_bus", ccm + CCM_CCGRx(6), CCM_CCGRx_CGn(5)));
+	clk_dm(VF610_CLK_CAAM,
+	       imx_clk_gate2(dev, "caam", "ipg_bus", ccm + CCM_CCGRx(11), CCM_CCGRx_CGn(0)));
+
+	return 0;
+}
+
+static const struct udevice_id vf610_clk_ids[] = {
+	{ .compatible = "fsl,vf610-ccm" },
+	{ }
+};
+
+U_BOOT_DRIVER(vf610_clk) = {
+	.name = "clk_vf610",
+	.id = UCLASS_CLK,
+	.of_match = vf610_clk_ids,
+	.ops = &vf610_clk_ops,
+	.probe = vf610_clk_probe,
+	.flags = DM_FLAG_PRE_RELOC,
+};
-- 
2.56.0

