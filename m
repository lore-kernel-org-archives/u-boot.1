Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C29B606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 13:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nGkbPeQt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=JKn0+zno
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C70EA810D5;
	Wed,  2 Dec 2026 13:30:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5cPS10Iqsj1Y; Wed,  2 Dec 2026 13:30:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4887A80F24
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218239;
	b=eOMfjKs7L1FYFo9Nj2RIKWlvpSCGJt6exB1rHocyPxDEVzwk8oddUIcGyT9e+ofT6h5e
	 hHqcU5mZNNkfmhNOz8B2UbaYjXazTGUs0z0BFy6CWoS251acOhAHqCE+mxVPz2jn2l3oy
	 ZJyBAX4dZ+ASjYY7JHcd1p7WRyMDoER/8uekIn1SnlpQTrqzmCAcEM2+dBnWguaARsNKh
	 8feanmmtqXGI9B1dU3bFm4vJ+6whwdStOI/91/59yAagg69GquHOP0y7cf6MD2/giAF3s
	 6F5J/Z4xwdoWu+WWgea9DL+pW4Gcvb0CPrdrlOp5oLW/aOAY8aBLgPEeG6wxbbfDjNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218239;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cb8wAsmT0exuGIx1EzXKtrGYzqppISFFAd7IClXV2O4=;
	b=njHOYIO+3hREKhRiJSS5fFAEOMKUXl+5Mn8jM3UJKA57fxA7aJmfHYKMLLAFyMYr+KU7
	 iUHYPoCPvri8MSV3nX2rJygof4/0jjWB43qCrk9wE6hOIj8nx0qz1dbPwiNrWzRkpvhso
	 yfMSealkPxvEiIK5lQ6fhhgFr58PpsK3GAxosE8JCsrcm9O60sgsCjQwb5AVJCe9ahKUb
	 RnkUinFcFruNzKc4pyt3vsiSNLvsYsPQXHbTeE/7Obo4GV1cxtIfZl058TaZ4wxXBbjPA
	 wOVjdMC/lY7HXKzOmtbek0rLiZIqFA0mKMGyv5PISJceOocoFK9xqxAXMdK1/Sc0BIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796218239;
	bh=cb8wAsmT0exuGIx1EzXKtrGYzqppISFFAd7IClXV2O4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nGkbPeQtsJK4EQr42CwhBkebMZoBytxvOSdNrlRAg7UOP4fzLiWRtfjKrwM6uL1cb
	 tATDYcMdhTWt19axHQq4RQ/1geOGCxZ/wCLnLnSQ01yw0toWH8nKn7czcEtPWYoCoe
	 wywitiYcSLcDz0AO4871N6h9H5MI32sqorpfMKvjedCzH9QsC2qr5YKFhFqUG6QL2H
	 fEQfmwOhcDYMvcf1nbmAqkHxO7RQXkmV9blpWP3wFeTx0iIfKfZ6hxKjHKosu94Wis
	 CRieuuajly6wXY0Hz5OyV4jXQWg0r5M6Uv2h78FcXmkk81cqIkZTGDP9k1xAjWjxXY
	 AUAz0qeQ0JRKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4887A80F24;
	Wed,  2 Dec 2026 13:30:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A6EB1373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:35:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8C49E60730
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:35:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qeyKrNd89nEp for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 13:35:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 477A3606E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=46.19.12.180
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.19.12.180;
 helo=cp2.siel.si; envelope-from=florijan.plohl@norik.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256
 header.s=default header.b=JKn0+zno
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 477A3606E9
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 13:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com; 
 s=default;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=cb8wAsmT0exuGIx1EzXKtrGYzqppISFFAd7IClXV2O4=; b=JKn0+znoZC8CmEKU9QlmzLM05y
 DpmT+la5hTelO6j+JgbbgkrrUkDPMu74aFAzwSiqO0HPe4J4l4r4mMLamxX06ruvgoNJpJ5W+FhzT
 RbZZ237sxhca9zoMZarlqMBUwDX1TVCCQGoi0swxzdefPkiwveLTZ0gh4fhefu00IwmV8ZHf7JkS9
 ZUz2cxd4CHszxAhf47KEj2UYAOUxoLCCPLCyxKYiB/bQ/5J7FIPk9DgI6TWEN01IUrUtbON79pkQM
 Wf2tk/YtR7HxXrf7Y+nZSVQipWRO/PkcNGCcx81reRprlyRRPwajCdGRdGnkjkAfmaDrS99nYgv9d
 BF83SH4w==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:42524
 helo=florijan-nb..)
 by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.2) (envelope-from <florijan.plohl@norik.com>)
 id 1xYO16-00000008zmj-2aE0; Tue, 01 Dec 2026 14:35:30 +0100
