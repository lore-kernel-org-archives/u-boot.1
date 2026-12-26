Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE46606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 00:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XCdo6O5b;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ptk2x+T3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C22B640656;
	Sat, 26 Dec 2026 00:43:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9e6o1p74e3Gi; Sat, 26 Dec 2026 00:43:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 00CE8402D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798245788;
	b=VRCzpdQqgcAdSU0VwMUKaa6IG3+jYWEqNzANryXffKSTm7DPB0dKdyuvDh7CW8yIpjVm
	 5tKu/qvsqRhvjIcpZ99gNTSfb7c0QOOM720gklt6zR2VP5siTD1746PhMD3Qvfi658IaT
	 e9B2EYkXmz+jT3nm1pu/s8Z+LXGqIMXACLBGssHtQpYpRHfDPwhW2aG+ivb3NJfHJiJXx
	 qxqhICd+UWMeFDqfgwYzlv3y92/A0DRghXyxZLrUEnAKKJ7b30BsRdfcIhdPVfO84mkkW
	 GKQpysV5MXcL2Nmt+Izs7A7KwRRPrRSAmuLRWLl5Z4RSiGqfv3ShREtqgnjX6YHNV+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798245788;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMAE-Envelope:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=L+e9fjsQEROyXnrm47HY+b81xYEiBfAn1Pf++idCS0Y=;
	b=F2kZqNKO98sBOuTnh8tLcpBT9fE4ZFb1KxZ3+eTzKupE/5cosSlreAllDePA0MrFmoTA
	 RAAnLXeTvcUS7HyvjUnVShsJqULVxhZB06JpXKGmGkq1Op9mD8Rscr2PR/qtYJ0eWLU11
	 LRjP43sia4i94Pi8z6fpurgSd880KZ06fS6xYrBb/xI953a1nNy2oZuA227SLtXixUC7P
	 wbwn+wxJuQl94Yda3VtX6X5u76SUZvVd1pui9wdKLQ8KSbGAVHJXLyeolVHPuXBeIW7dH
	 awaBvudccwvNQsP/s1JK7t+YHCW5aZYGI8HmZ2bmc7M27tEyXRYmCnp9c+dKLuV/SaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798245788;
	bh=L+e9fjsQEROyXnrm47HY+b81xYEiBfAn1Pf++idCS0Y=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XCdo6O5bqZTnrh4lhA0vlfNiTcWIEjKZjlKut8anpbzphNjwmRW0fHY+Q04fWtuNG
	 IFNV8TTVGQN3ogH6FEPoUBaH6pr9l0ChsTCjCk2YnnG+Em/PQi37mreAZozdtreufJ
	 TakRF+3YzEVvODrAR0VmpbcpaHj9Tj1LjSXEnqrQpbWTA0qU/KRSdVxV789DLKbEvw
	 p7VV34h5v2jPOtXgywLavwgpPf7CVil/BHBOxlvOEVu4MW6yRXl59o3TF8L+6TaHxT
	 DrPDbXtNYHzOJntsWO23Z7Vpw67ml/CPKfScNGzAu6RL4y0s0Yq/wzNe52yV2QTHql
	 SMOfwyD5O7FWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00CE8402D6;
	Sat, 26 Dec 2026 00:43:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B182345
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:43:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F092A60639
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:43:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wi7oj543SNzz for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 00:43:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6C8B16062C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Sat, 26 Dec 2026 00:43:04 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Ptk2x+T3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6C8B16062C
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 00:43:03 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hFrBxzvD8FYYXhFrBxQnx2; Sat, 26 Dec 2026 01:41:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798245718; bh=oi4+aRmQ6n04mxIAiv5PooaJnoplTatPLCVu8WzEe2k=;
 h=From:To:Subject:Date:MIME-Version;
 b=Ptk2x+T3lISb4DmeT3Ek188W46fYqUXREsd5Bw+GPQGzeLj7If1rU8xjaFQyo2jrj
 In0Beh48GpRf45z21Jw7fjSenrobuqdp73HfRms2UySGow/PTANXajbj7Y+px06Y9I
 AeYG177P8+JYEVHoDi4+RMsxu8bFH6De9Yl7k/TUN2O6yG1koj8BdTPqiBkHS8/B+L
 7niRzcv6W+PY7C+zGOFPjGGd1OzZtSS5F8E6PJdivP3RdTvgv/ZguYllgficAm+9Rg
 6d97yD6ZWdfXWYTKRNUY7BsJDkeX0kODA4HI2VtES6vBRst3qFWToc1GonsWuOdFKY
 /QaZ3fRiZej3A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: u-boot@lists.u-boot-project.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>
