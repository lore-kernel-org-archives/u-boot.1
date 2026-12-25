Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C5F606A320
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 15:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o0LtHH8X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvGEJHBt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 799D4605D2;
	Sat, 26 Dec 2026 15:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sUDjEZsQtClR; Sat, 26 Dec 2026 15:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 88E3E605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298579;
	b=NW7Et/mDenqMJLKcvliAQa5OmSoTp9LINoqXXjA+ytxdD5bgxWwrTgnkgDlaF5dxYKpo
	 3R7E/Qe27u3gRtKSMH/6DwsIo7Gf+d74uqoFTUxymu1xn2oLAAGWhrCxvrm4bi99n2QHJ
	 mIIzsGtle0eYdRRlsBZMAO2sayh9REepWU+kZD0rq9lws7nbVfWwlxcUm9YGpiJNon+10
	 JiNDefQ1fMznvQlnbvkWR6qYqDyVq36HDKE3iqfcdaSVSD+vyj+yxfTyXwGaV0Zeb/h+r
	 kskgq+ID0Scz7cLdqGDXkVJdwWNXMasENxCT1wtcRSWPJoM/upGXezXvm5Cs9pXWsvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298579;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=X34/2IvAp3bR+HQHutm0C8EewHHWBHCoK7LxHhK1yWg=;
	b=c3uUp24xwnm28jpHGkoVkR7g22bGU2KiOgUelSJSZq4M75FNM670INkd42tfQf3hn5WB
	 vpLyniEfk+NHwzOo834c2Xi7Yl9yMJ6wESROsRAAOCljofsdoE15OTYNyRwkqErWssGqv
	 Ya51PU/2JOq7LHYwSCN5blQ8sYF/mS3Pn9nFptIgL4/+eL8nRFsNQ0GFHh0EZnqTr7DM6
	 KZh38/G4sLgEFPT80PQy333yGI/nzXi4t63ZSt5sjnwe6V1uMx7xoXomTBRrLNlY/ry+O
	 PFe/nzoFCUARFrat6xAEioQPOUCbKDL13120sNZ2kKsuK8E9kPQn01jhdXIvquZzjpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvGEJHBt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798298579;
	bh=X34/2IvAp3bR+HQHutm0C8EewHHWBHCoK7LxHhK1yWg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=o0LtHH8Xjx5wuedVvkWwLaa99CJZyH1VlSWboqTzKujCNplkgW19bP/VtuFCOvfpg
	 TYwudphZMyIM4FNksZQXZGIRyitOLfWg9v8Tv48vm/HYgg5mi6uu/wkKiW/OmsDia1
	 P1bXRfsG+QMUdSiAVhTRzu48iYs679wvbLcJEaEcFvT3X1njHSdxDyue9IjfCoxPM2
	 mPRkk4mm6BETKg+GEX9VeyqQw0hVUJIwgTPc7HNeYNR/4vZs9oFGwz7gaDQ/h7X6sh
	 kB6JAQSm2HrENTyGpjjovGOiu5axgMSiNxO/AE/YQix5n5Le4l8CSwZ9mrynr+YUpP
	 akGc4yYpqH65g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 88E3E605FA;
	Sat, 26 Dec 2026 15:22:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D7AB266
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6FA566065D
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QL-boCRG3dNP for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EEB36605F7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+ricardo.pardini.net@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HvGEJHBt
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EEB36605F7
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A017842467;
 Fri, 25 Dec 2026 23:24:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CF6301F000DB;
 Fri, 25 Dec 2026 23:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241078;
 bh=X34/2IvAp3bR+HQHutm0C8EewHHWBHCoK7LxHhK1yWg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=HvGEJHBteNhWPXhzI4xDYWJ6mLlJKgPGI/c8XivhrmXbb358tu3Xf+qLCTu8wWCDI
 Qx2jOoGSfZNFBFaF/JDTh3+przIUdOEaP0OCbKv8He7pTQxhqMUyWG4uk66ZPMZc/P
 IYg8i7MyT1Ggf2/Z7gm4H1IWusa22wajPfBI26pr1K9v86GPJ+aDE2HS9dOSSDuvty
 bbU7devERLiCrVmGxYv+7nrR0vFQF/O0hFFSEIF5wv/v21eWuyGssceB8li+5ql4cY
 cQb9xdKIb+44mglYLZpn2cBfwISC0NM1hKEEzfBXBnX5QQhcbH3yZnhMEBIBQYWdhO
 ZqIvcOnrtnSwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 600B057AB0;
 Fri, 25 Dec 2026 23:24:37 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 26 Dec 2026 00:24:33 +0100
