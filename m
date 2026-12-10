Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E62606A684
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uUGvw7cT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPrYJepq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F20A80AED;
	Thu, 10 Dec 2026 22:37:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UTBWwaYKAzdo; Thu, 10 Dec 2026 22:37:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9A47380AF1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942228;
	b=ItlajNKeeC67kv2pvWdHAmH7BKLEYoidJTSujplguGyOU3dmeKy+oLzvp+wCiXfjU69h
	 +DLf4/ucS6FWvTvdGwPrY5DjZ292ovcFNb8jRSFyg22HDSyVISChKMJX4y20SoJhmS4SU
	 t8xO9UCjiWVv6+jp9nosLbrPWWwukTexYEPtGYLkMYIZ+DGe2Y52ixAwtuYmaMbwa6azj
	 4WwExMSWj9R9hQUNHlL9XjlwWISe97iR1JbTtDjvC3X/7AEHRDQ3+BdnyMzyyiAFY0U8S
	 WlmkoL3uXGgasLGanCJdB5hN3sLUzNF99kAWDBpC2nwjHIJ0YBubn9xHIQrraSNsi3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=w7g4fEQgGO5yubYXvNI3c454RpkDX1GvYm4+lpxODaw=;
	b=IN3XuwWFqb8at5CuNpqeEdR2W8E17u/l2emYewLAP94U5zMVnfU+ynY/JG89di68ftlQ
	 PgDvmuOyKmnN2uArkvlS2RLqFLrhr/dM5njYiZEiF9tbBSMTtF3FWyv46sJXax7BnOCLO
	 jRCclIjC0VuA55aMN6IzU/SavCAEDWjBPctlngUKC7z3CnyuUg6KMOpJi9xpiRX9sn1HU
	 /5Utu+Wm+BhKuf+3TId2PkGBq31KrpQ4glxP+liq9ybmbyZWKFcHOD/gzKX+luFedNiCo
	 IJJYtxK2ytJjIh977yZBrCdcWC2N9vXbN2RN21uOW6tATGSdWPRWzRaVnqqC6vctrmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942228;
	bh=w7g4fEQgGO5yubYXvNI3c454RpkDX1GvYm4+lpxODaw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uUGvw7cT4759EQNN6RBh3QCn/mYWBO9Lwp6o0T4p6zOK5lBbc/goDsdE9iETp+Xhj
	 81zk6Xb2Ysv1bjOdsGqfc4Jrud49fmxSXxEh0JgwqBLONSKq895/Q5OUzvS/KO/055
	 N7sSCAdayZ6H+YG2b7eHI6pElhBpAQhGfvlHmXeegOTfa9nGr2l2brZ4gjmkNqv6+i
	 fr9RX/Boa9XU2xzofrnkDumPyjrLZBI4Nw9ZbQOkbsFLpVi+eC8vwtCWI03OO6+pay
	 Vk4tKJ0GnliVUb2FfCyhef5wQg539Gdpedh4R9YCoFmQ83v638A2KC4tRtIruXQ2mU
	 n5vN4LerLAWCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9A47380AF1;
	Thu, 10 Dec 2026 22:37:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A952ED3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:37:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8CF0260B5E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:37:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LXjAVxhRN-bS for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:36:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A920760AE4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oPrYJepq
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A920760AE4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:36:59 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-490d838b425so99777fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942218; x=1797547018;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w7g4fEQgGO5yubYXvNI3c454RpkDX1GvYm4+lpxODaw=;
 b=oPrYJepqWKfuSxkAsFiO6Vf+wGds9g0QqWUEO/PfKlNCYKMV7rQjg65AJgCxDPYy1c
 9T+UE2Ifm86She6bf0PfgLOG8JwqRXGahLpWJJMzH6DAziLR8GvZ6hpUa4GwQehK5Q1k
 xT58Z1Gi2Qz3WSYQr7IAHK/QzujF17YIJaZIC81itK8qOP/6mdIJV3nnZ1fnWXYJIbHP
 57qSM6VIZqAY2/KQn/eyRDn4XhhdMK9wUKDPo9Qt8OJC1Qb0GIceCKI2mVQY9FfzHEh6
 I1Mrxyi1rwU6unw9gzdxUUENkMh821hcufnNRlhtiHFXGab4+ijZRGvcOksDHTeWhqs4
 cBpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942218; x=1797547018;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w7g4fEQgGO5yubYXvNI3c454RpkDX1GvYm4+lpxODaw=;
 b=Nn9/50fBhgQYHuNBlThsyA2VTmVPT9ZRnvvMHWmyF9/qPEBKUId0UTFcTx3JNG3R9S
 Rp1F4+6+HcofEje0k9c4Tc0vmiYIkB4595cZbKll2P6crKntZCep9OZN1B4XnyEb0mIl
 J8F2t3o4bpqCqOLGPp5hoNatMmCorptcxfyw43U77/Otqg8b64hpTnKBKGEL1zSRM45d
 X4VefdyOi6HWZqo1R29J5xMybk1787ozxbCcDfh2EOxSasQWO46lJAO4vexPiw+PXPiz
 O02f98GNVdSDUNzL5IftiCrzk+IyYanVc0MTJwVqIUsZUqNIrjD1asuI2n72Zjz28rrG
 r4Rg==
