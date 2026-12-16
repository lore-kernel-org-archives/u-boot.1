Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4C4606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 21:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ggu8fV5X;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=JSpAaNYL;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=1UT4jjQf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3BA181094;
	Wed, 16 Dec 2026 21:11:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HMuvyQm_zRN3; Wed, 16 Dec 2026 21:11:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACD33811F3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797455508;
	b=qbzbzWyFwfUnAr3YMcAxSK6U+EjgWU0uy1qKH2XDaplwdoI//cNvpe/7d3dVyGCeRiKc
	 7VQGJGazgnJwgZ/jlIHGnWukS4GvGqa4lCusE8+A9CgkNrHknwyg7aXHvNLNPSqFWfrPQ
	 W4qNQsOB7Ql1HFqISzSv9XBfTSBFrCo/G6eBX5abRmBqQ8MJFTa8lveoK9SKAeC/ypZp5
	 DIAM+Rjmq7MQUF3aeOKAO1Q/OFT7ZZRA8hveJRRm9o2kqmyncoNygVY4fQxrIM6kRe5Lz
	 c8r2FvaljRryOWVkLPDEu0VKBZ4l5QG+9sXLP/+fRA9XuTPUIRvD2AEFtj/ivTM1GLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797455508;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nMVhNFsiXVC4HD9W1szjjt9yNPpA5GUx8R0hLPNqZNQ=;
	b=TYsmR4Aq7VY+vzTuEhEOBXpKmqrWo1vDIj9BmkoJpWVxzUPvi4l9WyvGsjR7JbB5ZrRR
	 HzN0AtIz3DaNx4nlD/kWW3SetdLCDwOh9bD0cr7Ee+nBxUOdbBW75YUchrBBHGMJU6efA
	 tV8h6Zp/SXFtDnqHKFK6VLSWthLGZ2k0RJWizmG0s/u8mmmgXxKfFr+jfJIxh+Dn5TQ0P
	 d5lYZgQAxXlv8S8bgpSfZeiFlfAzUMXOrPk1KmMh2dHuob68P4UghfTwadkbO3pJ6JAN5
	 LgYGCQJXYxnTe9uImUxUohUiDG+WshCne1yS/IYOHOUg5lttJExD4QTp66tl7CbFx/A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797455508;
	bh=nMVhNFsiXVC4HD9W1szjjt9yNPpA5GUx8R0hLPNqZNQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ggu8fV5X/HD1KIP/I2HbOCPHjVSWeySlD8P8Qr64wGynKaSvDrCYzsD449JsLuT8E
	 E2HXcFR+8ZL8wt3aYAvxTAuRzFXM8cIu7pyxd9XOkXYotBJBlDhP9ZnbZ2CMCfol+f
	 wGU1dLXRza7l7FCABcdO8nia1ujLXU7QRGUof2gnA3ZvkmArpxP/q+hmT46gZvM63p
	 lYtIRAk5rqFrXPZHS3NGlEpdVks1Ihxp6LpWsEqLYJCvefhOPAxpv4G67ZwzuzuzhH
	 mL6Hb63BOx8Heb/gDodf6XLS0VOPb3giKVg1jfVE50pmOCB9/eFU5LGorOlexBuyn0
	 DK3sJk3eWzDlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACD33811F3;
	Wed, 16 Dec 2026 21:11:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 19A73F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:43:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BC45260B29
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:43:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qKTThQ-YrZNG for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 19:43:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AD2DA60AC1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=81.169.146.164
X-Greylist: delayed 341 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 16 Dec 2026 19:43:56 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=hartkopp.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net
 header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002
 header.b=JSpAaNYL; 
 dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256
 header.s=strato-dkim-0003 header.b=1UT4jjQf