Subject: [PATCH RFC 2/6] rockchip: Reset to BootROM download mode on hang
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-rockchip-download-key-v1-2-8820397a9455@pardini.net>
References: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
In-Reply-To: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Quentin Schulz <u-boot@0leil.net>, Ricardo Pardini <ricardo@pardini.net>, 
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>, 
 Tianling Shen <cnsztl@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5294;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=3Ar63Jak/L87RR4JQrJ035tfi5GtSZc/DHBuDs+1uOI=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrLvsyhSfwknjY1DO2mVfwGcfkB2nNVuiR+mGfh
 fcSBa+v3JyJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCay77MgAKCRA7Xj/jnsft
 6VKtCACw6D8pQaQcEcT4d93KJPHNSicH/ISdx8Bd0tD8idj/A+8BjulwNIWLEYmmOED0r1WagcK
 Un/QChup/w8jAR2/WIHdKTgSJXT2ETasHIgr0y4U+YA/yR36oLTSjo755PjZHCa8WRlKE8lwA9V
 B3uTcHAqTYvRG/VseMNVgU0QASu3YLOEaDPpUlpA3dLZq0HziUFK2jFnXa1B6CPhn/ilKeZkJf+
 VRhhsb+7xQpjQn6Q+lf4WK3mvHekW9NSISGs590aQwYRKYF/+jWFOLBafs8z36HN1/LDH0qi5HX
 dBPreAx5zXzbbnkJ9ak8EsuFHsqtvA1Z32W4gkcCNymHg8Hi
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
X-Mailman-Approved-At: Sat, 26 Dec 2026 15:22:53 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: ricardo@pardini.net
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jonas Karlman <jonas@kwiboo.se>

Add support to reset to BootROM download mode on hang in U-Boot SPL and
proper. ROCKCHIP_HANG_TO_BROM can be used to enable this feature.

Example when SPL cannot load FIT:

  U-Boot SPL 2024.04-rc1 (Feb 01 2024 - 23:01:12 +0000)
  Trying to boot from MMC1
  mmc_load_image_raw_sector: mmc block read error
  Trying to boot from MMC2
  Card did not respond to voltage select! : -110
  spl: mmc init failed with error: -95
  Trying to boot from MMC1
  mmc_load_image_raw_sector: mmc block read error
  SPL: failed to boot from all boot devices
  ### ERROR ### Please RESET the board ###
  entering download mode ...
  resetting ...

Procedure to start BootROM download mode:
- U-Boot SPL or proper write 0xEF08A53C to BOOT_MODE_REG and then reset
- BootROM loads and run boot code (TPL) from e.g. SPI > eMMC > SD-card
- TPL check for 0xEF08A53C in BOOT_MODE_REG very early, i.e. Rockchip
  TPL blobs check for this value directly at start
- TPL return to BootROM with a return value != 0
- BootROM enter download mode

Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
Link: https://lore.kernel.org/r/20240202001221.531207-1-jonas@kwiboo.se
[rpardini: rebased, SOC_CON1 part split out, default n and no generic
 defconfig changes, add Kconfig help]
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 arch/arm/mach-rockchip/Kconfig     | 21 +++++++++++++++++++++
 arch/arm/mach-rockchip/Makefile    |  7 +++----
 arch/arm/mach-rockchip/boot_mode.c | 25 ++++++++++++++++++++-----
 3 files changed, 44 insertions(+), 9 deletions(-)

diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index c1dbcce1e27..5d22af3b3fe 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -740,6 +740,27 @@ config TPL_ROCKCHIP_EARLYRETURN_TO_BROM
 	  This enables support code in the BOOT0 hook for the TPL stage
 	  to allow multiple entries.
 