X-Gm-Message-State: APuU4Z/xqZrTq7Cg9Ifzi2vyZEvtBZUvYhS6kiFUZvsphRlGSHwGBFYv
 wZ2HkT611JBPKnxBg2ZuiSuGvrCh8926F29CPfvXwpptqa52H4wjqsxD
X-Gm-Gg: AZFdTZehfQlQlb1PNsmF0i+2ZtiX5bp+/cSI8bMf6qQKquRTeCVRP4dkgI+yzaKCZQ8
 w+ZjEf/MfqPl2kVl/vtnQHau57YtaQegVrweu+efRm5DGnxe23Kk6i5yCcWq5uAvDsdOveu5W1E
 Os42Z9lvwouaGdd3TqxsrBPheMx5ob/FYWAisLSTrxS+EzRF9e1V8ukYdvJaZDk3JOaSOwQ3GLU
 NJcqd0ebcwF8u74FK75Tkqu9wWIdL5yZGq+ihFhP64INPjM0s6ffwUyRF9jm5mswCHniraqqPrK
 jKc5aoFWAvBg9Ycv5lxuUXjJ4g/WLL5JtyPYcjprD8EIlNRGm2FwiBNq3i7XXoEjcxqlj0y701y
 7YiUgOX0FEqynoKkB1zW1oC4RkStpw7Agi9maxjJWILW7jek3SDLC2xSbrkuYrSG2RqgXkchcLc
 N8LuigelZnGeZKjwjmN6sklMCFHz2+dOOQZVCDKn9Ooj7rYZ45eu7PnbBDegymB6WE+fHnwnETB
 qhEGSSwsaf5dS6Pk4d/a5qibGF6Q84bTR9wUop6kvfoVQx1GNxWiD6eaIBt0iVffif+Lu21Fq2V
 gPttwJKhQeuNInltgvk0PuLiEP+oEaVug1lJl7s3DrujyRAtidMI8yKzUCv4tBK+uQz56+ZuFkX
 WGc6em/mNnk+pJ/5pTzcuqtBr1f2BsmuldoRCD1U10tTQKPyHJOkavFKXIDvpz6rU0EZ/mCt6ru
 QlDGoRUTTJZWNY7HNVZSmsUjvgaqMAEU0SC41y5DNmE1BtZcGXUCTor1/hl5k7rcOnGDtpylWfu
 ytc
X-Received: by 2002:a05:6870:888f:b0:49e:7629:fb06 with SMTP id
 586e51a60fabf-4fac5741cebmr563161fac.58.1796942218221; 
 Thu, 10 Dec 2026 14:36:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:06 -0700
Subject: [PATCH v2 7/9] misc: add Allwinner SID NVMEM provider
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-7-8a9d94a39df9@gmail.com>
References: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
In-Reply-To: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-0-8a9d94a39df9@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Pranav Tilak <pranav.vinaytilak@amd.com>, 
 Sean Anderson <seanga2@gmail.com>, Andre Przywara <andre.przywara@arm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Simon Glass <sjg@chromium.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Loureiro?= <joaofl@gmail.com>, 
 Anshul Dalal <anshuld@ti.com>, kongchen <3305708832@qq.com>, 
 Chris Chen <chris-qj.chen@mediatek.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 "Lucien.Jheng" <lucienzx159@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Daniel Golle <daniel@makrotopia.org>, Peter Robinson <pbrobinson@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Lukas Schmid <lukas.schmid@netcube.li>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Heiko Schocher <hs@nabladev.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

Linux device trees describe calibration and configuration values as
cells in the Allwinner Security ID block. U-Boot has an NVMEM consumer
API but no provider for the direct-read SID variants.

Add a read-only misc driver for the A10, A20, A83T, D1, A64, H5
and H6 register layouts so firmware consumers can use those standard
nvmem-cells descriptions.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS              |   1 +
 drivers/misc/Kconfig     |  10 ++++
 drivers/misc/Makefile    |   1 +
 drivers/misc/sunxi_sid.c | 118 +++++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 130 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0e099ab379b..ec7c703fe74 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -700,6 +700,7 @@ F:	arch/arm/include/asm/arch-sunxi/
 F:	arch/arm/mach-sunxi/
 F:	board/sunxi/
 F:	drivers/clk/sunxi/
+F:	drivers/misc/sunxi_sid.c
 F:	drivers/phy/allwinner/
 F:	drivers/pinctrl/sunxi/
 F:	drivers/video/sunxi/
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index 05e67c8d566..06eb8d06b15 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -51,6 +51,16 @@ config NVMEM
 	  up hardware configuration data such as MAC addresses and calibration
 	  settings.
 
