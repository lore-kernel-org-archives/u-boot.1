Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C59606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hmPEr/qK;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O4EPJSDH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 614CD60EB3;
	Wed, 16 Dec 2026 11:33:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AFrgdpixCaTO; Wed, 16 Dec 2026 11:33:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8C7AD60ECB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420825;
	b=E2ru5yh7YtaeipiPoNLgHwtdrKFYGkGsNAA4xtuQc+8MaT1A4ijFKno8LcGLjDC8vbPi
	 rEL+e7dvxFRygNmogMTp1H2lYQsyiipkWqEL8Oe3RJ/gxiwEHAxnJPGHIrkfOEzrted3a
	 OhsU9OOtz8Et/+KMzsuoXX0w/P0+0IDkd9z7EVscJyEJCiSB6Fl7u42QaU3Gv0BadJspk
	 iRBMYiB5tYRoErpVmLirU5z0RxtgWnGk2ijcBeEUq9zOTZRARTOQ/TEmhyWVn18zI81cc
	 +ZfA/0V+FpDo1EmBA927CvLndONHJRkTMbFrYMk7vR84zPfuGBmYYI2XCEL8eG2qf2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zThY7NI8KmF3WXeV7fevNI8BU3GJnH4iMgUWz7lQAJw=;
	b=SoZKhpQCnrVfo+bcV2lEGk9McH3zL57TP3qPwkQqusmaFu2g4dmTMqrCPuO4ExfeyVzs
	 THliJvqnO9sFEdhrDCYDTyQKyCVTDp0GUz8wo3h9S6EetII1kDN4HfWSWM3+3sLe9IURQ
	 UJJFzB/ZSoSUkmBi3LvdgfMHzdsBRY4mgsbuVEHW6NKWUF/jy/tbJS1hgLR8Pb03gHb02
	 Ivr3+2MOuip6ZhGcMYxMJiccy9nsRUcPeODEtOPCoduYOkQBBrXQY74f1mltd1KgBGdFh
	 VJpN+sHPjRDLRTwMw6YQsgBkPotIWuJ4gr5sSlGsDL6mIUTQ+6AtxsylRAZfYCjwnuQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420825;
	bh=zThY7NI8KmF3WXeV7fevNI8BU3GJnH4iMgUWz7lQAJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hmPEr/qKkElnFM4hSEVmSxEVz/pHVGd5r3ov3b5YwRaDEbnrDaY2LF0A2PhwpNvEZ
	 1kwMpT/RMlbEPyYGYOKSWR/X54MnCydjBOY91FZD1HMwf8M6oxo4Fq9pGbKrAQmBWe
	 b7TxPEA8O07WyXIVrXYU/EiKLE7RlENVp2HR7LrRWtL3GoW1jBk7spfzi9uhNj4Pr+
	 PSmT2gsxBveFidrPeifxdjBpn3kKSaAD/RkX2hEdIfkLVL/sQm5ktqxNIbBz2kSUlc
	 kXvt+MyCsKs007aKy+bS4eaNiUVIwAIrRuCuT89DdSv0VF/Zew84meQ9L1D0JhIyoL
	 1tvcHByKSG+rQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C7AD60ECB;
	Wed, 16 Dec 2026 11:33:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 48FA04AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 39DD0406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ymoc5M_3tL_V for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:00:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4EB30406E8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=O4EPJSDH
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4EB30406E8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:59 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c5664cc0120so18531966b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415258; x=1798020058;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zThY7NI8KmF3WXeV7fevNI8BU3GJnH4iMgUWz7lQAJw=;
 b=O4EPJSDHGlfz/+dEtIigYBjeQPHngyx2Uwi+NOyqnKTuytjcbWeTu/NbEBkbXbEbqx
 U8sa7f+bhBnavgKac12VdkXUmyiW9EJlioOA+52ZkWFVrNl2Hx0HLYMFqQ3/oymSaUak
 I9MPfC4hgU3lOH5pi2fPn03y6HfHyguxivlPDH7+IaALhr61rzCSdSU/KZZUDQNOm912
 BP4PhGVd2UhWcASz/1zRDl6DobP5fX6+FkCSVAq3qXlTn1T6UyJ80r/LnnmGJo1hRc/a
 0kkUet8jrU/ODYjIRv42lrBX4YF0yTwyaxilsw1DAopqGs6c0mUwx8eAPgLQNk5o6unw
 AdPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415258; x=1798020058;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zThY7NI8KmF3WXeV7fevNI8BU3GJnH4iMgUWz7lQAJw=;
 b=Ns4acscOQgBImOtpgDARMyoPxOLuAndTTUNTqUhFYmqXAHa4rVcLffU4qC82bHO5m8
 aEGWBrPYSABxOU5Y40wgs/5CkajNQC83Ovs1xuPBq2tHJgE0WGDuT7FSuecrlkRIug9y
 1vgJMHuMCukEibtWma1fBabZUBLsHCqZpSz0Dv627ckPwn+ha9uM++Bbo0eBt8fszMBG
 fTZTeE+ktPbHw2ejB9jcbn5uIOj5jh6/oRZzPggSSuplO83eTs+8MnualpTtJdyXk4kH
 JmH9FscBFVp4xKsc+9baH6/RLK7IBfimhHCX5IJ3jKeUeJHaagsOcrF+Q5PrS++qeHp2
 ZWNQ==
