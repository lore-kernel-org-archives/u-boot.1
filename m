Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCC1606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 10:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dqVVSAT6;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jx+zMfBE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9201E6067F;
	Fri, 18 Dec 2026 10:31:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oxy1EZmpVIxA; Fri, 18 Dec 2026 10:31:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C3BF560A6F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797589905;
	b=JW71nQ2x/DqkbbkbektbSmepRxwZgmu8NkQmvhA/CLq9QikrNVi6MxyuCXmMBw5G6yHz
	 KOqUbPdJGbSHUS6zjI//G3qZjcuh1xmJAGrBwg6sbIC0HhrkwtKR3v44LbPKGVFheupp3
	 obuBzu7CGzhlLdHL9TrqYRjfJDOzr3IJV+I/zEBevi25tbI+k1tqsw37FU/8Vcbi43jCc
	 O+j05rz7tPfEs6Jh6C3MJSpAL6QLi1RHSPZOLDP0O+rfyMt7O4Tqy8CMVDa4uXoDf+ScU
	 GQL+eA60jkZAMKDE8thXm4ANQdWg2ZjiZ03mRu/tx9Xl4Vd37XilOPfgEdngeQgsEhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589905;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GlzTSEvJaeKaJAH2Tbv++f3GXreWZwss+tKXx7aKfmI=;
	b=AWzgvdT4YKT/biqnlAN2P2yDmsm3ErH2yjQ/MrEkExT9jrIMCDHzfqGbmFWX6zdlLcJh
	 qU4CLP6tYIKJeB6w6FSu8o7EcqL6p5npT/rVjwrIE6z9VnLs8L8VUazyG5rimKyOtqXDG
	 n3i72n11wBcSg7jvloF+OYWbE76l+XMmG4iJ2d51w6Pn7in1knAJcZsbV2TJRVmvi/49w
	 wm3xczeZ7HaPLNknEM/zFk0ifrHJHHu4ThwrYQgs9Q2Ts0A1yV2cX1O69gFUFuMkGPio+
	 VFNeWEVSMpRGgAnfybOMa2WaKEmfuvAl1wJQvTK5BIyETr/CgotxrfZMIclZfLRemww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797589905;
	bh=GlzTSEvJaeKaJAH2Tbv++f3GXreWZwss+tKXx7aKfmI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dqVVSAT6EBMizKxU1Idq5gc7liWClmpe2PtzYltD/SoPbLhrGD7yQx12LfLjofXQa
	 UlVFIJM50ZtpoeDhkD/Z9LeP3u8BCcnxQZ25JckZVmxv9sAdkCqOrJbdy9M5cKMkG0
	 GZGq5SzeWH06h5fZK+F8sU57ScriHXAPZgKcj70SpSxjr1EWLNI0dkQrWkwbRpQZCq
	 1TyD0hg5Gf7Rdw+odJeM9mMweOf0Mn24cqa1wkWfwVsFm6veLDNHqr26/tCJBBOS/R
	 VohwG5BGKRQ82086wklRFpw41E24D1gzrZMzFrNaaWf1CYNkEQ+QVfgGqNP4pzs3ge
	 0Rm+69rZvW6dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C3BF560A6F;
	Fri, 18 Dec 2026 10:31:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D8BBF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:31:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1A5B340128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:31:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EL7DHG6qMATw for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 10:31:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E7A9240286
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.171;
 helo=mout-p-201.mailbox.org; envelope-from=stefan.roese@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=jx+zMfBE
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E7A9240286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:31:42 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jrNyS5bdJzMlpV;
 Fri, 18 Dec 2026 11:22:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797589376;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=GlzTSEvJaeKaJAH2Tbv++f3GXreWZwss+tKXx7aKfmI=;
 b=jx+zMfBEG+7KoquQkxeEbY5gWh0n+dwIqb/qgQH8o31Ks5XLRAmIJMPm1zaSC3OBdSPqEL
 6QfuZab+pFNpng266EOvLUAwrS0wv6aOPkZu4ebMGDMn4VqnxB39M3vKyVazzwMad72PRu
 G12Kg1aXV+mdwt6GFUBwuRQsfZPIwl7DXhlat0VZ/lio+gyRtbt4Xe7+sCxP404iYbwk6R
 yemjQr9GN+QKp9SEy22g+UMIAwD8W72fc2mzXAFqZAhnXAYnT8TUmQOKey91APP9Snu1xy
 2DRQZ5r1QfWLt+dvL4l8T9CDhZCBBGqoqGgiuyyQ7gfPv4asI3WTmaweY2ufXA==
From: Stefan Roese <stefan.roese@mailbox.org>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, daniel.schwierzeck@gmail.com, teng.wu@gigadevice.com,
 gigadevice2025@gmail.com
Subject: [PATCH] mips: gardena-smart-gateway-mt7688: Disable SYS_LONGHELP and
 ISO_PARTITION
Date: Fri, 18 Dec 2026 11:22:55 +0100
Message-ID: <20261218102255.1523541-1-stefan.roese@mailbox.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 500bfcd9b0981b6a9a8
X-MBO-RS-META: 446488iohcme459g3z313igs5p9aeqhu
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This board is again very close to its size limit (only 10 bytes left
on next), so that adding a few SPI NOR flash IDs breaks the build.

Disable the long help texts and the ISO partition support. The latter
is not needed at all here, as there are no block devices on this
board. This frees up ~17 KiB.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Stefan Roese <stefan.roese@mailbox.org>
---
 configs/gardena-smart-gateway-mt7688_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/gardena-smart-gateway-mt7688_defconfig b/configs/gardena-smart-gateway-mt7688_defconfig
index 46a3cad70835..38236e07fd2e 100644
--- a/configs/gardena-smart-gateway-mt7688_defconfig
+++ b/configs/gardena-smart-gateway-mt7688_defconfig
@@ -47,6 +47,7 @@ CONFIG_SPL_MAX_SIZE=0x10000
 CONFIG_SPL_SYS_MALLOC_SIMPLE=y
 CONFIG_SPL_NOR_SUPPORT=y
 CONFIG_HUSH_PARSER=y
+# CONFIG_SYS_LONGHELP is not set
 # CONFIG_BOOTM_PLAN9 is not set
 # CONFIG_BOOTM_RTEMS is not set
 # CONFIG_BOOTM_VXWORKS is not set
@@ -72,6 +73,7 @@ CONFIG_CMD_MTDPARTS_SHOW_NET_SIZES=y
 CONFIG_MTDIDS_DEFAULT="spi-nand0=spi0.1,nor0=spi0.0"
 CONFIG_MTDPARTS_DEFAULT="spi0.0:640k(uboot),64k(uboot_env0),64k(uboot_env1),64k(factory),-(unused);spi0.1:-(nand)"
 CONFIG_CMD_UBI=y
+# CONFIG_ISO_PARTITION is not set
 CONFIG_ENV_IS_IN_SPI_FLASH=y
 CONFIG_ENV_REDUNDANT=y
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
-- 
2.56.1