Subject: [PATCH] power: axp: add AXP858 SPL support
Date: Sat, 26 Dec 2026 01:41:57 +0100
Message-ID: <20261226004157.160312-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfPHpUFmBshzApjD5mcmHPhYLNHOYLz1UhBxO5Spe22R1dzpTbliAYw/+eg8OAsVi8IYI+SHcsbVt5xt/r0Gpw6RQIb5vlk1M9BSZuLx52PV1VZpKes8h
 n8yG3OFfgLxNCdhNMomdEti0Oyjy6uuw5Cq3aA+gfGEZcQXhI3+FOQJc5ftlFKtOGiibdh+4r3dMJ0WZ4M9KTgL4RLwNjVWnHCtQQ2BvGV1nXEolztMGrwWI
 /jn1x1TbmTe0ETDYUyqaHiSO4QycyTZa6lPh8xOV8td+lI04k0WmtTld83sZ2c42SEIW94KeYSPNeWNLnkPqqtimD41MuFa5KyOy0xP+jMD76MPR132EloGh
 NcH0jbClFIP19gGknSfhpGL2YaBj1CgGm/S8+aI4X2r+PkZYaN0/dQW/VOv13d1x8P0Kxuq1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AXP858, also sold as AXP853T, is used on T507 boards such as the
Rongpin PRO-T507. It is reached on the R_I2C bus at address 0x36, like
the AXP305 of other H616 boards, and its chip ID is 0x44 in register 3.

Several of its outputs that a T507 board needs are off at power-up, so
the SPL has to switch them on:
- DCDC4, VDD-GPU: without it the GPU cannot be used;
- BLDO1, VCC-HDMI in Allwinner's T507 reference design;
- BLDO4, CLDO2 and CLDO3, which in that design supply the PE, PG and
  PI GPIO banks (VCC-PE, VCC-PG, VCC-PI).

Add the AXP858 to the generic SPL driver, with its DCDC1-DCDC5,
BLDO1-BLDO5 and CLDO1-CLDO3 registers taken from the datasheet, and let
the SPL program DCDC4 (0.9V by default), BLDO1, BLDO4, CLDO2 and CLDO3.
The other regulators keep their power-up settings.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
AI assistance: I used Claude Code (Claude Opus 5.5) to write this patch
from the AXP858 datasheet and Rongpin's SDK, and to draft the commit
message. I reviewed the result and tested it on the Rongpin PRO-T507:
the SPL switches on DCDC4, BLDO1, BLDO4, CLDO2 and CLDO3 and the board
boots Linux. Build-tested on orangepi_zero2 (AXP305) and pine64_plus
(AXP803) as well.

 board/sunxi/board.c     |  9 +++++-
 drivers/power/Kconfig   | 55 ++++++++++++++++++++++++++++++++++-
 drivers/power/Makefile  |  1 +
 drivers/power/axp_spl.c | 64 ++++++++++++++++++++++++++++++++++++-----
 include/axp_pmic.h      |  2 ++
 5 files changed, 122 insertions(+), 9 deletions(-)

diff --git a/board/sunxi/board.c b/board/sunxi/board.c
index fb55dc7eb8b..900652d9cca 100644
--- a/board/sunxi/board.c
+++ b/board/sunxi/board.c
@@ -586,7 +586,7 @@ void sunxi_board_init(void)
 	defined CONFIG_AXP221_POWER || defined CONFIG_AXP305_POWER || \
 	defined CONFIG_AXP809_POWER || defined CONFIG_AXP818_POWER || \
 	defined CONFIG_AXP313_POWER || defined CONFIG_AXP717_POWER || \
