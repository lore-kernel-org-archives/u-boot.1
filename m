Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B238C606A683
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 10:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NGMYSrHP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Up++mWhw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88B1F60A77;
	Sat,  5 Dec 2026 10:06:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gevoptptdRet; Sat,  5 Dec 2026 10:06:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E53AD608F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796465198;
	b=N3DQVNrL6zYUC1LJVPw6bqUsVBhfAA11pdPrj7UO5yBEpag1lw5hsnPe+zDlmaLY95gg
	 mI5984BvPhxtpo0tqxjP7PZFzj8+dfk3TfClS3Fcr/HGCtN6dTc9o8DJR9wZXLagO720K
	 XY1gFk73dt0qDhYIUKhWC1FyP4Yng46/kyPQ62joBp0hb8dtuz5mdW9hRZlzktX5J3mdV
	 TrzzHpn4upAxmivjoHOZV5jZ7pdHskLzO7nd1ewvMVKF73bXO6C6I1EUN0qjvh8zz7UyB
	 fW8f+TxTRwUXN6UvZh+HQJ1GnTlcx1u7/8C+iskx2sB4Jyp2Dy43k7y/datzo1FC68A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796465198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=spLJjIO0vP0/UK3b4ZXF6q+qRbaloEAFox5VH6KbAxI=;
	b=X+a72usA3HVVIW/BTuuu5S9OnWNVSRF3cSkUpMrz2MeMAiT5tTWPiLo3Y0POTtlU+TUy
	 6MiJoU2YTVhDmy+PxeaNGitLxzvpxGTFuDB9SGMg/6vQpkB8jmHExXJGzg/KZtUotxEPS
	 7hBTMiXDixNhT5h3Xwrh456SRO39blX5wTFuyQK+Wmc/vJfNgsjX3HrLn0ZFgi4E8Tj/L
	 bgo1WDwD70P64RcT1WfViLyNEsjOQyDY+R+Qi79PuKzhxdQzcyivGAwzB7wKzHSNo46IY
	 GEocjX9O+DoJ+xzBVDa4N0GNQ22EcanT27atI/bpltZKSTZG6G5XJotVYrTWPytXr1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796465198;
	bh=spLJjIO0vP0/UK3b4ZXF6q+qRbaloEAFox5VH6KbAxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NGMYSrHPtbIlMfXKraN4AgsCDSPoDFVMJXW074BrfMXFC6L5Cou/iO2aaPq3/dBWj
	 MXMGE2ScFSxRhN2mjibLYuR29xhpBaBAK73jWvNRfrXJ0XfA8u3peFfx/IEyJ/gOq9
	 yjP8mB1ONjY7NGLeSMsAwBspxE3eglHR3M9AhY03Yuc1TXvmL9MhQDBd7KWmUyZ4f9
	 Igq8mpI+kzzG4dr3JJMkfinOBO5x3cvUDVChKqXef64KkPQewM10vE7rWkDzbluIDI
	 mUyaCIdsCrRQDRzeA8CswTUhl4t0bot7jHGFAy2zsBPkjrURy7as0MkZHhyqX8CFTG
	 SEeS9z4JiMVUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E53AD608F9;
	Sat,  5 Dec 2026 10:06:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 656372BD
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 566AC40099
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KorCuoOrWqoB for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:06:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0A3BF40081
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Up++mWhw
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0A3BF40081
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:06:25 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id EB29D847EC; Sat,  5 Dec 2026 11:06:23 +0100 (CET)
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 1972E84717
 for <u-boot@lists.denx.de>; Sat,  5 Dec 2026 11:06:16 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c525ca2b7b5so266403566b.2
 for <u-boot@lists.denx.de>; Sat, 05 Dec 2026 02:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465175; x=1797069975; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=spLJjIO0vP0/UK3b4ZXF6q+qRbaloEAFox5VH6KbAxI=;
 b=Up++mWhw28/+Sq0vjEy0dstxG+ChJn7HRLWBtWhLDbJQrJCeD3Fgf/0d3SaDZ0oXJU
 jckMX1woUcG8r+LR2ri36KVm8SeJRBG4NHi26r76Or6xIHQi+Iqqp+5nBkZIapPNaZ9k
 x8KQ2b6xufp0/a6KADG3hebjbQeOlEHCChlXmTGuxF2LXjW1vL+OZlvyq6D/ohViDw7M
 Ondei/GoE2e+3B7SV+NSE8IYlXYbIkkiv/YkNnGI9I1VhHvfXK7Cs6Urf7izgdJB2zA8
 8npewgTJBJTjU43Z5ofYzI+TKrBD8CMzaHMt1AvBT+KYjjouf+cYOQ0JGXtsaZmzBsRE
 Q0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465175; x=1797069975;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=spLJjIO0vP0/UK3b4ZXF6q+qRbaloEAFox5VH6KbAxI=;
 b=K3t/cXv045rlrAmSGlzqfBputSoxv5mFHsh+Onxp5Gj+F9bVa2PBq8vW/AcEztP2yS
 +fgZ5KNWtUNZ3kh1Qt54ah1GA56Ae10HJLmLFAbpCKxg+cpuZFLwI0flC837/Tc3rZ79
 222ttJwqQesl1pSzVIHSgiOd06CJ+y0JTqSw9CcZ1ImLG78c/ICya8dBiyJx16C7Uikl
 iaO378uwP7aPsj0PUTjSfqAHP2oEXVOY6cvLCQu9gZcy5NWYfWR+6/t2SpzlxXfbDE0a
 0aPGgdPEW76a0+n7G8UAIhmsaGW3PK1VLN+jbI4b4Q0oGbG2aL6HxgGfaAl0CzvVNvQT
 zcFQ==
X-Gm-Message-State: APuU4Z9Rsenj3io9XpgRqEbwXuH9QDOvCeIzTPmJXps7Ecbu2Tr3UXli
 ROozcq67Wm0HIf/f15YMvNeDQgz0C6yftXmSaaPHUGeoV9C795UOyiIl
X-Gm-Gg: AZFdTZfyGl51DrxiRUrpMseoGc/6fh3Fj/2SaeSUakGm50CDyHkevWoH9h+0pXs6Hm8
 /L4zcvTxaEsgu3oVa7MgbNiW/gv8B347iW6tTEtFJ/DVhtjcq+4/Cr1mYCC0UDtsyh39o27Pfrl
 oZAzBDlq+qKpUILeBF2kA4uQjlFrph6mnLz86BsXkn8wG5weMeus3T9nzt5FonuI9MF1vb9dmSL
 SoyoGTHIe9/IVtNqVgqEtf8qKFQrLWvwXOcerfXfYJag6XYCplB+9BVvtXmUU1kUJp31uifBQ1f
 SwAg8gDPSKdLr7n/rL44lwQjz+7Mwb6zP6zta98MKeRwVL6vZuBYGZbPpDSrccEfyuCwIIK0zoi
 zIn2ipkzHNbveamX0lWQm5gpu0ZRhG4XQsrvWZR2TgYXFKDLL1qo6b4XGkGOOkDtfxrX9Pe4hiJ
 1U3G7cn2ho1Mx6AVae8EkokrawAQ/i2hHiNk8uwtfIZ20d6yTY62F6h1TX0uI19Y8YXBNZFuA8/
 XWGUVY1Tl/xSOPs0Fl+KalZdUwAziDLE9OIfPVGtUMiw+OewM4+T9glINLQSIYDZOXPHWwfbOOX
 uOMYEjIOrPO53yi/umcufpXhyOk3OBfFjdQtPJjJuC0pinsAxAHAvJ8ZsJH1+1Fb2ykyROXAVz0
 NuB+JkA9xmA==
