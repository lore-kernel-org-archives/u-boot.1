Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDB9606A320
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 15:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BkKs68A8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvnNQK5J
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D9D240644;
	Sat, 26 Dec 2026 15:23:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XkHC6dyzzAI2; Sat, 26 Dec 2026 15:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 501B24062D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298581;
	b=cYvjbBXCY8KXzasxObm/8aXIDHHNX6MzJLwQ43LGhoZ/aQg5FvZmOtScvLthMMGLSnYG
	 Cz+B85jAAMjw0G1EDNJcXjdvO3l8jpWM4aZmsZLk2QDUIq8eBQAm10Exw1HT4ylkXrmj6
	 2jiP8df4Dw7IA6ck/TslmAs9cv6dpIvO9W0EBlYXrsDA5cAks5Bo/XsWCNEG/T3WMmtQF
	 lI8JjM4k5w5OFNo4TOcl2Jzofu6aykl3eOXiE0ZzYbXWIZoB7xPkzIaNDdD4WF+FJiBEc
	 TE7s+8a4cS933sTkBS9ZpeirA9MSwFMHXNfVQw8wtbiEFa76U9JWshclLK1xRzvH5ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298581;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=qRv1Fr9sr3Fl7EeIZmvOxj1vBniZfvRK6t6Uq10eSL4=;
	b=NMb2rocFkK7CORgLXD4lbAEVnoiDK45RxotnY4DrJm6fGh1pVsa2hoOb3rLZPXJzNKO/
	 ONMQLDxvLGM7w4ZxTe0kG5WjeG6LN7N3uZeKSQ/QCrRJ6IaZMcKvuLbaEWCS1Ov7hVFdH
	 yeBbRY/HIKF6kkqX7aPyRaqlgmISiNS+OgP8DaY0adSW4FZ/V9g758I5smexWbZciAww1
	 N5CbuQBVK6hV54Myy2BZnNcLIA2myBPYCQWD31bzRxuN2+dB2zNlsKsmi34PXBMzvhRjp
	 boVlXmTmBmG4dacp9ddp7jHieSWSrBZnn8lU4sl4+CtFbBN83imVtbyOztPHFXNx95g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798298581;
	bh=qRv1Fr9sr3Fl7EeIZmvOxj1vBniZfvRK6t6Uq10eSL4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BkKs68A8BXskNI9d1O7U53RfKpxXNAqLqBtg+i3+Auw2BiVDCuhJDCLsaoaVu6D5o
	 Z7aj4OvXNc8dDNGVGJZ1pv1GQy3bteSmX2W9fPuWDEWli4DWZNblAcpgAD48bjxlMC
	 rwH3pOEmRS7Kojw+9+PLeZ9ZYbUp5QJSZ7iopZ5zhiPwZjAmjcOCGJRhaXxbl3nn4q
	 bQfohBQLiOIrgQuHnHFDOvfBIDvbKMwpd3dWXn+SFnukmvqG0l5TqS7s33yQmEhIp6
	 jnT09Os8namiPgvmhDp/TrsZ0nURF9bUF73d3KpiG7TiKvJjVsHltjuOnWwW137HBf
	 A8SVYqtomNegw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 501B24062D;
	Sat, 26 Dec 2026 15:23:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D0B03C4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7DFC1605F7
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9dH-38RkulWC for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8BFAB60652
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+ricardo.pardini.net@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=SvnNQK5J
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8BFAB60652
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 23:24:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1266D60CE5;
 Fri, 25 Dec 2026 23:24:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 18C0B1F000DC;
 Fri, 25 Dec 2026 23:24:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241078;
 bh=qRv1Fr9sr3Fl7EeIZmvOxj1vBniZfvRK6t6Uq10eSL4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=SvnNQK5JhsY5E0mzorDyd+/Mv7+g+Y7IfA0Qu9hkDSYezNjR0GXCfgvRlCF/Z4EJy
 eWBv6DBJyBXOG6ge1SeRyc0IkObhiRB5wvn6aOyxfbTCjlva4Qb6nnKr1yEeDmQ6ZW
 HEB8Sx9yYdT30krAfaIcyHjEf+KKFl6j2Yd/vEYhoWBOlhOJedgiYDD4tNFtEtDL+v
 JNPmQG+9Ah3S1wwBgtRtH6Vj9CljU75L/TgDOzRgXcyfzpDzYC1US1AvU7jEWgwceB
 vLoaTv3XvL2yJnqQzyod/zb80V5HVnR4nYG/Wd2xliBXJDmDde1Jify+yKqO/qOS6/
 CGgcFibcsZpUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9DFA557AB4;
 Fri, 25 Dec 2026 23:24:37 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sat, 26 Dec 2026 00:24:34 +0100
