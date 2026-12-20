Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24711606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 13:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kjkenXkk;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=y3wymYEp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EAF95409CC;
	Sun, 20 Dec 2026 13:40:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pH3SGG_OXPjp; Sun, 20 Dec 2026 13:40:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E73340954
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797774037;
	b=L2ZGRIXJYFalZGMD1YRrSi4CLEDmqprEtJB+Jix5OTjG5fenycjW4D6ZZHNcaiDF2eAo
	 5ebutrcevpQC5KdeWn2RhlEYfd3WaE44ejvt5E3LbojcvIbrfqu+If1YuPY5sgJTswXKw
	 XP9ZofB56d/hpv1VUpBNYza4oeJoou+NPpBXvg5CUr2ccRu/wmEJyqUcGAIEdpM+pVoXv
	 lkIOFCSfzCQJhn8yAnNMnMJnVyq/UBl7FToU67Jwdyy2sj6AiB8MDUJCHzixT47KPH73n
	 M3x7xNQx6USMeqyKJogmF4ah9hpNOtdp+uFzHN3QM0LQeWi4rKQ4IOPPCjV8ZIbMsvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797774037;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-OQ-MSGID:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=IriPM/gk6X1csaBi/dI2V7tvmn276bTxs8e34mQ62tk=;
	b=sURZPXj2sa8EWf0odhJttctoL+Bsh0X8iBLUcERwf5FVoE3fWVm7NQsN7iTHfiUynQQK
	 xCx1TRB9OxyJ2X2iS5/awMTFj8AW40hh0B78Sa9jIsu8ega+VkQFkbeejfUBrwhCSA6Ye
	 DpMUN5ZSz6UIkK3L1TJ5/jJXXNI/qFAxnLTD47pCFnaOzYgGyL8N/y3hcvcg/zro0/2er
	 KlnJxNZZeAVn2A+AznUhWKqeiggTuApztDaXXSfypFt7Xl6d+YN4ATaHrldnDy7nxxuvv
	 RLiV9UJEofGWcItink0vLn8Plg7dz8biegVXys59QNnxYELFUmsBwYsTkmRnfLf5quw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797774037;
	bh=IriPM/gk6X1csaBi/dI2V7tvmn276bTxs8e34mQ62tk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kjkenXkkApBBBhzMLyeDufk0DJtPb4zh6P8URRVY8kjiVEJ+zfIcl4QSySYXf7NeM
	 Mqppn9sAixAxli+dlo4oE7/M5gbIjpDZCKSb4E5W53x2OsyamaUCcjZP4AXQ0RHsgS
	 Cgv+VDiZcsx8pkpHb8phIKK2SRyO3xvvWHRcSkmuJkOoyI86hnr7XyhRZv0L6Mb02b
	 KcnAKjaEoOnwSDJjFmnoxezRa3Dm5rwbHt+gZ7/0W2HtOLE+Lnr2BhkEYafdQ/RDcW
	 lPta6p2WXnJ0Ey57Jhfj1hTMBO6W6fk0OLvvY1MVHx71AH0Y2RsKC/s5POM8pL98YX
	 gApI/eoN1vIzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E73340954;
	Sun, 20 Dec 2026 13:40:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CB0B25C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:40:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 230FA60633
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZwzTSLHE2ZV for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 13:40:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF3CB6062C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=203.205.221.202
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=203.205.221.202;
 helo=out203-205-221-202.mail.qq.com; envelope-from=fragrantorchid@foxmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com
 header.a=rsa-sha256 header.s=s201512 header.b=y3wymYEp
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com
 [203.205.221.202])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AF3CB6062C
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 13:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
 s=s201512; t=1797774032;
 bh=IriPM/gk6X1csaBi/dI2V7tvmn276bTxs8e34mQ62tk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=y3wymYEptwDQrIflog/PDMELnh0bp5tG8/qCs5VvzqhbPvBWtiVkM1ZDqV8wK52OY
 pbMICtjfRkEPNTZkqMyKxxNpeXOVp+RwiW8iuHx8gTWxkSBt4BVd+C+6my+C3QR/AJ
 SF/Y6ks2ErTNIYj6XSzO6s0k6XhG+XOe1+MAExdw=
Received: from [127.0.0.1] ([223.73.111.24])
 by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
 id A1DA505C; Sun, 20 Dec 2026 21:40:29 +0800