X-Received: by 2002:a17:907:948c:b0:c52:5dca:6417 with SMTP id
 a640c23a62f3a-c52621f7052mr357630766b.23.1796465175099; 
 Sat, 05 Dec 2026 02:06:15 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b64dd0dsm231759366b.83.2026.12.05.02.06.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:06:14 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?q?Jonas=20Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>,
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.denx.de
Subject: [PATCH v2 3/9] ARM: tegra: Add custom fastboot flash handler
Date: Sat,  5 Dec 2026 12:05:39 +0200
Message-ID: <20261205100545.106967-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205100545.106967-1-clamor95@gmail.com>
References: <20261205100545.106967-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ion Agorria <ion@agorria.com>

Implement the final piece for allowing autonomous BCT and bootloader
flashing via fastboot. Handle AES encryption of both BCT and EBT if
required, update BCT hashes and write into the required places.

Signed-off-by: Ion Agorria <ion@agorria.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 arch/arm/mach-tegra/Kconfig        |  11 +
 arch/arm/mach-tegra/Makefile       |   1 +
 arch/arm/mach-tegra/bct.c          | 865 ++++++++++++++++++++++++++++-
 arch/arm/mach-tegra/bct.h          |  60 +-
 arch/arm/mach-tegra/fastboot.c     |  78 +++
 arch/arm/mach-tegra/tegra124/bct.h |  40 +-
 arch/arm/mach-tegra/tegra20/bct.h  |  33 +-
 arch/arm/mach-tegra/tegra30/bct.h  |  33 +-
 8 files changed, 1085 insertions(+), 36 deletions(-)
 create mode 100644 arch/arm/mach-tegra/fastboot.c

diff --git a/arch/arm/mach-tegra/Kconfig b/arch/arm/mach-tegra/Kconfig
index ec4993788f1..8c074dce189 100644
--- a/arch/arm/mach-tegra/Kconfig
+++ b/arch/arm/mach-tegra/Kconfig
@@ -278,4 +278,15 @@ config CMD_EBTUPDATE
 	  impossible on production devices. To make it easier procedure of
 	  re-cryption was created. If your device was re-crypted choose Y.
 
+config TEGRA_FASTBOOT_FLASH
+	bool "Enable 'fastboot flash' board hook for bootloader flashing"
+	depends on TEGRA20 || TEGRA30 || TEGRA124
+	depends on FASTBOOT_FLASH
+	select TEGRA_BCT
+	help
+	  Allow flashing bootloader automatically by only providing a single
+	  bootloader image via fastboot flash, the code takes care of
+	  patching BCT and flashing both BCT and encrypted bootloader
+	  back into boot storage if applicable.
+
 endif
diff --git a/arch/arm/mach-tegra/Makefile b/arch/arm/mach-tegra/Makefile
index 63fd95d7208..b66b68c3dbb 100644
--- a/arch/arm/mach-tegra/Makefile
+++ b/arch/arm/mach-tegra/Makefile
@@ -28,6 +28,7 @@ obj-$(CONFIG_TEGRA_IVC) += ivc.o
 ifndef CONFIG_XPL_BUILD
 obj-$(CONFIG_ARMV7_PSCI) += psci.o
 obj-$(CONFIG_TEGRA_BCT) += bct.o
+obj-$(CONFIG_TEGRA_FASTBOOT_FLASH) += fastboot.o
 endif
 obj-$(CONFIG_DISPLAY_CPUINFO) += sys_info.o
 obj-y += pmc.o
diff --git a/arch/arm/mach-tegra/bct.c b/arch/arm/mach-tegra/bct.c
index a4647d854a7..2c77ff8474a 100644
--- a/arch/arm/mach-tegra/bct.c
+++ b/arch/arm/mach-tegra/bct.c
@@ -2,18 +2,127 @@
 /*
  * Copyright (c) 2022, Ramin <raminterex@yahoo.com>
  * Copyright (c) 2022, Svyatoslav Ryhel <clamor95@gmail.com>
+ * Copyright (c) 2026, Ion Agorria <ion@agorria.com>
  */
 
+#include <dm.h>
+#include <blk.h>
 #include <command.h>
+#include <fs.h>
 #include <log.h>
+#include <mmc.h>
+#include <spi.h>
+#include <spi_flash.h>
+#include <stdlib.h>
+#include <string.h>
 #include <vsprintf.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/printk.h>
 #include <linux/string.h>
+
+#include <asm/arch-tegra/ap.h>
 #include <asm/arch-tegra/crypto.h>
 #include <asm/arch-tegra/fuse.h>
+#include <asm/arch-tegra/pmc.h>
+
 #include "bct.h"
 #include "uboot_aes.h"
 
