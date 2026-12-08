Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B3F606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pkJy0KmK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w10cIqTn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C34C360683;
	Tue,  8 Dec 2026 12:50:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RVHzTIJNWXI8; Tue,  8 Dec 2026 12:50:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C572C60679
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796734226;
	b=K8/OzBXy87KbPq049t8hX/wS+HvYD0yZVDu64WX1v9KUfhYC7dnZsf1AJVIvvM5WKnNO
	 7TeEnOLaMW8jChjTSiSZ/2ecv9Dd215mb/teys2SuGea7bxY/2F54qcZqrWJ6V5E+vl4K
	 I4l+Z5LWAM40c0o/1RExTtqp37UaqTsSDGaPzR6lUJb6UGjuJZERo+f7avK2AfyW8h2TJ
	 fD+/LSBbCbtIz37UrY4GmRJY8+8iCeTqHN619DBf9mX1rkVylVqtamX0BUDG7FkzYfXs0
	 C7y5RPKFNcgQs5/3mDk2XusG0NnV5PG7s5Ykmk7hg/+xkUUxgXeNyMaHrWjsvPRNDRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796734226;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BAVF/Y5TDf9OOlnvh7SvbIY+E73E1YhDlyYILo8b5m8=;
	b=UomP330H9Bpr9BXWJDo/pPtFe/SvXkohvaQCWsA+OhTDF1OP/MVc7ynk70b32i6+1r8Z
	 oMpwuDgK+wwKNRSXiCzXAj+YVAWwiOA27RoF+KwlIqjahFXpkcMud1KiFuyTaxfF8k/PE
	 Hp1Cma+o66sfR9CxPa/uh2FAu6kx1Ghn2JIOTIsucPyF2gVi0QLdOypmv9HjEl/o1M4t/
	 fOR9YLrjSsbTULtY/UurczG77HsdjGgPn9/Xwn7RNvDpmqYKxgXCbPBq9EoXka1RKPE+V
	 QsY8GgMd8OrYjv+8ZZMtJDcVhwzuHm2YslFQyR3GUGRJyX/P5Wn6FVL6dNeKm6E1uCQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796734225;
	bh=BAVF/Y5TDf9OOlnvh7SvbIY+E73E1YhDlyYILo8b5m8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pkJy0KmK9Bn0ljUTbKz5MVv8pX63xYaR8nu2Vmu/FYXfkKLJuIqMrFvnAr6nJJYnH
	 jQTbL2EeXkys/TBAxlqSMinw2n/sspYgD20ZZX0AuIrhzMZsIQG3dO2YWMTdsXNuz8
	 dApcqL5rd1olXga0L5EkITFcAiJgzlbwrwBNEPf6fLuONaDGxAX90ZoOZWVCilbEc1
	 61M5+9AG87K80O2m1tFqLXjvddd9L7jhwiH5bWpuD/fA25YpxTZ654YS7J4nfBPuz5
	 yZIYAkF5CTPePpC84nX41T7l8TgpF/hPS7o6FDVzqMyhYglBb1hEKZLN6aLZJFaf6I
	 RLKZjnLI8Q7tQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C572C60679;
	Tue,  8 Dec 2026 12:50:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 99D8E158
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8BC4A405A4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hdkqIMVgFNSe for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:54:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0AA534056B
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=bhargavdas100@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=w10cIqTn
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0AA534056B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:54:31 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 20CE0847DF; Tue,  8 Dec 2026 10:54:30 +0100 (CET)
Received: from mail-dl1-x122a.google.com (mail-dl1-x122a.google.com
 [IPv6:2607:f8b0:4864:20::122a])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id B7659847D6
 for <u-boot@lists.denx.de>; Tue,  8 Dec 2026 10:54:22 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=bhargavdas100@gmail.com