From: Florijan Plohl <florijan.plohl@norik.com>
To: Teresa Remmet <t.remmet@phytec.de>, Stefano Babic <sbabic@nabladev.com>,
 Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>
Cc: upstream@lists.phytec.de,
	u-boot@lists.u-boot-project.org
Subject: [PATCH] board: phycore_imx8mm: Add automatic overlay handling for
 fitImage boot
Date: Tue,  1 Dec 2026 14:35:30 +0100
Message-ID: <20261201133530.1477590-1-florijan.plohl@norik.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - lists.u-boot-project.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id:
 florijan.plohl@norik.com
X-Authenticated-Sender: cp2.siel.si: florijan.plohl@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Mailman-Approved-At: Wed, 02 Dec 2026 13:30:26 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrej Picej <andrej.picej@norik.com>

phyCORE-i.MX8MM variants may lack the ethernet PHY or the SPI NOR flash.
Read the SoM EEPROM in U-Boot proper and list the matching overlay FIT
configurations in ${fit_extensions}, e.g.
"#conf-imx8mm-phycore-no-spiflash.dtbo". A boot script booting a FIT
image can append them to the base configuration:

  bootm ${loadaddr}#conf-imx8mm-phyboard-polis-rdk.dtb${fit_extensions}

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
Co-developed-by: Florijan Plohl <florijan.plohl@norik.com>
Signed-off-by: Florijan Plohl <florijan.plohl@norik.com>
---
 board/phytec/phycore_imx8mm/phycore-imx8mm.c | 26 ++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/board/phytec/phycore_imx8mm/phycore-imx8mm.c b/board/phytec/phycore_imx8mm/phycore-imx8mm.c
index 6e1e88a0a47..23d0d174619 100644
--- a/board/phytec/phycore_imx8mm/phycore-imx8mm.c
+++ b/board/phytec/phycore_imx8mm/phycore-imx8mm.c
@@ -10,6 +10,12 @@
 #include <env.h>
 #include <miiphy.h>
 #include <init.h>
+#include <linux/string.h>
+
+#include "../common/imx8m_som_detection.h"
+
+#define EEPROM_ADDR		0x51
+#define EEPROM_ADDR_FALLBACK	0x59
 
 static int setup_fec(void)
 {
@@ -24,6 +30,11 @@ static int setup_fec(void)
 
 int board_init(void)
 {
+	int ret = phytec_eeprom_data_setup_fallback(NULL, 0,
+			EEPROM_ADDR, EEPROM_ADDR_FALLBACK);
+	if (ret)
+		printf("%s: EEPROM data init failed\n", __func__);
+
 	setup_fec();
 
 	return 0;
@@ -34,6 +45,20 @@ int board_mmc_get_env_dev(int devno)
 	return devno;
 }
 
+static void phytec_set_fit_extensions(void)
+{
+	char fit_extensions[128] = {};
+
+	if (!phytec_get_imx8m_eth(NULL))
+		strlcat(fit_extensions, "#conf-imx8mm-phycore-no-eth.dtbo",
+			sizeof(fit_extensions));
+	if (!phytec_get_imx8m_spi(NULL))
+		strlcat(fit_extensions, "#conf-imx8mm-phycore-no-spiflash.dtbo",
+			sizeof(fit_extensions));
+
+	env_set("fit_extensions", fit_extensions);
+}
+
 int board_late_init(void)
 {
 	switch (get_boot_device()) {
@@ -53,6 +78,7 @@ int board_late_init(void)
 	default:
 		break;
 	}
+	phytec_set_fit_extensions();
 
 	return 0;
 }
-- 
2.43.0