-int bct_patch(u8 *bct, u8 *ebt, u32 ebt_size)
+#define NV_PA_IRAM_BASE			0x40000000
+
+static int convert_to_blocks(struct blk_desc *dev_desc, int len)
+{
+	len = ((len + (dev_desc->blksz - 1)) & ~(dev_desc->blksz - 1));
+	return lldiv(len, dev_desc->blksz);
+}
+
+static int get_mmc_hwpart_from_offset(struct mmc *mmc, u32 *data_offset,
+				      u32 data_size)
+{
+	/*
+	 * Get which hwpart the offset is located, assuming the offset follows
+	 * a linear layout as: eMMC start | [boot0] - [boot1] - [user] | eMMC end
+	 */
+	if (*data_offset < mmc->capacity_boot) {
+		if (*data_offset + data_size > mmc->capacity_boot) {
+			log_err("Data doesn't fit within the boundaries of boot0 partition\n");
+			return -EINVAL;
+		}
+
+		return 1;
+	} else if (*data_offset < mmc->capacity_boot * 2) {
+		*data_offset -= mmc->capacity_boot;
+		if (*data_offset + data_size > mmc->capacity_boot) {
+			log_err("Data doesn't fit within the boundaries of boot1 partition\n");
+			return -EINVAL;
+		}
+
+		return 2;
+	} else {
+		*data_offset -= mmc->capacity_boot * 2;
+		if (*data_offset + data_size > mmc->capacity_user) {
+			log_err("Data doesn't fit within the boundaries of user partition\n");
+			return -EINVAL;
+		}
+
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
+static bool is_bct_valid(struct nvboot_config_table *bct)
+{
+	int soc_expected = tegra_get_chip();
+	int soc_val = (bct->boot_data_version >> 16) & 0xff;
+
+	/* Make 0x2 and 0x3 into 0x20 and 0x30 for Tegra 2/3 */
+	if (soc_val <= 0x3)
+		soc_val <<= 4;
+
+	log_debug("Checking BCT\n");
+
+	if (!soc_expected || soc_expected != soc_val) {
+		log_debug("SoC doesn't match: soc %d bct %d\n",
+			  soc_expected, soc_val);
+		return false;
+	}
+
+	if ((bct->boot_data_version & 0xf) != 1) {
+		log_debug("Boot data version not 1\n");
+		return false;
+	}
+
+	if (bct->block_size_log2 < 8 || bct->block_size_log2 > 23) {
+		log_debug("Block size out of bounds\n");
+		return false;
+	}
+
+	if (bct->page_size_log2 < 8 || bct->page_size_log2 > 14) {
+		log_debug("Page size out of bounds\n");
+		return false;
+	}
+
+	if (bct->num_param_sets > NVBOOT_MAX_PARAM_SETS) {
+		log_debug("Number of param sets out of bounds\n");
+		return false;
+	}
+
+	if (bct->num_sdram_sets > NVBOOT_MAX_SDRAM_SETS) {
+		log_debug("Number of sdram sets out of bounds\n");
+		return false;
+	}
+
+	if (bct->bootloader_used > NVBOOT_MAX_BOOTLOADERS) {
+		log_debug("Bootloader used out of bounds\n");
+		return false;
+	}
+
+	return true;
+}
+
+static int bct_patch(u8 *bct, u8 *ebt, u32 ebt_size)
 {
 	struct nvboot_config_table *bct_tbl = (struct nvboot_config_table *)bct;
 	bool encrypted;
@@ -21,7 +130,7 @@ int bct_patch(u8 *bct, u8 *ebt, u32 ebt_size)
 
 	bct += UBCT_LENGTH;
 
-	ebt_size = roundup(ebt_size, EBT_ALIGNMENT);
+	ebt_size = roundup(ebt_size, AES_BLOCK_LENGTH);
 
 	ret = sign_data_block(ebt, ebt_size, (u8 *)bct_tbl->bootloader[0].crypto_hash);
 	if (ret)
@@ -43,37 +152,759 @@ int bct_patch(u8 *bct, u8 *ebt, u32 ebt_size)
 		return 1;
 
 	return 0;
+}
 
+static enum tegra_boot_device get_boot_device(void)
+{
+	void *fdt = (void *)gd->fdt_blob;
+	static const char * const spi_nodes[] = {
+		"/spi@7000c380", /* Tegra20 */
+		"/spi@7000d400", "/spi@7000d600", "/spi@7000d800",
+		"/spi@7000da00", "/spi@7000dc00", "/spi@7000de00"
+	};
+	int spi_node, subnode, i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(spi_nodes); i++) {
+		spi_node = fdt_path_offset(fdt, spi_nodes[i]);
+		if (spi_node < 0)
+			continue;
+
+		fdt_for_each_subnode(subnode, fdt, spi_node) {
+			ret = fdt_node_check_compatible(fdt, subnode,
+							"jedec,spi-nor");
+			if (!ret)
+				return TEGRA_BOOT_DEVICE_SPI;
+		}
+	}
+
+	if (find_mmc_device(0))
+		return TEGRA_BOOT_DEVICE_MMC;
+
+	return TEGRA_BOOT_DEVICE_UNKNOWN;
 }
 
-#ifdef CONFIG_CMD_EBTUPDATE
-static int do_ebtupdate(struct cmd_tbl *cmdtp, int flag, int argc,
-			char *const argv[])
+static int access_boot_data_mmc(struct tegra_boot_update_context *ctx,
+				u8 *data_ptr, u32 data_offset, u32 data_size)
+{
+	int ret, hwpart, data_offset_blk, data_size_blk;
+	struct blk_desc *dev_desc;
+
+	/* Switch to hw partition where data will be read in MMC */
+	hwpart = get_mmc_hwpart_from_offset(ctx->mmc, &data_offset, data_size);
+	if (hwpart < 0)
+		return hwpart;
+
+	dev_desc = mmc_get_blk_desc(ctx->mmc);
+	ret = blk_dselect_hwpart(dev_desc, hwpart);
+	if (ret) {
+		log_err("Failed to select MMC hwpart %d (%d)\n", hwpart, ret);
+		return ret;
+	}
+
+	data_offset_blk = convert_to_blocks(dev_desc, data_offset);
+	data_size_blk = convert_to_blocks(dev_desc, data_size);
+
+	log_debug("hwpart: %d offset blk: 0x%x size blk: 0x%x\n",
+		  hwpart, data_offset_blk, data_size_blk);
+
+	if (data_ptr) {
+		/* Writing */
+		ret = blk_dwrite(dev_desc, data_offset_blk, data_size_blk,
+				 data_ptr);
+	} else {
+		/* Reading */
+		ret = blk_dread(dev_desc, data_offset_blk, data_size_blk,
+				(u8 *)CONFIG_SYS_LOAD_ADDR);
+	}
+
+	if (ret != data_size_blk) {
+		log_err("Failed to %s data at MMC (%d)\n",
+			data_ptr ? "write" : "read", ret);
+		return -EREMOTEIO;
+	}
+
+	return 0;
+}
+
+static int access_boot_data_spi(struct tegra_boot_update_context *ctx,
+				u8 *data_ptr, u32 data_offset, u32 data_size)
 {
-	u8 *bct = (u8 *)hextoul(argv[1], NULL);
-	u8 *ebt = (u8 *)hextoul(argv[2], NULL);
-	u32 ebt_size = hextoul(argv[3], NULL);
-	bool encrypted;
 	int ret;
 
-	ebt_size = roundup(ebt_size, EBT_ALIGNMENT);
-	encrypted = tegra_fuse_get_operation_mode() == MODE_ODM_PRODUCTION_SECURE;
+	if (!data_ptr) {
+		/* Reading */
+		ret = spi_flash_read(ctx->spi_flash, data_offset, data_size,
+				     (u8 *)CONFIG_SYS_LOAD_ADDR);
+		if (ret) {
+			log_err("Failed to read data at SF (%d)\n", ret);
+			return ret;
+		}
+
+		return 0;
+	}
+
+	/* Writing */
+
+	/* Check if fits */
+	if (data_offset + data_size > ctx->spi_flash->size) {
+		log_err("Data to write doesn't fit in SF\n");
+		return ret;
+	}
+
+	/* Erase and write */
+	ret = spi_flash_erase(ctx->spi_flash, data_offset,
+			      ROUND(data_size, ctx->spi_flash->erase_size));
+	if (ret) {
+		log_err("Failed to erase data at SF (%d)\n", ret);
+		return ret;
+	}
+
+	ret = spi_flash_write(ctx->spi_flash, data_offset, data_size, data_ptr);
+	if (ret) {
+		log_err("Failed to write data at SF (%d)\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int read_boot_data(struct tegra_boot_update_context *ctx,
+			  u32 data_offset, u32 data_size)
+{
+	log_debug("Read boot data offset: 0x%x size: %d\n",
+		  data_offset, data_size);
+
+	if (ctx->dev == TEGRA_BOOT_DEVICE_MMC)
+		return access_boot_data_mmc(ctx, NULL, data_offset, data_size);
+	else if (ctx->dev == TEGRA_BOOT_DEVICE_SPI)
+		return access_boot_data_spi(ctx, NULL, data_offset, data_size);
+
+	log_err("No boot device to read\n");
+	return -ENODEV;
+}
+
+static int write_boot_data(struct tegra_boot_update_context *ctx,
+			   u8 *data_ptr, u32 data_offset, u32 data_size)
+{
+	int ret;
+
+	/* Check if data already matches to avoid writing same thing */
+	ret = read_boot_data(ctx, data_offset, data_size);
+	if (ret) {
+		log_err("Failed to read data to check (%d)\n", ret);
+		return ret;
+	}
+
+	log_debug("Write boot data ptr: %p offset: 0x%x size: %d\n",
+		  data_ptr, data_offset, data_size);
+
+	if (memcmp(data_ptr, (u8 *)CONFIG_SYS_LOAD_ADDR, data_size) == 0) {
+		log_debug("Skipping write, data already matches\n");
+		return 0;
+	}
+
+	/* Write the data */
+	if (ctx->dev == TEGRA_BOOT_DEVICE_MMC) {
+		ret = access_boot_data_mmc(ctx, data_ptr, data_offset, data_size);
+	} else if (ctx->dev == TEGRA_BOOT_DEVICE_SPI) {
+		ret = access_boot_data_spi(ctx, data_ptr, data_offset, data_size);
+	} else {
+		log_err("No boot device to write\n");
+		return -ENODEV;
+	}
+	if (ret)
+		return ret;
 
+	/* Verify written data matches */
+	ret = read_boot_data(ctx, data_offset, data_size);
+	if (ret) {
+		log_err("Failed to read data to verify (%d)\n", ret);
+		return ret;
+	}
+
+	if (memcmp(data_ptr, (u8 *)CONFIG_SYS_LOAD_ADDR, data_size) != 0) {
+		log_err("Written data mismatches\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/*
+ * Attempt to read a copy of BCT from boot device
+ */
+static int read_boot_device_bct(struct tegra_boot_update_context *ctx)
+{
+	int ret;
+	bool encrypted;
+
+	ret = read_boot_data(ctx, 0, BCT_LENGTH);
+	if (ret)
+		return ret;
+
+	/* Check and decrypt */
+	encrypted = tegra_fuse_get_operation_mode() == MODE_ODM_PRODUCTION_SECURE;
 	if (encrypted) {
+		u8 *bct = ((u8 *)CONFIG_SYS_LOAD_ADDR) + UBCT_LENGTH;
+
 		ret = decrypt_data_block(bct, bct, SBCT_LENGTH);
 		if (ret)
-			return 1;
+			return ret;
+	}
+
+	if (is_bct_valid((struct nvboot_config_table *)CONFIG_SYS_LOAD_ADDR)) {
+		if (!ctx->bct)
+			ctx->bct = (struct nvboot_config_table *)malloc(BCT_LENGTH);
+		memcpy(ctx->bct, (u8 *)CONFIG_SYS_LOAD_ADDR, BCT_LENGTH);
+	}
+
+	return 0;
+}
+
+/*
+ * Attempt to read a copy of BCT from IRAM
+ */
+static int read_iram_bct(struct tegra_boot_update_context *ctx)
+{
+	struct tegra_boot_info_table *bit =
+			(struct tegra_boot_info_table *)NV_PA_IRAM_BASE;
+	struct nvboot_config_table *bit_bct =
+			(struct nvboot_config_table *)bit->bct_ptr;
+
+	/* Make sure BIT and BCT are valid */
+	if ((bit->boot_type != 1 && bit->boot_type != 2) ||
+	    bit->primary_device != 5) {
+		log_err("BIT is not valid - boot type: %d primary device: %d\n",
+			bit->boot_type, bit->primary_device);
+		return -EINVAL;
+	}
+
+	/* Couldn't get a valid one, use the one in IRAM */
+	if (!bit->bct_valid || bit->bct_size != BCT_LENGTH || !bit_bct) {
+		log_err("BIT BCT data error - valid: %d size: 0x%x ptr: 0x%p\n",
+			bit->bct_valid, bit->bct_size, bit_bct);
+		return -EINVAL;
+	}
+
+	if (is_bct_valid(bit_bct)) {
+		if (!ctx->bct)
+			ctx->bct = (struct nvboot_config_table *)malloc(BCT_LENGTH);
+		memcpy(ctx->bct, bit_bct, BCT_LENGTH);
+	}
+
+	return 0;
+}
+
+/**
+ * Applies some basic BCT adjusts loads some data from it
+ */
+static int adjust_bct(struct tegra_boot_update_context *ctx,
+		      u32 *ebt_offset, u32 *ebt_size)
+{
+	struct nv_bootloader_info *info = &ctx->bct->bootloader[0];
+	int ret;
+
+	/* Get block and page size if any */
+	ctx->block_size = (1 << ctx->bct->block_size_log2);
+	ctx->page_size = (1 << ctx->bct->page_size_log2);
+
+	log_debug("BCT block: 0x%x page: 0x%x\n",
+		  ctx->block_size, ctx->page_size);
+
+	if (!ctx->bct->num_sdram_sets) {
+		pr_err("BCT has no SDRAM timing, aborting\n");
+		return -ENODATA;
+	}
+
+	/* If BCT has no bootloaders defined, make a entry */
+	if (!ctx->bct->bootloader_used) {
+		log_debug("BCT has 0 bootloaders used, creating entry\n");
+
+		ctx->bct->bootloader_used = 1;
+		memset(info, 0, sizeof(struct nv_bootloader_info));
+
+		info->version = 1;
+
+		/*
+		 * MMC is handled later automatically to accommodate
+		 * boot1 and partition
+		 */
+
+		/* Devices with SPI boot device have 1MB set by vendors*/
+		if (ctx->dev == TEGRA_BOOT_DEVICE_SPI)
+			info->start_blk = DIV_ROUND_UP(1024 * 1024,
+						       ctx->block_size);
+	}
+
+	info->length = *ebt_size;
+
+	/*
+	 * Copy the first/two entry into last as last resort backup
+	 * in case BCT is written but not EBT, the old BL hash should
+	 * still be valid
+	 */
+
+	if (ctx->bct->bootloader_used <= 2) {
+		ctx->bct->bootloader_used = 2;
+		memcpy(&ctx->bct->bootloader[1], ctx->bct->bootloader,
+		       sizeof(struct nv_bootloader_info));
+	} else {
+		ctx->bct->bootloader_used = 4;
+		memcpy(&ctx->bct->bootloader[2], ctx->bct->bootloader,
+		       sizeof(struct nv_bootloader_info) * 2);
+	}
+
+	if (ctx->dev == TEGRA_BOOT_DEVICE_MMC) {
+		struct disk_partition part;
+
+		/*
+		 * Search partition in user hwpartition if exists to use
+		 * it as target instead
+		 */
+		ret = blk_dselect_hwpart(mmc_get_blk_desc(ctx->mmc), 0);
+		if (ret) {
+			log_err("Failed to select MMC hwpart 0 (%d)\n", ret);
+			return ret;
+		}
+
+		ret = part_get_info_by_name(mmc_get_blk_desc(ctx->mmc),
+					    "ebt", &part);
+		if (ret < 0 || (part.size * part.blksz) <= 0)
+			ret = part_get_info_by_name(mmc_get_blk_desc(ctx->mmc),
+						    "bootloader", &part);
+
+		if (ret >= 0) {
+			log_debug("Bootloader partition found! num: %d\n", ret);
+
+			if ((part.size * part.blksz) < info->length) {
+				strlcpy(ctx->error, "EBT partition is too small",
+					sizeof(ctx->error));
+				return ret;
+			}
+
+			info->start_blk = DIV_ROUND_UP((ctx->mmc->capacity_boot * 2 +
+							part.start * part.blksz),
+						       ctx->block_size);
+			if (info->length == 0)
+				info->length = (part.size * part.blksz);
+		} else if (info->length <= ctx->mmc->capacity_boot) {
+			/* On boot1 start */
+			info->start_blk = DIV_ROUND_UP(ctx->mmc->capacity_boot,
+						       ctx->block_size);
+		} else {
+			strlcpy(ctx->error, "Doesn't fit on boot1 and no EBT partition found",
+				sizeof(ctx->error));
+			return -EREMOTEIO;
+		}
+	}
+
+	if (info->length == 0)
+		info->length = EBT_MAX_LENGTH;
+
+	if (info->start_blk == 0) {
+		strlcpy(ctx->error, "No suitable location found for bootloader!",
+			sizeof(ctx->error));
+		return -ENODEV;
+	}
+
+	/* Provide calculations for EBT */
+	*ebt_offset = info->start_blk * ctx->block_size +
+		      info->start_page * ctx->page_size;
+
+	log_debug("EBT offset: 0x%x length: %d\n", *ebt_offset, info->length);
+
+	*ebt_size = info->length;
+
+	/* Last check to see if actually fits into the boot device */
+	if (ctx->dev == TEGRA_BOOT_DEVICE_MMC) {
+		u32 tmp = *ebt_offset;
+
+		ret = get_mmc_hwpart_from_offset(ctx->mmc, &tmp, *ebt_size);
+		if (ret < 0)
+			return ret;
+	} else if (ctx->dev == TEGRA_BOOT_DEVICE_SPI) {
+		if (*ebt_offset + *ebt_size > ctx->spi_flash->size) {
+			log_err("Bootloader doesn't fit in SF\n");
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int tegra_boot_backup_to_file(struct tegra_boot_update_context *ctx,
+				     const char *ifname, const char *dev_part,
+				     const char *backup_file,
+				     u32 data_offset, u32 data_size)
+{
+	int ret;
+	loff_t len;
+
+	ret = fs_set_blk_dev(ifname, dev_part, FS_TYPE_ANY);
+	if (ret) {
+		snprintf(ctx->error, sizeof(ctx->error),
+			 "Error opening %s %s for storing backup\n",
+			 ifname, dev_part);
+		return ret;
+	}
+
+	if (fs_exists(backup_file))
+		return 0;
+
+	ret = read_boot_data(ctx, data_offset, data_size);
+	if (ret) {
+		snprintf(ctx->error, sizeof(ctx->error),
+			 "Read boot dev err %d for %s\n", ret, backup_file);
+		return ret;
+	}
+
+	/* Again as fs_close was called on fs_exists */
+	ret = fs_set_blk_dev(ifname, dev_part, FS_TYPE_ANY);
+	if (ret) {
+		snprintf(ctx->error, sizeof(ctx->error),
+			 "Error opening %s %s for storing backup\n",
+			 ifname, dev_part);
+		return ret;
+	}
+
+	ret = fs_write(backup_file, CONFIG_SYS_LOAD_ADDR, 0, data_size, &len);
+	if (ret < 0) {
+		snprintf(ctx->error, sizeof(ctx->error),
+			 "fs write error %d for %s\n", ret, backup_file);
+		return ret;
+	}
+
+	/* One more time as fs_close was called on fs_write */
+	ret = fs_set_blk_dev(ifname, dev_part, FS_TYPE_ANY);
+	if (ret) {
+		snprintf(ctx->error, sizeof(ctx->error),
+			 "Error opening %s %s for storing backup\n",
+			 ifname, dev_part);
+		return ret;
+	}
+
+	if (!fs_exists(backup_file)) {
+		snprintf(ctx->error, sizeof(ctx->error),
+			 "%s was not created, unsafe to proceed\n", backup_file);
+		return -ENOENT;
+	}
 
-		ret = encrypt_data_block(ebt, ebt, ebt_size);
+	return 0;
+}
+
+static int tegra_boot_backup(struct tegra_boot_update_context *ctx)
+{
+	int ret;
+	const char *ifname;
+	const char *dev_part;
+	struct mmc *bak_mmc = NULL;
+
+	bak_mmc = find_mmc_device(1);
+	if (bak_mmc) {
+		/* Check sdcard slot */
+		ret = mmc_init(bak_mmc);
+		if (ret) {
+			snprintf(ctx->error, sizeof(ctx->error),
+				 "sdcard init error: %d\n", ret);
+			return ret;
+		}
+
+		if (!IS_SD(bak_mmc)) {
+			snprintf(ctx->error, sizeof(ctx->error),
+				 "mmc1 is not sdcard: %d\n", ret);
+			return ret;
+		}
+
+		ifname = "mmc";
+		dev_part = "1:1";
+	} else if (ctx->dev == TEGRA_BOOT_DEVICE_SPI) {
+		/* Not supposed to happen as all SPI devices we know have sdcard */
+		snprintf(ctx->error, sizeof(ctx->error),
+			 "spi device but no sdcard slot\n");
+		return -ENODEV;
+	} else {
+		/* No sdcard present */
+		log_debug("No sdcard present");
+		return 0;
+	}
+
+	if (ctx->dev == TEGRA_BOOT_DEVICE_MMC) {
+		ret = tegra_boot_backup_to_file(ctx, ifname, dev_part,
+						"mmc-boot0.bak", 0,
+						ctx->mmc->capacity_boot);
 		if (ret)
-			return 1;
+			goto err;
+
+		ret = tegra_boot_backup_to_file(ctx, ifname, dev_part,
+						"mmc-boot1.bak",
+						ctx->mmc->capacity_boot,
+						ctx->mmc->capacity_boot);
+		if (ret)
+			goto err;
+
+		ret = tegra_boot_backup_to_file(ctx, ifname, dev_part,
+						"mmc-boot-user.bak",
+						ctx->mmc->capacity_boot * 2,
+						1024 * 1024 * 32);
+		if (ret)
+			goto err;
+	} else if (ctx->dev == TEGRA_BOOT_DEVICE_SPI) {
+		ret = tegra_boot_backup_to_file(ctx, ifname, dev_part,
+						"spi-boot.bak", 0,
+						ctx->spi_flash->size);
+		if (ret)
+			goto err;
+	} else {
+		log_err("Error: boot device not set\n");
+		return -ENODEV;
+	}
+
+err:
+	fs_close();
+
+	return ret;
+}
+
+/**
+ * Setups the tegra boot update context struct and opens any required device
+ */
+static int tegra_boot_setup_context(struct tegra_boot_update_context *ctx)
+{
+	int ret;
+
+	memset(ctx, 0, sizeof(struct tegra_boot_update_context));
+
+	ctx->dev = get_boot_device();
+
+	if (ctx->dev == TEGRA_BOOT_DEVICE_MMC) {
+		/* Find emmc device (we assume to be mmc0) */
+		ctx->mmc = find_mmc_device(0);
+		if (!ctx->mmc) {
+			log_err("Error getting mmc to write\n");
+			return -EREMOTEIO;
+		}
+
+		ret = mmc_init(ctx->mmc);
+		if (ret) {
+			log_err("mmc init failed with error: %d\n", ret);
+			return ret;
+		}
+	} else if (ctx->dev == TEGRA_BOOT_DEVICE_SPI) {
+		struct udevice *new;
+
+		/* Probe spi flash */
+		ret = spi_flash_probe_bus_cs(0, 1, &new);
+		if (ret) {
+			log_err("Error probing SF\n");
+			return ret;
+		}
+
+		ctx->spi_flash = dev_get_uclass_priv(new);
+	} else {
+		log_err("Error: boot device not set\n");
+		return -ENODEV;
+	}
+
+	return tegra_boot_backup(ctx);
+}
+
+int tegra_boot_flash_bct(struct tegra_boot_update_context *ctx,
+			 struct nvboot_config_table *bct_buffer,
+			 u32 bct_size)
+{
+	u32 ebt_offset, ebt_size;
+	int ret;
+
+	ret = tegra_boot_setup_context(ctx);
+	if (ret)
+		goto err;
+
+	/* Use BCT that was sent over fastboot */
+	if (bct_size != BCT_LENGTH) {
+		strlcpy(ctx->error, "BCT size too big or small", sizeof(ctx->error));
+		ret = -1;
+		goto err;
+	}
+
+	if (!is_bct_valid(bct_buffer)) {
+		strlcpy(ctx->error, "BCT is not valid", sizeof(ctx->error));
+		ret = -1;
+		goto err;
+	}
+
+	/* Check if BCT has bootloaders defined, take from boot device if valid */
+	if (bct_buffer->bootloader_used == 0) {
+		read_boot_device_bct(ctx);
+		if (ctx->bct && 0 < ctx->bct->bootloader_used) {
+			log_debug("Provided BCT doesn't have any bootloader entry\n");
+			log_debug("Using boot device's bootloaders\n");
+
+			bct_buffer->bootloader_used = ctx->bct->bootloader_used;
+			memcpy(bct_buffer->bootloader, ctx->bct->bootloader,
+			       sizeof(struct nv_bootloader_info) *
+			       NVBOOT_MAX_BOOTLOADERS);
+		}
+	}
+
+	if (!ctx->bct)
+		ctx->bct = (struct nvboot_config_table *)malloc(BCT_LENGTH);
+
+	memcpy(ctx->bct, (u8 *)bct_buffer, BCT_LENGTH);
+
+	if (ctx->bct->bootloader_used == 0) {
+		log_debug("BCT doesn't have any bootloader entry\n");
+		ebt_size = 0;
+	} else {
+		ebt_size = ctx->bct->bootloader[0].length;
+	}
+
+	ret = adjust_bct(ctx, &ebt_offset, &ebt_size);
+	if (ret)
+		goto err;
+
+	log_debug("Loading EBT\n");
+	ret = read_boot_data(ctx, ebt_offset, ebt_size);
+	if (ret)
+		goto err;
+
+	log_debug("Rehashing BCT\n");
+	ret = bct_patch((u8 *)ctx->bct, (u8 *)CONFIG_SYS_LOAD_ADDR, ebt_size);
+	if (ret)
+		goto err;
+
+	log_debug("Flashing BCT\n");
+	ret = write_boot_data(ctx, (u8 *)ctx->bct, 0, BCT_LENGTH);
+
+err:
+	if (ctx->bct)
+		free(ctx->bct);
+
+	if (ret) {
+		if (*ctx->error == 0)
+			strlcpy(ctx->error, "Error writing BCT",
+				sizeof(ctx->error));
+	} else {
+		puts("Flashing BCT successful!\n");
+	}
+
+	return ret ? -1 : 0;
+}
+
+int tegra_boot_flash_bootloader(struct tegra_boot_update_context *ctx,
+				u8 *ebt_buffer, u32 ebt_size)
+{
+	int ret;
+	u32 ebt_offset;
+	u32 ebt_padding;
+	bool encrypted;
+
+	ret = tegra_boot_setup_context(ctx);
+	if (ret)
+		goto err;
+
+	log_debug("Retrieving BCT\n");
+
+	ret = read_boot_device_bct(ctx);
+	if (ret)
+		goto err;
+
+	if (!ctx->bct) {
+		pr_err("No valid BCT was found in boot device\n");
+
+		ret = read_iram_bct(ctx);
+		if (ret || !ctx->bct) {
+			pr_err("No valid BCT was found in IRAM, aborting\n");
+			ret = -ENODATA;
+			goto err;
+		}
 	}
 
-	return bct_patch(bct, ebt, ebt_size);
+	/* We need to align it and add a extra padding block or it will get stuck */
+	ebt_padding = (roundup(ebt_size, AES_BLOCK_LENGTH) + AES_BLOCK_LENGTH) - ebt_size;
+	memset(ebt_buffer + ebt_size, 0, ebt_padding);
+	ebt_size += ebt_padding;
+
+	ret = adjust_bct(ctx, &ebt_offset, &ebt_size);
+	if (ret)
+		goto err;
+
+	encrypted = tegra_fuse_get_operation_mode() == MODE_ODM_PRODUCTION_SECURE;
+	if (encrypted) {
+		log_debug("Encrypting bootloader\n");
+		ret = encrypt_data_block(ebt_buffer, ebt_buffer, ebt_size);
+		if (ret)
+			return ret;
+	}
+
+	log_debug("Rehashing BCT and encrypting bootloader\n");
+	ret = bct_patch((u8 *)ctx->bct, ebt_buffer, ebt_size);
+	if (ret)
+		goto err;
+
+	log_debug("Flashing BCT\n");
+	ret = write_boot_data(ctx, (u8 *)ctx->bct, 0, BCT_LENGTH);
+	if (ret)
+		goto err;
+
+	log_debug("Flashing EBT\n");
+	ret = write_boot_data(ctx, ebt_buffer, ebt_offset, ebt_size);
+
+err:
+	if (ctx->bct)
+		free(ctx->bct);
+
+	if (ret) {
+		if (*ctx->error == 0)
+			strlcpy(ctx->error, "Error writing bootloader",
+				sizeof(ctx->error));
+	} else {
+		puts("Flashing bootloader successful!\n");
+	}
+
+	return ret ? -1 : 0;
+}
+
+#ifdef CONFIG_CMD_EBTUPDATE
+static int do_ebtupdate(struct cmd_tbl *cmdtp, int flag, int argc,
+			char *const argv[])
+{
+	struct tegra_boot_update_context ctx;
+	u8 *ebt = (u8 *)hextoul(argv[1], NULL);
+	u32 ebt_size = hextoul(argv[2], NULL);
+	int ret;
+
+	ret = tegra_boot_flash_bootloader(&ctx, ebt, ebt_size);
+	if (strlen(ctx.error))
+		log_err("Error: %s\n", ctx.error);
+
+	return ret;
+}
+
+U_BOOT_CMD(ebtupdate,	3,	0,	do_ebtupdate,
+	   "updates the bootloader on Tegra devices from a copy in RAM",
+	   "ebtupdate <addr> <size>\n"
+	   ""
+);
+
+static int do_bctupdate(struct cmd_tbl *cmdtp, int flag, int argc,
+			char *const argv[])
+{
+	int ret;
+	struct tegra_boot_update_context ctx;
+	u8 *bct = (u8 *)hextoul(argv[1], NULL);
+	u32 bct_size = hextoul(argv[2], NULL);
+
+	ret = tegra_boot_flash_bct(&ctx, (struct nvboot_config_table *)bct,
+				   bct_size);
+	if (strlen(ctx.error))
+		log_err("Error: %s\n", ctx.error);
+
+	return ret;
 }
 
-U_BOOT_CMD(ebtupdate,	4,	0,	do_ebtupdate,
-	   "update bootloader on re-crypted Tegra devices",
+U_BOOT_CMD(bctupdate,	3,	0,	do_bctupdate,
+	   "updates the BCT on Tegra devices from a copy in RAM",
+	   "bctupdate <addr> <size>\n"
 	   ""
 );
 #endif
diff --git a/arch/arm/mach-tegra/bct.h b/arch/arm/mach-tegra/bct.h
index 76756cba8ed..73917842543 100644
--- a/arch/arm/mach-tegra/bct.h
+++ b/arch/arm/mach-tegra/bct.h
@@ -3,7 +3,26 @@
 #ifndef _BCT_H_
 #define _BCT_H_
 
-#define EBT_ALIGNMENT		0x10
+#define EBT_MAX_LENGTH		(1024 * 1024 * 2)	/* 2 MB */
+
+enum tegra_boot_device {
+	TEGRA_BOOT_DEVICE_UNKNOWN = 0,
+	TEGRA_BOOT_DEVICE_MMC,
+	TEGRA_BOOT_DEVICE_SPI,
+};
+
+struct tegra_boot_update_context {
+	enum tegra_boot_device dev;
+	struct nvboot_config_table *bct;
+	char error[60];
+	u32 block_size;
+	u32 page_size;
+	u8 *ebt_ptr;
+	u32 ebt_size;
+
+	struct mmc *mmc;
+	struct spi_flash *spi_flash;
+};
 
 /*
  * Defines the CMAC-AES-128 hash length in 32 bit words. (128 bits = 4 words)
@@ -15,6 +34,16 @@
  */
 #define NVBOOT_SE_RSA_MODULUS_LENGTH		64
 
+/*
+ * Defines the maximum number of device parameters in the BCT.
+ */
+#define NVBOOT_MAX_PARAM_SETS		4
+
+/*
+ * Defines the maximum number of sdram timing descriptions in the BCT.
+ */
+#define NVBOOT_MAX_SDRAM_SETS		4
+
 /*
  * Defines the maximum number of bootloader descriptions in the BCT.
  */
@@ -30,15 +59,28 @@
 
 #define BCT_LENGTH	(UBCT_LENGTH + SBCT_LENGTH)
 
-/*
- * Updates the hash of bootloader entry and the BCT itself
- * It will encrypt BCT in place if the device requires it
+/**
+ * tegra_boot_flash_bct - Flashes the provided BCT into the boot device
+ * @ctx:	Pointer to the Tegra boot update context structure
+ * @bct_buffer  Pointer to the BCT structure
+ * @bct_size	BCT size in bytes
+ *
+ * Return: 0, or -1 if failed
+ */
+int tegra_boot_flash_bct(struct tegra_boot_update_context *ctx,
+			 struct nvboot_config_table *bct_buffer,
+			 u32 bct_size);
+
+/**
+ * tegra_boot_flash_bootloader - Flashes the provided bootloader into
+ *				 the boot device
+ * @ctx:	Pointer to the Tegra boot update context structure
+ * @ebt_buffer  Pointer to the buffer containing bootloader
+ * @ebt_size	Bootloader size in bytes
  *
- * @param  bct		boot config table start in RAM
- * @param  ebt		bootloader start in RAM
- * @param  ebt_size	bootloader file size in bytes
- * Return: 0, or 1 if failed
+ * Return: 0, or -1 if failed
  */
-int bct_patch(u8 *bct, u8 *ebt, u32 ebt_size);
+int tegra_boot_flash_bootloader(struct tegra_boot_update_context *ctx,
+				u8 *ebt_buffer, u32 ebt_size);
 
 #endif /* _BCT_H_ */
diff --git a/arch/arm/mach-tegra/fastboot.c b/arch/arm/mach-tegra/fastboot.c
new file mode 100644
index 00000000000..d8a6c8cd639
--- /dev/null
+++ b/arch/arm/mach-tegra/fastboot.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (c) 2026, Ion Agorria <ion@agorria.com>
+ * Copyright (c) 2026, Svyatoslav Ryhel <clamor95@gmail.com>
+ */
+
+#include <dm.h>
+#include <blk.h>
+#include <command.h>
+#include <fastboot.h>
+#include <fs.h>
+#include <log.h>
+#include <mmc.h>
+#include <spi.h>
+#include <spi_flash.h>
+#include <stdlib.h>
+#include <string.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/printk.h>
+
+#include <asm/arch-tegra/crypto.h>
+#include <asm/arch-tegra/fuse.h>
+#include <asm/arch-tegra/pmc.h>
+
+#include "bct.h"
+
+int board_fastboot_flash(char *cmd_parameter, void *download_buffer,
+			 u32 download_bytes, char *response)
+{
+	struct tegra_boot_update_context ctx;
+	bool is_bct = !strcmp(cmd_parameter, "bct");
+	bool is_bootloader = !strcmp(cmd_parameter, "ebt") ||
+			     !strcmp(cmd_parameter, "bootloader");
+	int ret = 0;
+
+	/* Continue normal fastboot flash for other partitions */
+	if (!is_bct && !is_bootloader)
+		return -ENOTSUPP;
+
+	if (is_bct)
+		ret = tegra_boot_flash_bct(&ctx, (struct nvboot_config_table *)download_buffer,
+					   download_bytes);
+	else
+		ret = tegra_boot_flash_bootloader(&ctx, download_buffer,
+						  download_bytes);
+
+	if (ret) {
+		if (strlen(ctx.error))
+			fastboot_fail(ctx.error, response);
+		else
+			fastboot_fail("unknown error flashing", response);
+
+		return -EINVAL;
+	}
+
+	fastboot_okay(NULL, response);
+
+	return 0;
+}
+
+int board_fastboot_get_part_info(const char *part_name, char *response,
+				 size_t *size)
+{
+	if (!strcmp(part_name, "bct")) {
+		if (size)
+			*size = BCT_LENGTH;
+		return 0;
+	} else if (!strcmp(part_name, "ebt") ||
+		   !strcmp(part_name, "bootloader")) {
+		if (size)
+			*size = EBT_MAX_LENGTH;
+		return 0;
+	}
+
+	/* Continue normal fastboot get_part_info() */
+	return -ENOTSUPP;
+}
diff --git a/arch/arm/mach-tegra/tegra124/bct.h b/arch/arm/mach-tegra/tegra124/bct.h
index f7d65621c0a..28fcac19e39 100644
--- a/arch/arm/mach-tegra/tegra124/bct.h
+++ b/arch/arm/mach-tegra/tegra124/bct.h
@@ -24,14 +24,46 @@ struct nv_bootloader_info {
 };
 
 struct nvboot_config_table {
-	u32 ubct_unused1[196];
+	u32 badblock_table[130];
+	u8 badblock_padding[6];
+	u32 rsa_key_modulus[64];
 	u32 crypto_hash[NVBOOT_CMAC_AES_HASH_LENGTH];
-	u32 ubct_unused2[228];
+	u32 rsa_signature[64];
+	u8 customer_data[648];
+	u32 odm_data;
+	u32 reserved1;
 
-	u32 sbct_unused1[1318];
+	/* Signed section of BCT */
+	u32 random_aes_blk[4];
+	u32 unique_chip_id[4];
+	u32 boot_data_version;
+	u32 block_size_log2;
+	u32 page_size_log2;
+	u32 partition_size;
+	u32 num_param_sets;
+	u32 dev_type[NVBOOT_MAX_PARAM_SETS];
+	u32 dev_params[NVBOOT_MAX_PARAM_SETS * 16];
+	u32 num_sdram_sets;
+	u32 sdram[NVBOOT_MAX_SDRAM_SETS * 309];
 	u32 bootloader_used;
 	struct nv_bootloader_info bootloader[NVBOOT_MAX_BOOTLOADERS];
-	u32 sbct_unused2;
+	u8 enable_fail_back;
+	u8 secure_jtag_control;
+	u8 reserved[2];
+};
+
+struct tegra_boot_info_table {
+	u8 unused1[12];
+	u32 boot_type;
+	u32 primary_device;
+	u32 secondary_device;
+	u8 unused2[26];
+	u8 bct_valid;
+	u8 unused3[13];
+	u32 bct_block;
+	u32 bct_page;
+	u32 bct_size;
+	u32 bct_ptr;
 };
 
 #endif /* _TEGRA124_BCT_H_ */
diff --git a/arch/arm/mach-tegra/tegra20/bct.h b/arch/arm/mach-tegra/tegra20/bct.h
index a9feba42bf6..34a8650ebb3 100644
--- a/arch/arm/mach-tegra/tegra20/bct.h
+++ b/arch/arm/mach-tegra/tegra20/bct.h
@@ -22,11 +22,38 @@ struct nv_bootloader_info {
 
 struct nvboot_config_table {
 	u32 crypto_hash[NVBOOT_CMAC_AES_HASH_LENGTH];
-	u32 unused0[4];
+	u32 random_aes_blk[4];
 	u32 boot_data_version;
-	u32 unused1[668];
+	u32 block_size_log2;
+	u32 page_size_log2;
+	u32 partition_size;
+	u32 num_param_sets;
+	u32 dev_type[NVBOOT_MAX_PARAM_SETS];
+	u32 dev_params[NVBOOT_MAX_PARAM_SETS * 4];
+	u32 num_sdram_sets;
+	u32 sdram[NVBOOT_MAX_SDRAM_SETS * 128];
+	u32 badblock_table[130];
+	u32 bootloader_used;
 	struct nv_bootloader_info bootloader[NVBOOT_MAX_BOOTLOADERS];
-	u32 unused2[508];
+	u8 customer_data[1184];
+	u32 odm_data;
+	u32 reserved1;
+	u8 enable_fail_back;
+	u8 reserved[3];
+};
+
+struct tegra_boot_info_table {
+	u8 unused1[12];
+	u32 boot_type;
+	u32 primary_device;
+	u32 secondary_device;
+	u8 unused2[9];
+	u8 bct_valid;
+	u8 unused3[13];
+	u32 bct_block;
+	u32 bct_page;
+	u32 bct_size;
+	u32 bct_ptr;
 };
 
 #endif /* _TEGRA20_BCT_H_ */
diff --git a/arch/arm/mach-tegra/tegra30/bct.h b/arch/arm/mach-tegra/tegra30/bct.h
index 8420615ce62..2198c77d3ac 100644
--- a/arch/arm/mach-tegra/tegra30/bct.h
+++ b/arch/arm/mach-tegra/tegra30/bct.h
@@ -22,11 +22,38 @@ struct nv_bootloader_info {
 
 struct nvboot_config_table {
 	u32 crypto_hash[NVBOOT_CMAC_AES_HASH_LENGTH];
-	u32 unused0[4];
+	u32 random_aes_blk[4];
 	u32 boot_data_version;
-	u32 unused1[972];
+	u32 block_size_log2;
+	u32 page_size_log2;
+	u32 partition_size;
+	u32 num_param_sets;
+	u32 dev_type[NVBOOT_MAX_PARAM_SETS];
+	u32 dev_params[NVBOOT_MAX_PARAM_SETS * 16];
+	u32 num_sdram_sets;
+	u32 sdram[NVBOOT_MAX_SDRAM_SETS * 192];
+	u32 badblock_table[130];
+	u32 bootloader_used;
 	struct nv_bootloader_info bootloader[NVBOOT_MAX_BOOTLOADERS];
-	u32 unused2[508];
+	u8 customer_data[2016];
+	u32 odm_data;
+	u32 reserved1;
+	u8 enable_fail_back;
+	u8 reserved[3];
+};
+
+struct tegra_boot_info_table {
+	u8 unused1[12];
+	u32 boot_type;
+	u32 primary_device;
+	u32 secondary_device;
+	u8 unused2[9];
+	u8 bct_valid;
+	u8 unused3[13];
+	u32 bct_block;
+	u32 bct_page;
+	u32 bct_size;
+	u32 bct_ptr;
 };
 
 #endif /* _TEGRA30_BCT_H_ */
-- 
2.53.0