Received: by mail-dl1-x122a.google.com with SMTP id
 a92af1059eb24-1b5d5f9938cso5091618c88.1
 for <u-boot@lists.denx.de>; Tue, 08 Dec 2026 01:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723661; x=1797328461; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BAVF/Y5TDf9OOlnvh7SvbIY+E73E1YhDlyYILo8b5m8=;
 b=w10cIqTn+YZPBIXSmcGDkLt1J6TdOeVGj7pQ4XQKpfUwP77KQXkjOWxA2AnWaYyOR9
 86SN0w70XbdYyah9z81+Y4fJzxIzrC0jxAkx/+ZlMp4IeuddUJwS9UQ980GyCrZ66tk0
 hvT5i4Td+gRWpNrJZ79sH3Z9TFhqta8renrIY1nzCxC6O3eJ/pC373xWKPBgYN81Lz3p
 PAdct5/qzXP+elFnQ3nyohmNBTI25m7GEI/s62r1ViAOAPmSxlykuqxb7WwHhI5B313M
 RyoSJvfcVFPz+LuBTpcIlwYTDeZOTxW5Gitiilz83AeNEmcpG5SjJ4PIXvh5RmIuUrs+
 MP6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723661; x=1797328461;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BAVF/Y5TDf9OOlnvh7SvbIY+E73E1YhDlyYILo8b5m8=;
 b=CCVj6/Kn1AemIC1fadJDymRxv941+myi0jpKTCOcO8wbBGyZCVaSGrlj18jYydOybo
 Xa3Brj6a2DzSoZQIjPh9NnH0f5BTcVkaUNx5derjxlx0r+CpKWY2ycFt9Ym8VeVHTmAS
 ZWr4XEowerIaPj/EHfi4JJtqbGERhR+6yO4QbnyWr9oB0dOafVUJ19vDaE3WdFQKaKdU
 DzPi65/507kcwoC7vS9T6naLqreZPQSMtuUQNxbHhR/omnyOZRhNGhYm2Y3r+HEqPQSP
 zKNYjIBe7vmRW+VuL02z3m+GmRPklRsb79i+chptFELXgrZZDxFfD4Lo20q5bWESsN8A
 VVhg==
X-Gm-Message-State: APuU4Z95ZgLAb1nedMNScjLtf+oxX+L5JcazNHUXlcA3nZb8Ylmz2uN0
 SZVzLo4ig911m5Vwd6/3slEVQk9acrZdd5zLGsr0bvkA7zqLJrJ3sCIwcU85caBv
X-Gm-Gg: AZFdTZfDNJLvgKNss/VupR5kile409qbfa8ib4JFXdxth5wZvypEsIfxA9wSoTf7h3Y
 MhhpWaxEIN+0vSPu4LlQvefoUV3chyqSQ3CuJU3+RlR8DOVBXshl7ODWxCESBuCTcdccUGln0Nz
 JWGDmy3C0KthpAx1vHlM7OYIfI1P5c5xWXW9Wlrm5WNNxMuYjWbbVo81b3b8MNY8FCDZNqia50T
 qFMqQvlqVaI1HlmyhnR+Qz5Ir0QsaNo2iI//kcMZaXqxlqfj1HM317PJSaJfRw7jO9+5rKfotB/
 YksWu2mxwHt9u6312PvbTPRzwmUwc6VCRRFmfsrEe0IV8/eHy0XJb+U+INgwNK2xAE+afpP4+vQ
 EAIvdoD3HkpjNh824lzlJS5u2/oNZfo4jUpqf4ozYs3wrV4wMs/MsO+AZ6gNJkj17EeLbGtCnpl
 qw30/ZHPgTY5NulhiXJmN33zZdOed7zQwt0T36riUyaxDLkShViPBQ1lIh/XK4tSMiQYbGW0bCC
 JiK8HhyBlNTQmuvfW7EepgCLbPRc5gCr9KGkWSlIucKbBcCkoMTSoFCwkQHTL2w8O52aMBcMkVD
 FTWoVV7C9O73t/2y64rgFvJbiR3RNeSxhCEipctJtwzy8lt+fea9OFcyUBFpjGzok0U=
X-Received: by 2002:a05:7023:a83:b0:1b5:d171:ef99 with SMTP id
 a92af1059eb24-1b5d7234270mr13656714c88.27.1796723660900; 
 Tue, 08 Dec 2026 01:54:20 -0800 (PST)
Received: from bhargav-Legion-Y540.. ([49.207.225.166])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646217esm38615854c88.11.2026.12.08.01.54.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:54:20 -0800 (PST)
From: Bhargav Das <bhargavdas100@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, sjg@chromium.org, Bhargav Das <bhargavdas100@gmail.com>
Subject: [PATCH v3 2/5] drivers: reset: Add reset driver for RP2350
Date: Tue,  8 Dec 2026 15:23:49 +0530
Message-ID: <20261208095355.99398-3-bhargavdas100@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208095355.99398-1-bhargavdas100@gmail.com>
References: <20261208095355.99398-1-bhargavdas100@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 08 Dec 2026 12:50:14 +0000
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

Implement a Driver Model (DM), reset driver for the RP2350 MCU.

