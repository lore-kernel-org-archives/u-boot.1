Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88908606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 19:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sOed+6yK;
	dkim=pass (1024-bit key, unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=h0TJcvLN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CBCF540B86;
	Wed, 23 Dec 2026 19:50:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5bz-UgBkvWmK; Wed, 23 Dec 2026 19:50:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DF07540B77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798055445;
	b=CjBnLu++7cZuHpWLyunfF6E9EQEO45OZSLuIavV7Gr8SuRUw/GqLZmOQjOjxIHjYUciS
	 kPkU4aQPGyxlm+Z/V9sEC3LE7pzfcLPXC3aal6hVQWIvOnjQCaYYjckKfh8jbRU2k9+7K
	 OXdd1v/sMLitrHyqMlg8OlXsIUoTsa3Ribexu7byy347ako0ErfSpA5cxOXOdBWwEoQBh
	 ph590X6kpaycBMtKgzumhleSXBNOmfHf5R8hQNDLq/KGifulI5DcvOBq0ex1fhSEIerv5
	 ge8VFUgA56YBKxBEOf1VpVJ+TDP18goL09voaHCgGxqCKwgGx81yF+hyLzuqeZsmSfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798055445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:X-QQ-mid:Message-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PpVuteoj3uYBR4q+AJ4tQwmtiDARNjhyGK6jwO6Fzj0=;
	b=r9p2YOZj18z0aoFsv4bo9oHWF6TubzUxvANXMiQtnQONo4SIXdcSt2XRwX6gbA0rWpZ8
	 OAgNUw1p63fuKmPIta0A/yXdOMYT12xRGOlK+PZ5TW/8nZlmHcLrsr7HN1QkCvEl5nVbu
	 Y7cILJs1mmy8Q2fqR3o+pinppzLbEyeBMunezFf2bRwSgpaH7mRPua7jSXY+MR2rozkuq
	 7dpDdFMzHaan/EygKjuzpERA6gP6YzMpvahJZScAQbijuEuC4WdIlYjhGZGKQ0Y72n9O3
	 IBqTnJtABT8zhNMFUgupJyHjfqDG+2nqoqN4Gkgp2FXISmjHlzl6NG442RMCbitbp/A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=fail smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=h0TJcvLN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798055445;
	bh=PpVuteoj3uYBR4q+AJ4tQwmtiDARNjhyGK6jwO6Fzj0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sOed+6yKv86s3GtmXCYEY1owRFH9Vh0GT4E1XpFe25uRkygCcE4qAZjk/RzCKHLDw
	 GG6xLD99Od85Hg9nuggyMUjg8pZU8wTl/XOzByoCMB5H9HIZy8CCLII1R+zIQx1Skf
	 tW25Zlcryxz3Y85NqNu1NQFsgVGVxuF56gF4fABDZPkfWpLbrXCHeF6n3l+kaULmP8
	 341/oxUj1hmCSjqjg3YkdSYUbRRhBs5LqmXYgM5DshPcpiMmtvN9p8h99u/nVBBH6j
	 YyQCbVIOyb1+WaP7547nEdl5ldWDnzt4kSc1oN9CTJuzrdQ4U9RwDMrbFdpGqW2f4U
	 IjpBWH/4Yip6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF07540B77;
	Wed, 23 Dec 2026 19:50:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8AAAA330
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:28:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 70C3A4055C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 437YkCBAJWUv for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:28:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D5CD840506
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=pnut@vip.qq.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=vip.qq.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=vip.qq.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256
 header.s=s201512 header.b=h0TJcvLN
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D5CD840506
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:28:25 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 073F081D6A; Wed, 23 Dec 2026 18:28:22 +0100 (CET)
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com
 [162.62.57.87])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 6AA858056B
 for <u-boot@lists.denx.de>; Wed, 23 Dec 2026 18:28:12 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=vip.qq.com