+config ROCKCHIP_HANG_TO_BROM
+	bool "Reset to BootROM download mode on hang"
+	select SHOW_BOOT_PROGRESS
+	help
+	  Write BOOT_BROM_DOWNLOAD to the boot mode register and reset when
+	  U-Boot proper reports BOOTSTAGE_ID_NEED_RESET, e.g. on hang(). The
+	  first boot stage then returns to the BootROM, which enters download
+	  (MaskROM) mode, so the board can be recovered over USB.
+
+	  This gives low-level access to the board over USB after any
+	  failure, so only enable it where that is acceptable.
+
+config SPL_ROCKCHIP_HANG_TO_BROM
+	bool "Reset to BootROM download mode on hang in SPL"
+	default y if ROCKCHIP_HANG_TO_BROM
+	select SPL_SHOW_BOOT_PROGRESS
+	help
+	  Same as ROCKCHIP_HANG_TO_BROM, for U-Boot SPL: reset to BootROM
+	  download (MaskROM) mode when SPL hangs, e.g. when it cannot load
+	  the next stage from any boot device.
+
 config SPL_MMC
 	default y if !SPL_ROCKCHIP_BACK_TO_BROM
 
diff --git a/arch/arm/mach-rockchip/Makefile b/arch/arm/mach-rockchip/Makefile
index d3bc0689f89..44a2f3cd531 100644
--- a/arch/arm/mach-rockchip/Makefile
+++ b/arch/arm/mach-rockchip/Makefile
@@ -16,16 +16,15 @@ obj-tpl-$(CONFIG_ROCKCHIP_PX30) += px30-board-tpl.o spl_common.o
 obj-spl-$(CONFIG_ROCKCHIP_RK3036) += rk3036-board-spl.o spl_common.o
 
 ifeq ($(CONFIG_XPL_BUILD)$(CONFIG_TPL_BUILD),)
+obj-$(CONFIG_ROCKCHIP_COMMON_BOARD) += board.o
+endif
 
+ifeq ($(CONFIG_TPL_BUILD),)
 # Always include boot_mode.o, as we bypass it (i.e. turn it off)
 # inside of boot_mode.c when CONFIG_ROCKCHIP_BOOT_MODE_REG is 0.  This way,
 # we can have the preprocessor correctly recognise both 0x0 and 0
 # meaning "turn it off".
 obj-y += boot_mode.o
-obj-$(CONFIG_ROCKCHIP_COMMON_BOARD) += board.o
-endif
-
-ifeq ($(CONFIG_TPL_BUILD),)
 obj-$(CONFIG_DISPLAY_CPUINFO) += cpu-info.o
 endif
 
diff --git a/arch/arm/mach-rockchip/boot_mode.c b/arch/arm/mach-rockchip/boot_mode.c
index 6feda78ce5d..35ee33b3cd8 100644
--- a/arch/arm/mach-rockchip/boot_mode.c
+++ b/arch/arm/mach-rockchip/boot_mode.c
@@ -4,6 +4,7 @@
  */
 
 #include <adc.h>
+#include <bootstage.h>
 #include <command.h>
 #include <env.h>
 #include <log.h>
@@ -26,12 +27,19 @@ __weak void rockchip_boot_mode_prepare_dnl_reset(void)
 {
 }
 
-void set_back_to_bootrom_dnl_flag(void)
+static void set_back_to_bootrom_dnl_flag(void)
 {
 	rockchip_boot_mode_prepare_dnl_reset();
 	writel(BOOT_BROM_DOWNLOAD, CONFIG_ROCKCHIP_BOOT_MODE_REG);
 }
 
+static void rockchip_reset_to_dnl_mode(void)
+{
+	puts("entering download mode ...\n");
+	set_back_to_bootrom_dnl_flag();
+	do_reset(NULL, 0, 0, NULL);
+}
+
 /*
  * detect download key status by adc, most rockchip
  * based boards use adc sample the download key status,
@@ -79,12 +87,19 @@ __weak int rockchip_dnl_key_pressed(void)
 #endif
 }
 
-void rockchip_dnl_mode_check(void)
+#if CONFIG_IS_ENABLED(ROCKCHIP_HANG_TO_BROM)
+void show_boot_progress(int val)
+{
+	if (val == -BOOTSTAGE_ID_NEED_RESET)
+		rockchip_reset_to_dnl_mode();
+}
+#endif
+
+static void rockchip_dnl_mode_check(void)
 {
 	if (rockchip_dnl_key_pressed()) {
-		printf("download key pressed, entering download mode...");
-		set_back_to_bootrom_dnl_flag();
-		do_reset(NULL, 0, 0, NULL);
+		puts("download key pressed, ");
+		rockchip_reset_to_dnl_mode();
 	}
 }
 

-- 
2.56.1