X-QQ-mid: xmsmtpt1797774029tcl46dflo
Message-ID: <tencent_E1685EC44F1CA4DA23EEFE518570EBE67D09@qq.com>
X-QQ-XMAILINFO: OeJ9zRfntlNP1m433bfb5S2qXGqpswmpX491kJhCwHeRNweNLpVovtOBZyw+W3
 Scz+aCjkpcEWRqUcGuCKSFEG5NTpZgKLDkZxIdKrxoY0MBZvUNJmEF8uff6NUvhIEbT+ahJmBSo6
 WPDfQMmYOkAxINuyDnWkHqj6Wlu4916g8Q5iz7sVobjRknQI5qLe3JmPhisis9OwAsaQ+6uESIKC
 wF2uID262y6VA+a9vW1sTyU6h51+WRYFkt6hfaQ98x9GQ8J1fKK8gw8Kfg8ws3QFFQNdOlWga0RK
 xvVhuxFvAHiba/6E29ll+apHzlkU1c0q9SWGs3qZ2y+DZ4wj9B86cglnoto4oU32xxk56GTh3YMF
 vOBy8+AUznXJrPflCHQ7svpGKIwyqnXF+f6scHUhcaJ8C7+gHY64fXdxIwIcuBFWWYo5jRfwRu+v
 /H19/CIIPpYgxfYoyeZ+jPA88pSpLjyp4dtBjNjnzAu/Vqy583UPMReg7GEqTVT8pUk/SlE1QcLn
 GbfAgrsQLK+3SjeaRptZHpGghpxKlq194IsiAv8oumpFPheMgCngxP3rlFmMEHbCrsvcyC5Tv8Q1
 96aJkF5Tu3pFeCTgJ6KD/p87ADuDTacNc5utsTQdXN1KT+aDk+j6rpeGZoYl0v9ChjWSQ1GEDRek
 ERCUwceHQmDgkFTn11QN4AeWbTbV1EXwTi1Nj8TfcUIOI5daBL4RwVdjWQhUMb7+ezAFj0xN1RZt
 2058Va32w2d7vAfQh+S+C57laBCCgS5rjO2GUVOSOFQ8NcqZM2zKXHhuWYErT6t5z3c964+wz/ir
 rYwr5UCeq9y6neeZHoXlppyBVziXfIO2F78Yzq6HODr40USsyuZbtBa6PCZPQ+Je98qHXTr3BAw0
 UT8/XuT+blZrBlVgxCEvvikN6Mkxp1p9vaEsidMwIX55UHrRoLgctInsZrQbKvA+4hfJVknZBn4i
 NENk0ng9MNzdqX2rrFpvL8NYOlAnCCzNBaiG1DvNGOXbh52bkWhD4T7jsBIEla8UsAjVK2ciAPWr
 retPpIcBEU7sDEtU51rLc8y6WSkPBxecehxQuzUQMLRbh3mPek8bMz6V3vCndomvQPEDzWtw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Xuechao Han <fragrantorchid@foxmail.com>
Date: Sun, 20 Dec 2026 21:37:41 +0800
Subject: [PATCH v4 1/2] board: rockchip: Add LCKFB TaishanPi 3M
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-OQ-MSGID: <20261220-lckfb-tspi-3m-v4-1-f134bac7d9cd@foxmail.com>
References: <tencent_13A31C56DA09EED050A7703DE7F76918C409@qq.com>
In-Reply-To: <tencent_13A31C56DA09EED050A7703DE7F76918C409@qq.com>
To: u-boot@lists.u-boot-project.org
Cc: Kever Yang <kever.yang@rock-chips.com>,
 Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>,
 Simon Glass <sjg@chromium.org>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.14.2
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HELO_STATIC_HOST,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the LCKFB TaishanPi 3M (RK3576).

Signed-off-by: Xuechao Han <fragrantorchid@foxmail.com>
---
 arch/arm/dts/rk3576-lckfb-tspi-3m-u-boot.dtsi |  8 ++++
 arch/arm/mach-rockchip/rk3576/MAINTAINERS     |  6 +++
 configs/lckfb-tspi-3m-rk3576_defconfig        | 63 +++++++++++++++++++++++++++
 doc/board/rockchip/rockchip.rst               |  1 +
 4 files changed, 78 insertions(+)

