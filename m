Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3AB606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FTszNLe9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHEaOhqN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6916C40CF8;
	Thu, 10 Dec 2026 22:37:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z-1Mn3d7HQZh; Thu, 10 Dec 2026 22:37:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3643040C8E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942230;
	b=shq4dMv4kZjs41smpk8RRqfA6hWG3QwWRLjj0X6QmPkdY5H16KndN7k2uk37d+H+F9lJ
	 3le49w5Jz+AbL6ad5A/jhriV3T6WKmpCv5DYUz+gvo6EMjiNdPTK4LF3dZP0iEqYB+5+L
	 2E4gjwulLmd+inH5kllnFzkAwZCwhbkvKfuZfseLfvijswdQLmTahTGUb+vXnakbL/eRe
	 9GjCqGP3mchbtP1RJsSRXERhaBuVO6nyCD1xF+kXZ3bva2kT2I+950iBw924d+i8EQmSI
	 pp2xMGJ3PYurFLfwncRVSYy+Gj719KUMVpArApeylVznwiHQh0aXEslcWsk+WAScVfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942230;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=hrUKJtDHc0XJPPkJBazq7rCzuXyzOMTbUGMB6dTEepA=;
	b=K4mw26q+0nde772B7zPWZF95mTl4f3oX5Nr56UoeUy//HxqANSAuedn9sxurWKYNMgKP
	 TUGZn8H2uLMhJotHObr0duucRHEXuYyPsDuyGE0SPef2FBM6jlNwidnl+SpbuSZd/cMNI
	 pw9SMJTYPXu0MV/kMPuCM9PobDR4t2viT1cCBHAwYUcezGDCWu/CUrjnETT6E12pkHNH2
	 v42sf31tiTNYv71o73QBfZ9dC7eIVfDMGpVwKW5w86NOcyEbWaYgrczfC90rrEoyDsFzf
	 juNKqLDAelb8Hkz53cUuu6jNRyPktLrzZlQVY/GIW9P8H6hKhyS+Nkh/Cd4r3+yQHlA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796942230;
	bh=hrUKJtDHc0XJPPkJBazq7rCzuXyzOMTbUGMB6dTEepA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FTszNLe9SDOsmiRPmLbEm7jkOZ+T6SbN7/mRfx4dDMV9A1mz8M5PvIf9sglS+JgYs
	 YFD2bw/BHGg4m/slezUmv18ijvT6RODw6bqdRWXQ7AF3JdI+GAldGRZ8FVMVMMGOYW
	 UOy9TziYiGX1CnQSWxi2mSIFi1PRpyAprmmpPuTh9xnA6njjrMJT2b/aQM+m7XozxQ
	 KoGcV5FqChfl3yO2kd1g15w6GL32/lebd8J9TSzv7zxQHQLVnI3ffvxLt5S0B00Q3q
	 Wj+/KtnhHmPZCdVWpDjsAj69qz4E+qqv6FQJEh1aTIW0i9N1KtAJ0DmbNHgh/GsbZC
	 S/t90NIQklxAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3643040C8E;
	Thu, 10 Dec 2026 22:37:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 35171D3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:37:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1A55B60B5E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:37:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PagRfltsTCzL for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:37:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1C5CF60AE4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WHEaOhqN
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1C5CF60AE4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:37:00 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-4cde21f3efcso108916fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942220; x=1797547020;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hrUKJtDHc0XJPPkJBazq7rCzuXyzOMTbUGMB6dTEepA=;
 b=WHEaOhqNew10utR5RChednTQJZRLwA5W0CMFaN2kLKNSiyimlc5NsEMe1LlG7Ftpzg
 KP81Mb9p8o+WHlPPnU07H2gv2sK6xlpG1Bi/lQrrsjDbTvPuYq3Hf6fJTOu1c3jNQYZ3
 +X0cOecPco+bl0MZ2Y2U6kNqX0OY5ltO5X761g6H2ZDfZ3neItRGUQgo5wda6F/0C/Lp
 P8Z7pB266oZJPWxvCCSrdiApRA82XLfMs0W7GafXiNOF8OXOXkIK25fS3pV+1lzisv5m
 E0bvKw9UKs8qz96BnsdPXnys6qIGf3gBFUhR6VNRxRbAKWJbfabwvmWc6gEd2rhYUPGR
 tByQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942220; x=1797547020;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hrUKJtDHc0XJPPkJBazq7rCzuXyzOMTbUGMB6dTEepA=;
 b=u5GGRfpSBw/dSBFCU8BS79d1iYyZSykDQAaydEHrRPJjIgbxU6TYEyGlaPArXTvkFI
 XY2HI0Fp/pUzoNnQkQyOebB4tQizVN5QYqMuApsyWi35hZ68KNw+NuBLzK4H5WZanr4Q
 JyKmpK+yLnZhsVR2/Q88NEZ3d4MqgU9eVDSheJxxgX1Y3JAjoSGjMrs4wcjcCgiHQoJa
 gOKkpivgOKp+CKqtBSaD3Uw6sHkgcurrmPuu6I6pkp7GqsjTTlzO5am9BumxvFhbHlKt
 sKBrRZ6zEjutC0J4zvq+VwYU4gch57BFq7Yl5ZWB0XBmO2AlZ5/Vxaj+o7KoTuHrUthZ
 60iw==
