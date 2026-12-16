Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79619606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZnzMnWTr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpArxfuP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4EF56820B1;
	Wed, 16 Dec 2026 08:35:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ezQ0Vdbh60rH; Wed, 16 Dec 2026 08:35:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 79FB7820B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410142;
	b=R7WUM7Fb36M/9FXqPc6hS0v0rCKXgj6SnsfL/UyhTZN20ZEm4v00dNxdpMALUs6UsAba
	 np/puX9bzt97wpKwjYPcT9vuCigaG+hUkfZ0xPX6eCh0rNKZGObVV0+8A6WjGj6twXjEJ
	 hSfsjxRcakKXbAuOOg7Yhk0+noazi2azqXmVEK4lDX2MpwPCI6nWI8g5FKbUE5MW4Cna7
	 nF9ECbYtRXxbTjQw3gK28gFsFRE+gR+Ymx0BJWQ4JkgvTHHw1H+/IM8uJovWkn21XJYp+
	 LJ+fe124hVtN78oWq/cj8mb0oYEN4Sab672N7paBf/nI4SZwGZx/pFAV+AlMuO6t4aw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410142;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GOBPxK45EcoUCRU781XAJrcZL/Ch+hLXzBn402KudBw=;
	b=iTQBk7ENm703A8NxNtA1ASvDsrGET7j/WY4WN917EWpgLjv0c4PW7JyKiuqoe+sbUCEi
	 9gpOgIRAv6EpdXPiHxrDiI++o5m9nIz278YFO4nyIXIrelk/Ph2Xo2DSH5nr2FkHYF/X1
	 JwrwBrvFRTbEa7wqra8bBvVzzH51x0t4HBXAOYpS18OxluUIB44w4AtLfP88VnI5smg69
	 YO4sqpB9D50PK693pwjtiFbpWrTd9O/Q0GJMhwCT/uRzhoscTUeiZFEwZKg217zvJsOf/
	 AdKrhZIn+xck+CrpnVi/HhC9iXz8CWJwqCKz0cpcVkK1IY7SRyhyD/2p6/5rrpDXvPw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410142;
	bh=GOBPxK45EcoUCRU781XAJrcZL/Ch+hLXzBn402KudBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZnzMnWTrTWg4CAkir2S06EbpQ8W9cvHZtR9sKdKaX7Qtdyn2mXTrM6Dku+lwj/MgQ
	 4F7CL0TB0s8kZwzPbQewbdFe06xXu6jT4wD9EoDKvPIx33g2i3/s7Yz8JEdkovLnca
	 +CRpt6WyCeOPM4TjIQd9l1dZHwrFYIMwsDty5pCa42BuLs1aqJPPkEnH9e0dxpN9xH
	 hzI2W5RLvzEmHjZLtCAkPkDTMd62p0y1+j9WwTiBtFkwtRxgSi//YnFzQiNNdoYmTd
	 YfadToOnsCiJqxPrab1vqYcqnwMW4caZI5dPFXEt7LPPCbia3jX9pAu0VIdC3VPsyw
	 CjoMpL97ynt+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 79FB7820B5;
	Wed, 16 Dec 2026 08:35:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BE78D105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B052A406B9
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tx8CzzTRKbKe for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B48C14009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fpArxfuP
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B48C14009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:38 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so1023508f8f.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410136; x=1798014936;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GOBPxK45EcoUCRU781XAJrcZL/Ch+hLXzBn402KudBw=;
 b=fpArxfuPba0mdgw1YmEm8cHOqRQVD13gIc7R5GL4z7WoCH2yvvVWN9IW6H7WCLAKRc
 bI0emcfoNHlpRreOoe78ZIfBHwYkJwEnBcD682GoTeTlLhyeqCU5TM0rmjEUg3lsXA+m
 t1Fw2FrPhJ7iF4IV+FnY4sS1/FyeuaN5hTxV9aO+GPZqG8yGl7dg4WhmtBmq6k0dxfyP
 /IHRUpv9J/6Dn1NpKINOy1Cpq1LGWaEM2U7TonQFcjaAn0qYxYxusaS4Z1TT3mmaP+e7
 EJPNnx/kOPzCwqMcx9sAeA5z0qZBk161CitC+XWsIn4COfgp5Z/3byFi+6/ieKZri2z7
 1w4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410136; x=1798014936;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GOBPxK45EcoUCRU781XAJrcZL/Ch+hLXzBn402KudBw=;
 b=MJRR9NvH3NlLz1CqdoXVbHsAVaZHcPen6iv6GlyNyuSupe3/qM8byKoe8AkJjCc5Mi
 L07OHCO9segVE1KPiqrSklrNePclIZDvrjJyWvF0GxTnjDwrScyHXsn3kGpQmbZjimv8
 lGhHLJMc4Hcz9fIwC6Jw/Dp8ljHISuh3r9iARhQVxuvHmievVTDMrwABcM4eCc8s5hYy
 CbhAXnNZnjZkWOTrUM3XDXo779VBnLydGtUG6SVB/8C5JbzvijKaltqCx7h79DgLrrhX
 rUvn7yOZA2swfOmRaFKVO+QxrfrgbUGEtD4WKLSxgQvceDW35ysCWnPd6aNfv7adCqeW
 0PoA==
X-Gm-Message-State: AB4q+uGbc4NjOWRVwLIMaA2DOZiWd8SmhIAlW9n5lhLTnRUp+ffZcL9H
 WwoPHCkQz1A65cGAJAmLTCMaUXxCX8R2JgIB7G7/+jk1mzBBwOcIDkSiqtIaC99oInM=