diff --git a/arch/arm/dts/rk3576-lckfb-tspi-3m-u-boot.dtsi b/arch/arm/dts/rk3576-lckfb-tspi-3m-u-boot.dtsi
new file mode 100644
index 0000000000000000000000000000000000000000..abbef475d5b6d157a39a616f9bd531761fd1748d
--- /dev/null
+++ b/arch/arm/dts/rk3576-lckfb-tspi-3m-u-boot.dtsi
@@ -0,0 +1,8 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+
+#include "rk3576-u-boot.dtsi"
+
+&sdmmc0_det_l {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
diff --git a/arch/arm/mach-rockchip/rk3576/MAINTAINERS b/arch/arm/mach-rockchip/rk3576/MAINTAINERS
index baae63fc7b08a815b3a898486c021e3480f4b1aa..3c85649ef61d24397a7611765b12206f314b9744 100644
--- a/arch/arm/mach-rockchip/rk3576/MAINTAINERS
+++ b/arch/arm/mach-rockchip/rk3576/MAINTAINERS
@@ -4,6 +4,12 @@ S:	Maintained
 F:	arch/arm/dts/rk3576-generic*
 F:	configs/generic-rk3576_defconfig
 
+LCKFB-TSPI-3M-RK3576
+M:	Xuechao Han <fragrantorchid@foxmail.com>
+S:	Maintained
+N:	rk3576-lckfb-tspi-3m
+F:	configs/lckfb-tspi-3m-rk3576_defconfig
+
 NANOPI-M5-RK3576
 M:	Jonas Karlman <jonas@kwiboo.se>
 S:	Maintained
diff --git a/configs/lckfb-tspi-3m-rk3576_defconfig b/configs/lckfb-tspi-3m-rk3576_defconfig
new file mode 100644
index 0000000000000000000000000000000000000000..0038d30e176d1697ba8c89a7a6b92c43b4dd782f
--- /dev/null
+++ b/configs/lckfb-tspi-3m-rk3576_defconfig
@@ -0,0 +1,63 @@
+CONFIG_ARM=y
+CONFIG_SKIP_LOWLEVEL_INIT=y
+CONFIG_COUNTER_FREQUENCY=24000000
+CONFIG_ARCH_ROCKCHIP=y
+CONFIG_SPL_GPIO=y
+CONFIG_DEFAULT_DEVICE_TREE="rockchip/rk3576-lckfb-tspi-3m"
+CONFIG_ROCKCHIP_RK3576=y
+CONFIG_SYS_LOAD_ADDR=0x40c00800
+CONFIG_DEBUG_UART_BASE=0x2AD40000
+CONFIG_DEBUG_UART_CLOCK=24000000
+CONFIG_DEBUG_UART=y
+CONFIG_DEFAULT_FDT_FILE="rockchip/rk3576-lckfb-tspi-3m.dtb"
+# CONFIG_DISPLAY_CPUINFO is not set
+CONFIG_SPL_MAX_SIZE=0x40000
+# CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_GPT=y
+CONFIG_CMD_I2C=y
+CONFIG_CMD_MISC=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_USB=y
+CONFIG_CMD_ROCKUSB=y
+CONFIG_CMD_USB_MASS_STORAGE=y
+# CONFIG_CMD_SETEXPR is not set
+CONFIG_CMD_RNG=y
+CONFIG_CMD_REGULATOR=y
+# CONFIG_SPL_DOS_PARTITION is not set
+CONFIG_OF_SPL_REMOVE_PROPS="interrupt-parent assigned-clocks assigned-clock-rates assigned-clock-parents"
+CONFIG_BUTTON=y
+CONFIG_BUTTON_ADC=y
+# CONFIG_USB_FUNCTION_FASTBOOT is not set
+CONFIG_ROCKCHIP_GPIO=y
+CONFIG_SYS_I2C_ROCKCHIP=y
+CONFIG_LED=y
+CONFIG_LED_GPIO=y
+CONFIG_SUPPORT_EMMC_RPMB=y
+CONFIG_MMC_DW=y
+CONFIG_MMC_DW_ROCKCHIP=y
+CONFIG_MMC_SDHCI=y
+CONFIG_MMC_SDHCI_SDMA=y
+CONFIG_MMC_SDHCI_ROCKCHIP=y
+CONFIG_DWC_ETH_QOS=y
+CONFIG_DWC_ETH_QOS_ROCKCHIP=y
+CONFIG_PHY_MAXIO=y
+CONFIG_PHY_ROCKCHIP_INNO_USB2=y
+CONFIG_PHY_ROCKCHIP_NANENG_COMBOPHY=y
+CONFIG_PHY_ROCKCHIP_USBDP=y
+CONFIG_DM_PMIC=y
+CONFIG_PMIC_RK8XX=y
+CONFIG_REGULATOR_RK8XX=y
+CONFIG_SCSI=y
+CONFIG_BAUDRATE=1500000
+CONFIG_DEBUG_UART_SHIFT=2
+CONFIG_SYS_NS16550_MEM32=y
+CONFIG_SYSRESET_PSCI=y
+CONFIG_USB=y
+CONFIG_USB_XHCI_HCD=y
+CONFIG_USB_DWC3=y
+CONFIG_USB_DWC3_GENERIC=y
+CONFIG_USB_GADGET=y
+CONFIG_USB_GADGET_DOWNLOAD=y
+CONFIG_USB_FUNCTION_ROCKUSB=y
+CONFIG_ERRNO_STR=y
diff --git a/doc/board/rockchip/rockchip.rst b/doc/board/rockchip/rockchip.rst
index e22c2d6c575142e382ebf2d723581c09a21ce2ee..832c9043a141d68ff80fc96aa3573126a1449023 100644
--- a/doc/board/rockchip/rockchip.rst
+++ b/doc/board/rockchip/rockchip.rst
@@ -150,6 +150,7 @@ List of mainline supported Rockchip boards:
      - FriendlyElec NanoPi M5 (nanopi-m5-rk3576)
      - FriendlyElec NanoPi R76S (nanopi-r76s-rk3576)
      - Generic RK3576 (generic-rk3576)
+     - LCKFB TaishanPi 3M (lckfb-tspi-3m-rk3576)
      - Luckfox Omni3576 (omni3576-rk3576)
      - Radxa ROCK 4D (rock-4d-rk3576)
 

-- 
2.47.3

