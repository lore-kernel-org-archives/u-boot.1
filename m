Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BAC606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=egVIglkZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzah3WgI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A732E40741;
	Mon,  7 Dec 2026 17:10:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t2B8_-DA2eRA; Mon,  7 Dec 2026 17:10:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A19A40742
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663444;
	b=aaXaErPNMldyT+lOYCh+n7e0Y8/0MJ4kJwfa+XJsQVq+0oWxFJnGsPe69hWH3RzE4qSd
	 9jzIbFC0avGxRof56RWv8fQcukyR6zFTifKNBSdWEoVPPl99EuPfLAehT0nXKpyGRh3Ys
	 T0t59mx5WHLCITIOtoYjXkA6yzXliLQCyCOanlsrgLBu7RbWlVyEbjfB9IUO2bIHZqryI
	 tC1anpWeRcamc/quSfAPRL/sAdLYDidh6mH6e11O3zDlAoBIpVhAHDG2vTa/LJzR1E80r
	 X3XakhiWEPUFSvCUQuTjA7Yiq7Gbn49S929AoAS6oNOA2inDgWKtnZZ+aPBrNHQnZvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=pKW49+IJ1No39HoOjx78WNOneazCnCzv3ZlpYfdUVoc=;
	b=ozfAYZQoapf/eujPtLBbnFZBJ/uE+2XMCxhZXCl/bg91K0tA2ZtMetMWTn10X9PW1rHs
	 HM4XBCo3plXbW7JSQNbiq5dPGvGEVDSOYWBxXzBbbizk1Pf0kEOxINKf2eOowwy+ImMX/
	 NADDoZZ3t1IXldWM2+YAfu5R4h6wOAYTjKRQFCF8BpOnjsMyZ23EmmqbLyvPMZh/Nykbc
	 F5GRlXtqwK3IERcjXpzerQuzMQzZ2yQW0x/XRFz+J9O3ET4gWJh8qlVSzbFSU1/gBZ7+H
	 4X71vRI2j7tlYfXIW4p5ZnjV4Z+3jXkMWLSa93a+MeAsHYv4zFSZvPFOmYwJkD1vKUQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663444;
	bh=pKW49+IJ1No39HoOjx78WNOneazCnCzv3ZlpYfdUVoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=egVIglkZAPXowhqAQ8LOcDv3MWsjLfpYkaX8+RYaUSgKtRIWA7b9MlD2egd3gmIE5
	 ZVaFoOzuRcEIexvTyrHJWVXwZPcOd1xOnXP8uIdJ68j/DtJs3X9KY++oOUzwz/n9WN
	 8UT8rNvGXjXh1JuDtTKI1Hh38LZYfVXpoAP8V3m5/4IILA9eE8An8tREA3fEfjTefK
	 MQMSuyApn26lrh7xLFxvRGOnoIv5+jAjSZnJIJME4pyi2vHBkJO9yBF0Ey3SRfAU9a
	 uuBDclpo9JbVK6+9qQy01std1IbmGiFyvcRl+58qIMQg0JiDPrdlkrZ6TswDUb5jTn
	 qxuN3PL5eYCTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A19A40742;
	Mon,  7 Dec 2026 17:10:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C7D9372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2877E80DC7
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 10qh-L4JbIS6 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0833380E10
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=rzah3WgI
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0833380E10
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:36 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso41490995e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663434; x=1797268234;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pKW49+IJ1No39HoOjx78WNOneazCnCzv3ZlpYfdUVoc=;
 b=rzah3WgIXFqeVBMIozD9wpDOnfFoywPIokq8J7MiE7rCiuZsLMYV5PWm2rxuBWwCOw
 uPog+PssoA8+t+ZcW09EELlvTdafJnJHQGD4y7Jm4g5c3rb/rvi1nryKZ74lboGf1rp1
 5Y+PMCGxnQpdeXb+wxQrdV9pzrGT0L8Z+HrnyBTqw5vAt9IdZx0tKDSKt4PqHNJJ7LnI
 sCYTpjmh3mD5uUW/3qq4hFw8Y2RcK+2/z+kp+EUNeC00jgDEeZEKt4NDkNYu9q4vYc2H
 si7BEGtg1zglOPlHEDlZxBmpYcO1mH+Pt2ntlAq3m2I4SQ/lQ4096vrL3Q+CXdG5f5/F
 ae9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663434; x=1797268234;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pKW49+IJ1No39HoOjx78WNOneazCnCzv3ZlpYfdUVoc=;
 b=hcC99kluVs2XrEbCFeo8yQH78sP17RGaMt6wXKl3iEUraLWHu/8nskis7y6D7AILzi
 E6RTqfNIi/pfQnOT7vHwjc6O+KyYGh1AqXrWyC7/ZegnHbLwxNhKZw88uNUXaoynjQsZ
 /BUTvj/c9I8YfulCvfw4cknjcGViSa55r0HRW/IFW8KSCiHpixafUA62BSWQ6EPBxqOr
 AiBbFKzyolK+2GmZkMt6b+FBddphuOlS4P+efIAqM97aR+pt8EBrsZNT7Wo4i5W0IPaW
 PC47aXsCQ3Rpa6vqYRoO4ctJAO/NeflwJ7gmuUQs9sjVtBQM1f8daHby2KziDGwzxGVX
 RV7A==