Received-SPF: Softfail (mailfrom) identity=mailfrom; client-ip=81.169.146.164;
 helo=mo4-p01-ob.smtp.rzone.de; envelope-from=socketcan@hartkopp.net;
 receiver=<UNKNOWN> 
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de
 [81.169.146.164])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AD2DA60AC1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 19:43:55 +0000 (UTC)
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797449868;
 s=strato-dkim-0002; d=hartkopp.net;
 h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
 bh=nMVhNFsiXVC4HD9W1szjjt9yNPpA5GUx8R0hLPNqZNQ=;
 b=JSpAaNYLuUmw6U8jkgwNU6pNnMP8XfP3sHaZd6ZtTvLUZxyAKlRUrWIncBKrXtQsWk
 XcAaU8UVbPPau9LTUuK+g58cpPdRMMX6wqg/dbSOXlBNwSk7vKNQqiBdAJ1UT9zysATA
 MEwnyaJvv2NJ/6wJwCLsQB2axDNQFMkI2HsxqyNWXiuZVeQa3nUCUbmibUfVcx9vI92j
 ndO6/pe/clbH4fckd1S709Ajq3CnwAhsx5V2zSEIj3nqQ6qiSEZIQP0xphYi02TcLPoo
 wSyYASZkQP+200eqDcwaiHkQQ+ytOF4NZCLKx6cdDs0xa4sqep9K6eXu7FZMGBVXglTk
 7qDQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797449868;
 s=strato-dkim-0003; d=hartkopp.net;
 h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
 bh=nMVhNFsiXVC4HD9W1szjjt9yNPpA5GUx8R0hLPNqZNQ=;
 b=1UT4jjQfoU4t8toBL8/6TpFCF0GloFtqO0X/OoEU/mgtAmBav08mVBPPzIyoObHbx3
 AqIgq8PbRpirnhJtARBA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from vivo.lan by smtp.strato.de (RZmta 55.6.3 AUTH)
 with ESMTPSA id Kfdf2a2BGJblh5W
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 16 Dec 2026 20:37:47 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
To: u-boot@lists.u-boot-project.org
Cc: ag.dev.uboot@gmail.com, marek.vasut+socfpga@mailbox.org,
 simon.k.r.goldschmidt@gmail.com, tien.fong.chee@altera.com,
 trini@konsulko.com, mkomaiha@umich.edu, jan.kiszka@siemens.com,
 Oliver Hartkopp <socketcan@hartkopp.net>
Subject: [PATCH] configs: socfpga: Fix de1_soc boot
Date: Wed, 16 Dec 2026 20:37:21 +0100
Message-ID: <20261216193721.6729-1-socketcan@hartkopp.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="us-ascii"
X-Mailman-Approved-At: Wed, 16 Dec 2026 21:11:45 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_SOFTFAIL,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With commit 82a682fa13 ("arm: socfpga: fix dead guard on
board_spl_mmc_get_uboot_raw_sector()") the SPL adds the offset of
U-Boot proper inside u-boot-with-spl.sfp (4 * SPL_PAD_TO = 512 sectors)
to the raw sector again, as introduced by commit 1cf1b504f412 ("arch:
arm: mach-socfpga: Adjust a raw sectors for MMC loading of U-Boot from
SPL").

The de1_soc still uses the default SYS_MMCSD_RAW_MODE_U_BOOT_USE_SECTOR
with SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR=0x200, so the SPL now reads U-Boot
proper from sector 0x400. With the 0xa2 partition starting at sector
2048 U-Boot proper is located at sector 2560 (0xa00) and the SPL fails
to load it.

Switch to loading via partition type, like commit 217eb9b119 ("configs:
socfpga: Fix de0_nano_soc boot") did for the de0_nano_soc. This is in
line with what the boot ROM does.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
This patch depends on commit 82a682fa13 ("arm: socfpga: fix dead guard
on board_spl_mmc_get_uboot_raw_sector()") which is in next only.

Please consider both patches for v2027.01: since commit 62f7a9460209
("Replace TARGET namespace and cleanup properly") in v2026.07-rc1 the
guard of board_spl_mmc_get_uboot_raw_sector() has been dead. In v2026.07,
v2026.10 and v2027.01-rc4 no socfpga gen5 board can load U-Boot proper
via the partition type - including the de0_nano_soc, which was switched
to this mode by commit 217eb9b119 in v2026.04. Without 82a682fa13 this
patch alone does not help.

Tested on a Terasic DE1-SoC (SD card, 0xa2 partition at sector 2048).

 configs/socfpga_de1_soc_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/socfpga_de1_soc_defconfig b/configs/socfpga_de1_soc_defconfig
index f462ed4a97..e8907a4fb6 100644
--- a/configs/socfpga_de1_soc_defconfig
+++ b/configs/socfpga_de1_soc_defconfig
@@ -29,6 +29,7 @@ CONFIG_CLOCKS=y
 CONFIG_SPL_PAD_TO=0x10000
 CONFIG_SPL_NO_BSS_LIMIT=y
 # CONFIG_SPL_RAW_IMAGE_SUPPORT is not set
+CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_USE_PARTITION_TYPE=y
 CONFIG_SPL_YMODEM_SUPPORT=y
 CONFIG_SYS_MAXARGS=32
 CONFIG_CMD_ASKENV=y
-- 
2.43.0

