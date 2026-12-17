Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAED606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jhddhpbt;
	dkim=temperror header.d=ronetix.at header.i=@ronetix.at header.a=rsa-sha256 header.s=dkim header.b=Nr6e1vlD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11A954111B;
	Thu, 17 Dec 2026 16:41:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FV5HM-JGZA9o; Thu, 17 Dec 2026 16:41:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 11F164111E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797525661;
	b=BT8Q+8SQdBcIt/5p14yKUhg7f1DQkS33e3CJ2DOhQu3ckMfzUVh4xhapJkiQGDmqMN5X
	 JMvyx4krzd6VC7QEa6vINEgROiOprUI1vv0Vt9i3g0qj7gF2fH5/mE1qqBiAjuUJ19V6E
	 9RMhelyDiotq1tKhQEY0v2Nj20PqHZf1MBU4+HwwvxNSt3xilAJBHLhbaresVtcksu1ON
	 o4EQKGl4jtVV57g26vXPNjgtBP0mmmWablPOb2vIBRpNg3TghyJLTHAs3mAnwGi2vJdia
	 VeYN3JHW3zrChaG2rcqONu1ExhUbgRr82+qieuGHMCbnqic2p0UgVZbTyObF5E2LcgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797525661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:X-SECURESERVER-ACCT:x-originating-ip:X-CMAE-Analysis:
	 Received:Received-SPF:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-CMAE-Envelope:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EoguoVfTe44dTDOEXooXEqiEw2DJT4IfHSvdd8XjnuM=;
	b=JVgIxD69jQB8ValRAJKLWkUa9PERZAmzUjkF9cjazsejT7LBNvrXlUAdGsxInUWKUxfG
	 37u2+wFIbENNT9ZUIQK4ZTM3b/HSqkMChPDbZ7PGpRuRLvRL04Ng5tHOlC2rxGMs4sFus
	 fSdoEzS3YZKxVU/R0gSse37IyWX49w0XSnyaAXhmKVctb2xAqrKlIwKVBYJ9Ro4Bxocf2
	 ujjdsbb0L76fWsnvVPk629OOX9g3PqZ+7xOZwZUBSMtzlN/bpbS/74Cj4MFDCby0Durs+
	 nAaAvpWnJ2kYnMzlj/adFCnQ6ebwSFGVX0akdPvSSUDQxjOysruQjXO4RRh1ISEJPGg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797525661;
	bh=EoguoVfTe44dTDOEXooXEqiEw2DJT4IfHSvdd8XjnuM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jhddhpbtT0HpcEkhbVi6Jl8M975tGLrNCoGEpsNGXszN5NJ2iHsRknrMBXkwo/Bfo
	 658tXwSLMSfKbUOAfDQjnU2n/CexbFyaJkQOYYCwESEZXcODC0wVxsfB8vWv0Sf0ao
	 gz7OSodwduQH44RwXfpFOueKh0B1bumv6Zd8y/jhwYNqryzx/FwoNy4ib4OVODgfn2
	 aT7VyU4c2zOcJpTeBTH04ksvAWQc7UpvFoVxZROxvw2mxXNncy9TDjIxYt9KOWltAP
	 paj06jaRlqRfcTxv2uiT8oB5VnGbESyiONeDK/p6isKimGteW6SxbL6Cf2v0EawFVx
	 J4j02RUHKog7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11F164111E;
	Thu, 17 Dec 2026 16:41:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 001B1105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:40:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E5AC040CAD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:40:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7a6Ae0B6Di1m for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:40:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8498E4020B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=92.204.71.224
X-Greylist: delayed 678 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 17 Dec 2026 16:40:58 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ronetix.at
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=92.204.71.224;
 helo=sxb1nlsmtp02-04.prod.sxb1.secureserver.net;
 envelope-from=iliev@ronetix.at; receiver=<UNKNOWN> 
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net
 (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.224])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8498E4020B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:40:57 +0000 (UTC)
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
 by : HOSTING RELAY : with ESMTPS
 id eELNxYhD9VYepeELNxcGYz; Thu, 17 Dec 2026 16:28:37 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=d6tgWhjE c=1 sm=1 tr=0 ts=6b240db5
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=NEAV23lmAAAA:8 a=8AirrxEcAAAA:8
 a=NrmqYVx56PD2WQOPStQA:9 a=ST-jHhOKWsTCqRlWije3:22
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
 by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id E6EA5D051D;
 Thu, 17 Dec 2026 17:28:36 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
 spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at
 smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is
 authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CD244C2C13; Thu, 17 Dec 2026 17:28:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
 t=1797524916; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=EoguoVfTe44dTDOEXooXEqiEw2DJT4IfHSvdd8XjnuM=;
 b=Nr6e1vlDldIEt7kQ4B9/dVHqRX/LPvlMw+/cGz4wRsCcWOlTznDQUcjbla9M3h3Iq/obVc
 yV36t/PwOJ7JWC3/ld/jwUkI1BUhMXWEPK6MH+YESKjIMBOLYefw6MA6AJmm1Xv8t4rIwO
 zLUe1sUIEDeCSC4qDZ5UMgos0j1DcVsBW5eE0hkS8A2dcFQjw8LKb24mveTH12iYfWvyaZ
 ZnwwDloV38vSLIEqoH1RUpg6/zCatN9W2qQ7t7XwV9eCsaGb7BziSCFbZ1fR7sUBVIuzxL
 INQ10Tv9UEP0H/pw6x/Ter6CpbUnd2wEjeetvwUAX5+nLl4IgegkCtTvdKA45w==