X-Gm-Message-State: AB4q+uEkDcu0ekdnL7Fb2NfhT6YiROzXThRlj4+f4SoSOmAzW9/GFRJQ
 NIYrEfkkxW5PkJ3t1ufhLtCHWXFh8XERSWRd4AhL4rdlIffe1n9Ong6b
X-Gm-Gg: AZFdTZfvhbM4rC/jcI0pGQM2cJI7mlgSlt3Iti8RbYfECXZX9BZ5KnyzclA7YS7QaJ6
 bhs8OZf4yUehs3GDzWmL897yVQ69S9R829KUKNvS1cBLAjF/8qBLyXpe0s3c1HQ7bZbyG0sIX4m
 oe7QIgnHIK3VIMixwtye6EEBftbHd0OinadVPqZa9TRhitxETNEVaBd2QdK7CNKjCsR8fYvn4yd
 NlcoRABb+JJ4S1iEqOgf65ERgiofW0AfWFq5UNx7KNZcT1XjTfRsArRmK3AwzbhCaWfn66UwP8y
 G1itn6rSvVj6JwYJp3q1TUF6DPKTM7imGpFn4wXT2tm11IK+qXwjNsSfKhdU8I/SSZZ7CSo8oKx
 1zaFdpkJlHeapgpoua3uHJbF9ip3yiPJrI15lK8t5Jyi8dTWhbAiXxHrrw3KcLJN0joQG2UFvMg
 IZeYzA6p10/xoHdqzSpYJzeL0WZR3xGC4xMpwt3MZE7soyDW3NzkoxC6GDKq0iPPnBnQN6NaoHT
 8ogxJoJIf3dhVHcvFejX+2NvSdKe91uxgIwhR6WzjB4BPSUfnRaZ3N0NJm3uoxFP/qgwPA/y3qF
 6o5RKGcDLaUEchfL/vdLwDzB6z0tAoQk6tEdYgiB16WqTiPRDU+bYwJrC6H1DbcCN/BeNvb9Wvv
 kP2PzTxce9O90w9Vxg0kBYNGCyjHlHWgSsrUcPOh9vf2h8gDiIATbLx03IuqYpggR4ZnuCoHZXN
 7IJV5TDc5QCVENhUdXynq4a7dSgZaSe6nzs17imcx3bUaSqQfMkG+MQ5dUDydWauHqFC7mzJX65
 wEb
X-Received: by 2002:a05:6870:8186:b0:4b6:886b:cbe9 with SMTP id
 586e51a60fabf-4fac483f7e8mr612387fac.46.1796942219853; 
 Thu, 10 Dec 2026 14:36:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm361260fac.15.2026.12.10.14.36.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:36:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 15:35:07 -0700
Subject: [PATCH v2 8/9] misc: add X-Powers AC200 register provider
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-xpowers-acx00-ephy-mainline-v1-v2-8-8a9d94a39df9@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AC200 companion IC exposes a paged, big-endian 16-bit I2C register
interface shared by its functions. Its Ethernet PHY is described
independently on MDIO and accesses the control registers through a
phandle to this provider.

