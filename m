Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6991606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 00:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LaBVQykb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F55D6103F;
	Sat, 19 Dec 2026 00:10:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T0_NlUd-eSrs; Sat, 19 Dec 2026 00:10:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D6F5660FF5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639059;
	b=gTUaGsy3lZkb6K+0i5n9B4pVb1efmwQ464tK1IGZLr/OjxVe88LRKxEcZjRafZY7wi68
	 s2EZWsl0KpSwkkxGl6ktp417BXEFQpzFKcaySnNzoak+/CaIWNYVlxZ982wRGxJDPWj2Z
	 BzYQkCdMApR/g6BcjXXGUrWGzVB69rt8UI2xT7Fr6p2r7RjFCOW8z5HJocwF/zEkgKySb
	 MA/up214OpfJdrJLwcm7Duw/OXE/9TOnYjrUZFHram1lTbFWB74Ff+IPGt7hXzM9BaUp2
	 YyFo6XHd9KK6O2wiyWrD6V9qCGAyQGRS2D5gwmFjlB6d2ZkbucNNj3ExEeQsGosfSuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0zBQVQ17KK/cevF7mgQg1k25zPNvEya/30z4KOB72UM=;
	b=KNxfd8FnpR1YKwSlsk4gKzPYopHRFDs6RUwBOtaCP30QSTsQcZQCHQ3o5NV86VXD7HBX
	 Gul+nuTbS9uI86pKkQ1p3sdvZjw8noycHGenPkU8S9akI8Yz3C4G/0G+2PBMoGpOBszRU
	 YUCDucs2M2IxWL4tN3DXsfiyvkjdr4dyVEF9L5QNcOV1SbI/M0FQmEI4WJvXWSpg/ouYN
	 kYjjJD2dcXPyUZ/rDPLlJ6L+InNe032Ll/GXSnpyuuWLl4GeFygl/78RH8ApNa/PSDrTD
	 6DADGz7dLB220VcfVINlU02GTWiIGqzVqMAHHa0CePmQigk6/JdX740cZyYieH26lEg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797639059;
	bh=0zBQVQ17KK/cevF7mgQg1k25zPNvEya/30z4KOB72UM=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LaBVQykbFIlXamKhCTKUVrA6KOxfZRjtgpq/VmcDbewk5MBTaWOzfNETvNZgWN15D
	 jAQLugaEOq1bVp4Kzbry87Dx49nAwGuqLOk7tNDtj4nIx+oS+NoecUUL58VqQaKqCy
	 Z252Mci57wInpcNfB4rKo/MuMONXZUiGwcnEyL9G5JUWBsZO+A2gCM7JfLpT4a7Hoz
	 o284TE0g4ogI5KaYfOX00U4OUADpvr4ZC5cChQMpz6f2uDke6HoTVgw0V5Z0f28kia
	 7J0opQLWFfrXccWBaxNr9CV+oyI5bRETdprl4SCZ2NQ0hxU4C9aD/Ks8cSD/ROJNVp
	 MeeeQ5IX7PlaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6F5660FF5;
	Sat, 19 Dec 2026 00:10:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 23DC2F3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 15B4D41182
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xhhidWS7sVDG for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 00:10:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 660074111A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 660074111A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:55 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xegK6-000000002fs-1mX2;
 Sat, 19 Dec 2026 00:10:48 +0000
Date: Sat, 19 Dec 2026 00:10:45 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Tom Rini <trini@konsulko.com>, Daniel Golle <daniel@makrotopia.org>,
 Sam Shih <sam.shih@mediatek.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Alexey Charkov <alchark@flipper.net>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 u-boot@lists.u-boot-project.org, openwrt-devel@lists.openwrt.org
Subject: [PATCH 6/6] configs: mediatek: enable the OpenWrt bootmeth on BPi-R3
Message-ID: <0443bf14377670bbe230cb4b8edcb119519158f6.1797638783.git.daniel@makrotopia.org>
References: <cover.1797638783.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797638783.git.daniel@makrotopia.org>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable FIT, FIT_VERITY, IMAGEMAP and BOOTMETH_OPENWRT in the eMMC and SD
configurations of the BananaPi BPi-R3, so that "bootflow scan" finds and
boots an OpenWrt image on the board's storage. Autoboot stays disabled
and booting with extlinux works as before.

u-boot.bin grows by 46 KiB, from 438192 to 484160 bytes for eMMC.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 configs/mt7986a_bpir3_emmc_defconfig | 4 ++++
 configs/mt7986a_bpir3_sd_defconfig   | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/configs/mt7986a_bpir3_emmc_defconfig b/configs/mt7986a_bpir3_emmc_defconfig
index fd255ab8719..95fa1ce1793 100644
--- a/configs/mt7986a_bpir3_emmc_defconfig
+++ b/configs/mt7986a_bpir3_emmc_defconfig
@@ -14,6 +14,10 @@ CONFIG_DEBUG_UART_BASE=0x11002000
 CONFIG_DEBUG_UART_CLOCK=40000000
 CONFIG_DEBUG_UART=y
 # CONFIG_EFI_LOADER is not set
+CONFIG_FIT=y
+CONFIG_FIT_VERITY=y
+CONFIG_BOOTMETH_OPENWRT=y
+CONFIG_IMAGEMAP=y
 # CONFIG_AUTOBOOT is not set
 CONFIG_DEFAULT_FDT_FILE="mt7986a-bpi-r3-emmc"
 CONFIG_SYS_CBSIZE=512
diff --git a/configs/mt7986a_bpir3_sd_defconfig b/configs/mt7986a_bpir3_sd_defconfig
index b3826dad560..6a4659f3a8f 100644
--- a/configs/mt7986a_bpir3_sd_defconfig
+++ b/configs/mt7986a_bpir3_sd_defconfig
@@ -14,6 +14,10 @@ CONFIG_DEBUG_UART_BASE=0x11002000
 CONFIG_DEBUG_UART_CLOCK=40000000
 CONFIG_DEBUG_UART=y
 # CONFIG_EFI_LOADER is not set
+CONFIG_FIT=y
+CONFIG_FIT_VERITY=y
+CONFIG_BOOTMETH_OPENWRT=y
+CONFIG_IMAGEMAP=y
 # CONFIG_AUTOBOOT is not set
 CONFIG_DEFAULT_FDT_FILE="mt7986a-bpi-r3-sd"
 CONFIG_SYS_CBSIZE=512
-- 
2.56.1
