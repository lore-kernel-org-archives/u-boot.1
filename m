Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1664B606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 03:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VPsonv7j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLrnQCxz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6B55780865;
	Wed, 30 Dec 2026 03:12:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZllGdw_l9oot; Wed, 30 Dec 2026 03:12:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9CE2B80795
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798600337;
	b=XDDfs3RRIpNrXyrqqrIkPgVVBb97ZMtqCc9hTyFcaUsxR6wv84WkSKvYIiXgK5zawcm5
	 qcnIxRHHtjqmz39zO4LkR06lopPU2lJ10tgkZEJiEd3wB2+7ENeXnUERh5Fx06P7LPcL7
	 OJG5rZHHBkO+ckvEDjx8od0dcXB68ViF8JpOV3Rao3oasXExeW862OY7yJ3sxdfVYGQNm
	 jyPSq1+7tMpTR4/J4jF4tumsGoc5GsAZu6XrvjCIol03JlCdy8VJvxl8xeNRngMlOvJ3M
	 pW4u5FXOVLsJhuHksF0b1W4SN6iFK0QSA1fFGCaKQU45DISe+5yHbnVD3B0ff6AohXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798600337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=e/4Kzgfh4Rift+9K6o1pKWzc7hmrZ4Ss0WFF7YnqBaI=;
	b=RQ9THIgAuG01liW9QsLVmcU/RiGZQgRnflai8Yt3/y7DDcl5OQhwGalgvtx8EQnoi+3N
	 /J+MyUjM7gBvVYYYEZzxhwhOkrHzTFMZvAznUhq4gx6Szi0m1Axaa6QotCr0/6f68h2ja
	 U5c2AAEYlsbQZOJVDk1rkMXkhNcMWyakNCGmdbSzE0zt/NbpsAJAJEgCqoFcf8huPWro+
	 HvqkERF4YxLIHQRzYPqjOuYIvRLm1BWfFEnH5M87eFl0FqIQ5TPjNXVRBnsa+zi1xlfio
	 HnqT3NlpROzG7q3zq0mSyGCqVT8Dozm8jNmxxWalsbW/kHf3VjkMHQ1VtwP8mA0I/Xg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLrnQCxz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798600337;
	bh=e/4Kzgfh4Rift+9K6o1pKWzc7hmrZ4Ss0WFF7YnqBaI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=VPsonv7jFG9k3wYUgzqUO8iy0umc01whi/V1VoO7qncipM+Jfa+x0gtCieHeE2coI
	 fxxc96h5qDh7E9e/6DZ4+ZTma4L7NGvJyYqkxkyANwA/2uEwPBJhKlZ5a7t1pLnGR0
	 olAzTkVPaosXtzpfSVhdsJGYo5ufCVNAM+WxfCkfdzAVUEYuKoRD+zHVwKHIWw7klo
	 yDy+J1dcKRf+6I/HLbn6YGEG5U+csac8w17fNfWOTMXeO6pxtRfIcBBuZLbfEv0+BM
	 xtsV97RHQ7XlEklAbOx7OdNbmOPcrdFSuLg98nYItNc65rwq/SI8wD0iP2zlutTgg4
	 Y5SjSMMlCxZlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CE2B80795;
	Wed, 30 Dec 2026 03:12:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 400AF3F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2574180795
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xKwO5aBjKHXh for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 03:12:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5119B80760
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RLrnQCxz
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5119B80760
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 03:12:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0FCE043A33;
 Wed, 30 Dec 2026 03:12:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 64FBF1F000DA;
 Wed, 30 Dec 2026 03:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798600331;
 bh=e/4Kzgfh4Rift+9K6o1pKWzc7hmrZ4Ss0WFF7YnqBaI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=RLrnQCxz7Pu6G4m1ImUbE5wODugC8BzM0KgSaTQ0FkleSD0yy1tCuVwc/2Kn8eiSz
 HS2X/6+N9EkaVIno5H0bo4HSwfWFilKTh8CSviGUYFrSaWV5F4nksPipRhrlr34HB+
 QzETZXTmRakSA84RBzEt4EYrioMpBFyq4dKDrQMOU5lmX5h4VICEf63TVD0aT1kHVq
 YNmBv93PCE+NuGIm4UrzHrbwkG/i0w/6TPr7jSEsW5UTsedrzArS/c1978QzTOGD/8
 E1xyYFzGbyivrWbWrcm0AnG/td3/aceaRFHFd/AY1bvspnwPRLEf26VJAIevuP6HQ3
 fS8naAkJADMAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E69E75898A;
 Wed, 30 Dec 2026 03:12:10 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 30 Dec 2026 03:12:06 +0000