Authentication-Results: phobos.denx.de; spf=pass smtp.mailfrom=pnut@vip.qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
 s=s201512; t=1798046889;
 bh=PpVuteoj3uYBR4q+AJ4tQwmtiDARNjhyGK6jwO6Fzj0=;
 h=From:To:Cc:Subject:Date;
 b=h0TJcvLNTinqwOpeSZ/spjFHVWSzaawDWne3hUetgvTxlE1TAi6yrQZMJ7pnErxvc
 TPWAQ4vR5ISEvyx3d/HX51NilBJ96ayQyMpJOqQmVf4IFsM19fB90M5QIYYy2VeGrS
 MVCRhGuECAAeEsTFNeJBHsUXz7Brbd/UM0D1lwa8=
Received: from localhost ([122.4.67.128])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id 7080FA67; Thu, 24 Dec 2026 01:28:08 +0800
X-QQ-mid: xmsmtpt1798046888taprfayq9
Message-ID: <tencent_C1FC94CB5956B498EE91A2F0052C6327FD06@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GlnMDHDyuoDjeKr75hy5DmEZ9M+aPqYCP2YIm947Rxy5KjAE8+W
 2A1wgcRh10hBYKve5F7hP+a6J305i4OweRNcqr5eVvewyGJAdEmWXcl5/3mWIvS42YhPubcDGwlP
 Xbk3bWqGWWw5gVm22WZyK4uE4kziLgtQvvZkv1LGTsO/x4WdFGh6FPg2oIN3/ouvuASkEKPINPkf
 cNk2lht71Ni+oHKKY1mJRYRZNWmV23pEeruQmtnEPfbKPMtp95YFxZ4i9A161SWENsfVlklx/dh6
 bZL1j1HO+GOkTLDQCe8JLYhYYQgE1aEouGJw8FG10+UyaYrAbThWLXcyylv455GGm1jOGAjHyXvX
 KrYwcpJOBTTT7OIMn9WXv60LjdBAAn220R+3eR/6iTqbp6y9At4xwYxcZIAyI3lTcy5S0x3r0QRZ
 OomZ0JkouiiAZc7RhuvK7XqcHKLbqvqbsZR7FA7JU5XkZqXyHG57NiT7UEg7s/YYA/VqkqbFQWDj
 +W/tQb2qPSxT6H8LOChYmxzNlNbKw6ZAaWbK07doxB6+s7qtLhOBC3ePurWxXhr4yTDZRujQ/w96
 3K8B9eX6mInVoLS/4H+zbeBVocTS7dQm6/wwg4qAt0SB6GXpwF3FcoKHpNHgDsTAUYJX9LFbIZDi
 YFYFaowD4UpsTvViUpaIKzpgamDZajXYy6NBMOk6LpWfJGgHQVY5MhlTEG88PZDWzmIDTc9jWF4F
 L0CwfzwQCCEFz90vHWtvjZU6jtRCNBgPFr48dLhJNd6juHTBmpWCrQqTIRUY3SsQZPspffPWjv/b
 07YAHE8Rd21Opy47dqVOsvFQsVxhyzgDzk/dHXHDNA04caEDxu3+BYwTuLJ/df6r58O4NAfWZoMg
 DQISaTizsqP4IkGyxPUKJywufZzFN34AsMpEgbhu1X64ipPn01XmCsaxxnZZPew3TCK1FH66XKuS
 TpLxeLGWasBcrYnKVPONCUaQuo3AgjUiRzkLO/YdgwI5fn5qIQAYXT/lW4bm7ucfX7y7BhKf3/6M
 BuxVC+PAnZuzOueEkGnD9/y+r7AuheKllCjQGOwg9Q4DiX56IPQk6fFUYTnprYxByWLDynl2oJKk
 x1QIZUc9Dw3zlGJc2qMgK9IL+02X6lngO2KT5O
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
Sender: pnut@vip.qq.com
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Andy Yan <andyshrk@163.com>, Kever Yang <kever.yang@rock-chips.com>,
 Simon Glass <sjg@chromium.org>, Philipp Tomsich <philipp.tomsich@vrull.eu>
