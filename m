Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D744606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PYzGwNk9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED7C040556;
	Mon, 28 Dec 2026 18:55:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O2JdJsJbd3hK; Mon, 28 Dec 2026 18:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 491C640598
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798484159;
	b=PYl6Pd03bnOgOZvrdvI6bqEq3ReDog6rpdXygD/cexRtgwTzqvfBJWEGqGdfFPOAlvGp
	 IjiqfP+GsKniBbm0xEIrtpIEe4t4lrLqWFAe2Qhdzcn08zggIBowUqwRSp4SKLQoChtOR
	 eHxzfSc3AfKB3UB4YCD4TX8SE7qO0fLEkcUCD63wNj1fg690WfWaGgYTUGEGgLmUlolm2
	 tpTK1uA4El9EGPRlIYY7Soz+YyA/bZUdSCMPS/ZNT9e6JNbH/S1YKJipglZvRWRtv8L7Z
	 XjPps2+V4gCxqE+HQO8qmeZ2ai6fTsBb97Mp9IIGCNseFTgWNdDSptm3SKvbJ6Cy5rQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798484159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ssDAyBo35llDJ1bsejz4SyPyqvOfiIC3u+LIsqz9ipU=;
	b=UID7e0GDxQaZrL8JB9CPuK4tAQx9KZ7463pKA5Kr4/uyy8SyN43P2gcJpkpgu8L3y0Jp
	 LJF6A56/ZNLrmCrEmDkd9HFmuNSE5q4xVCpTc3hVnUUnx6w0q1fHfsRUqqZa4TLJ6r7+u
	 zf28T1AlZSMfagMeZ+e/UEM6Fq5M4q7B3amhcBWykyUyU1LPj5KN8zONpRCnok4+PL4X7
	 F79GvYA/22dZZoYRKQNdcAX0DgV9tdybmGFfKZ4tvWOGZmr6QlSroanOoF8zobW+8u94+
	 q+nBYviOK1w7RA8kwWqkUPjDF6zafOMVb4RRq4R5lUAKfJ7v/Y+urjwR1y3EvtC7tpQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798484159;
	bh=ssDAyBo35llDJ1bsejz4SyPyqvOfiIC3u+LIsqz9ipU=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PYzGwNk9Qx7xAZKCDc8JMO2mWAtPAOnz9sjFAIRTZ4TcQ56uJAoiT3pVmyEo0YSSM
	 qM9otuiatbgOcmkkphK7dT/KEtQHm7bYVCqnuaC5xMTDL710twAn/q2HyXs/Z2X7w4
	 p395QDOT80OjyGhYS3WmOezESrB02DajoywKYxJTDuqahWYUsz1r6zywcV7NV3jksY
	 mkIylWEgfAlx04mj/9LqPSo8afp/ffNzq8q5J+3NMEG75dqYYB0S3xYbBP5BC2EFXr
	 Ak6+9I4QzpJLrX1OpL/L0v2PXqqyx4Xvi+L+OFgrdq93Jb0q0eA7/yDzjP78S2xVYe
	 CyLEqSQLMXQVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 491C640598;
	Mon, 28 Dec 2026 18:55:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 785423D9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5E44940152
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 50C2UkWGeDbi for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:55:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B283040149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B283040149
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:57 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.3)
 (envelope-from <daniel@makrotopia.org>) id 1xiFsr-000000004N3-2LTm;
 Mon, 28 Dec 2026 18:55:49 +0000
Date: Mon, 28 Dec 2026 18:55:46 +0000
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
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, openwrt-devel@lists.openwrt.org
Subject: [PATCH v2 7/7] configs: mediatek: enable the OpenWrt bootmeth on
 BPi-R3
Message-ID: <afe65cc4dabdfee422e9f8b966dc5f81c1eac252.1798086514.git.daniel@makrotopia.org>
References: <cover.1798086514.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798086514.git.daniel@makrotopia.org>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable FIT, FIT_VERITY, IMAGEMAP and BOOTMETH_OPENWRT in the eMMC and SD
configurations of the BananaPi BPi-R3, so that "bootflow scan" finds and
boots an OpenWrt image on the board's storage. Autoboot stays disabled
and booting with extlinux works as before.

u-boot.bin grows by 45968 bytes, from 438192 to 484160 for eMMC and from
437952 to 483920 for SD. FIT, which the board did not enable so far,
accounts for 36152 of them.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2: state the growth in bytes (v1 said 46 KiB for 45968 bytes) and what
    FIT contributes to it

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