Enable the required input clock, retain the vendor startup delay, and
deassert the chip reset without resetting unrelated functions. Provide
typed register accessors and report clock and I2C failures to consumers.
Select the page on every access so direct I2C commands cannot invalidate
a software page cache.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 MAINTAINERS                  |   6 ++
 drivers/misc/Kconfig         |   9 +++
 drivers/misc/Makefile        |   1 +
 drivers/misc/xpowers-ac200.c | 148 +++++++++++++++++++++++++++++++++++++++++++
 include/xpowers-ac200.h      |  34 ++++++++++
 5 files changed, 198 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ec7c703fe74..69c29dfa273 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1920,6 +1920,12 @@ F:	include/xen.h
 F:	lib/sscanf.c
 F:	test/lib/sscanf.c
 
+X-POWERS AC200
+M:	James Hilliard <james.hilliard1@gmail.com>
+S:	Maintained
+F:	drivers/misc/xpowers-ac200.c
+F:	include/xpowers-ac200.h
+
 XTENSA
 M:	Max Filippov <jcmvbkbc@gmail.com>
 S:	Maintained
diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
index 06eb8d06b15..ca0e8345c5a 100644
--- a/drivers/misc/Kconfig
+++ b/drivers/misc/Kconfig
@@ -752,6 +752,15 @@ config SL28CPLD
 	  the base driver which provides common access methods for the
 	  sub-drivers.
 
+config XPOWERS_AC200
+	bool "X-Powers AC200 register provider"
+	depends on DM_I2C && CLK
+	depends on MISC
+	help
+	  Enable the I2C register provider for the X-Powers AC200 mixed-signal
+	  companion IC. Function drivers use the exported accessors to reach
+	  the AC200 paged register map.
+
 config SPL_SOCFPGA_DT_REG
 	bool "Enable register setting from device tree in SPL"
 	depends on SPL
diff --git a/drivers/misc/Makefile b/drivers/misc/Makefile
index 2496c83a250..111201403b0 100644
--- a/drivers/misc/Makefile
+++ b/drivers/misc/Makefile
@@ -88,6 +88,7 @@ obj-$(CONFIG_$(PHASE_)TURRIS_OMNIA_MCU) += turris_omnia_mcu.o
 obj-$(CONFIG_TWL4030_LED) += twl4030_led.o
 obj-$(CONFIG_VEXPRESS_CONFIG) += vexpress_config.o
 obj-$(CONFIG_WINBOND_W83627) += winbond_w83627.o
+obj-$(CONFIG_XPOWERS_AC200) += xpowers-ac200.o
 obj-$(CONFIG_JZ4780_EFUSE) += jz4780_efuse.o
 obj-$(CONFIG_MICROCHIP_FLEXCOM) += microchip_flexcom.o
 obj-$(CONFIG_MPFS_SYSCONTROLLER) += mpfs_syscontroller.o