Cc: Ruiqi Liu <Pnut@vip.qq.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.denx.de
Subject: [PATCH] configs: coolpi-cm5-genbook-rk3588: enable CONFIG_USE_PREBOOT
Date: Thu, 24 Dec 2026 01:28:07 +0800
X-OQ-MSGID: <20261223172807.41676-1-Pnut@vip.qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Wed, 23 Dec 2026 19:50:43 +0000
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

Cool Pi CM5 GenBook enables CONFIG_CMD_USB_MASS_STORAGE=y and
CONFIG_USB_GADGET=y, and inherits CONFIG_ROCKCHIP_COMMON_BOARD=y with
CONFIG_ROCKCHIP_BOOT_MODE_REG=0xfd588080.  During board_late_init(),
setup_boot_mode() in arch/arm/mach-rockchip/boot_mode.c reads that
register and, when BOOT_UMS (0x5242c30c) is set, clears the register
and writes "setenv preboot; ums mmc 0" into the preboot environment
variable.

However, common/main.c:main_loop() only executes the preboot command
when CONFIG_USE_PREBOOT is enabled.  Because CONFIG_USE_PREBOOT is
currently unset in coolpi-cm5-genbook-rk3588_defconfig, main_loop()
skips preboot and boots normally instead of entering UMS recovery mode.

Enable CONFIG_USE_PREBOOT=y in coolpi-cm5-genbook-rk3588_defconfig so
reboot-mode UMS requests execute directly in main_loop().  Keep this
scoped to the board defconfig rather than arch/arm/mach-rockchip/Kconfig
to follow existing Rockchip board practice and avoid implicitly turning
on CONFIG_PREBOOT="usb start" for unrelated Rockchip boards that enable
CONFIG_USB_KEYBOARD (see boot/Kconfig).  GenBook does not enable
CONFIG_USB_KEYBOARD, so CONFIG_PREBOOT defaults to "" and normal boots
are unaffected.

Testing:
- Tested on physical Cool Pi CM5 GenBook hardware running mainline
  U-Boot v2025.04 in SPI NOR with Linux syscon-reboot-mode writing
  BOOT_UMS (0x5242c30c) to PMU0_GRF offset 0x80 (0xfd588080).
- Confirmed stock v2025.04 setup_boot_mode() populates preboot on
  "systemctl --reboot-argument=ums reboot" while main_loop() skips it.
- Bridging preboot execution via a temporary boot.scr hook confirmed
  "ums mmc 0" exposes the 62.5 GB eMMC (0x2207:0x0010) on both USB-C
  cable orientations (normal and reverse; reverse detected in 24 s)
  and cleanly exits back to Linux on host eject.
- Note: a rebuilt SPI NOR image with CONFIG_USE_PREBOOT=y has not yet
  been flashed to /dev/mtd0 on hardware.

Tool-assisted development disclosure:
- Hardware investigation (with human physical cable testing), patch
  drafting, and static verification: Antigravity CLI.
- Independent cross-vendor audit: completed via OpenAI Codex
  (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).

Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
 configs/coolpi-cm5-genbook-rk3588_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/coolpi-cm5-genbook-rk3588_defconfig b/configs/coolpi-cm5-genbook-rk3588_defconfig
index 85fbde726469..9a873fc4413a 100644
--- a/configs/coolpi-cm5-genbook-rk3588_defconfig
+++ b/configs/coolpi-cm5-genbook-rk3588_defconfig
@@ -23,6 +23,7 @@ CONFIG_FIT_VERBOSE=y
 CONFIG_SPL_FIT_SIGNATURE=y
 CONFIG_SPL_LOAD_FIT=y
 CONFIG_LEGACY_IMAGE_FORMAT=y
+CONFIG_USE_PREBOOT=y
 CONFIG_DEFAULT_FDT_FILE="rockchip/rk3588-coolpi-cm5-genbook.dtb"
 # CONFIG_DISPLAY_CPUINFO is not set
 CONFIG_DISPLAY_BOARDINFO_LATE=y

base-commit: ece349ade2973e220f524ce59e59711cc919263f
-- 
2.47.0