From: Ilko Iliev <iliev@ronetix.at>
To: u-boot@lists.u-boot-project.org
Cc: peng.fan@nxp.com, jh80.chung@samsung.com, sbabic@nabladev.com,
 festevam@gmail.com, uboot-imx@nxp.com, Ye Li <ye.li@nxp.com>,
 Ilko Iliev <iliev@ronetix.at>
Subject: [PATCH] mmc: fsl_esdhc_imx: Add workaround for errata ERR052357
Date: Thu, 17 Dec 2026 17:27:53 +0100
Message-ID: <20261217162753.770161-1-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfGPepCxL9z9DDAQQnXFaP1FDHGTqMbwIPLU8J6BFGGZ6KxSpoVk9qTWNmJoAbj3hBT+JOe453F97+EkPd7zihiSRlkpl1awKXu3O2V+CBMZj1iva7kca
 2TelH5G5JCUp5pXOnmTPV1whpcRJJCZUElGomam/7bxmVKNWoKgcu/WpgQuUkH5aMai3m3/XUMA87s5p3WxLOvtsYmoEYoXfKkOdyXFz72c7ATkpIKDpNpYD
 FDwDOCBdF8O4MAbSBF/zW7Ogn0TW1DCRVfUMnz/KT4lVqze+RX+JPVJ2oPUpq89RlS/+4tqrwQ9o6WEviBP7FBc69vxDoC+qndaxmtwlyinVZMGnCH/M1Ged
 LKhtPeW1rhcj5iYDEoSGRxt7iAQW+iSLbLE/HTHSUFPawY5xlQo=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

There is IP bug in ESDHC controller on iMX93/91. When reading SD/eMMC
data to memory, controller sends out DMA done interrupt too early
without waiting the write confirmation from the bus. If bus has long
latency in write and SW immediately read the last data from tail of
buffer. It is possible to get wrong data.

This workaround adds 10us delay after DMA done interrupt to avoid the
issue on iMX93/iMX91

The erratum is listed in the NXP i.MX93 mask set errata for masks 1P87F
(Rev. 2) and 2P87F (Rev. 1), "uSDHC: Low probability get stale data
during read transfer", with this delay as the workaround for U-Boot.

Link: https://github.com/nxp-imx/uboot-imx/commit/9c5f45b46783c11ac3e967c76491c5e40cec2de3
Signed-off-by: Ye Li <ye.li@nxp.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
[Ported to mainline, added the mask set errata reference]
Signed-off-by: Ilko Iliev <iliev@ronetix.at>
---
 arch/arm/mach-imx/imx9/Kconfig | 2 ++
 drivers/mmc/Kconfig            | 3 +++
 drivers/mmc/fsl_esdhc_imx.c    | 5 +++++
 3 files changed, 10 insertions(+)

diff --git a/arch/arm/mach-imx/imx9/Kconfig b/arch/arm/mach-imx/imx9/Kconfig
index 9072e63d7d..89cf70546c 100644
--- a/arch/arm/mach-imx/imx9/Kconfig
+++ b/arch/arm/mach-imx/imx9/Kconfig
@@ -20,11 +20,13 @@ config IMX93
 	bool
 	select IMX9
 	select ARMV8_SPL_EXCEPTION_VECTORS
+	select SYS_FSL_ERRATUM_052357
 
 config IMX91
 	bool
 	select IMX9
 	select ARMV8_SPL_EXCEPTION_VECTORS
+	select SYS_FSL_ERRATUM_052357
 
 config IMX95_A0
 	bool "Support for i.MX95 A0 silicon version"
diff --git a/drivers/mmc/Kconfig b/drivers/mmc/Kconfig
index b3731dfe4a..8f0f767d21 100644
--- a/drivers/mmc/Kconfig
+++ b/drivers/mmc/Kconfig
@@ -1000,5 +1000,8 @@ config SYS_FSL_ERRATUM_ESDHC_A001
 config SYS_FSL_ERRATUM_A011334
 	bool
 
+config SYS_FSL_ERRATUM_052357
+	bool
+
 config SYS_FSL_ESDHC_UNRELIABLE_PULSE_DETECTION_WORKAROUND
 	bool
diff --git a/drivers/mmc/fsl_esdhc_imx.c b/drivers/mmc/fsl_esdhc_imx.c
index e718a17f94..7663951259 100644
--- a/drivers/mmc/fsl_esdhc_imx.c
+++ b/drivers/mmc/fsl_esdhc_imx.c
@@ -539,6 +539,11 @@ static int esdhc_send_cmd_common(struct fsl_esdhc_priv *priv, struct mmc *mmc,
 				}
 			} while ((irqstat & flags) != flags);
 
+			/* Add 10us delay for Errata ERR052357 */
+			if (IS_ENABLED(CONFIG_SYS_FSL_ERRATUM_052357) &&
+			    (data->flags & MMC_DATA_READ))
+				udelay(10);
+
 			/*
 			 * Need invalidate the dcache here again to avoid any
 			 * cache-fill during the DMA operations such as the
-- 
2.53.0