X-Gm-Message-State: AB4q+uHHncqQez6iGFWY/tlgCxl4x6Fp+I50cyeCPUgkCprnQ+JpXXKi
 Uldq5Xl8sDXmm7aUMKpD9WHVr8XoI00npNlpzdoRk42cYor4sCbal/YdRxAkt0Fhp1DsGL9/IkZ
 +43I2
X-Gm-Gg: AZFdTZfXKBEHRsoYITwXHodhgF6HCg9W4tpG7ogoGyd+y/tN1XXDid7YgBImC/AEoN8
 9fBYluRW2iwnhuhcwVIHbnYTJq1w5c+WOLxfFPwZlHIqaRm+219Fs2XYvPl4+SO7oDPPL79jmBc
 LtwY5X3OOgCnS1YfK9UB/crlveLXRr/cgNYvmFzKrC9NRA+y47i5OtDddCkqFPwrygRSKuvoT0f
 dMQwQ+Og9cqcNZNFKLu7x6PvCVSZYi9ndrSaFF7RhnD2ftayWyucnpTbJFabj3OkxVzm2ezvMoQ
 5wzlRgO98E66Pm4Nd7F3maDBnnkjimO9cW+XUe2pJvUthQjA5j/gcEXS0+zrYPC7/Cj7qvalJUk
 1AE4cTJyX6Sj1VhGXPi32MYekmOTClujeBVuEm7tatMNkg+dUHykIL86YjhEI2KTEN4EiV3wj5X
 wzsRx2ifhrRwyW+g5+WNQVHaDZ6yg8iyl4+mO3kGKjMZ6HfJVgQg4oGxJLOAKNOn6Cso02NxuVp
 O5w1M/6D2AaehaQsucjeIkPRmTUbKMJPY+dKrrsO5BkHXusHMlsNtPO+1Wb/Xmeg3di7ix8i+DJ
 8usp0d6LtZt/DqYeTvO1hvC8fiDwb4YulZH4Fypz15gSlUTFLRuSZCyUGYdsjYlnugwY2nc+1y0
 vfeqhBcO1bDhNzY+auTtLxuYmSZE9GuA=
X-Received: by 2002:a17:906:25d5:b0:c55:7408:53db with SMTP id
 a640c23a62f3a-c566e20717fmr188089666b.0.1797415257347; 
 Wed, 16 Dec 2026 02:00:57 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f17920sm62937166b.84.2026.12.16.02.00.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:00:56 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>,
 Jerome Forissier <jerome.forissier@linaro.org>,
 Jens Wiklander <jens.wiklander@linaro.org>
Subject: [PATCH v13 12/33] usb: dwc3: adapt io.h, the Makefile and the TI glue
Date: Wed, 16 Dec 2026 10:59:38 +0100
Message-ID: <20261216095959.2079218-13-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drop the trace calls from io.h and bring back dwc3_flush_cache() and
dwc3_invalidate_cache() from the old io.h. The gadget code uses them.

Drop the linux-compat.h include from dwc3-omap.c and ti_usb_phy.c. The
restore commit removed that file.

The Makefile stays the U-Boot one, since the kernel one lists files we
do not import, like dwc3-qcom.c, host.c and drd.c. Build gadget.o and
ep0.o as part of dwc3.o, like the kernel does, and sort the glue
drivers.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/dwc3/Makefile     | 11 +++++------
 drivers/usb/dwc3/dwc3-omap.c  |  2 --
 drivers/usb/dwc3/io.h         | 36 ++++++++++++++++++-----------------
 drivers/usb/dwc3/ti_usb_phy.c |  2 --
 4 files changed, 24 insertions(+), 27 deletions(-)

diff --git a/drivers/usb/dwc3/Makefile b/drivers/usb/dwc3/Makefile
index a619cd374fb4..e0b63791c321 100644
--- a/drivers/usb/dwc3/Makefile
+++ b/drivers/usb/dwc3/Makefile
@@ -3,16 +3,15 @@
 obj-$(CONFIG_USB_DWC3)			+= dwc3.o
 
 dwc3-y					:= core.o
-
-obj-$(CONFIG_USB_DWC3_GADGET)		+= gadget.o ep0.o
+dwc3-$(CONFIG_USB_DWC3_GADGET)		+= gadget.o ep0.o
 
 obj-$(CONFIG_$(PHASE_)USB_DWC3_AM62)	+= dwc3-am62.o
-obj-$(CONFIG_USB_DWC3_OMAP)		+= dwc3-omap.o
+obj-$(CONFIG_$(PHASE_)USB_DWC3_GENERIC)	+= dwc3-generic.o
+obj-$(CONFIG_USB_DWC3_LAYERSCAPE)	+= dwc3-layerscape.o
 obj-$(CONFIG_USB_DWC3_MESON_G12A)	+= dwc3-meson-g12a.o
 obj-$(CONFIG_USB_DWC3_MESON_GXL)	+= dwc3-meson-gxl.o
