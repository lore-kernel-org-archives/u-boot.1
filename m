Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D13606A320
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OyM6xlhC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIbb9ipM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D64940C12;
	Thu, 17 Dec 2026 00:18:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h9LWz9HjGqIU; Thu, 17 Dec 2026 00:18:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7C2840B37
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466711;
	b=Vlj4z4NVg10AM1ItnLyFeTJj3o1M451qeezucoD6k2JDm1zlLPwbzMvJe2z1koNo/m/L
	 +sKkl/mq+aUnhq1+zNWl4i3PWcIizItd/2/i+Eh6bGVmOWtQqq8wTtmzg0CiaaaArPAzg
	 4fGZ3nAHX70h4WB9FBNlA5oOVRznrQXqByI/l9cTDKoyOGufC9GUHRJdvbMGhMtWV4eWB
	 4dawRhAZrz5t9B6wre2fyj9ogJ52tpSCOcZXejyicrJg9WtK0zdeOFshVyBj+2q+ozxav
	 YyCalsP4bscKJHX0vkcadeFGX47wre+z0v++aSkzGTHiF5RL0kfw0UsoXYA8DnYJYuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=t2I/yXIN3RBxs2tBBKnGZ1dg3HyI1aFmFQS1STiNV8g=;
	b=Lz5yg6wqRLIGkvHZxGkieQAiNzS70whJ9OX75YT9c7Mhmbbqk70si0WQWNDRrDSaEFbY
	 D8/gfa7H3BEyoSE1TzNEa1eEF08Q31Rm6iXagjiMkF3Ex71P5koxiTtPx+OtzuZP3I1w9
	 Iphih5Z9z3UKJhUTc80axTN+zV9TdacpWMH/Peuctmrc4WDSYdiPr/vuB4nHje65VQZNM
	 XUqOS1JMTSYcorce/3bQKPi15dRbsaCQcFilhakvY/yAJVlaz798LEodqGUC0YhL+7MCK
	 rPTyEygALwu7FC7h1iCF1wAnmmb/2mQpud2DnyRD+cMFR1h22jsyUg7+NI3iWUSh3kA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466711;
	bh=t2I/yXIN3RBxs2tBBKnGZ1dg3HyI1aFmFQS1STiNV8g=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=OyM6xlhCZ0/uZ3DsYzFvZDxcPYQuNH0T8zdsNFWkNryYmQmijktWVMMvyAwLa3JCQ
	 IjCBNJqz/bb4vVUv5nRxsmjkLVitY1D4jone4oHA1Gezvs7EwM3oZG15fpmMGRlm8K
	 h/G94WbFSB389GBhXT6t36EXX61BQCx/OT3k9VqZtGGq0IWP9yhKvgycNaDn+STV5G
	 jwD9iOxXXqsgztXzLYMxm50t8CjsiaIz1/5zNq8pE5r4dQudWArXVppDs/mMcpMUhM
	 myBz8fjhfE2H4LJ0JP9ypl9gkgJ38YbSr+1JyNeFEtdv9RK5APRKJZ+57J9Nl6RDDM
	 8WXPDx5yt/tPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7C2840B37;
	Thu, 17 Dec 2026 00:18:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C16101BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:18:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B325F60802
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:18:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IUvK8DY5MV-R for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 00:18:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 985F260665
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XIbb9ipM
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 985F260665
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:18:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0EF9040059;
 Thu, 17 Dec 2026 00:18:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0FC011F01564;
 Thu, 17 Dec 2026 00:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797466706;
 bh=t2I/yXIN3RBxs2tBBKnGZ1dg3HyI1aFmFQS1STiNV8g=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=XIbb9ipMYSmFz0CoTgrt4Rhcwp1le/Ebe0JtEdtMUk4r5JvLuoadUThSe/k1flg6p
 yEZ7jY1RIgfuQULzaagLt2WPl+CLholyHvpYfFwebmLmPRIS8xuuiiEQzXHyKJGJtx
 iJYsnKR0PDMaRrlLDtNQJCBmSySeb6FfuqM86koERiz1zjhGlH0i2IzOavuzE6mgyr
 Xrflv8npelIkqNrdYPkxnm8Mx3cdT/4Y/OV1eJrZ6d3inmhlqSZ2taSiXCuCy+U7Lg
 g17rWY/Ye4YquMQ3EPHXAEzzuAznL33EMjlSl8GJPmxbxCH8tZqCex7tZOCWcBDlnU
 QtQoB8gYzJCsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6D37654993;
 Thu, 17 Dec 2026 00:18:25 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 17 Dec 2026 00:18:22 +0000