Signed-off-by: Bhargav Das <bhargavdas100@gmail.com>
---
Changes in v3:
- New patch: add an RP2350 reset controller and DT bindings.

 MAINTAINERS                                   |   5 +
 .../reset/reset-rp2350.txt                    |  29 +++++
 drivers/reset/Kconfig                         |   8 ++
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-rp2350.c                  | 105 ++++++++++++++++++
 include/dt-bindings/reset/rp2350-reset.h      |  19 ++++
 6 files changed, 167 insertions(+)
 create mode 100644 doc/device-tree-bindings/reset/reset-rp2350.txt
 create mode 100644 drivers/reset/reset-rp2350.c
 create mode 100644 include/dt-bindings/reset/rp2350-reset.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 5340e28a06f..55e8effe209 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1573,6 +1573,11 @@ F:	drivers/usb/gadget/f_rockusb.c
 F:	cmd/rockusb.c
 F:	doc/README.rockusb
 
+RP2350 RESET DRIVER
+M:	Bhargav Das <bhargavdas100@gmail.com>
+S:	Maintained
+F:	drivers/reset/reset-rp2350.c
+
 SANDBOX
 M:	Tom Rini <trini@konsulko.com>
 S:	Maintained
diff --git a/doc/device-tree-bindings/reset/reset-rp2350.txt b/doc/device-tree-bindings/reset/reset-rp2350.txt
new file mode 100644
index 00000000000..81338b1924d
--- /dev/null
+++ b/doc/device-tree-bindings/reset/reset-rp2350.txt
@@ -0,0 +1,29 @@
+RP2350 Reset Controller
+
+The RP2350 reset controller controls reset signals for SoC peripherals.
+
+Required properties:
+
+- compatible : should be "raspberrypi,rp2350-resets".
+- reg : Specifies the reset controller register range.
+- #reset-cells : must be <1>. The reset specifier is a reset bit index
+  from 0 to 28.
+
+Reset specifiers are defined in
+<dt-bindings/reset/rp2350-reset.h>.
+
+Example:
+
+#include <dt-bindings/reset/rp2350-reset.h>
+
+rst: reset@40020000 {
+	compatible = "raspberrypi,rp2350-resets";
+	reg = <0x40020000 0x1000>;
+	#reset-cells = <1>;
+};
+
+timer0: timer@400b0000 {
+	compatible = "raspberrypi,rp2350-timer";
+	reg = <0x400b0000 0x1000>;
+	resets = <&rst RP2350_RESET_TIMER0>;
+};
\ No newline at end of file
diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index ad61ebf344a..cd0d19ed89e 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -279,6 +279,14 @@ config RESET_RZG2L_USBPHY_CTRL
 	  RZ/G2L SoC. This is required for USB 2.0 functionality to work on this
 	  SoC.
 
+config RESET_RP2350
+	bool "Enable support for Raspberry Pi RP2350 Reset Controller driver"
+	depends on DM_RESET && RP2350
+	help
+	  This enables the Reset Controller driver support for Raspberry Pi RP2350
+	  MCU. Mainly used to expose assert/deassert methods to other drivers
+	  that require it.
+
 source "drivers/reset/stm32/Kconfig"
 source "drivers/reset/spacemit/Kconfig"
 endmenu
diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
index 959aafe4d70..5a7e75e1ded 100644
--- a/drivers/reset/Makefile
+++ b/drivers/reset/Makefile
@@ -37,6 +37,7 @@ obj-$(CONFIG_RESET_DRA7) += reset-dra7.o
 obj-$(CONFIG_RESET_AT91) += reset-at91.o
 obj-$(CONFIG_$(PHASE_)RESET_JH7110) += reset-jh7110.o
 obj-$(CONFIG_RESET_RZG2L_USBPHY_CTRL) += reset-rzg2l-usbphy-ctrl.o
+obj-$(CONFIG_RESET_RP2350) += reset-rp2350.o
 obj-$(CONFIG_RESET_SPACEMIT_COMMON) += spacemit/
 
 obj-$(CONFIG_ARCH_STM32) += stm32/
