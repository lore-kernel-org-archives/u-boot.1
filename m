Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BEF0606A322
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xpTA6Feo;
	dkim=pass (1024-bit key) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256 header.s=mail header.b=iW5EmhNG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DAEC36077B;
	Mon,  7 Dec 2026 13:16:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kqC66FYgDVWL; Mon,  7 Dec 2026 13:16:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F408960715
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649360;
	b=TamLG+oM+XDgYGuH2RBcRl8iYYnEsgyU6WELxM3PaFo7IIm8oMxpSvzt798zfGd0rasI
	 NFBF/gtd9WW7N3H2Q89Gow5eeCa3bcEmSMQIqA0cDWNpcEG6eymG5zKZHPa/YPivaXa1M
	 2TI34v6GL/CZ8XlXQZz2Vth3ZrE4K8tTRKFDNOkvc4wXuLpowodKt6B6EkTFlKqS3J2cz
	 gog/WYPy58AOLXkAbh12JnNkhDCkbwaEiyQbx3X9u/7TXh6GfIqIxMDlO1j5iUbTMQy0/
	 2JYvJUETYmrWEJyKZr0kWF+TLc9Guk0HVoaWsZoVNi/f2AYb/92h61oqbWdU5Ib2Vuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xsze9XioJ3/OorS4S1esKj5aKCN0uWPTvYThz64R/pc=;
	b=tJ0o1qY4j8irLsutceRr3FLmj72q55rmUIgNBrrm0NFuvS9+qqxD/6RGMZZoCQOvrRts
	 4tZzXrp1Gl3YWUz3nd/SNBYiHuxpU7Kq66cZwLnOeubUWqK4pYAWs6+2ogdirx48FBrsc
	 j2jtrZ7EA2BFc3VgxReB3TEpOnLLLn2dsLtJWnuArbMS5jwTXtTg7ed2EqJRbUwx09SLa
	 D10hJT/9ZOgWSIHO9EYexGR/CCjpz7HSd5VoKVBBAcAEG64YgX31JuhMWU3Zq17c/JxiA
	 QdweA3FhBDHRx20/sbvR8SFwPH7B19pax5Lo9MwgwcukyVZ5m2FZIE2gINevzIU1vcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649360;
	bh=xsze9XioJ3/OorS4S1esKj5aKCN0uWPTvYThz64R/pc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xpTA6FeozGkxGXUWP/OKhydVab9aqUpMaUY+lytSZthMFab7FOOTYFlHIghh/dWJ6
	 +E88qk2dbTx2qNTXuasri/lhy60h50gOz6rmJw9HJOfLY+9wBkvXpXluNG2mx13kxK
	 WHCghWlZXK7oy61k6WWEaWFrTCuaA9AUujYwreGsUSSwW47ONJdha1DC/jbRrY5yaK
	 /TYFFf1Yp8yrs9TpNVDqENMd8xrrzQRR282CEEECPxR2tV+D4ecD2crBDkc25XfWgB
	 b411/vyOTL7O5adCnxHmdG3Prh6xjTJ3aeX0kLmFv1p5CwxJVacpIc84cwehqrjIlU
	 enCAEjdWMFihw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F408960715;
	Mon,  7 Dec 2026 13:15:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EAE02FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:54:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 404F440652
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F4WkTZqiDP68 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:54:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1E39A40651
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=minimumlaw@rambler.ru; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=rambler.ru
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=rambler.ru header.i=@rambler.ru header.a=rsa-sha256
 header.s=mail header.b=iW5EmhNG
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1E39A40651
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:54:48 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id DFC6F844F6; Mon,  7 Dec 2026 13:54:45 +0100 (CET)
Received: from carlos102.mail.rambler.ru (carlos102.mail.rambler.ru
 [81.19.78.5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id B2CE983108
 for <u-boot@lists.denx.de>; Mon,  7 Dec 2026 13:54:38 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=rambler.ru
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=minimumlaw@rambler.ru
Received: from localhost (localhost [127.0.0.1])
 (Authenticated sender: minimumlaw@rambler.ru)
 by carlos102.mail.rambler.ru (Postfix) with ESMTPA id B03E0330375B;
 Mon,  7 Dec 2026 15:54:37 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rambler.ru; s=mail;
 t=1796648077; bh=xsze9XioJ3/OorS4S1esKj5aKCN0uWPTvYThz64R/pc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=iW5EmhNGavM+OZc1sUBNJ+HFllwPYK0HjqYrtk2/Bz7XtvyePO9RC09KyyuhH/u0o
 iGwIIarUd79TtRbQZ3usSCwC0qmFCwxHGcGCQrr7MGrfTZ292w41JDx4H7BoILExbH
 89aCbgkUj37PY/h743mjOVicji8ZRBVCn+y+j6lw=
From: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
To: u-boot@lists.denx.de
Cc: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH 4/4] board: firefly: roc-pc-rk3568j: add SPI flash boot support
Date: Mon,  7 Dec 2026 15:54:29 +0300
Message-ID: <20261207125429.53160-1-minimumlaw@rambler.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207095117.236795-1-minimumlaw@rambler.ru>
References: <20261207095117.236795-1-minimumlaw@rambler.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam: yes
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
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
	UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add U-Boot device tree additions and a dedicated defconfig for booting
the Firefly ROC-RK3568-PC (Station P2) from the onboard SPI NOR flash
with U-Boot environment stored in SPI flash, PCIe/NVMe, SATA, USB
keyboard, and VOP2/HDMI console enabled.

Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
---
 arch/arm/dts/rk3568-roc-pc-u-boot.dtsi    |  83 +++++++++++++
 configs/roc-pc-rk3568j-spiflash_defconfig | 139 ++++++++++++++++++++++
 2 files changed, 222 insertions(+)
 create mode 100644 arch/arm/dts/rk3568-roc-pc-u-boot.dtsi
 create mode 100644 configs/roc-pc-rk3568j-spiflash_defconfig

diff --git a/arch/arm/dts/rk3568-roc-pc-u-boot.dtsi b/arch/arm/dts/rk3568-roc-pc-u-boot.dtsi
new file mode 100644
index 0000000000..68e21a7fd1
--- /dev/null
+++ b/arch/arm/dts/rk3568-roc-pc-u-boot.dtsi
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+
+#include "rk3568-u-boot.dtsi"
+
+/ {
+	aliases {
+		spi0 = &sfc;
+	};
+
+	config {
+		u-boot,spl-payload-offset = <0x60000>;
+	};
+};
+
+&fspi_pins {
+	bootph-all;
+};
+
+&sfc {
+	bootph-pre-ram;
+	u-boot,spl-sfc-no-dma;
+	#address-cells = <1>;
+	#size-cells = <0>;
+	status = "okay";
+
+	flash@0 {
+		bootph-pre-ram;
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <24000000>;
+		spi-rx-bus-width = <1>;
+		spi-tx-bus-width = <1>;
+	};
+};
+
+&cru {
+	bootph-all;
+};
+
+&pmucru {
+	bootph-all;
+};
+
+&grf {
+	bootph-all;
+};
+
+&pmugrf {
+	bootph-all;
+};
+
+&vop {
+	bootph-all;
+	status = "okay";
+};
+
+&vop_mmu {
+	bootph-all;
+	status = "okay";
+};
+
+&vp0 {
+	bootph-all;
+};
+
+&hdmi {
+	bootph-all;
+	status = "okay";
+};
+
+&hdmi_in {
+	bootph-all;
+};
+
+&vdda0v9_image {
+	regulator-always-on;
+	regulator-boot-on;
+};
+
+&vcca1v8_image {
+	regulator-always-on;
+	regulator-boot-on;
+};
diff --git a/configs/roc-pc-rk3568j-spiflash_defconfig b/configs/roc-pc-rk3568j-spiflash_defconfig
new file mode 100644
index 0000000000..760325edc8
--- /dev/null
+++ b/configs/roc-pc-rk3568j-spiflash_defconfig
@@ -0,0 +1,139 @@
+CONFIG_ARM=y
+CONFIG_SKIP_LOWLEVEL_INIT=y
+CONFIG_COUNTER_FREQUENCY=24000000
+CONFIG_ARCH_ROCKCHIP=y
+CONFIG_SYS_MALLOC_F_LEN=0x8000
+CONFIG_SPL_LIBCOMMON_SUPPORT=y
+CONFIG_NR_DRAM_BANKS=2
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0xc00000
+CONFIG_SF_DEFAULT_SPEED=24000000
+CONFIG_ENV_SIZE=0x10000
+CONFIG_ENV_OFFSET=0x800000
+CONFIG_ENV_SECT_SIZE=0x1000
+CONFIG_DEFAULT_DEVICE_TREE="rockchip/rk3568-roc-pc"
+CONFIG_ROCKCHIP_RK3568=y
+CONFIG_SPL_ROCKCHIP_BACK_TO_BROM=y
+CONFIG_SPL_ROCKCHIP_COMMON_BOARD=y
+CONFIG_SPL_MMC=y
+CONFIG_ROCKCHIP_SPI_IMAGE=y
+CONFIG_SPL_SERIAL=y
+CONFIG_SPL_STACK_R_ADDR=0x600000
+CONFIG_SPL_HAS_BSS_LINKER_SECTION=y
+CONFIG_SPL_BSS_START_ADDR=0x4000000
+CONFIG_SPL_BSS_MAX_SIZE=0x4000
+CONFIG_SPL_STACK_R=y
+CONFIG_SYS_LOAD_ADDR=0xc00800
+CONFIG_DEBUG_UART_BASE=0xFE660000
+CONFIG_DEBUG_UART_CLOCK=24000000
+CONFIG_SPL_SPI_FLASH_SUPPORT=y
+CONFIG_SPL_SPI=y
+CONFIG_ARMV8_PSCI=y
+CONFIG_PCI=y
+CONFIG_DEBUG_UART=y
+CONFIG_FIT=y
+CONFIG_FIT_VERBOSE=y
+CONFIG_SPL_LOAD_FIT=y
+CONFIG_SPL_LOAD_FIT_ADDRESS=0x10000000
+CONFIG_BOOTDELAY=5
+CONFIG_USE_PREBOOT=y
+CONFIG_DEFAULT_FDT_FILE="rockchip/rk3568-roc-pc.dtb"
+# CONFIG_SYS_DEVICE_NULLDEV is not set
+# CONFIG_DISPLAY_CPUINFO is not set
+CONFIG_DISPLAY_BOARDINFO_LATE=y
+# CONFIG_CYCLIC is not set
+CONFIG_SPL_MAX_SIZE=0x20000
+# CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+# CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
+CONFIG_SPL_SPI_LOAD=y
+CONFIG_SYS_SPI_U_BOOT_OFFS=0x60000
+CONFIG_SPL_ATF=y
+CONFIG_CMD_GPT=y
+# CONFIG_CMD_LOADS is not set
+CONFIG_CMD_MMC=y
+CONFIG_CMD_PCI=y
+CONFIG_CMD_USB=y
+# CONFIG_CMD_SETEXPR is not set
+# CONFIG_CMD_CLS is not set
+CONFIG_CMD_SELECT_FONT=y
+# CONFIG_SPL_DOS_PARTITION is not set
+CONFIG_SPL_OF_CONTROL=y
+CONFIG_OF_LIVE=y
+CONFIG_OF_SPL_REMOVE_PROPS=""
+CONFIG_ENV_IS_IN_SPI_FLASH=y
+CONFIG_ENV_SPI_MAX_HZ=1000000
+CONFIG_NETCONSOLE=y
+# CONFIG_BOOTDEV_ETH is not set
+CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_SPL_DM_SEQ_ALIAS=y
+CONFIG_SPL_SYSCON=y
+CONFIG_AHCI=y
+CONFIG_DWC_AHCI=y
+CONFIG_SPL_CLK=y
+CONFIG_CLK_CCF=y
+CONFIG_ROCKCHIP_GPIO=y
+CONFIG_SYS_I2C_ROCKCHIP=y
+CONFIG_MISC=y
+CONFIG_SUPPORT_EMMC_RPMB=y
+CONFIG_MMC_DW=y
+CONFIG_MMC_DW_ROCKCHIP=y
+CONFIG_MMC_SDHCI=y
+CONFIG_MMC_SDHCI_SDMA=y
+CONFIG_MMC_SDHCI_ROCKCHIP=y
+CONFIG_SPI_FLASH_BAR=y
+CONFIG_SPI_FLASH_GIGADEVICE=y
+CONFIG_SPI_FLASH_MACRONIX=y
+CONFIG_SPI_FLASH_WINBOND=y
+CONFIG_SPI_FLASH_XTX=y
+CONFIG_SPI_FLASH_ZBIT=y
+CONFIG_DM_MDIO=y
+CONFIG_DM_MDIO_MUX=y
+# CONFIG_PHY_GIGE is not set
+CONFIG_DWC_ETH_QOS=y
+CONFIG_DWC_ETH_QOS_ROCKCHIP=y
+CONFIG_ETH_DESIGNWARE=y
+CONFIG_RGMII=y
+CONFIG_GMAC_ROCKCHIP=y
+CONFIG_PHY_MOTORCOMM=y
+CONFIG_PHY_REALTEK=y
+CONFIG_PHY_ETHERNET_ID=y
+CONFIG_NVME_PCI=y
+CONFIG_PCIE_DW_ROCKCHIP=y
+CONFIG_SPL_PHY=y
+CONFIG_NOP_PHY=y
+CONFIG_SPL_NOP_PHY=y
+CONFIG_PHY_ROCKCHIP_INNO_USB2=y
+CONFIG_PHY_ROCKCHIP_NANENG_COMBOPHY=y
+CONFIG_POWER_DOMAIN=y
+CONFIG_DM_PMIC=y
+CONFIG_PMIC_RK8XX=y
+CONFIG_SPL_PMIC_RK8XX=y
+CONFIG_REGULATOR_PWM=y
+CONFIG_SPL_DM_REGULATOR_FIXED=y
+CONFIG_DM_REGULATOR_GPIO=y
+CONFIG_REGULATOR_RK8XX=y
+CONFIG_PWM_ROCKCHIP=y
+CONFIG_SPL_RAM=y
+CONFIG_SCSI=y
+CONFIG_DEBUG_UART_SHIFT=2
+CONFIG_SYS_NS16550_MEM32=y
+CONFIG_ROCKCHIP_SFC=y
+CONFIG_SYSRESET=y
+CONFIG_USB=y
+CONFIG_USB_XHCI_HCD=y
+CONFIG_USB_XHCI_DWC3=y
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_EHCI_GENERIC=y
+CONFIG_USB_OHCI_HCD=y
+CONFIG_USB_OHCI_GENERIC=y
+CONFIG_USB_DWC3=y
+CONFIG_USB_DWC3_GENERIC=y
+CONFIG_USB_KEYBOARD=y
+CONFIG_USB_ONBOARD_HUB=y
+CONFIG_VIDEO=y
+CONFIG_DISPLAY=y
+CONFIG_VIDEO_ROCKCHIP=y
+CONFIG_DISPLAY_ROCKCHIP_HDMI=y
+CONFIG_VIDEO_BRIDGE=y
+CONFIG_VIDEO_DT_SIMPLEFB=y
+CONFIG_ERRNO_STR=y
-- 
2.53.0