Subject: [PATCH v2] rockchip: rk3399-rock-pi-4: Enable IO-domain driver in SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-rock-pi-4-spl-iodomain-v2-1-51fa58cd3313@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ7CIBBFr9LM2jFAaWNceQ/TBcJgJ1YgYIim6
 d3FnsDle8l/f4VCmanAuVshU+XCMTRQhw7sbMKdkF1jUEKNUooebxpztA9MjBpLWpCji0/DAf2
 oeuG1G8hYaPuUyfN7b1+nxjOXV8yf/arKn/2nWiVKPDlve20GUqQubOpxqTBt2/YF+TW86L8AA
 AA=
X-Change-ID: 20261103-b4-rock-pi-4-spl-iodomain-f6230f4d5eac
To: Jagan Teki <jagan@amarulasolutions.com>, 
 Quentin Schulz <u-boot@0leil.net>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Jonas Karlman <jonas@kwiboo.se>, Peter Robinson <pbrobinson@gmail.com>, 
 u-boot@lists.u-boot-project.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7957; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=2+gwim2InQEPGpx/+WYeu0eVUYwxYO2BSHgtGS+vqZc=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNnKWgH9O+IXJjmvM3ojEXbj3zKp45cXZK0ui1/5SixSV
 5zl2BLZjlIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjCRby8YGZ7kvX0pWW+0K7Lg
 kf9+g3k7dT7XfdOrrunhao+RZfp7Q5Phn8aP5P/zn36TMQuRZ2v2s5JL2+Oi6JO/6eHD/K4L7td
 cWQA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

With the SD card in a UHS-I mode, vcc_sdio (RK808 LDO4) stays at 1.8 V
across a warm reset such as a watchdog reset or a panic: the PMIC is
not reset, and the card supply on ROCK Pi 4 is not switchable. The SD
I/O domain resets to 3.3 V, and SPL fails to load U-Boot from the card:

  mmc_load_image_raw_sector: mmc block read error

Enable the RK8XX regulator and Rockchip IO-domain drivers in SPL, as
commit 210ab4f60df8 ("rockchip: rk3399-nanopi-4: Enable IO-domain driver
in SPL") does for the NanoPi 4 boards. The IO-domain driver sets the SD
I/O domain to match the voltage of vcc_sdio.

That needs vcc_sdio to keep its voltage. In the current DT its minimum
and maximum are both 3.0 V, so regulator_autoset() sets it to 3.0 V
first. Linux commit 149ff2e99d6a ("arm64: dts: rockchip: Enable SD
UHS-I modes on ROCK Pi 4") [1], queued in the Rockchip tree, lowers the
minimum to 1.8 V, and regulator_autoset() then leaves the voltage as
found. Carry the new minimum in the -u-boot.dtsi until a DT sync brings
it.

The same commit adds vqmmc-supply to sdmmc. dwmci_set_ios() sets vqmmc
to the 3.3 V signalling range, 3.0 V on this board, on every call unless
the MMC core has selected 1.8 V signalling, which U-Boot does not do
here. After a warm reset that would put 3.0 V signalling on a card left
in 1.8 V mode. Delete vqmmc-supply in the -u-boot.dtsi, so that it stays
out after the DT sync.

[1] https://lore.kernel.org/r/20261103-rockpi4-sd-uhs-v1-1-fa394d2046e1@iav.lv

Signed-off-by: Igor Velkov <iav@iav.lv>
---
Tested on ROCK Pi 4A booting U-Boot from SD. The kernel was Armbian's
7.4-rc7, which carries Linux commit 149ff2e99d6a and a patch that sets
vcc_sdio back to 3.0 V in mmc_power_off(); the card ran in SDR104.
vcc_sdio and the SD domain (GRF_IO_VSEL) as read at the U-Boot prompt:

  reset                  boots   vcc_sdio   SD domain   read at prompt
  sysrq-b/panic/wdt      7/7     1.8 V      1.8 V       3 of 7
  reboot, cold boot      2/2     3.0 V      3.3 V       2 of 2

Without this change SPL stops at "mmc block read error" after a warm
reset. The board ran this change on Armbian's U-Boot v2026.10; dw_mmc
and the IO-domain driver are the same as here, and the RK8XX regulator
driver differs only by RK818 LDO9 support. Not tested on ROCK Pi 4C and
ROCK 4SE, whose defconfigs and dtsi are changed the same way.

Changes in v2:
- Carry the 1.8 V vcc_sdio minimum of Linux commit 149ff2e99d6a in the
  -u-boot.dtsi instead of deleting regulator-always-on and
  regulator-boot-on from vcc_sdio (Quentin).
- Delete vqmmc-supply from sdmmc, which the same Linux commit adds.
- Link to v1: https://lore.kernel.org/r/20261103-b4-rock-pi-4-spl-iodomain-v1-1-8dfc34a5e2e2@iav.lv
---
 arch/arm/dts/rk3399-rock-pi-4-u-boot.dtsi | 21 +++++++++++++++++++++
 configs/rock-4se-rk3399_defconfig         |  7 +++++++
 configs/rock-pi-4-rk3399_defconfig        |  7 +++++++
 configs/rock-pi-4c-rk3399_defconfig       |  7 +++++++
 4 files changed, 42 insertions(+)

diff --git a/arch/arm/dts/rk3399-rock-pi-4-u-boot.dtsi b/arch/arm/dts/rk3399-rock-pi-4-u-boot.dtsi
index 4861574636e..0e07fd42251 100644
--- a/arch/arm/dts/rk3399-rock-pi-4-u-boot.dtsi
+++ b/arch/arm/dts/rk3399-rock-pi-4-u-boot.dtsi
@@ -14,12 +14,33 @@
 	};
 };
 