-	defined CONFIG_AXP803_POWER
+	defined CONFIG_AXP803_POWER || defined CONFIG_AXP858_POWER
 	power_failed = axp_init();
 
 	if (IS_ENABLED(CONFIG_AXP_DISABLE_BOOT_ON_POWERON) && !power_failed) {
@@ -648,6 +648,13 @@ void sunxi_board_init(void)
 	power_failed |= axp_set_fldo(3, CONFIG_AXP_FLDO3_VOLT);
 #endif
 
+#ifdef CONFIG_AXP858_POWER
+	power_failed |= axp_set_bldo(1, CONFIG_AXP_BLDO1_VOLT);
+	power_failed |= axp_set_bldo(4, CONFIG_AXP_BLDO4_VOLT);
+	power_failed |= axp_set_cldo(2, CONFIG_AXP_CLDO2_VOLT);
+	power_failed |= axp_set_cldo(3, CONFIG_AXP_CLDO3_VOLT);
+#endif
+
 #if defined CONFIG_AXP809_POWER || defined CONFIG_AXP818_POWER
 	power_failed |= axp_set_sw(IS_ENABLED(CONFIG_AXP_SW_ON));
 #endif
diff --git a/drivers/power/Kconfig b/drivers/power/Kconfig
index b3fd0232938..7a93c6e9c6b 100644
--- a/drivers/power/Kconfig
+++ b/drivers/power/Kconfig
@@ -111,6 +111,15 @@ config AXP313_POWER
 	  Select this to enable support for the AXP313 PMIC found on some
 	  H616 boards.
 
+config AXP858_POWER
+	bool "axp858 pmic support"
+	depends on MACH_SUN50I_H616
+	select AXP_PMIC_BUS
+	select CMD_POWEROFF
+	help
+	  Select this to enable support for the AXP858 PMIC, also sold as
+	  AXP853T, found on some H616 and T507 boards.
+
 config AXP717_POWER
 	bool "axp717 pmic support"
 	select AXP_PMIC_BUS
@@ -163,6 +172,7 @@ config AXP_I2C_ADDRESS
 	depends on ARCH_SUNXI && !SUNXI_NO_PMIC
 	default 0x36 if AXP305_POWER
 	default 0x36 if AXP313_POWER
+	default 0x36 if AXP858_POWER
 	default 0x36 if AXP318W_POWER
 	default 0x30 if AXP152_POWER
 	default 0x34
@@ -233,12 +243,13 @@ config AXP_DCDC3_VOLT
 
 config AXP_DCDC4_VOLT
 	int "axp pmic dcdc4 voltage"
-	depends on AXP152_POWER || AXP221_POWER || AXP809_POWER || AXP305_POWER
+	depends on AXP152_POWER || AXP221_POWER || AXP809_POWER || AXP305_POWER || AXP858_POWER
 	default 1250 if AXP152_POWER
 	default 1200 if MACH_SUN6I
 	default 0 if MACH_SUN8I
 	default 900 if MACH_SUN9I
 	default 1500 if AXP305_POWER
+	default 900 if AXP858_POWER
 	help
 	  Set the voltage (mV) to program the axp pmic dcdc4 at, set to 0 to
 	  disable dcdc4.
@@ -248,6 +259,8 @@ config AXP_DCDC4_VOLT
 	  On A80 boards dcdc4 powers VDD-SYS, HDMI, USB OTG and should be 0.9V.
 	  On A83T boards dcdc4 is used for VDD-GPU.
 	  On H616 boards dcdcd is used for VCC-DRAM.
+	  On boards with an axp858 (axp853t) dcdc4 is usually VDD-GPU, which is
+	  off at power-up, and should be 0.9V.
 
 config AXP_DCDC5_VOLT
 	int "axp pmic dcdc5 voltage"
@@ -449,6 +462,46 @@ config AXP_FLDO3_VOLT
 	  Set the voltage (mV) to program the axp pmic fldo3 at, set to 0 to
 	  disable fldo3.
 
+config AXP_BLDO1_VOLT
+	int "axp pmic bldo1 voltage"
+	depends on AXP858_POWER
+	default 0
+	help
+	  Set the voltage (mV) to program the axp pmic bldo1 at, set to 0 to
+	  disable bldo1.
+	  On T507 boards following the Allwinner reference design, bldo1 is
+	  VCC-HDMI and should be 1.8V.
+
+config AXP_BLDO4_VOLT
+	int "axp pmic bldo4 voltage"
+	depends on AXP858_POWER
+	default 0
+	help
+	  Set the voltage (mV) to program the axp pmic bldo4 at, set to 0 to
+	  disable bldo4.
+	  On T507 boards following the Allwinner reference design, bldo4 is
+	  VCC-PE, the supply of the PE GPIO bank, and is usually 1.8V.
+
+config AXP_CLDO2_VOLT
+	int "axp pmic cldo2 voltage"
+	depends on AXP858_POWER
+	default 0
+	help
+	  Set the voltage (mV) to program the axp pmic cldo2 at, set to 0 to
+	  disable cldo2.
+	  On T507 boards following the Allwinner reference design, cldo2 is
+	  VCC-PG, the supply of the PG GPIO bank (SDIO Wi-Fi, UART1).
+
+config AXP_CLDO3_VOLT
+	int "axp pmic cldo3 voltage"
+	depends on AXP858_POWER
+	default 0
+	help
+	  Set the voltage (mV) to program the axp pmic cldo3 at, set to 0 to
+	  disable cldo3.
+	  On T507 boards following the Allwinner reference design, cldo3 is
+	  VCC-PI, the supply of the PI GPIO bank (RGMII Ethernet).
+
 config AXP_SW_ON
 	bool "axp pmic sw on"
 	depends on AXP809_POWER || AXP818_POWER
diff --git a/drivers/power/Makefile b/drivers/power/Makefile
index 1a54898c874..38e3e103bb0 100644
--- a/drivers/power/Makefile
+++ b/drivers/power/Makefile
@@ -16,6 +16,7 @@ obj-$(CONFIG_AXP305_POWER)	+= axp_spl.o
 obj-$(CONFIG_AXP313_POWER)	+= axp_spl.o
 obj-$(CONFIG_AXP318W_POWER)	+= axp_spl.o
 obj-$(CONFIG_AXP717_POWER)	+= axp_spl.o
+obj-$(CONFIG_AXP858_POWER)	+= axp_spl.o
 obj-$(CONFIG_AXP809_POWER)	+= axp809.o
 obj-$(CONFIG_AXP818_POWER)	+= axp818.o
 obj-$(CONFIG_AXP803_POWER)	+= axp_spl.o
diff --git a/drivers/power/axp_spl.c b/drivers/power/axp_spl.c
index 0162ef5e4cc..93501007566 100644
--- a/drivers/power/axp_spl.c
+++ b/drivers/power/axp_spl.c
@@ -103,6 +103,36 @@ static const struct axp_reg_desc_spl axp_spl_dcdc_regulators[] = {
 #define AXP_SHUTDOWN_REG	0x32
 #define AXP_SHUTDOWN_MASK	BIT(7)
 
+#elif defined(CONFIG_AXP858_POWER)				/* AXP858 */
+
+static const struct axp_reg_desc_spl axp_spl_dcdc_regulators[] = {
+	{ 0x10, BIT(0), 0x13, 0x1f, 1500, 3400, 100, NA },
+	{ 0x10, BIT(1), 0x14, 0x7f,  500, 1540,  10, 70 },
+	{ 0x10, BIT(2), 0x15, 0x7f,  500, 1540,  10, 70 },
+	{ 0x10, BIT(3), 0x16, 0x7f,  500, 1540,  10, 70 },
+	{ 0x10, BIT(4), 0x17, 0x7f,  800, 1840,  10, 32 },
+};
+
+static const struct axp_reg_desc_spl axp_spl_bldo_regulators[] = {
+	{ 0x11, BIT(5), 0x24, 0x1f,  700, 3300, 100, NA },
+	{ 0x11, BIT(6), 0x25, 0x1f,  700, 3300, 100, NA },
+	{ 0x11, BIT(7), 0x26, 0x1f,  700, 3300, 100, NA },
+	{ 0x12, BIT(0), 0x27, 0x1f,  700, 3300, 100, NA },
+	{ 0x12, BIT(1), 0x28, 0x1f,  700, 3300, 100, NA },
+};
+
+static const struct axp_reg_desc_spl axp_spl_cldo_regulators[] = {
+	{ 0x12, BIT(2), 0x29, 0x1f,  700, 3300, 100, NA },
+	{ 0x12, BIT(3), 0x2a, 0x1f,  700, 3300, 100, NA },
+	{ 0x12, BIT(4), 0x2b, 0x1f,  700, 3300, 100, NA },
+};
+
+#define AXP_CHIP_VERSION	0x3
+#define AXP_CHIP_VERSION_MASK	0xcf
+#define AXP_CHIP_ID		0x44
+#define AXP_SHUTDOWN_REG	0x32
+#define AXP_SHUTDOWN_MASK	BIT(7)
+
 #else
 
 	#error "Please define the regulator registers in axp_spl_regulators[]."
@@ -127,16 +157,10 @@ static u8 axp_mvolt_to_cfg(int mvolt, const struct axp_reg_desc_spl *reg)
 	return reg->split + mvolt / (reg->step_mV * 2);
 }
 
-static int axp_set_dcdc(int dcdc_num, unsigned int mvolt)
+static int axp_set_reg(const struct axp_reg_desc_spl *reg, unsigned int mvolt)
 {
-	const struct axp_reg_desc_spl *reg;
 	int ret;
 
-	if (dcdc_num < 1 || dcdc_num > ARRAY_SIZE(axp_spl_dcdc_regulators))
-		return -EINVAL;
-
-	reg = &axp_spl_dcdc_regulators[dcdc_num - 1];
-
 	if (mvolt == 0)
 		return pmic_bus_clrbits(reg->enable_reg, reg->enable_mask);
 
@@ -147,6 +171,32 @@ static int axp_set_dcdc(int dcdc_num, unsigned int mvolt)
 	return pmic_bus_setbits(reg->enable_reg, reg->enable_mask);
 }
 
+static int axp_set_dcdc(int dcdc_num, unsigned int mvolt)
+{
+	if (dcdc_num < 1 || dcdc_num > ARRAY_SIZE(axp_spl_dcdc_regulators))
+		return -EINVAL;
+
+	return axp_set_reg(&axp_spl_dcdc_regulators[dcdc_num - 1], mvolt);
+}
+
+#ifdef CONFIG_AXP858_POWER
+int axp_set_bldo(int bldo_num, unsigned int mvolt)
+{
+	if (bldo_num < 1 || bldo_num > ARRAY_SIZE(axp_spl_bldo_regulators))
+		return -EINVAL;
+
+	return axp_set_reg(&axp_spl_bldo_regulators[bldo_num - 1], mvolt);
+}
+
+int axp_set_cldo(int cldo_num, unsigned int mvolt)
+{
+	if (cldo_num < 1 || cldo_num > ARRAY_SIZE(axp_spl_cldo_regulators))
+		return -EINVAL;
+
+	return axp_set_reg(&axp_spl_cldo_regulators[cldo_num - 1], mvolt);
+}
+#endif
+
 int axp_set_dcdc1(unsigned int mvolt)
 {
 	return axp_set_dcdc(1, mvolt);
diff --git a/include/axp_pmic.h b/include/axp_pmic.h
index 5df0e269b9d..689fede58f5 100644
--- a/include/axp_pmic.h
+++ b/include/axp_pmic.h
@@ -56,6 +56,8 @@ int axp_set_aldo4(unsigned int mvolt);
 int axp_set_dldo(int dldo_num, unsigned int mvolt);
 int axp_set_eldo(int eldo_num, unsigned int mvolt);
 int axp_set_fldo(int fldo_num, unsigned int mvolt);
+int axp_set_bldo(int bldo_num, unsigned int mvolt);
+int axp_set_cldo(int cldo_num, unsigned int mvolt);
 int axp_set_sw(bool on);
 int axp_init(void);
 int axp_get_sid(unsigned int *sid);

base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
-- 
2.47.3