-obj-$(CONFIG_$(PHASE_)USB_DWC3_GENERIC)		+= dwc3-generic.o
+obj-$(CONFIG_USB_DWC3_OMAP)		+= dwc3-omap.o
+obj-$(CONFIG_USB_DWC3_STI)		+= dwc3-generic-sti.o
 obj-$(CONFIG_USB_DWC3_UNIPHIER)		+= dwc3-uniphier.o
-obj-$(CONFIG_USB_DWC3_LAYERSCAPE)	+= dwc3-layerscape.o
 obj-$(CONFIG_USB_DWC3_PHY_OMAP)		+= ti_usb_phy.o
 obj-$(CONFIG_USB_DWC3_PHY_SAMSUNG)	+= samsung_usb_phy.o
-obj-$(CONFIG_USB_DWC3_STI)		+= dwc3-generic-sti.o
diff --git a/drivers/usb/dwc3/dwc3-omap.c b/drivers/usb/dwc3/dwc3-omap.c
index 4b219c35eb35..9de8ecff3adc 100644
--- a/drivers/usb/dwc3/dwc3-omap.c
+++ b/drivers/usb/dwc3/dwc3-omap.c
@@ -25,8 +25,6 @@
 #include <linux/usb/otg.h>
 #include <linux/compat.h>
 
-#include "linux-compat.h"
-
 /*
  * All these registers belong to OMAP's Wrapper around the
  * DesignWare USB3 Core.
diff --git a/drivers/usb/dwc3/io.h b/drivers/usb/dwc3/io.h
index 1e96ea339d48..23bf1f1b43a5 100644
--- a/drivers/usb/dwc3/io.h
+++ b/drivers/usb/dwc3/io.h
@@ -11,10 +11,10 @@
 #ifndef __DRIVERS_USB_DWC3_IO_H
 #define __DRIVERS_USB_DWC3_IO_H
 
-#include <linux/io.h>
-#include "trace.h"
-#include "debug.h"
-#include "core.h"
+#include <asm/io.h>
+#include <cpu_func.h>
+
+#define CACHELINE_SIZE CONFIG_SYS_CACHELINE_SIZE
 
 static inline u32 dwc3_readl(void __iomem *base, u32 offset)
 {
@@ -27,13 +27,6 @@ static inline u32 dwc3_readl(void __iomem *base, u32 offset)
 	 */
 	value = readl(base + offset - DWC3_GLOBALS_REGS_START);
 
-	/*
-	 * When tracing we want to make it easy to find the correct address on
-	 * documentation, so we revert it back to the proper addresses, the
-	 * same way they are described on SNPS documentation
-	 */
-	trace_dwc3_readl(base - DWC3_GLOBALS_REGS_START, offset, value);
-
 	return value;
 }
 
@@ -45,13 +38,22 @@ static inline void dwc3_writel(void __iomem *base, u32 offset, u32 value)
 	 * However, the offsets are given starting from xHCI address space.
 	 */
 	writel(value, base + offset - DWC3_GLOBALS_REGS_START);
+}
 
-	/*
-	 * When tracing we want to make it easy to find the correct address on
-	 * documentation, so we revert it back to the proper addresses, the
-	 * same way they are described on SNPS documentation
-	 */
-	trace_dwc3_writel(base - DWC3_GLOBALS_REGS_START, offset, value);
+static inline void dwc3_flush_cache(uintptr_t addr, int length)
+{
+	uintptr_t start_addr = (uintptr_t)addr & ~(CACHELINE_SIZE - 1);
+	uintptr_t end_addr = ALIGN((uintptr_t)addr + length, CACHELINE_SIZE);
+
+	flush_dcache_range((unsigned long)start_addr, (unsigned long)end_addr);
+}
+
+static inline void dwc3_invalidate_cache(uintptr_t addr, int length)
+{
+	uintptr_t start_addr = (uintptr_t)addr & ~(CACHELINE_SIZE - 1);
+	uintptr_t end_addr = ALIGN((uintptr_t)addr + length, CACHELINE_SIZE);
+
+	invalidate_dcache_range((unsigned long)start_addr, (unsigned long)end_addr);
 }
 
 #endif /* __DRIVERS_USB_DWC3_IO_H */
diff --git a/drivers/usb/dwc3/ti_usb_phy.c b/drivers/usb/dwc3/ti_usb_phy.c
index f0ecdea958ae..f1ddc0086945 100644
--- a/drivers/usb/dwc3/ti_usb_phy.c
+++ b/drivers/usb/dwc3/ti_usb_phy.c
@@ -27,8 +27,6 @@
 #include <asm/arch/sys_proto.h>
 #include <dm.h>
 
-#include "linux-compat.h"
-
 #define PLL_STATUS		0x00000004
 #define PLL_GO			0x00000008
 #define PLL_CONFIGURATION1	0x0000000C
-- 
2.53.0