+config SUNXI_SID
+	bool "Allwinner Security ID NVMEM support"
+	depends on ARCH_SUNXI
+	depends on MISC
+	select NVMEM
+	help
+	  Enable read-only access to the Security ID efuse area found in
+	  Allwinner SoCs. This allows consumers to use the standard nvmem-cells
+	  properties from Linux-compatible device trees.
+
 config SPL_NVMEM
 	bool "NVMEM support in SPL"
 	help
diff --git a/drivers/misc/Makefile b/drivers/misc/Makefile
index e68bbe34ab1..2496c83a250 100644
--- a/drivers/misc/Makefile
+++ b/drivers/misc/Makefile
@@ -79,6 +79,7 @@ obj-$(CONFIG_SMSC_LPC47M) += smsc_lpc47m.o
 obj-$(CONFIG_SMSC_SIO1007) += smsc_sio1007.o
 obj-$(CONFIG_STM32MP_FUSE) += stm32mp_fuse.o
 obj-$(CONFIG_STM32_RCC) += stm32_rcc.o
+obj-$(CONFIG_SUNXI_SID) += sunxi_sid.o
 obj-$(CONFIG_SYS_DPAA_QBMAN) += fsl_portals.o
 obj-$(CONFIG_TEGRA186_BPMP) += tegra186_bpmp.o
 obj-$(CONFIG_TEGRA_CAR) += tegra_car.o
diff --git a/drivers/misc/sunxi_sid.c b/drivers/misc/sunxi_sid.c
new file mode 100644
index 00000000000..86a1379d07e
--- /dev/null
+++ b/drivers/misc/sunxi_sid.c
@@ -0,0 +1,118 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Allwinner Security ID NVMEM provider
+ *
+ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
+ */
+
+#include <dm.h>
+#include <dm/read.h>
+#include <misc.h>
+#include <asm/io.h>
+
+struct sunxi_sid_data {
+	unsigned int value_offset;
+	unsigned int size;
+};
+
+struct sunxi_sid_priv {
+	const struct sunxi_sid_data *data;
+	u8 __iomem *base;
+};
+
+static int sunxi_sid_read(struct udevice *dev, int offset, void *buf, int size)
+{
+	struct sunxi_sid_priv *priv = dev_get_priv(dev);
+	u8 *out = buf;
+	int i;
+
+	if (offset < 0 || !buf || size < 0 || offset > priv->data->size ||
+	    size > priv->data->size - offset)
+		return -EINVAL;
+
+	for (i = 0; i < size; i++) {
+		unsigned int byte_offset = offset + i;
+		u32 value;
+
+		value = readl(priv->base + priv->data->value_offset +
+			      (byte_offset & ~3));
+		out[i] = value >> (8 * (byte_offset & 3));
+	}
+
+	return size;
+}
+
+static int sunxi_sid_probe(struct udevice *dev)
+{
+	struct sunxi_sid_priv *priv = dev_get_priv(dev);
+
+	priv->data = (const void *)dev_get_driver_data(dev);
+	priv->base = dev_read_addr_ptr(dev);
+	if (!priv->base)
+		return -EINVAL;
+
+	return 0;
+}
+
+static const struct misc_ops sunxi_sid_ops = {
+	.read = sunxi_sid_read,
+};
+
+static const struct sunxi_sid_data sun4i_a10_sid_data = {
+	.size = 0x10,
+};
+
+static const struct sunxi_sid_data sun7i_a20_sid_data = {
+	.size = 0x200,
+};
+
+static const struct sunxi_sid_data sun50i_a64_sid_data = {
+	.value_offset = 0x200,
+	.size = 0x100,
+};
+
+static const struct sunxi_sid_data sun50i_h6_sid_data = {
+	.value_offset = 0x200,
+	.size = 0x200,
+};
+
+static const struct udevice_id sunxi_sid_ids[] = {
+	{
+		.compatible = "allwinner,sun4i-a10-sid",
+		.data = (ulong)&sun4i_a10_sid_data,
+	},
+	{
+		.compatible = "allwinner,sun7i-a20-sid",
+		.data = (ulong)&sun7i_a20_sid_data,
+	},
+	{
+		.compatible = "allwinner,sun8i-a83t-sid",
+		.data = (ulong)&sun50i_a64_sid_data,
+	},
+	{
+		.compatible = "allwinner,sun20i-d1-sid",
+		.data = (ulong)&sun50i_a64_sid_data,
+	},
+	{
+		.compatible = "allwinner,sun50i-a64-sid",
+		.data = (ulong)&sun50i_a64_sid_data,
+	},
+	{
+		.compatible = "allwinner,sun50i-h5-sid",
+		.data = (ulong)&sun50i_a64_sid_data,
+	},
+	{
+		.compatible = "allwinner,sun50i-h6-sid",
+		.data = (ulong)&sun50i_h6_sid_data,
+	},
+	{ }
+};
+
+U_BOOT_DRIVER(sunxi_sid) = {
+	.name = "sunxi_sid",
+	.id = UCLASS_MISC,
+	.of_match = sunxi_sid_ids,
+	.probe = sunxi_sid_probe,
+	.ops = &sunxi_sid_ops,
+	.priv_auto = sizeof(struct sunxi_sid_priv),
+};

-- 
2.53.0