+&i2c0_xfer {
+	bootph-pre-ram;
+};
+
+&io_domains {
+	bootph-pre-ram;
+};
+
 &sdhci {
 	cap-mmc-highspeed;
 	mmc-ddr-1_8v;
 	mmc-hs200-1_8v;
 };
 
+&sdmmc {
+	/*
+	 * Linux adds vqmmc-supply; dw_mmc would then set vcc_sdio to 3.0 V
+	 * on a card left in 1.8 V mode by a warm reset.
+	 */
+	/delete-property/ vqmmc-supply;
+};
+
+&vcc_sdio {
+	bootph-pre-ram;
+	regulator-min-microvolt = <1800000>;
+};
+
 &vdd_log {
 	regulator-init-microvolt = <950000>;
 };
diff --git a/configs/rock-4se-rk3399_defconfig b/configs/rock-4se-rk3399_defconfig
index 7f22aede912..dfec68ac4c0 100644
--- a/configs/rock-4se-rk3399_defconfig
+++ b/configs/rock-4se-rk3399_defconfig
@@ -9,6 +9,7 @@ CONFIG_DEFAULT_DEVICE_TREE="rockchip/rk3399-rock-4se"
 CONFIG_DM_RESET=y
 CONFIG_ROCKCHIP_RK3399=y
 CONFIG_ROCKCHIP_SPI_IMAGE=y
+CONFIG_SPL_DRIVERS_MISC=y
 CONFIG_TARGET_ROCKPI4_RK3399=y
 CONFIG_SYS_LOAD_ADDR=0x800800
 CONFIG_SF_DEFAULT_BUS=1
@@ -25,6 +26,8 @@ CONFIG_DEFAULT_FDT_FILE="rockchip/rk3399-rock-4se.dtb"
 CONFIG_DISPLAY_BOARDINFO_LATE=y
 CONFIG_SPL_MAX_SIZE=0x40000
 # CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+CONFIG_SPL_I2C=y
+CONFIG_SPL_POWER=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0xE0000
 CONFIG_TPL=y
@@ -52,6 +55,7 @@ CONFIG_ROCKCHIP_GPIO=y
 CONFIG_SYS_I2C_ROCKCHIP=y
 CONFIG_LED=y
 CONFIG_LED_GPIO=y
+CONFIG_SPL_ROCKCHIP_IODOMAIN=y
 CONFIG_MMC_DW=y
 CONFIG_MMC_DW_ROCKCHIP=y
 CONFIG_MMC_SDHCI=y
@@ -70,8 +74,11 @@ CONFIG_NVME_PCI=y
 CONFIG_PHY_ROCKCHIP_INNO_USB2=y
 CONFIG_PHY_ROCKCHIP_TYPEC=y
 CONFIG_PMIC_RK8XX=y
+CONFIG_SPL_PMIC_RK8XX=y
+CONFIG_SPL_DM_REGULATOR=y
 CONFIG_REGULATOR_PWM=y
 CONFIG_REGULATOR_RK8XX=y
+CONFIG_SPL_REGULATOR_RK8XX=y
 CONFIG_PWM_ROCKCHIP=y
 CONFIG_RAM_ROCKCHIP_LPDDR4=y
 CONFIG_SCSI=y
diff --git a/configs/rock-pi-4-rk3399_defconfig b/configs/rock-pi-4-rk3399_defconfig
index e5c9072c27f..fe120db9b8c 100644
--- a/configs/rock-pi-4-rk3399_defconfig
+++ b/configs/rock-pi-4-rk3399_defconfig
@@ -9,6 +9,7 @@ CONFIG_DEFAULT_DEVICE_TREE="rockchip/rk3399-rock-pi-4a"
 CONFIG_DM_RESET=y
 CONFIG_ROCKCHIP_RK3399=y
 CONFIG_ROCKCHIP_SPI_IMAGE=y