diff --git a/drivers/misc/xpowers-ac200.c b/drivers/misc/xpowers-ac200.c
new file mode 100644
index 00000000000..cfcc5ba4958
--- /dev/null
+++ b/drivers/misc/xpowers-ac200.c
@@ -0,0 +1,148 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * X-Powers AC200 I2C register provider
+ *
+ * Copyright (C) 2019 Jernej Skrabec <jernej.skrabec@gmail.com>
+ * Copyright (C) 2026 James Hilliard <james.hilliard1@gmail.com>
+ */
+
+#include <clk.h>
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <i2c.h>
+#include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <asm/unaligned.h>
+#include <xpowers-ac200.h>
+
+#define AC200_SYS_CONTROL_REG			0x0002
+#define AC200_SYS_CONTROL_CHIP_RESET_DEASSERT	BIT(0)
+
+#define AC200_TWI_REG_ADDR_H			0xfe
+#define AC200_MAX_REG				0xa1f2
+
+struct ac200_priv {
+	struct clk clk;
+};
+
+static int ac200_select_page(struct udevice *dev, unsigned int page)
+{
+	u8 buf[2];
+
+	/* Select explicitly: an I2C command can also change the hardware page. */
+	put_unaligned_be16(page, buf);
+	return dm_i2c_write(dev, AC200_TWI_REG_ADDR_H, buf, sizeof(buf));
+}
+
+int ac200_read(struct udevice *dev, unsigned int reg, u16 *value)
+{
+	u8 buf[2];
+	int ret;
+
+	if (!value || reg > AC200_MAX_REG || reg & 1)
+		return -EINVAL;
+
+	ret = ac200_select_page(dev, reg >> 8);
+	if (ret)
+		return ret;
+
+	ret = dm_i2c_read(dev, reg & 0xff, buf, sizeof(buf));
+	if (ret)
+		return ret;
+
+	*value = get_unaligned_be16(buf);
+
+	return 0;
+}
+
+int ac200_write(struct udevice *dev, unsigned int reg, u16 value)
+{
+	u8 buf[2];
+	int ret;
+
+	if (reg > AC200_MAX_REG || reg & 1)
+		return -EINVAL;
+
+	ret = ac200_select_page(dev, reg >> 8);
+	if (ret)
+		return ret;
+
+	put_unaligned_be16(value, buf);
+
+	return dm_i2c_write(dev, reg & 0xff, buf, sizeof(buf));
+}
+
+int ac200_update_bits(struct udevice *dev, unsigned int reg, u16 mask,
+		      u16 value)
+{
+	u16 old;
+	int ret;
+
+	ret = ac200_read(dev, reg, &old);
+	if (ret)
+		return ret;
+
+	value = (old & ~mask) | (value & mask);
+	return old == value ? 0 : ac200_write(dev, reg, value);
+}
+
+ulong ac200_get_clock_rate(struct udevice *dev)
+{
+	struct ac200_priv *priv = dev_get_priv(dev);
+
+	return clk_get_rate(&priv->clk);
+}
+
+static int ac200_probe(struct udevice *dev)
+{
+	struct ac200_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	ret = clk_get_by_index(dev, 0, &priv->clk);
+	if (ret)
+		return ret;
+	ret = clk_enable(&priv->clk);
+	if (ret)
+		return ret;
+
+	/*
+	 * No minimum delay is documented. Match the vendor driver's delay
+	 * before its first register access after the input clock is enabled.
+	 */
+	mdelay(40);
+
+	/* Release reset without resetting other functions of the companion IC. */
+	ret = ac200_update_bits(dev, AC200_SYS_CONTROL_REG,
+				AC200_SYS_CONTROL_CHIP_RESET_DEASSERT,
+				AC200_SYS_CONTROL_CHIP_RESET_DEASSERT);
+	if (ret)
+		goto err_disable_clk;
+
+	return 0;
+
+err_disable_clk:
+	clk_disable(&priv->clk);
+
+	return ret;
+}
+
+static int ac200_remove(struct udevice *dev)
+{
+	struct ac200_priv *priv = dev_get_priv(dev);
+
+	return clk_disable(&priv->clk);
+}
+
+static const struct udevice_id ac200_ids[] = {
+	{ .compatible = "x-powers,ac200" },
+	{ }
+};
+
+U_BOOT_DRIVER(xpowers_ac200) = {
+	.name = "xpowers_ac200",
+	.id = UCLASS_MISC,
+	.of_match = ac200_ids,
+	.probe = ac200_probe,
+	.remove = ac200_remove,
+	.priv_auto = sizeof(struct ac200_priv),
+};
diff --git a/include/xpowers-ac200.h b/include/xpowers-ac200.h
new file mode 100644
index 00000000000..6aa4bde6f59
--- /dev/null
+++ b/include/xpowers-ac200.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+#ifndef __XPOWERS_AC200_H
+#define __XPOWERS_AC200_H
+
+#include <linux/errno.h>
+#include <linux/kconfig.h>
+#include <linux/types.h>
+
+struct udevice;
+
+#if IS_ENABLED(CONFIG_XPOWERS_AC200)
+int ac200_read(struct udevice *dev, unsigned int reg, u16 *value);
+int ac200_write(struct udevice *dev, unsigned int reg, u16 value);
+int ac200_update_bits(struct udevice *dev, unsigned int reg, u16 mask,
+		      u16 value);
+ulong ac200_get_clock_rate(struct udevice *dev);
+#else
+static inline int ac200_read(struct udevice *dev, unsigned int reg, u16 *value)
+{
+	return -ENOSYS;
+}
+
+static inline int ac200_write(struct udevice *dev, unsigned int reg, u16 value)
+{
+	return -ENOSYS;
+}
+
+static inline ulong ac200_get_clock_rate(struct udevice *dev)
+{
+	return -ENOSYS;
+}
+#endif
+
+#endif

-- 
2.53.0