X-Gm-Gg: AZFdTZdXQrpnogkUNuSriSsEjwRxmdMl/LoBYKXEoYfbUPBgj0KnSj+TpY4rkYGCxKA
 e4WZZ0hfug3vVw0DIAui79nWgxG9Of2lU8jkR71OLcSOrW0FrHbETZp0n6quPtNuSKd+VRQACi8
 rhZJE0C81YUC1y5KC3JVWZ+QGND6FuqNuVHVbLfpY/44PQfQQGFHtdgKbfovSoTZ1a24RpJIIXf
 MuwxelXTpIzukuWp/sejEEcFtOP88qsOCZpGjTRC84TcVdUxxIk4Kw9GXRf7sjqK+QhjBEL4RYM
 O6bqdrEK5ofrwkLHziVD6+lRgGbWzpoVq/YTMxx4Irx721alXW0ZAD2aT1tBrJjm6F41SuMcXOp
 qB9jYrCmDBjOouxS6eYL1gx9cGBMFOIUitE5R8bfAlYgitg6ZErURzfu/2arF+M2474J1QHMqhX
 nwvsDunMNkCp3/i4IEBYZP+JELgIcRbuCitId+N4C+6q3CDMUTUpdmI62DZemeVAumXVwmCsDiJ
 jtoptPBigWta8uDdvVzQ4oBPIpCW0vYZDZyZByMqo1Wv2e+eWMBWy8r9W+kFWlP/k8aH0J/H2t/
 v8zgWlvf4rekeawR3bgqraJREOKfAUqgp0LWfY7iBdJ5LmTNrwS6WwUmGBaCywP5HN+AkvJifFh
 RP/0Q5MjWEFfoIv9D3d1sCqHQCHEReojbKK9hjmumR1zMouScvhEenQeaDA/aWeaEsPFRBfs=
X-Received: by 2002:a05:6000:1ac6:b0:4ba:a47a:f21d with SMTP id
 ffacd0b85a97d-4ea7ad5ed2bmr2415361f8f.1.1797410136450; 
 Wed, 16 Dec 2026 00:35:36 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.34
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:36 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>, Bradley Morgan <brads@mainlining.org>
Subject: [PATCH v4 11/13] board: CZ.NIC: turris_1x: Make NVMe and SCSI boot
 targets conditional
Date: Wed, 16 Dec 2026 10:35:06 +0200
Message-ID: <20261216083508.51959-12-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A Turris 1.x configuration without CONFIG_NVME or CONFIG_SCSI does not
build. The NVMe and SCSI distroboot targets are listed unconditionally,
and config_distro_bootcmd.h turns a target whose support is disabled
into a build error such as:

  error: expected '}' before
  'BOOT_TARGET_DEVICES_references_NVME_without_CONFIG_NVME'

List the NVMe target only when CONFIG_NVME is enabled and the SCSI
target only when CONFIG_SCSI is enabled, so that the NOR build can drop
NVMe and SCSI to make room for the ubi command. Both defconfigs enable
NVMe and SCSI, so nothing changes yet.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Cc: Marek Mojík <marek.mojik@nic.cz>
---
(no changes since v1)

u-boot.bin of turris_1x_nor and turris_1x_sdcard has the same size and
md5 before and after this patch (Debian GCC 14.2).
---
 include/configs/turris_1x.h | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/include/configs/turris_1x.h b/include/configs/turris_1x.h
index c05614950c7..3a2818d1904 100644
--- a/include/configs/turris_1x.h
+++ b/include/configs/turris_1x.h
@@ -71,6 +71,18 @@
  *         define CONFIG_SPL_MAX_SIZE = CONFIG_SYS_L2_SIZE
  */
 
+#ifdef CONFIG_NVME
+#define BOOT_TARGET_NVME(func) func(NVME, nvme, 0)
+#else
+#define BOOT_TARGET_NVME(func)
+#endif
+
+#ifdef CONFIG_SCSI
+#define BOOT_TARGET_SCSI(func) func(SCSI, scsi, 0)
+#else
+#define BOOT_TARGET_SCSI(func)
+#endif
+
 #ifdef CONFIG_SDCARD
 #define CFG_SYS_MMC_U_BOOT_SIZE	CONFIG_BOARD_SIZE_LIMIT
 #define CFG_SYS_MMC_U_BOOT_DST	CONFIG_TEXT_BASE
@@ -266,8 +278,8 @@
 #ifdef CONFIG_SDCARD
 #define BOOT_TARGET_DEVICES(func) \
 	func(MMC, mmc, 0) \
-	func(NVME, nvme, 0) \
-	func(SCSI, scsi, 0) \
+	BOOT_TARGET_NVME(func) \
+	BOOT_TARGET_SCSI(func) \
 	func(USB, usb, 0) \
 	func(USB, usb, 1) \
 	func(USB, usb, 2) \
@@ -279,8 +291,8 @@
 #else
 #define BOOT_TARGET_DEVICES(func) \
 	func(MMC, mmc, 0) \
-	func(NVME, nvme, 0) \
-	func(SCSI, scsi, 0) \
+	BOOT_TARGET_NVME(func) \
+	BOOT_TARGET_SCSI(func) \
 	func(USB, usb, 0) \
 	func(USB, usb, 1) \
 	func(USB, usb, 2) \
-- 
2.54.0 (Apple Git-157)