Subject: [PATCH 1/2] arm: mvebu: helios4: switch to standard boot
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-helios4-bootstd-v1-1-1236ecbaa98c@iav.lv>
References: <20261230-helios4-bootstd-v1-0-1236ecbaa98c@iav.lv>
In-Reply-To: <20261230-helios4-bootstd-v1-0-1236ecbaa98c@iav.lv>
To: u-boot@lists.u-boot-project.org
Cc: Dennis Gilmore <dgilmore@redhat.com>, Tom Rini <trini@konsulko.com>, 
 Stefan Roese <stefan.roese@mailbox.org>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4304; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=Ocbtf4LyaiOXVeXumb0sis49UgL+zANPi8VInxE2LIE=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkmZZ1t9pwnVhgs8f+99U3GCV3uUrM3TNbiH//rW7bna
 TPtFuztKGVhEONikBVTZJlwSONWxpKrf/09zB/AzGFlAhnCwMUpABOp0WFkeH5q3cL0uduf/K1l
 4NPpnxh0UMdo7cJbS3zOevB4/69OfcPwT80qWOrHyzUtxcs/PbRb0/MiPPVPjO0yhT23DeLv6Vq
 G8QAA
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

Replace the deprecated distro boot scripts with standard boot.

By default standard boot tries SATA before USB. Keep the present device
order, SD card, USB, SATA, network, and the name of the network boot
script in a text environment file. USB and SATA now cover all disks, not
only the first one. The EFI boot manager now runs before all of them.

Keep the sysboot command: the distro boot scripts in a saved environment
need it.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 board/kobol/helios4/helios4.env |  4 +++
 configs/helios4_defconfig       |  3 +-
 include/configs/helios4.h       | 61 +----------------------------------------
 3 files changed, 7 insertions(+), 61 deletions(-)

diff --git a/board/kobol/helios4/helios4.env b/board/kobol/helios4/helios4.env
new file mode 100644
index 00000000000..2fbc0e8e3f6
--- /dev/null
+++ b/board/kobol/helios4/helios4.env
@@ -0,0 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+
+boot_targets=mmc usb scsi pxe dhcp
+boot_script_dhcp=boot.scr.uimg
diff --git a/configs/helios4_defconfig b/configs/helios4_defconfig
index 328e9e92727..9df0898f7fb 100644
--- a/configs/helios4_defconfig
+++ b/configs/helios4_defconfig
@@ -27,7 +27,7 @@ CONFIG_DEBUG_UART_BASE=0xf1012000
 CONFIG_DEBUG_UART_CLOCK=250000000
 CONFIG_PCI=y
 CONFIG_DEBUG_UART=y
-CONFIG_DISTRO_DEFAULTS=y
+CONFIG_BOOTSTD_FULL=y
 CONFIG_BOOTDELAY=3
 CONFIG_USE_PREBOOT=y
 CONFIG_SYS_CONSOLE_INFO_QUIET=y
@@ -49,6 +49,7 @@ CONFIG_CMD_USB=y
 CONFIG_CMD_TFTPPUT=y
 CONFIG_CMD_CACHE=y
 CONFIG_CMD_TIME=y
+CONFIG_CMD_SYSBOOT=y
 CONFIG_ENV_OVERWRITE=y
 CONFIG_ENV_MIN_ENTRIES=128
 CONFIG_ARP_TIMEOUT=200