Subject: [PATCH RFC 3/6] rockchip: boot_mode: Add download key actions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-rockchip-download-key-v1-3-8820397a9455@pardini.net>
References: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
In-Reply-To: <20261226-rockchip-download-key-v1-0-8820397a9455@pardini.net>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Quentin Schulz <u-boot@0leil.net>, Ricardo Pardini <ricardo@pardini.net>, 
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>, 
 Tianling Shen <cnsztl@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4764;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=Jvd4kAB4KNEpGF7X2b/KKRLrrJUwu9FMXsRPDb6fW1E=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrLvsynijsVjm5RToswFjL2v/KFj+Lyx3LYOIBG
 R2gBADNNOeJATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCay77MgAKCRA7Xj/jnsft
 6dioCACoWebdnlD1D9MINRiiPmeBb2sbct5KTKFS7GHJgs3NfOa+KlmpSeIc9bGZn3iUSl/906I
 pF+cXCUiuK7OFwE6Bd8S3KTkYqCFS7Qs4jA/Ey+TZKBL35pCVbEjsoz0SPI3g5lRnnhrKz59C4O
 FiEZtvUxHspR/g8lK0Gkl3QQS3LPuWQR0kq0IZmQcfyRUJMblQN7x/xVDRRoDXsLnod0uwYThQP
 fylUSAT3UfasURlMbW7WHhjpekA6Rnm1LtN5JKSaWohS745Fui6IWf/SKOQUt+BYcHv5PmgY8OO
 MT5Sw3Ll2qO7PpPFrQstWrjm0CrpZ+AMi88lI9/GaxUhkjBJ
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Content-Transfer-Encoding: 7bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

The download key always resets to BootROM download (MaskROM) mode.
That needs a USB host with rkdeveloptool or RKDevTool and a loader,
while a board that already runs U-Boot can just as well export its
eMMC over USB itself.

Add a Kconfig choice for what the download key does: reset to BootROM
download mode (default, as before), run "ums 0 <args>" or run
"rockusb 0 <args>", with the arguments in
ROCKCHIP_RECOVERY_ACTION_ARGS (default "mmc 0"). The ums and rockusb
actions run right away from setup_boot_mode(), without a reset, and
boot continues when they are interrupted with Ctrl-C.

setup_boot_mode() runs before cli_init(), so run them through the simple
command parser: Hush is not set up yet, and the modern one would use a
NULL pointer.

The BOOT_UMS boot mode is left as is.

Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 arch/arm/mach-rockchip/Kconfig     | 37 +++++++++++++++++++++++++++
 arch/arm/mach-rockchip/boot_mode.c | 51 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 87 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index 5d22af3b3fe..13b53fdac2a 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -658,6 +658,43 @@ config ROCKCHIP_BOOT_MODE_REG
 	  The Soc will enter to different boot mode(defined in asm/arch-rockchip/boot_mode.h)
 	  according to the value from this register.
 