+CONFIG_SPL_DRIVERS_MISC=y
 CONFIG_TARGET_ROCKPI4_RK3399=y
 CONFIG_SYS_LOAD_ADDR=0x800800
 CONFIG_SF_DEFAULT_BUS=1
@@ -25,6 +26,8 @@ CONFIG_DEFAULT_FDT_FILE="rockchip/rk3399-rock-pi-4a.dtb"
 CONFIG_DISPLAY_BOARDINFO_LATE=y
 CONFIG_SPL_MAX_SIZE=0x40000
 # CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+CONFIG_SPL_I2C=y
+CONFIG_SPL_POWER=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0xE0000
 CONFIG_SPL_ATF_NO_PLATFORM_PARAM=y
@@ -53,6 +56,7 @@ CONFIG_ROCKCHIP_GPIO=y
 CONFIG_SYS_I2C_ROCKCHIP=y
 CONFIG_LED=y
 CONFIG_LED_GPIO=y
+CONFIG_SPL_ROCKCHIP_IODOMAIN=y
 CONFIG_MMC_DW=y
 CONFIG_MMC_DW_ROCKCHIP=y
 CONFIG_MMC_SDHCI=y
@@ -71,8 +75,11 @@ CONFIG_NVME_PCI=y
 CONFIG_PHY_ROCKCHIP_INNO_USB2=y
 CONFIG_PHY_ROCKCHIP_TYPEC=y
 CONFIG_PMIC_RK8XX=y
+CONFIG_SPL_PMIC_RK8XX=y
+CONFIG_SPL_DM_REGULATOR=y
 CONFIG_REGULATOR_PWM=y
 CONFIG_REGULATOR_RK8XX=y
+CONFIG_SPL_REGULATOR_RK8XX=y
 CONFIG_PWM_ROCKCHIP=y
 CONFIG_RAM_ROCKCHIP_LPDDR4=y
 CONFIG_SCSI=y
diff --git a/configs/rock-pi-4c-rk3399_defconfig b/configs/rock-pi-4c-rk3399_defconfig
index 4be7b0f8130..1a37190d077 100644
--- a/configs/rock-pi-4c-rk3399_defconfig
+++ b/configs/rock-pi-4c-rk3399_defconfig
@@ -9,6 +9,7 @@ CONFIG_DEFAULT_DEVICE_TREE="rockchip/rk3399-rock-pi-4c"
 CONFIG_DM_RESET=y
 CONFIG_ROCKCHIP_RK3399=y
 CONFIG_ROCKCHIP_SPI_IMAGE=y
+CONFIG_SPL_DRIVERS_MISC=y
 CONFIG_TARGET_ROCKPI4_RK3399=y
 CONFIG_SYS_LOAD_ADDR=0x800800
 CONFIG_SF_DEFAULT_BUS=1
@@ -25,6 +26,8 @@ CONFIG_DEFAULT_FDT_FILE="rockchip/rk3399-rock-pi-4c.dtb"
 CONFIG_DISPLAY_BOARDINFO_LATE=y
 CONFIG_SPL_MAX_SIZE=0x40000
 # CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+CONFIG_SPL_I2C=y
+CONFIG_SPL_POWER=y
 CONFIG_SPL_SPI_LOAD=y
 CONFIG_SYS_SPI_U_BOOT_OFFS=0xE0000
 CONFIG_SPL_ATF_NO_PLATFORM_PARAM=y
@@ -53,6 +56,7 @@ CONFIG_ROCKCHIP_GPIO=y
 CONFIG_SYS_I2C_ROCKCHIP=y
 CONFIG_LED=y
 CONFIG_LED_GPIO=y
+CONFIG_SPL_ROCKCHIP_IODOMAIN=y
 CONFIG_MMC_DW=y
 CONFIG_MMC_DW_ROCKCHIP=y
 CONFIG_MMC_SDHCI=y
@@ -71,8 +75,11 @@ CONFIG_NVME_PCI=y
 CONFIG_PHY_ROCKCHIP_INNO_USB2=y
 CONFIG_PHY_ROCKCHIP_TYPEC=y
 CONFIG_PMIC_RK8XX=y
+CONFIG_SPL_PMIC_RK8XX=y
+CONFIG_SPL_DM_REGULATOR=y
 CONFIG_REGULATOR_PWM=y
 CONFIG_REGULATOR_RK8XX=y
+CONFIG_SPL_REGULATOR_RK8XX=y
 CONFIG_PWM_ROCKCHIP=y
 CONFIG_RAM_ROCKCHIP_LPDDR4=y
 CONFIG_SCSI=y

---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261103-b4-rock-pi-4-spl-iodomain-f6230f4d5eac

Best regards,
-- 
Igor Velkov <iav@iav.lv>