diff --git a/include/configs/helios4.h b/include/configs/helios4.h
index a3b6335a541..44af1976a8e 100644
--- a/include/configs/helios4.h
+++ b/include/configs/helios4.h
@@ -37,62 +37,6 @@
  */
 #include "mv-common.h"
 
-/* Include the common distro boot environment */
-#ifdef CONFIG_MMC
-#define BOOT_TARGET_DEVICES_MMC(func) func(MMC, mmc, 0)
-#else
-#define BOOT_TARGET_DEVICES_MMC(func)
-#endif
-
-#ifdef CONFIG_USB_STORAGE
-#define BOOT_TARGET_DEVICES_USB(func) func(USB, usb, 0)
-#else
-#define BOOT_TARGET_DEVICES_USB(func)
-#endif
-
-#ifndef CONFIG_SCSI
-#define BOOT_TARGET_DEVICES_SCSI_BUS0(func)
-#define BOOT_TARGET_DEVICES_SCSI_BUS1(func)
-#define BOOT_TARGET_DEVICES_SCSI_BUS2(func)
-#else
-/*
- * With SCSI enabled, M.2 SATA is always located on bus 0
- */
-#define BOOT_TARGET_DEVICES_SCSI_BUS0(func) func(SCSI, scsi, 0)
-
-/*
- * Either one or both mPCIe slots may be configured as mSATA interfaces. The
- * SCSI bus ids are assigned based on sequence of hardware present, not always
- * tied to hardware slot ids. As such, use second SCSI bus if either slot is
- * set for SATA, and only use third SCSI bus if both slots are SATA enabled.
- */
-#if defined (CONFIG_HELIOS4_CON2_SATA) || defined (CONFIG_HELIOS4_CON3_SATA)
-#define BOOT_TARGET_DEVICES_SCSI_BUS1(func) func(SCSI, scsi, 1)
-#else
-#define BOOT_TARGET_DEVICES_SCSI_BUS1(func)
-#endif
-
-#if defined (CONFIG_HELIOS4_CON2_SATA) && defined (CONFIG_HELIOS4_CON3_SATA)
-#define BOOT_TARGET_DEVICES_SCSI_BUS2(func) func(SCSI, scsi, 2)
-#else
-#define BOOT_TARGET_DEVICES_SCSI_BUS2(func)
-#endif
-
-#endif /* CONFIG_SCSI */
-
-/*
- * The SCSI buses are attempted in increasing bus order, there is no current
- * mechanism to alter the default bus priority order for booting.
- */
-#define BOOT_TARGET_DEVICES(func) \
-	BOOT_TARGET_DEVICES_MMC(func) \
-	BOOT_TARGET_DEVICES_USB(func) \
-	BOOT_TARGET_DEVICES_SCSI_BUS0(func) \
-	BOOT_TARGET_DEVICES_SCSI_BUS1(func) \
-	BOOT_TARGET_DEVICES_SCSI_BUS2(func) \
-	func(PXE, pxe, na) \
-	func(DHCP, dhcp, na)
-
 #define KERNEL_ADDR_R	__stringify(0x800000)
 #define FDT_ADDR_R	__stringify(0x100000)
 #define RAMDISK_ADDR_R	__stringify(0x1800000)
@@ -106,13 +50,10 @@
 	"scriptaddr=" SCRIPT_ADDR_R "\0" \
 	"pxefile_addr_r=" PXEFILE_ADDR_R "\0"
 
-#include <config_distro_bootcmd.h>
-
 #define CFG_EXTRA_ENV_SETTINGS \
 	RELOCATION_LIMITS_ENV_SETTINGS \
 	LOAD_ADDRESS_ENV_SETTINGS \
 	"fdtfile=" CONFIG_DEFAULT_DEVICE_TREE ".dtb\0" \
-	"console=ttyS0,115200\0" \
-	BOOTENV
+	"console=ttyS0,115200\0"
 
 #endif /* _CONFIG_HELIOS4_H */

-- 
2.53.0