+choice
+	prompt "Action when the download key is pressed at boot"
+	default ROCKCHIP_RECOVERY_ACTION_BOOTROM
+	help
+	  What U-Boot proper does when it finds the download (recovery) key
+	  pressed at boot.
+
+config ROCKCHIP_RECOVERY_ACTION_BOOTROM
+	bool "Reset to BootROM download (MaskROM) mode"
+	help
+	  Write BOOT_BROM_DOWNLOAD to the boot mode register and reset, so
+	  the BootROM enters download (MaskROM) mode.
+
+config ROCKCHIP_RECOVERY_ACTION_UMS
+	bool "Export a block device as USB mass storage (ums)"
+	depends on CMD_USB_MASS_STORAGE
+	help
+	  Run "ums 0 <ROCKCHIP_RECOVERY_ACTION_ARGS>". Boot continues when
+	  ums is interrupted with Ctrl-C.
+
+config ROCKCHIP_RECOVERY_ACTION_ROCKUSB
+	bool "Export a block device over Rockchip USB (rockusb)"
+	depends on CMD_ROCKUSB
+	help
+	  Run "rockusb 0 <ROCKCHIP_RECOVERY_ACTION_ARGS>", for use with
+	  rkdeveloptool. Boot continues when rockusb is interrupted with
+	  Ctrl-C.
+
+endchoice
+
+config ROCKCHIP_RECOVERY_ACTION_ARGS
+	string "Device for the ums and rockusb recovery actions"
+	default "mmc 0"
+	help
+	  The "<devtype> <dev>" arguments passed to ums or rockusb by the
+	  ums and rockusb recovery actions, e.g. "mmc 0".
+
 config ROCKCHIP_RK8XX_DISABLE_BOOT_ON_POWERON
 	bool "Disable device boot on power plug-in"
 	depends on PMIC_RK8XX
diff --git a/arch/arm/mach-rockchip/boot_mode.c b/arch/arm/mach-rockchip/boot_mode.c
index 35ee33b3cd8..60e11ec0863 100644
--- a/arch/arm/mach-rockchip/boot_mode.c
+++ b/arch/arm/mach-rockchip/boot_mode.c
@@ -5,6 +5,7 @@
 
 #include <adc.h>
 #include <bootstage.h>
+#include <cli.h>
 #include <command.h>
 #include <env.h>
 #include <log.h>
@@ -87,6 +88,54 @@ __weak int rockchip_dnl_key_pressed(void)
 #endif
 }
 
+enum rockchip_recovery_action {
+	RECOVERY_ACTION_BOOTROM,
+	RECOVERY_ACTION_UMS,
+	RECOVERY_ACTION_ROCKUSB,
+};
+
+static enum rockchip_recovery_action rockchip_recovery_action(const char **args)
+{
+	*args = CONFIG_ROCKCHIP_RECOVERY_ACTION_ARGS;
+
+	if (IS_ENABLED(CONFIG_ROCKCHIP_RECOVERY_ACTION_UMS))
+		return RECOVERY_ACTION_UMS;
+	if (IS_ENABLED(CONFIG_ROCKCHIP_RECOVERY_ACTION_ROCKUSB))
+		return RECOVERY_ACTION_ROCKUSB;
+
+	return RECOVERY_ACTION_BOOTROM;
+}
+
+static void rockchip_recovery_run(const char *cmd, const char *args)
+{
+	char buf[64];
+
+	snprintf(buf, sizeof(buf), "%s 0 %s", cmd, args);
+	printf("running \"%s\" ...\n", buf);
+	/* This runs before cli_init(): the Hush parser is not set up yet */
+	cli_simple_run_command(buf, 0);
+}
+
+static void rockchip_recovery(void)
+{
+	enum rockchip_recovery_action action;
+	const char *args;
+
+	action = rockchip_recovery_action(&args);
+
+	switch (action) {
+	case RECOVERY_ACTION_UMS:
+		rockchip_recovery_run("ums", args);
+		break;
+	case RECOVERY_ACTION_ROCKUSB:
+		rockchip_recovery_run("rockusb", args);
+		break;
+	default:
+		rockchip_reset_to_dnl_mode();
+		break;
+	}
+}
+
 #if CONFIG_IS_ENABLED(ROCKCHIP_HANG_TO_BROM)
 void show_boot_progress(int val)
 {
@@ -99,7 +148,7 @@ static void rockchip_dnl_mode_check(void)
 {
 	if (rockchip_dnl_key_pressed()) {
 		puts("download key pressed, ");
-		rockchip_reset_to_dnl_mode();
+		rockchip_recovery();
 	}
 }
 

-- 
2.56.1