diff --git a/drivers/reset/reset-rp2350.c b/drivers/reset/reset-rp2350.c
new file mode 100644
index 00000000000..6f3083fd550
--- /dev/null
+++ b/drivers/reset/reset-rp2350.c
@@ -0,0 +1,105 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Reset controller driver for the Raspberry Pi RP2350
+ *
+ * Copyright (C) 2026 Bhargav Das <bhargavdas100@gmail.com>
+ */
+
+#include <dm.h>
+#include <reset-uclass.h>
+#include <asm/io.h>
+
+#define RP2350_RESETS_RESET		0x00
+#define RP2350_RESETS_WDSEL		0x04
+#define RP2350_RESETS_RESET_DONE	0x08
+
+#define RP2350_RESETS_NR		29	/* 0-28 bits */
+
+/*
+ * Atomic register access
+ * RP2350 (like RP2040) provides atomic set/clear/xor aliases
+ * for all peripheral registers via address offsets
+ */
+#define RP2350_ATOMIC_XOR_OFFSET	0x1000
+#define RP2350_ATOMIC_SET_OFFSET	0x2000
+#define RP2350_ATOMIC_CLR_OFFSET	0x3000
+
+struct rp2350_reset_priv {
+	void __iomem *base;
+};
+
+static int rp2350_reset_request(struct reset_ctl *reset_ctl)
+{
+	if (reset_ctl->id >= RP2350_RESETS_NR)
+		return -EINVAL;
+
+	return 0;
+}
+
+static int rp2350_reset_assert(struct reset_ctl *reset_ctl)
+{
+	struct rp2350_reset_priv *priv = dev_get_priv(reset_ctl->dev);
+
+	writel(BIT(reset_ctl->id),
+	       priv->base + RP2350_RESETS_RESET + RP2350_ATOMIC_SET_OFFSET);
+	return 0;
+}
+
+static int rp2350_reset_deassert(struct reset_ctl *reset_ctl)
+{
+	struct rp2350_reset_priv *priv = dev_get_priv(reset_ctl->dev);
+	int wait_loops = 1000000U;
+
+	writel(BIT(reset_ctl->id),
+	       priv->base + RP2350_RESETS_RESET + RP2350_ATOMIC_CLR_OFFSET);
+
+	while (wait_loops--) {
+		if (readl(priv->base + RP2350_RESETS_RESET_DONE) & BIT(reset_ctl->id))
+			return 0;
+	}
+
+	return -ETIMEDOUT;
+}
+
+static int rp2350_reset_status(struct reset_ctl *reset_ctl)
+{
+	struct rp2350_reset_priv *priv = dev_get_priv(reset_ctl->dev);
+
+	if (readl(priv->base + RP2350_RESETS_RESET_DONE) & BIT(reset_ctl->id))
+		return 0; /* Deasserted */
+	else
+		return 1; /* Asserted */
+}
+
+static int rp2350_reset_probe(struct udevice *dev)
+{
+	struct rp2350_reset_priv *priv = dev_get_priv(dev);
+
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	return 0;
+}
+
+static const struct reset_ops rp2350_reset_ops = {
+	.request = rp2350_reset_request,
+	.rst_assert = rp2350_reset_assert,
+	.rst_deassert = rp2350_reset_deassert,
+	.rst_status = rp2350_reset_status,
+};
+
+static const struct udevice_id rp2350_reset_ids[] = {
+	{ .compatible = "raspberrypi,rp2350-resets" },
+	{}
+};
+
+U_BOOT_DRIVER(rp2350_reset) = {
+	.name	= "rp2350_reset",
+	.id	= UCLASS_RESET,
+	.of_match = of_match_ptr(rp2350_reset_ids),
+	.probe = rp2350_reset_probe,
+	.priv_auto = sizeof(struct rp2350_reset_priv),
+	.ops	= &rp2350_reset_ops,
+	.flags	= DM_FLAG_PRE_RELOC,
+};
diff --git a/include/dt-bindings/reset/rp2350-reset.h b/include/dt-bindings/reset/rp2350-reset.h
new file mode 100644
index 00000000000..bc7a81414df
--- /dev/null
+++ b/include/dt-bindings/reset/rp2350-reset.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (C) 2026 Bhargav Das <bhargavdas100@gmail.com>
+ */
+
+#ifndef __DT_BINDINGS_RESET_RP2350_H
+#define __DT_BINDINGS_RESET_RP2350_H
+
+#define RP2350_RESET_IO_BANK0	6
+#define RP2350_RESET_PADS_BANK0	9
+#define RP2350_RESET_PLL_SYS	14
+#define RP2350_RESET_PLL_USB	15
+#define RP2350_RESET_TIMER0	23
+#define RP2350_RESET_TIMER1	24
+#define RP2350_RESET_UART0	26
+#define RP2350_RESET_UART1	27
+
+#endif /* __DT_BINDINGS_RESET_RP2350_H */
+
-- 
2.43.0