X-Forwarded-Encrypted: i=1;
 AL+hErEMZm+xorZa8jft3+SEg/m2oH53GGzKRXswqRWcnqv0Ekzy+07dRt9wvFAZbL5BDNVnGZN8oS4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9U06zE4jOL73FYhYx2JTDnpmufwIDYnlnLRYBWSBPaNyF3RtLo
 MxWkj2z1sWwUqY0CYYY0LpmaIuuqAmlWykK6snSxDwF/ZqLInbNI4GOxfZSQBrWw
X-Gm-Gg: AZFdTZceT1v8AdFTKr2c063J4/hfRpgDZH8maVMvgWR5CB+48RLruXmtNDujCp69pPQ
 UEyOt8CKnJonXZ+m2IapPRHacaKVBY+jbSu4dgzMaPSS64gWfDtzA0NU6Bqv/DiDPHejNVo+YiN
 kfdBlF5pSK+1kzqMq23isAQVc+Q7WNjWWYfROkkU3B05C5OrcdGc8NdZR5S7/ld3t/6dwpzEYUt
 xEgTG69ldMJBkJjTwRPD3G3tJMCBOQTDm26JE5ZXPY/NXA5cl3uBEuLRRdQrwUox2AhS7MiRN5p
 qTCpUKp+NUUBUbud+oGP1OZIT+B9kehr9EpnQ4w6LU4am1i1Yy04m77QBhn/OZXdm2T7XjJT0UZ
 fObOaJ9+WnUDXSZ9eERYDgDZzSMroLY335Z1Wsc4eqIQUXT+rtkAFI8JNfMOxdaghxTZ1O5cGXc
 T0rxY67QR/iQJf4jNQ50il/Z2pomC2kofqG+jtGCkhfyc8XSzn9dJFfgDIJ17GGlBy+8v4g6A49
 VyBfCSKqv3kzw+QGZMDssf2/MAS15GnWcMMp7/1/tfO3niVPjcPdmF1Hk50xDLJz/2CnN80w1bZ
 lcfvEHKGBLb2DpjrVG8jEHfq7TNAmoSSMkc=
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id
 5b1f17b1804b1-4bbeb8d0d7fmr219076785e9.34.1796663434322; 
 Mon, 07 Dec 2026 09:10:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:33 -0800 (PST)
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
Subject: [PATCH v3 3/9] clk: imx: add a clock driver for the VF610
Date: Mon,  7 Dec 2026 18:10:23 +0100
Message-ID: <20261207171029.3605814-4-mehmet.fide@gmail.com>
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

The Vybrid has no clock driver. Add one after the Linux driver, with
the clocks of the devices U-Boot drives. Like Linux, it takes the PLLs
out of bypass and keeps the system bus and DDR clocks on.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/clk/imx/Kconfig     |   9 +
 drivers/clk/imx/Makefile    |   1 +
 drivers/clk/imx/clk-vf610.c | 405 ++++++++++++++++++++++++++++++++++++
 3 files changed, 415 insertions(+)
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
index 00000000000..099b92d3cba
--- /dev/null
+++ b/drivers/clk/imx/clk-vf610.c
@@ -0,0 +1,405 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2012-2013 Freescale Semiconductor, Inc.
+ *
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
+static const struct clk_ops vf610_clk_ops = {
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
+	       imx_clk_mux_flags(dev, "ddr_sel", ccm + CCM_CCSR, 6, 1, ddr_sels,
+				 ARRAY_SIZE(ddr_sels), CLK_IS_CRITICAL));
+	clk_dm(VF610_CLK_SYS_BUS,
+	       clk_register_divider(dev, "sys_bus", "sys_sel",
+				    CLK_SET_RATE_PARENT | CLK_IS_CRITICAL,
+				    ccm + CCM_CACRR, 0, 3, 0));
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

