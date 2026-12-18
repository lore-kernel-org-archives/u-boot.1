Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39E0606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WdIyq6uU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ8B559X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC4ED60FE1;
	Fri, 18 Dec 2026 18:25:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fxabjOvAS-UC; Fri, 18 Dec 2026 18:25:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B56D606DA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797618327;
	b=m0MK2iLE2iYxj1MYfBqC9lEf+3ZE+BcNwptM62RFa21Oo0rdRTnl5j3kU7UQst5yapy5
	 2rfvizK+2VV9LNFJsPHiFKNH+i1dDaCFC3Q14zSgkjIardDy4cQZoyBEods0RsD7yJtOt
	 I+8VnPaJQT6enLLBrlP9Nmh3yGrysPbYRevR6wiWQJNMEB2j0Wkds3eZn2cez15YSUfKa
	 vd9+YrEnpueI3mHgr/7w2GqdUyl201oPTIMpdj5T+pppgcTfCBBoVbdUzMrSXi/uoujyV
	 3Exvl52FdEQlsw0+g4fMAKtVDF0OXvcKZwpUIwyQNzQ9u8H1H9pGtcI762SMZlG+hxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797618327;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8kA5z5r0NOEGhuci7mxcnEeOqquF4HwzJbsDK2h0Y6w=;
	b=pvBGrIty5cSvcX4m7W7NgbWK8Yyfuk/70QU7Mn96A9nXUQaWJ4WCGSjg6WUaXgVAxcPw
	 FXzhdawb9rcYNHMDTbfn9jkD1pWnSt80AnAx+PjV1X4qtdi3Lx9RSwYvNd3KhwoxOLEpp
	 MV6oqTR/OqCWxr5qKMlte+IDAJi9JEH6B+4tmX8SvI7GR+b0hlIZwBNSiiiZ7vEyh8xua
	 UXfYPppqig4pLUQFYmGGS+ck2+2NyxfFoHiztyydCfBQ9a3JNPtDLL8Tg1NJ1cX1vXQKe
	 kjzjkfRjSQvQ1HztuKohSLEfhtMtx02CryZnzqnS4kT6gH/Kp/gcdsbzDhN8evQ6+9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797618327;
	bh=8kA5z5r0NOEGhuci7mxcnEeOqquF4HwzJbsDK2h0Y6w=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WdIyq6uUQedXWMd3L5IJqdq6RA0IEpNTHJwF8ArvSiD1kkx3bH+xaeJEji68NNjny
	 yKhSwC/vj4kQiy6XPAeuQRkh7qGzYpaBWEKMIC5wfNXoj/ZoumvDMPbuHB/i9Axrvu
	 5ZCcY1rgTBZhbWVveq8ZT1Wxsjra7cWlXeYIIZ/MmB/c4ZL1QvUpzp9OoAoumsqh2s
	 yK8TF0W2ygYxA5pzmYBRHJada4PzE6U8SNJUuvGzXS7ZKj0stj91KsSdg10KqJztDi
	 TXsoENjeeYzocBfhOdahVMqkl63wQsDDc92HpxPEHon8lPhUm3sIvsjtqONG4eoYFH
	 nNXFubW8vMUyg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B56D606DA;
	Fri, 18 Dec 2026 18:25:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D495D52
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:22:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 17ED382350
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:22:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j0gkGI41TOZT for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:22:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5C2EC82347
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=leoreis.costa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tJ8B559X
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5C2EC82347
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:22:49 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38a18d15c4cso3492906eec.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797618168; x=1798222968;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8kA5z5r0NOEGhuci7mxcnEeOqquF4HwzJbsDK2h0Y6w=;
 b=tJ8B559XNjDkrogng4B9vkq7M7Kx9MHKXj7hJY5ZmHV+HPMOt07WgVelux/YS/g0Ry
 qRuteRED+SGqRR5q4YcU/HJswfFwHYkTSJhHHziCaWg++OfRBSe+MGF3nTPgZ+RzPVp7
 SSHqFWN6N04myBh35SHwtNA/Y2Iq/U1XgxdUVSUHLLiHW0eiDyAq7rdkjR3+LsNvXIxN
 6kRNkOGy9hSMAVuHdkMrnSW3uVsqGoXNgTMFjdSApVH+adaeeDiIlaP5bHcC74USLpLh
 Naw9yawiadxIcaZ9mlPChgk9oMBnLoOEYhku5HCHddK9GDUgm9b2Xk92rME1X2j7cWTn
 uu6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797618168; x=1798222968;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8kA5z5r0NOEGhuci7mxcnEeOqquF4HwzJbsDK2h0Y6w=;
 b=tnDkqWcHIxc9HA2dewUG0ZPiFPsrs8gcrI0ygfqFX6F1p54RChJcMTwokA+oA2qNXh
 QuzL3fsDsWZPCj8OSm9+Lk+C3HWij3vpqQWriU6KkHzzO6sGH5h7SwU/0DnmvCn1eT8S
 iG0yCZDF9+PyylRmmTA0p+Q6XnnC6PnqJd129YKUqNr02zfbkjrXNn+08QfV/DQy3uuB
 s0dikUu0tvIBMk7JeVgs0+gJjOODSHBENb750lYabHro39fLfAB7QcuuGMlUBqCO/7mm
 KIK4oOhEKjLpakRtqG33ue+UdaAwrp7QbJzgglN1SIHBCGmf21cW9gEUN/mmjs4TLZgi
 Ri/w==
X-Forwarded-Encrypted: i=1;
 AL+hErHU4K+juWAL/DTeGNZ2MfKFqvcb6rnT0hoW10r1qUjS5Yl0xvzV1DMwX2lYDuRVFu6Thtq82QU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGsSBOXVNvt25Kuyq0pKfZF6IT2rOzHlUq2iWzY9yp7a2GTQ6l5
 7NztWbFDJpWRJ7mv/yi/phXo7rPwT+WUdPgLH7S32oUXMmplP0y6eqN4
X-Gm-Gg: AZFdTZfrupyMaGRmQZPV7WMxo2GLkr8aPF3FMD0l8fsxknsKZ6gee0sB3lY7SyLc5do
 +TWV8OtzKdUX4c8YtiEzM7VQQk6sPs9PVAH6eck/lasZ+fdcRIpO3N0USaAphF1noqCrj43IXhL
 PkqjlrXVCKlwZQGr5ujLdI6Yyh77L9Vl9gueV5vaUcgIx88h//ufue4MxZYW76yKm2hSUU97zxH
 ZysL/1woOV5/tgIH+qdj3l7vPRxl56pjwWxyXpP9C6juI5ydrkSX3L9BoHoOvXP9BqeDZa+Q4xg
 62TabWVWTwujaazvRRGx4D+uaTSSCDws7/9y7EuflBxDpdXQoHAmeoy2y8aEink0BgeVKRbzfbp
 mBivsxWQC/whHljzPz3NfEdtvNBYgP/1enZBH34tAL3+a3Ask65OwgerKsBRlLaQBUSkuH0zqIe
 nUrbGMvm8TZU89u0xJ1FXwiHcb7aWfS42h0tU1vp6hd7n9lo7Cdw5kHBJshQbiyOT4xcuyoqCyK
 6r+YHJHaxg8D9WRaG92HrMj7rJLEULsPvaV2KxueYOYsKpdAohXgrJVsQA1CvfT4ghddRdkUIFv
 Y6aAjwD/HI2iJf/VayR/VIoCIhNlvurs2cMUoY439A8zzrkmDZb9T4bRZeJQ2WTtf+Gdi8sNdjq
 zRkgtbgSxvmPbdAZYQ4R2uyjCwXlzzXoqyrSO120syYdbYDYfpr7kOc/tAryPQzYioHiSl0xEFo
 zOSQ==
X-Received: by 2002:a05:7301:5f09:b0:376:b957:bfb with SMTP id
 5a478bee46e88-38a84d62dcfmr3846966eec.17.1797618167322; 
 Fri, 18 Dec 2026 10:22:47 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:960b:1b92:585b:9cba:7915])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7f6csm33563694eec.10.2026.12.18.10.22.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:22:46 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Fri, 18 Dec 2026 15:21:38 -0300
Subject: [PATCH] board: toradex: Add initial support for OSM iMX93
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-v1-osm-imx93-add-support-v1-1-bed4b7bd030e@toradex.com>
X-B4-Tracking: v=1; b=H4sIALF5JWsC/x3MTQ5AMBBA4avIrE2iPwRXEQvRKbOgTQeRiLtrL
 L/Few8IJSaBvngg0cXCYc9QZQHzOu0LIbts0JVulK4MXgqDbMjb3RmcnEM5YwzpQFUb76lpra0
 t5Dwm8nz/62F83w8oYKKBagAAAA==
To: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 u-boot@lists.u-boot-project.org, linux-bsp@toradex.com
Cc: Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Antoine Gouby <antoine.gouby@toradex.com>, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 Peng Fan <peng.fan@nxp.com>, Alice Guo <alice.guo@nxp.com>, 
 Joseph Guo <qijian.guo@nxp.com>, 
 Franz Schnyder <franz.schnyder@toradex.com>, Ye Li <ye.li@nxp.com>, 
 Max Krummenacher <max.krummenacher@toradex.com>, 
 Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797618162; l=97151;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=1Q3y3V3bPMM+ukSGRtpt9ds4P72P25j66VqH5+/qCEw=;
 b=q6DelrnObDolOfp82u4IJDUJPsamMpD9ZWR9lQAKFwsjP3djn+AeF1LMi+DG4nVRQ1ug4ZMEe
 8exBAO7ECdXBDSZ9OeXWWH7hUmkvq5wCF8p5pjT5hipW47e26DqfDm9
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=
X-Mailman-Approved-At: Fri, 18 Dec 2026 18:25:22 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leonardo Costa <leonardo.costa@toradex.com>

Add initial U-Boot support for the Toradex OSM iMX93 SoM, mated with the
OSM Development Board.

The device tree files are copied from linux-next (next-20261202). The
board will be moved to OF_UPSTREAM once dts/upstream is synchronized
with a Linux version that includes them.

Link: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx93
Link: https://www.toradex.com/products/carrier-board/osm-development-board
Co-developed-by: Max Krummenacher <max.krummenacher@toradex.com>
Signed-off-by: Max Krummenacher <max.krummenacher@toradex.com>
Co-developed-by: Franz Schnyder <franz.schnyder@toradex.com>
Signed-off-by: Franz Schnyder <franz.schnyder@toradex.com>
Co-developed-by: Antoine Gouby <antoine.gouby@toradex.com>
Signed-off-by: Antoine Gouby <antoine.gouby@toradex.com>
Co-developed-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
Co-developed-by: Stefan Eichenberger <stefan.eichenberger@toradex.com>
Signed-off-by: Stefan Eichenberger <stefan.eichenberger@toradex.com>
Co-developed-by: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
Signed-off-by: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
Co-developed-by: Leonardo Costa <leonardo.costa@toradex.com>
Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---
 arch/arm/dts/imx93-imx91-toradex-osm-common.dtsi   |  529 ++++++
 .../imx93-imx91-toradex-osm-dev-common-u-boot.dtsi |   89 +
 .../dts/imx93-imx91-toradex-osm-dev-common.dtsi    |  323 ++++
 arch/arm/dts/imx93-toradex-osm-dev-u-boot.dtsi     |    5 +
 arch/arm/dts/imx93-toradex-osm-dev.dts             |   22 +
 arch/arm/dts/imx93-toradex-osm.dtsi                |  357 ++++
 arch/arm/mach-imx/imx9/Kconfig                     |    6 +
 board/toradex/osm-imx93/Kconfig                    |   36 +
 board/toradex/osm-imx93/MAINTAINERS                |   15 +
 board/toradex/osm-imx93/Makefile                   |    9 +
 board/toradex/osm-imx93/lpddr4_timing.c            | 2000 ++++++++++++++++++++
 board/toradex/osm-imx93/osm-imx93.c                |   13 +
 board/toradex/osm-imx93/osm-imx93.env              |   21 +
 board/toradex/osm-imx93/spl.c                      |  126 ++
 configs/toradex-osm-imx93_defconfig                |  151 ++
 doc/board/toradex/index.rst                        |    1 +
 doc/board/toradex/osm-imx93.rst                    |   67 +
 include/configs/toradex-osm-imx93.h                |   17 +
 18 files changed, 3787 insertions(+)

diff --git a/arch/arm/dts/imx93-imx91-toradex-osm-common.dtsi b/arch/arm/dts/imx93-imx91-toradex-osm-common.dtsi
new file mode 100644
index 00000000000..d273f4bfb96
--- /dev/null
+++ b/arch/arm/dts/imx93-imx91-toradex-osm-common.dtsi
@@ -0,0 +1,529 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex OSM iMX93/iMX91 SoM
+ *
+ * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx93
+ * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	aliases {
+		can0 = &flexcan1;
+		can1 = &flexcan2;
+		eeprom0 = &som_eeprom;
+		ethernet0 = &eqos;
+		ethernet1 = &fec;
+		i2c0 = &lpi2c2;
+		i2c1 = &lpi2c3;
+		i2c2 = &lpi2c1;
+		mmc0 = &usdhc1;
+		mmc1 = &usdhc2;
+		mmc2 = &usdhc3;
+		rtc0 = &rtc_i2c;
+		rtc1 = &bbnsm_rtc;
+		serial0 = &lpuart1;
+		serial1 = &lpuart6;
+		serial2 = &lpuart7;
+		serial3 = &lpuart2;
+		spi0 = &lpspi8;
+		spi1 = &lpspi1;
+		usb0 = &usbotg1;
+		usb1 = &usbotg2;
+	};
+
+	chosen {
+		stdout-path = &lpuart1;
+	};
+
+	reg_sdio_a_vmmc: regulator-sdhci2-vmmc {
+		compatible = "regulator-fixed";
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_sdio_a_pwr_en>;
+		/* OSM SDIO_A_PWR_EN (OSM D21) */
+		gpios = <&gpio3 7 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		off-on-delay-us = <100000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <3300000>;
+		regulator-name = "SDIO_A_PWR_EN";
+		startup-delay-us = <20000>;
+	};
+
+	reg_sdio_a_vqmmc: regulator-sdhci2-vqmmc {
+		compatible = "regulator-gpio";
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_sdio_a_vsel>;
+		/* PMIC_SD_2_VSEL */
+		gpios = <&gpio3 19 GPIO_ACTIVE_HIGH>;
+		regulator-max-microvolt = <3300000>;
+		regulator-min-microvolt = <1800000>;
+		regulator-name = "LDO1-VSEL-SD (PMIC)";
+		states = <1800000 0x1>,
+			 <3300000 0x0>;
+		vin-supply = <&reg_sd_3v3_1v8>;
+	};
+
+	reg_usb_b_vbus: regulator-usb2-vbus {
+		compatible = "regulator-fixed";
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_usb_b_en>;
+		/* OSM USB_B_EN (OSM AC20) */
+		gpios = <&gpio1 10 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-max-microvolt = <5000000>;
+		regulator-min-microvolt = <5000000>;
+		regulator-name = "USB_B_EN";
+		startup-delay-us = <20000>;
+	};
+};
+
+/* OSM ADC_0, ADC_1 */
+&adc1 {
+	vref-supply = <&reg_1v8>;
+};
+
+/* OSM ETH_A */
+&eqos {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_mdio>, <&pinctrl_eth_a>;
+
+	mdio: mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		status = "disabled";
+	};
+};
+
+/* OSM ETH_B */
+&fec {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_eth_b>;
+};
+
+/* OSM CAN_A */
+&flexcan1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_can_a>;
+};
+
+/* OSM CAN_B */
+&flexcan2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_can_b>;
+};
+
+&gpio1 {
+	gpio-line-names =
+		"OSM_AA20",
+		"OSM_AA21",
+		"PMIC_I2C_SCL",
+		"PMIC_I2C_SDA",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"OSM_AC20", /* 10 */
+		"OSM_AA23",
+		"",
+		"",
+		"",
+		"";
+};
+
+&gpio2 {
+	gpio-line-names =
+		"OSM_D17",
+		"OSM_E17",
+		"OSM_F17",
+		"OSM_G17",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"", /* 10 */
+		"",
+		"OSM_Y15",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"", /* 20 */
+		"",
+		"OSM_H17",
+		"",
+		"OSM_J17",
+		"",
+		"",
+		"",
+		"OSM_AA16",
+		"OSM_AA15";
+};
+
+&gpio3 {
+	gpio-line-names =
+		"OSM_J21",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"OSM_D21",
+		"",
+		"",
+		"", /* 10 */
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"PMIC_SD_2_VSEL",
+		"", /* 20 */
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"CTRL_INT#",
+		"",
+		"",
+		"", /* 30 */
+		"";
+};
+
+&gpio4 {
+	gpio-line-names =
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"", /* 10 */
+		"",
+		"",
+		"",
+		"OSM_K17",
+		"OSM_L17",
+		"",
+		"",
+		"",
+		"",
+		"", /* 20 */
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"",
+		"OSM_AC16",
+		"OSM_AC15";
+};
+
+/* OSM I2C_B */
+&lpi2c1 {
+	pinctrl-names = "default", "gpio";
+	pinctrl-0 = <&pinctrl_i2c_b>;
+	pinctrl-1 = <&pinctrl_i2c_b_gpio>;
+	clock-frequency = <100000>;
+	scl-gpios = <&gpio1 0 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio1 1 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	single-master;
+
+	status = "okay";
+
+	rtc_i2c: rtc@32 {
+		compatible = "epson,rx8130";
+		reg = <0x32>;
+	};
+};
+
+/* On-module I2C - PMIC_I2C */
+&lpi2c2 {
+	pinctrl-names = "default", "gpio";
+	pinctrl-0 = <&pinctrl_pmic_i2c>, <&pinctrl_ctrl_int>;
+	pinctrl-1 = <&pinctrl_pmic_i2c_gpio>, <&pinctrl_ctrl_int>;
+	clock-frequency = <400000>;
+	scl-gpios = <&gpio1 2 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio1 3 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	single-master;
+
+	status = "okay";
+
+	som_gpio_expander: gpio@21 {
+		compatible = "nxp,pcal6416";
+		reg = <0x21>;
+		#interrupt-cells = <2>;
+		interrupt-controller;
+		interrupt-parent = <&gpio3>;
+		interrupts = <27 IRQ_TYPE_LEVEL_LOW>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"OSM_D19", /* OSM GPIO_B_0 */
+			"OSM_E19", /* OSM GPIO_B_1 */
+			"OSM_F19", /* OSM GPIO_B_2 */
+			"OSM_G19", /* OSM GPIO_B_3 */
+			"OSM_H19", /* OSM GPIO_B_4 */
+			"OSM_J19", /* OSM GPIO_B_5 */
+			"OSM_K19", /* OSM GPIO_B_6 */
+			"OSM_L19", /* OSM GPIO_B_7 */
+			"OSM_D3",  /* OSM GPIO_C_0 */
+			"OSM_D4",  /* OSM GPIO_C_1 */
+			"OSM_E3",  /* OSM GPIO_C_2/CAM_B_PWR   */
+			"OSM_E4",  /* OSM GPIO_C_3/CAM_B_RST#  */
+			"OSM_F3",  /* OSM GPIO_C_4/DISP_VDD_EN */
+			"OSM_F4",  /* OSM GPIO_C_5/DISP_BL_EN  */
+			"OSM_G3",  /* OSM GPIO_C_6/CAM_A_PWR   */
+			"OSM_G4";  /* OSM GPIO_C_7/CAM_A_RST#  */
+	};
+
+	tpm@2e {
+		compatible = "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
+		reg = <0x2e>;
+	};
+
+	pmic@32 {
+		compatible = "nxp,pf9453";
+		reg = <0x32>;
+		interrupt-parent = <&gpio3>;
+		interrupts = <27 IRQ_TYPE_LEVEL_LOW>;
+
+		regulators {
+			BUCK1 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-max-microvolt = <1100000>;
+				regulator-min-microvolt = <1100000>;
+				regulator-name = "+V1.1_DDR (PMIC BUCK1)";
+			};
+
+			reg_vdd_soc: BUCK2 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-max-microvolt = <950000>;
+				regulator-min-microvolt = <612500>;
+				regulator-name = "+VDD_SOC (PMIC BUCK2)";
+				regulator-ramp-delay = <12500>;
+			};
+
+			reg_1v8: BUCK3 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-max-microvolt = <1800000>;
+				regulator-min-microvolt = <1800000>;
+				regulator-name = "+V1.8 / +V1.8_ANA (PMIC BUCK3)";
+			};
+
+			reg_3v3: BUCK4 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-max-microvolt = <3300000>;
+				regulator-min-microvolt = <3300000>;
+				regulator-name = "+V3.3 (PMIC BUCK4)";
+			};
+
+			reg_sd_3v3_1v8: LDO1 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-max-microvolt = <3300000>;
+				regulator-min-microvolt = <1800000>;
+				regulator-name = "+V3.3_1.8_SD (PMIC LDO1)";
+			};
+
+			LDO2 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-max-microvolt = <800000>;
+				regulator-min-microvolt = <800000>;
+				regulator-name = "+V0.8_ANA (PMIC LDO2)";
+			};
+
+			LDO-SNVS {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-max-microvolt = <1800000>;
+				regulator-min-microvolt = <1800000>;
+				regulator-name = "+V1.8_BBSM (PMIC LDO-SNVS)";
+			};
+		};
+	};
+
+	temperature-sensor@48 {
+		compatible = "ti,tmp1075";
+		reg = <0x48>;
+	};
+
+	som_eeprom: eeprom@50 {
+		compatible = "st,24c02", "atmel,24c02";
+		reg = <0x50>;
+		pagesize = <16>;
+	};
+};
+
+/* OSM I2C_A */
+&lpi2c3 {
+	pinctrl-names = "default", "gpio";
+	pinctrl-0 = <&pinctrl_i2c_a>;
+	pinctrl-1 = <&pinctrl_i2c_a_gpio>;
+	clock-frequency = <100000>;
+	scl-gpios = <&gpio2 29 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio2 28 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	single-master;
+};
+
+/* OSM SPI_B */
+&lpspi1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_spi_b>, <&pinctrl_spi_b_cs0_gpio>;
+	cs-gpios = <&gpio1 11 GPIO_ACTIVE_LOW>;
+};
+
+/* OSM SPI_A */
+&lpspi8 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_spi_a>, <&pinctrl_spi_a_cs0_gpio>;
+	cs-gpios = <&gpio2 12 GPIO_ACTIVE_LOW>;
+};
+
+/* OSM UART_CON, used as the Linux Console */
+&lpuart1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart_con>;
+};
+
+/* OSM UART_C */
+&lpuart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart_c>;
+};
+
+/* OSM UART_A */
+&lpuart6 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart_a>;
+	uart-has-rtscts;
+};
+
+/* OSM UART_B */
+&lpuart7 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart_b>;
+	uart-has-rtscts;
+};
+
+/* OSM I2S_A */
+&sai3 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_i2s_a>;
+	assigned-clocks = <&clk IMX93_CLK_SAI3>;
+	assigned-clock-parents = <&clk IMX93_CLK_AUDIO_PLL>;
+	assigned-clock-rates = <12288000>;
+	fsl,sai-mclk-direction-output;
+};
+
+/* OSM PWM_0 */
+&tpm4 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_pwm0>;
+};
+
+/* OSM PWM_1 */
+&tpm5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_pwm1>;
+};
+
+/* OSM PWM_2 */
+&tpm6 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_pwm2>;
+};
+
+/* OSM USB_A */
+&usbotg1 {
+	dr_mode = "otg";
+	adp-disable;
+	hnp-disable;
+	srp-disable;
+	usb-role-switch;
+	disable-over-current;
+	role-switch-default-mode = "peripheral";
+	samsung,picophy-dc-vol-level-adjust = <7>;
+	samsung,picophy-pre-emp-curr-control = <3>;
+};
+
+/* OSM USB_B */
+&usbotg2 {
+	disable-over-current;
+	dr_mode = "host";
+	vbus-supply = <&reg_usb_b_vbus>;
+	samsung,picophy-dc-vol-level-adjust = <7>;
+	samsung,picophy-pre-emp-curr-control = <3>;
+};
+
+/* On-module eMMC */
+&usdhc1 {
+	pinctrl-names = "default", "state_100mhz", "state_200mhz";
+	pinctrl-0 = <&pinctrl_emmc>;
+	pinctrl-1 = <&pinctrl_emmc>;
+	pinctrl-2 = <&pinctrl_emmc>;
+	no-sd;
+	no-sdio;
+	non-removable;
+
+	status = "okay";
+};
+
+/* OSM SDIO_A */
+&usdhc2 {
+	pinctrl-names = "default", "state_100mhz", "state_200mhz";
+	pinctrl-0 = <&pinctrl_sdio_a>, <&pinctrl_sdio_a_cd>;
+	pinctrl-1 = <&pinctrl_sdio_a>, <&pinctrl_sdio_a_cd>;
+	pinctrl-2 = <&pinctrl_sdio_a>, <&pinctrl_sdio_a_cd>;
+	cd-gpios = <&gpio3 0 GPIO_ACTIVE_LOW>;
+	disable-wp;
+	vmmc-supply = <&reg_sdio_a_vmmc>;
+	vqmmc-supply = <&reg_sdio_a_vqmmc>;
+};
+
+/* OSM SDIO_B */
+&usdhc3 {
+	pinctrl-names = "default", "state_100mhz", "state_200mhz";
+	pinctrl-0 = <&pinctrl_sdio_b>;
+	pinctrl-1 = <&pinctrl_sdio_b>;
+	pinctrl-2 = <&pinctrl_sdio_b>;
+	disable-wp;
+	vqmmc-supply = <&reg_1v8>;
+};
+
+&wdog3 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_wdog>;
+	fsl,ext-reset-output;
+
+	status = "okay";
+};
diff --git a/arch/arm/dts/imx93-imx91-toradex-osm-dev-common-u-boot.dtsi b/arch/arm/dts/imx93-imx91-toradex-osm-dev-common-u-boot.dtsi
new file mode 100644
index 00000000000..b1c5476796b
--- /dev/null
+++ b/arch/arm/dts/imx93-imx91-toradex-osm-dev-common-u-boot.dtsi
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/* Copyright (c) Toradex */
+
+/ {
+	sysinfo {
+		compatible = "toradex,sysinfo";
+	};
+};
+
+&{/soc@0} {
+	bootph-pre-ram;
+};
+
+&{/soc@0/bus@44000000/i2c@44350000/pmic@32} {
+	bootph-pre-ram;
+};
+
+&{/soc@0/bus@44000000/i2c@44350000/pmic@32/regulators} {
+	bootph-pre-ram;
+};
+
+&aips1 {
+	bootph-pre-ram;
+};
+
+&aips2 {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&aips3 {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&clk {
+	bootph-pre-ram;
+	/delete-property/ assigned-clocks;
+	/delete-property/ assigned-clock-rates;
+	/delete-property/ assigned-clock-parents;
+};
+
+&clk_ext1 {
+	bootph-pre-ram;
+};
+
+&iomuxc {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&lpi2c2 {
+	bootph-pre-ram;
+};
+
+&lpuart1 {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&pinctrl_ctrl_int {
+	bootph-pre-ram;
+};
+
+&pinctrl_pmic_i2c {
+	bootph-pre-ram;
+};
+
+&pinctrl_pmic_i2c_gpio {
+	bootph-pre-ram;
+};
+
+&pinctrl_uart_con {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
+
+&osc_24m {
+	bootph-pre-ram;
+};
+
+&osc_32k {
+	bootph-pre-ram;
+};
+
+&s4muap {
+	bootph-pre-ram;
+	bootph-some-ram;
+};
diff --git a/arch/arm/dts/imx93-imx91-toradex-osm-dev-common.dtsi b/arch/arm/dts/imx93-imx91-toradex-osm-dev-common.dtsi
new file mode 100644
index 00000000000..41bc471329e
--- /dev/null
+++ b/arch/arm/dts/imx93-imx91-toradex-osm-dev-common.dtsi
@@ -0,0 +1,323 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex OSM iMX93/iMX91 SoM on OSM Development carrier board
+ *
+ * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx93
+ * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
+ * https://www.toradex.com/products/carrier-board/osm-development-board
+ */
+
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/net/ti-dp83867.h>
+#include <dt-bindings/usb/pd.h>
+
+/ {
+	aliases {
+		eeprom1 = &carrier_eeprom;
+	};
+
+	reg_carrier_1p8v: regulator-carrier-1p8v {
+		compatible = "regulator-fixed";
+		regulator-max-microvolt = <1800000>;
+		regulator-min-microvolt = <1800000>;
+		regulator-name = "On-carrier V1.8_SW";
+	};
+
+	sound {
+		compatible = "simple-audio-card";
+		simple-audio-card,bitclock-master = <&codec_dai>;
+		simple-audio-card,format = "i2s";
+		simple-audio-card,frame-master = <&codec_dai>;
+		simple-audio-card,mclk-fs = <256>;
+		simple-audio-card,name = "verdin-wm8904";
+		simple-audio-card,routing =
+			"Headphone Jack", "HPOUTL",
+			"Headphone Jack", "HPOUTR",
+			"IN2L", "Line In Jack",
+			"IN2R", "Line In Jack",
+			"Microphone Jack", "MICBIAS",
+			"IN1L", "Microphone Jack";
+		simple-audio-card,widgets =
+			"Microphone", "Microphone Jack",
+			"Headphone", "Headphone Jack",
+			"Line", "Line In Jack";
+
+		codec_dai: simple-audio-card,codec {
+			sound-dai = <&wm8904_1a>;
+		};
+
+		simple-audio-card,cpu {
+			sound-dai = <&sai3>;
+		};
+	};
+};
+
+/* OSM ADC_0, ADC_1 */
+&adc1 {
+	status = "okay";
+};
+
+/* OSM ETH_A */
+&eqos {
+	phy-handle = <&ethphy_a>;
+	phy-mode = "rgmii-id";
+
+	status = "okay";
+};
+
+/* OSM ETH_B */
+&fec {
+	phy-handle = <&ethphy_b>;
+	phy-mode = "rgmii-id";
+
+	status = "okay";
+};
+
+/* OSM CAN_A */
+&flexcan1 {
+	status = "okay";
+};
+
+/* OSM CAN_B */
+&flexcan2 {
+	status = "okay";
+};
+
+&gpio2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_gpio_a1>, <&pinctrl_gpio_a2>, <&pinctrl_gpio_a3>,
+		    <&pinctrl_gpio_a4>, <&pinctrl_gpio_a5>;
+};
+
+&gpio4 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_gpio_a6>, <&pinctrl_gpio_a7>;
+};
+
+/* OSM I2C_B */
+&lpi2c1 {
+	i2c-mux@70 {
+		compatible = "nxp,pca9548";
+		reg = <0x70>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		i2c_csi: i2c@0 {
+			reg = <0>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c_lvds: i2c@1 {
+			reg = <1>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		/* I2C on DSI connector pin #4 and #6 */
+		i2c_dsi_1: i2c@2 {
+			reg = <2>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		/* I2C on DSI connector pin #52 and #54 */
+		i2c_dsi_2: i2c@3 {
+			reg = <3>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+	};
+};
+
+/* OSM I2C_A */
+&lpi2c3 {
+	status = "okay";
+
+	wm8904_1a: audio-codec@1a {
+		compatible = "wlf,wm8904";
+		reg = <0x1a>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_i2s_a_mclk>;
+		clocks = <&clk IMX93_CLK_SAI3>;
+		clock-names = "mclk";
+		#sound-dai-cells = <0>;
+		AVDD-supply = <&reg_carrier_1p8v>;
+		CPVDD-supply = <&reg_carrier_1p8v>;
+		DBVDD-supply = <&reg_carrier_1p8v>;
+		DCVDD-supply = <&reg_carrier_1p8v>;
+		MICVDD-supply = <&reg_carrier_1p8v>;
+	};
+
+	gpio@20 {
+		compatible = "nxp,pcal6408";
+		reg = <0x20>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		gpio-line-names =
+			"PWR_CTRL_CAN_A", /* 0 */
+			"PWR_CTRL_CAN_B",
+			"PWR_CTRL_USB-HUB",
+			"LVDS_MUX_CTRL",
+			"USB_MUX_CTRL",
+			"I2CA_IOEXP_P5",
+			"I2CA_IOEXP_P6",
+			"I2CA_IOEXP_P7";
+
+		lvds_mux_ctrl: lvds-mux-ctrl-hog {
+			gpio-hog;
+			gpios = <3 GPIO_ACTIVE_HIGH>;
+			line-name = "LVDS_MUX_CTRL";
+			output-high;
+		};
+
+		usb_mux_ctrl: usb-mux-ctrl-hog {
+			gpio-hog;
+			gpios = <4 GPIO_ACTIVE_HIGH>;
+			line-name = "USB_MUX_CTRL";
+			output-low;
+		};
+	};
+
+	hwmon@40 {
+		compatible = "ti,ina219";
+		reg = <0x40>;
+		shunt-resistor = <10000>;
+	};
+
+	temperature-sensor@4f {
+		compatible = "ti,tmp1075";
+		reg = <0x4f>;
+	};
+
+	tcpc@52 {
+		compatible = "nxp,ptn5110", "tcpci";
+		reg = <0x52>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio_a0>;
+		interrupt-parent = <&gpio2>;
+		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
+
+		connector {
+			compatible = "usb-c-connector";
+			label = "USB_A";
+			data-role = "dual";
+			power-role = "dual";
+			try-power-role = "sink";
+			self-powered;
+			source-pdos = <PDO_FIXED(5000, 900, PDO_FIXED_USB_COMM)>;
+			sink-pdos = <PDO_FIXED(5000, 0, PDO_FIXED_USB_COMM)>;
+			op-sink-microwatt = <0>;
+
+			port {
+				usb_c_a_conn_hs: endpoint {
+					remote-endpoint = <&usb_a_hs>;
+				};
+			};
+		};
+	};
+
+	carrier_eeprom: eeprom@57 {
+		compatible = "st,24c02", "atmel,24c02";
+		reg = <0x57>;
+		pagesize = <16>;
+	};
+};
+
+/* OSM SPI_B */
+&lpspi1 {
+	status = "okay";
+};
+
+/* OSM SPI_A */
+&lpspi8 {
+	status = "okay";
+};
+
+/* OSM UART_CON, used as the Linux Console */
+&lpuart1 {
+	status = "okay";
+};
+
+/* OSM UART_C */
+&lpuart2 {
+	status = "okay";
+};
+
+/* OSM UART_A */
+&lpuart6 {
+	status = "okay";
+};
+
+/* OSM UART_B */
+&lpuart7 {
+	status = "okay";
+};
+
+/* OSM ETH_MDIO */
+&mdio {
+	status = "okay";
+
+	ethphy_a: ethernet-phy@2 {
+		reg = <2>;
+		ti,rx-internal-delay = <DP83867_RGMIIDCTL_2_00_NS>;
+		ti,tx-internal-delay = <DP83867_RGMIIDCTL_2_00_NS>;
+	};
+
+	ethphy_b: ethernet-phy@3 {
+		reg = <3>;
+		ti,rx-internal-delay = <DP83867_RGMIIDCTL_2_00_NS>;
+		ti,tx-internal-delay = <DP83867_RGMIIDCTL_2_00_NS>;
+	};
+};
+
+/* OSM I2S_A */
+&sai3 {
+	status = "okay";
+};
+
+/* OSM PWM_0 */
+&tpm4 {
+	status = "okay";
+};
+
+/* OSM PWM_1 */
+&tpm5 {
+	status = "okay";
+};
+
+/* OSM PWM_2 */
+&tpm6 {
+	status = "okay";
+};
+
+/* OSM USB_A */
+&usbotg1 {
+	status = "okay";
+
+	port {
+		usb_a_hs: endpoint {
+			remote-endpoint = <&usb_c_a_conn_hs>;
+		};
+	};
+};
+
+/* OSM USB_B */
+&usbotg2 {
+	status = "okay";
+};
+
+/* OSM SDIO_A */
+&usdhc2 {
+	status = "okay";
+};
+
+/* OSM SDIO_B */
+&usdhc3 {
+	keep-power-in-suspend;
+	non-removable;
+
+	status = "okay";
+};
diff --git a/arch/arm/dts/imx93-toradex-osm-dev-u-boot.dtsi b/arch/arm/dts/imx93-toradex-osm-dev-u-boot.dtsi
new file mode 100644
index 00000000000..2a6f95a5393
--- /dev/null
+++ b/arch/arm/dts/imx93-toradex-osm-dev-u-boot.dtsi
@@ -0,0 +1,5 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/* Copyright (c) Toradex */
+
+#include "imx93-u-boot.dtsi"
+#include "imx93-imx91-toradex-osm-dev-common-u-boot.dtsi"
diff --git a/arch/arm/dts/imx93-toradex-osm-dev.dts b/arch/arm/dts/imx93-toradex-osm-dev.dts
new file mode 100644
index 00000000000..a6cc2ae35d0
--- /dev/null
+++ b/arch/arm/dts/imx93-toradex-osm-dev.dts
@@ -0,0 +1,22 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex OSM iMX93 SoM on OSM Development carrier board
+ *
+ * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx93
+ * https://www.toradex.com/products/carrier-board/osm-development-board
+ */
+
+/dts-v1/;
+
+#include "imx93.dtsi"
+#include "imx93-toradex-osm.dtsi"
+#include "imx93-imx91-toradex-osm-dev-common.dtsi"
+
+/ {
+	model = "Toradex OSM iMX93 on OSM Development Board";
+	compatible = "toradex,osm-imx93-dev",
+		     "toradex,osm-imx93",
+		     "fsl,imx93";
+};
diff --git a/arch/arm/dts/imx93-toradex-osm.dtsi b/arch/arm/dts/imx93-toradex-osm.dtsi
new file mode 100644
index 00000000000..1fb49e06d2c
--- /dev/null
+++ b/arch/arm/dts/imx93-toradex-osm.dtsi
@@ -0,0 +1,357 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex OSM iMX93 SoM
+ *
+ * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx93
+ */
+
+#include "imx93-pinfunc.h"
+#include "imx93-imx91-toradex-osm-common.dtsi"
+
+/ {
+	reserved-memory {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		rsc_table: rsc-table@2021e000 {
+			reg = <0 0x2021e000 0 0x1000>;
+			no-map;
+		};
+
+		vdev0vring0: vdev0vring0@a4000000 {
+			reg = <0 0xa4000000 0 0x8000>;
+			no-map;
+		};
+
+		vdev0vring1: vdev0vring1@a4008000 {
+			reg = <0 0xa4008000 0 0x8000>;
+			no-map;
+		};
+
+		vdev1vring0: vdev1vring0@a4010000 {
+			reg = <0 0xa4010000 0 0x8000>;
+			no-map;
+		};
+
+		vdev1vring1: vdev1vring1@a4018000 {
+			reg = <0 0xa4018000 0 0x8000>;
+			no-map;
+		};
+
+		vdev0buffer: vdev0buffer@a4020000 {
+			compatible = "shared-dma-pool";
+			reg = <0 0xa4020000 0 0x100000>;
+			no-map;
+		};
+	};
+};
+
+&cm33 {
+	mbox-names = "tx", "rx", "rxdb";
+	mboxes = <&mu1 0 1>,
+		 <&mu1 1 1>,
+		 <&mu1 3 1>;
+	memory-region = <&vdev0buffer>, <&vdev0vring0>, <&vdev0vring1>,
+			<&vdev1vring0>, <&vdev1vring1>, <&rsc_table>;
+
+	status = "okay";
+};
+
+&mu1 {
+	status = "okay";
+};
+
+&iomuxc {
+	/* OSM CAN_A */
+	pinctrl_can_a: can1grp {
+		fsl,pins = <MX93_PAD_PDM_BIT_STREAM0__CAN1_RX	0x139e>, /* OSM AB17 */
+			   <MX93_PAD_PDM_CLK__CAN1_TX		0x139e>; /* OSM AC17 */
+	};
+
+	/* OSM CAN_B */
+	pinctrl_can_b: can2grp {
+		fsl,pins = <MX93_PAD_GPIO_IO25__CAN2_TX		0x139e>, /* OSM AC19 */
+			   <MX93_PAD_GPIO_IO27__CAN2_RX		0x139e>; /* OSM AB19 */
+	};
+
+	/* OSM CAM_MCK */
+	pinctrl_cam_mck: ccmclk1grp {
+		fsl,pins = <MX93_PAD_CCM_CLKO1__CCMSRCGPCMIX_CLKO1	0x51e>; /* OSM C2 */
+	};
+
+	/* OSM ETH_A RGMII */
+	pinctrl_eth_a: eqosgrp {
+		fsl,pins = <MX93_PAD_ENET1_RD0__ENET_QOS_RGMII_RD0			0x1fe>, /* OSM K15 */
+			   <MX93_PAD_ENET1_RD1__ENET_QOS_RGMII_RD1			0x1fe>, /* OSM L15 */
+			   <MX93_PAD_ENET1_RD2__ENET_QOS_RGMII_RD2			0x1fe>, /* OSM N15 */
+			   <MX93_PAD_ENET1_RD3__ENET_QOS_RGMII_RD3			0x1fe>, /* OSM P15 */
+			   <MX93_PAD_ENET1_RXC__CCM_ENET_QOS_CLOCK_GENERATE_RX_CLK	0x1fe>, /* OSM R15 */
+			   <MX93_PAD_ENET1_RX_CTL__ENET_QOS_RGMII_RX_CTL		0x1fe>, /* OSM M15 */
+			   <MX93_PAD_ENET1_TD0__ENET_QOS_RGMII_TD0			0x1fe>, /* OSM H15 */
+			   <MX93_PAD_ENET1_TD1__ENET_QOS_RGMII_TD1			0x1fe>, /* OSM G15 */
+			   <MX93_PAD_ENET1_TD2__ENET_QOS_RGMII_TD2			0x1fe>, /* OSM H16 */
+			   <MX93_PAD_ENET1_TD3__ENET_QOS_RGMII_TD3			0x1fe>, /* OSM G16 */
+			   <MX93_PAD_ENET1_TXC__CCM_ENET_QOS_CLOCK_GENERATE_TX_CLK	0x1fe>, /* OSM J15 */
+			   <MX93_PAD_ENET1_TX_CTL__ENET_QOS_RGMII_TX_CTL		0x1fe>; /* OSM K16 */
+	};
+
+	/* OSM ETH_MDIO */
+	pinctrl_mdio: eqosmdiogrp {
+		fsl,pins = <MX93_PAD_ENET1_MDC__ENET_QOS_MDC	0x1fe>, /* OSM T16 */
+			   <MX93_PAD_ENET1_MDIO__ENET_QOS_MDIO	0x1fe>; /* OSM T15 */
+	};
+
+	/* OSM ETH_B RGMII */
+	pinctrl_eth_b: fecgrp {
+		fsl,pins = <MX93_PAD_ENET2_RD0__ENET1_RGMII_RD0		0x1fe>, /* OSM J1 */
+			   <MX93_PAD_ENET2_RD1__ENET1_RGMII_RD1		0x1fe>, /* OSM K1 */
+			   <MX93_PAD_ENET2_RD2__ENET1_RGMII_RD2		0x1fe>, /* OSM M1 */
+			   <MX93_PAD_ENET2_RD3__ENET1_RGMII_RD3		0x1fe>, /* OSM N1 */
+			   <MX93_PAD_ENET2_RXC__ENET1_RGMII_RXC		0x1fe>, /* OSM P1 */
+			   <MX93_PAD_ENET2_RX_CTL__ENET1_RGMII_RX_CTL	0x1fe>, /* OSM L1 */
+			   <MX93_PAD_ENET2_TD0__ENET1_RGMII_TD0		0x1fe>, /* OSM G1 */
+			   <MX93_PAD_ENET2_TD1__ENET1_RGMII_TD1		0x1fe>, /* OSM F1 */
+			   <MX93_PAD_ENET2_TD2__ENET1_RGMII_TD2		0x1fe>, /* OSM G2 */
+			   <MX93_PAD_ENET2_TD3__ENET1_RGMII_TD3		0x1fe>, /* OSM F2 */
+			   <MX93_PAD_ENET2_TXC__ENET1_RGMII_TXC		0x1fe>, /* OSM H1 */
+			   <MX93_PAD_ENET2_TX_CTL__ENET1_RGMII_TX_CTL	0x1fe>; /* OSM J2 */
+	};
+
+	/* OSM SPI_B_CS as GPIO */
+	pinctrl_spi_b_cs0_gpio: gpio1io11grp {
+		fsl,pins = <MX93_PAD_SAI1_TXFS__GPIO1_IO11	0x139e>; /* OSM AA23 */
+	};
+
+	/* OSM GPIO_A_0 */
+	pinctrl_gpio_a0: gpio2io0grp {
+		fsl,pins = <MX93_PAD_GPIO_IO00__GPIO2_IO00	0x139e>; /* OSM D17 */
+	};
+
+	/* OSM GPIO_A_1 */
+	pinctrl_gpio_a1: gpio2io1grp {
+		fsl,pins = <MX93_PAD_GPIO_IO01__GPIO2_IO01	0x139e>; /* OSM E17 */
+	};
+
+	/* OSM GPIO_A_2 */
+	pinctrl_gpio_a2: gpio2io2grp {
+		fsl,pins = <MX93_PAD_GPIO_IO02__GPIO2_IO02	0x139e>; /* OSM F17 */
+	};
+
+	/* OSM GPIO_A_3 */
+	pinctrl_gpio_a3: gpio2io3grp {
+		fsl,pins = <MX93_PAD_GPIO_IO03__GPIO2_IO03	0x139e>; /* OSM G17 */
+	};
+
+	/* OSM SPI_A_CS0 as GPIO */
+	pinctrl_spi_a_cs0_gpio: gpio2io12grp {
+		fsl,pins = <MX93_PAD_GPIO_IO12__GPIO2_IO12	0x139e>; /* OSM Y15 */
+	};
+
+	/* OSM PWM_0 as GPIO */
+	pinctrl_pwm0_gpio: gpio2io21grp {
+		fsl,pins = <MX93_PAD_GPIO_IO21__GPIO2_IO21	0x139e>; /* OSM E18 */
+	};
+
+	/* OSM GPIO_A_4 */
+	pinctrl_gpio_a4: gpio2io22grp {
+		fsl,pins = <MX93_PAD_GPIO_IO22__GPIO2_IO22	0x139e>; /* OSM H17 */
+	};
+
+	/* OSM GPIO_A_5 */
+	pinctrl_gpio_a5: gpio2io24grp {
+		fsl,pins = <MX93_PAD_GPIO_IO24__GPIO2_IO24	0x139e>; /* OSM J17 */
+	};
+
+	/* On-module CTRL_INT# */
+	pinctrl_ctrl_int: gpio3io27grp {
+		fsl,pins = <MX93_PAD_CCM_CLKO2__GPIO3_IO27	0x139e>; /* CTRL_INT# */
+	};
+
+	/* OSM GPIO_A_6 */
+	pinctrl_gpio_a6: gpio4io14grp {
+		fsl,pins = <MX93_PAD_ENET2_MDC__GPIO4_IO14	0x139e>; /* OSM K17 */
+	};
+
+	/* OSM GPIO_A_7 */
+	pinctrl_gpio_a7: gpio4io15grp {
+		fsl,pins = <MX93_PAD_ENET2_MDIO__GPIO4_IO15	0x139e>; /* OSM L17 */
+	};
+
+	/* OSM I2C_B as GPIO */
+	pinctrl_i2c_b_gpio: lpi2c1gpiogrp {
+		fsl,pins = <MX93_PAD_I2C1_SCL__GPIO1_IO00	0x40000b9e>, /* OSM AA20 */
+			   <MX93_PAD_I2C1_SDA__GPIO1_IO01	0x40000b9e>; /* OSM AA21 */
+	};
+
+	/* OSM I2C_B */
+	pinctrl_i2c_b: lpi2c1grp {
+		fsl,pins = <MX93_PAD_I2C1_SCL__LPI2C1_SCL	0x40000b9e>, /* OSM AA20 */
+			   <MX93_PAD_I2C1_SDA__LPI2C1_SDA	0x40000b9e>; /* OSM AA21 */
+	};
+
+	/* On-module PMIC I2C as GPIO */
+	pinctrl_pmic_i2c_gpio: lpi2c2gpiogrp {
+		fsl,pins = <MX93_PAD_I2C2_SCL__GPIO1_IO02	0x40000b9e>, /* PMIC_I2C_SCL */
+			   <MX93_PAD_I2C2_SDA__GPIO1_IO03	0x40000b9e>; /* PMIC_I2C_SDA */
+	};
+
+	/* On-module PMIC I2C */
+	pinctrl_pmic_i2c: lpi2c2grp {
+		fsl,pins = <MX93_PAD_I2C2_SCL__LPI2C2_SCL	0x40000b9e>, /* PMIC_I2C_SCL */
+			   <MX93_PAD_I2C2_SDA__LPI2C2_SDA	0x40000b9e>; /* PMIC_I2C_SDA */
+	};
+
+	/* OSM I2C_A as GPIO */
+	pinctrl_i2c_a_gpio: lpi2c3gpiogrp {
+		fsl,pins = <MX93_PAD_GPIO_IO28__GPIO2_IO28	0x40000b9e>, /* OSM AA16 */
+			   <MX93_PAD_GPIO_IO29__GPIO2_IO29	0x40000b9e>; /* OSM AA15 */
+	};
+
+	/* OSM I2C_A */
+	pinctrl_i2c_a: lpi2c3grp {
+		fsl,pins = <MX93_PAD_GPIO_IO28__LPI2C3_SDA	0x40000b9e>, /* OSM AA16 */
+			   <MX93_PAD_GPIO_IO29__LPI2C3_SCL	0x40000b9e>; /* OSM AA15 */
+	};
+
+	/* OSM SPI_B */
+	pinctrl_spi_b: lpspi1grp {
+		fsl,pins = <MX93_PAD_SAI1_TXC__LPSPI1_SIN	0x139e>, /* OSM Y22 */
+			   <MX93_PAD_SAI1_TXD0__LPSPI1_SCK	0x139e>, /* OSM Y21 */
+			   <MX93_PAD_SAI1_RXD0__LPSPI1_SOUT	0x139e>; /* OSM Y23 */
+	};
+
+	/* OSM SPI_A */
+	pinctrl_spi_a: lpspi8grp {
+		fsl,pins = <MX93_PAD_GPIO_IO13__LPSPI8_SIN	0x139e>, /* OSM U15 */
+			   <MX93_PAD_GPIO_IO14__LPSPI8_SOUT	0x139e>, /* OSM V15 */
+			   <MX93_PAD_GPIO_IO15__LPSPI8_SCK	0x139e>; /* OSM U16 */
+	};
+
+	/* OSM UART_CON */
+	pinctrl_uart_con: lpuart1grp {
+		fsl,pins = <MX93_PAD_UART1_RXD__LPUART1_RX	0x39e>, /* OSM D22 */
+			   <MX93_PAD_UART1_TXD__LPUART1_TX	0x39e>; /* OSM D23 */
+	};
+
+	/* OSM UART_C */
+	pinctrl_uart_c: lpuart2grp {
+		fsl,pins = <MX93_PAD_UART2_RXD__LPUART2_RX	0x39e>, /* OSM A22 */
+			   <MX93_PAD_UART2_TXD__LPUART2_TX	0x39e>; /* OSM B23 */
+	};
+
+	/* OSM UART_A */
+	pinctrl_uart_a: lpuart6grp {
+		fsl,pins = <MX93_PAD_GPIO_IO04__LPUART6_TX	0x39e>, /* OSM B13 */
+			   <MX93_PAD_GPIO_IO05__LPUART6_RX	0x39e>, /* OSM A14 */
+			   <MX93_PAD_GPIO_IO06__LPUART6_CTS_B	0x39e>, /* OSM C14 */
+			   <MX93_PAD_GPIO_IO07__LPUART6_RTS_B	0x39e>; /* OSM C13 */
+	};
+
+	/* OSM UART_B */
+	pinctrl_uart_b: lpuart7grp {
+		fsl,pins = <MX93_PAD_GPIO_IO08__LPUART7_TX	0x39e>, /* OSM D13 */
+			   <MX93_PAD_GPIO_IO09__LPUART7_RX	0x39e>, /* OSM D14 */
+			   <MX93_PAD_GPIO_IO10__LPUART7_CTS_B	0x39e>, /* OSM D16 */
+			   <MX93_PAD_GPIO_IO11__LPUART7_RTS_B	0x39e>; /* OSM D15 */
+	};
+
+	/* OSM I2S_A */
+	pinctrl_i2s_a: sai3grp {
+		fsl,pins = <MX93_PAD_GPIO_IO16__SAI3_TX_BCLK	0x139e>, /* OSM W20 */
+			   <MX93_PAD_GPIO_IO19__SAI3_TX_DATA00	0x139e>, /* OSM W21 */
+			   <MX93_PAD_GPIO_IO20__SAI3_RX_DATA00	0x139e>, /* OSM V21 */
+			   <MX93_PAD_GPIO_IO26__SAI3_TX_SYNC	0x139e>; /* OSM W18 */
+	};
+
+	/* OSM I2S_MCLK */
+	pinctrl_i2s_a_mclk: sai3mclkgrp {
+		fsl,pins = <MX93_PAD_GPIO_IO17__SAI3_MCLK	0x31e>; /* OSM V18 */
+	};
+
+	/* OSM PWM_0 */
+	pinctrl_pwm0: tpm4ch1grp {
+		fsl,pins = <MX93_PAD_GPIO_IO21__TPM4_CH1	0x139e>; /* OSM E18 */
+	};
+
+	/* OSM PWM_1 */
+	pinctrl_pwm1: tpm5ch2grp {
+		fsl,pins = <MX93_PAD_GPIO_IO18__TPM5_CH2	0x139e>; /* OSM F18 */
+	};
+
+	/* OSM PWM_2 */
+	pinctrl_pwm2: tpm6ch1grp {
+		fsl,pins = <MX93_PAD_GPIO_IO23__TPM6_CH1	0x139e>; /* OSM G18 */
+	};
+
+	/* OSM USB_A_EN */
+	pinctrl_usb_a_en: usb1engrp {
+		fsl,pins = <MX93_PAD_CCM_CLKO3__GPIO4_IO28	0x139e>; /* OSM AC16 */
+	};
+
+	/* OSM USB_A_OC# */
+	pinctrl_usb_a_oc: usb1ocgrp {
+		fsl,pins = <MX93_PAD_CCM_CLKO4__GPIO4_IO29	0x139e>; /* OSM AC15 */
+	};
+
+	/* OSM USB_B_EN */
+	pinctrl_usb_b_en: usb2engrp {
+		fsl,pins = <MX93_PAD_PDM_BIT_STREAM1__GPIO1_IO10	0x139e>; /* OSM AC20 */
+	};
+
+	/* On-module eMMC */
+	pinctrl_emmc: usdhc1grp {
+		fsl,pins = <MX93_PAD_SD1_CLK__USDHC1_CLK	0x5fe>,      /* eMMC_CLK    */
+			   <MX93_PAD_SD1_CMD__USDHC1_CMD	0x400013fe>, /* eMMC_CMD    */
+			   <MX93_PAD_SD1_DATA0__USDHC1_DATA0	0x400013fe>, /* eMMC_DATA0  */
+			   <MX93_PAD_SD1_DATA1__USDHC1_DATA1	0x400013fe>, /* eMMC_DATA1  */
+			   <MX93_PAD_SD1_DATA2__USDHC1_DATA2	0x400013fe>, /* eMMC_DATA2  */
+			   <MX93_PAD_SD1_DATA3__USDHC1_DATA3	0x400013fe>, /* eMMC_DATA3  */
+			   <MX93_PAD_SD1_DATA4__USDHC1_DATA4	0x400013fe>, /* eMMC_DATA4  */
+			   <MX93_PAD_SD1_DATA5__USDHC1_DATA5	0x400013fe>, /* eMMC_DATA5  */
+			   <MX93_PAD_SD1_DATA6__USDHC1_DATA6	0x400013fe>, /* eMMC_DATA6  */
+			   <MX93_PAD_SD1_DATA7__USDHC1_DATA7	0x400013fe>, /* eMMC_DATA7  */
+			   <MX93_PAD_SD1_STROBE__USDHC1_STROBE	0x1580>;     /* eMMC_STROBE */
+	};
+
+	/* OSM SDIO_A_CD# */
+	pinctrl_sdio_a_cd: usdhc2cdgrp {
+		fsl,pins = <MX93_PAD_SD2_CD_B__GPIO3_IO00	0x139e>; /* OSM J21 */
+	};
+
+	/* OSM SDIO_A */
+	pinctrl_sdio_a: usdhc2grp {
+		fsl,pins = <MX93_PAD_SD2_CLK__USDHC2_CLK	0x5fe>,      /* OSM F21 */
+			   <MX93_PAD_SD2_CMD__USDHC2_CMD	0x400013fe>, /* OSM E20 */
+			   <MX93_PAD_SD2_DATA0__USDHC2_DATA0	0x400013fe>, /* OSM G20 */
+			   <MX93_PAD_SD2_DATA1__USDHC2_DATA1	0x400013fe>, /* OSM G21 */
+			   <MX93_PAD_SD2_DATA2__USDHC2_DATA2	0x400013fe>, /* OSM H20 */
+			   <MX93_PAD_SD2_DATA3__USDHC2_DATA3	0x400013fe>; /* OSM H21 */
+	};
+
+	/* OSM SDIO_A_PWR_EN */
+	pinctrl_sdio_a_pwr_en: usdhc2pwrgrp {
+		fsl,pins = <MX93_PAD_SD2_RESET_B__GPIO3_IO07	0x139e>; /* OSM D21 */
+	};
+
+	/* On-module PMIC_SD_2_VSEL */
+	pinctrl_sdio_a_vsel: usdhc2vselgrp {
+		fsl,pins = <MX93_PAD_SD2_VSELECT__GPIO3_IO19	0x51e>; /* PMIC_SD_2_VSEL */
+	};
+
+	/* OSM SDIO_B */
+	pinctrl_sdio_b: usdhc3grp {
+		fsl,pins = <MX93_PAD_SD3_CLK__USDHC3_CLK	0x5fe>,      /* OSM K20 */
+			   <MX93_PAD_SD3_CMD__USDHC3_CMD	0x400013fe>, /* OSM K21 */
+			   <MX93_PAD_SD3_DATA0__USDHC3_DATA0	0x400013fe>, /* OSM L20 */
+			   <MX93_PAD_SD3_DATA1__USDHC3_DATA1	0x400013fe>, /* OSM L21 */
+			   <MX93_PAD_SD3_DATA2__USDHC3_DATA2	0x400013fe>, /* OSM M21 */
+			   <MX93_PAD_SD3_DATA3__USDHC3_DATA3	0x400013fe>; /* OSM N20 */
+	};
+
+	pinctrl_wdog: wdoggrp {
+		fsl,pins = <MX93_PAD_WDOG_ANY__WDOG1_WDOG_ANY 0x31e>; /* PMIC_WDOG_B */
+	};
+};
diff --git a/arch/arm/mach-imx/imx9/Kconfig b/arch/arm/mach-imx/imx9/Kconfig
index ed57764df21..d9417126982 100644
--- a/arch/arm/mach-imx/imx9/Kconfig
+++ b/arch/arm/mach-imx/imx9/Kconfig
@@ -226,6 +226,11 @@ config TARGET_AQUILA_IMX95
 	select IMX95
 	imply OF_UPSTREAM
 
+config TARGET_TORADEX_OSM_IMX93
+	bool "Support Toradex OSM iMX93"
+	select IMX93
+	select IMX9_LPDDR4X
+
 config TARGET_TORADEX_OSM_IMX95
 	bool "Support Toradex OSM iMX95"
 	select IMX95
@@ -268,6 +273,7 @@ source "board/nxp/imx95_evk/Kconfig"
 source "board/nxp/imx95_navq/Kconfig"
 source "board/nxp/imx95_frdm/Kconfig"
 source "board/toradex/aquila-imx95/Kconfig"
+source "board/toradex/osm-imx93/Kconfig"
 source "board/toradex/osm-imx95/Kconfig"
 source "board/toradex/smarc-imx95/Kconfig"
 source "board/toradex/verdin-imx95/Kconfig"
diff --git a/board/toradex/osm-imx93/Kconfig b/board/toradex/osm-imx93/Kconfig
new file mode 100644
index 00000000000..460d4036d54
--- /dev/null
+++ b/board/toradex/osm-imx93/Kconfig
@@ -0,0 +1,36 @@
+if TARGET_TORADEX_OSM_IMX93
+
+config SYS_BOARD
+	default "osm-imx93"
+
+config SYS_VENDOR
+	default "toradex"
+
+config SYS_CONFIG_NAME
+	default "toradex-osm-imx93"
+
+config TDX_CFG_BLOCK
+	default y
+
+config TDX_CFG_BLOCK_2ND_ETHADDR
+	default y
+
+config TDX_CFG_BLOCK_DEV
+	default "0"
+
+# Toradex config block in eMMC, at the end of 1st "boot sector"
+config TDX_CFG_BLOCK_OFFSET
+	default "-512"
+
+config TDX_CFG_BLOCK_PART
+	default "1"
+
+config TDX_HAVE_EEPROM_EXTRA
+	default y
+
+config TDX_HAVE_MMC
+	default y
+
+source "board/toradex/common/Kconfig"
+
+endif
diff --git a/board/toradex/osm-imx93/MAINTAINERS b/board/toradex/osm-imx93/MAINTAINERS
new file mode 100644
index 00000000000..0567a3ab276
--- /dev/null
+++ b/board/toradex/osm-imx93/MAINTAINERS
@@ -0,0 +1,15 @@
+Toradex OSM iMX93
+F:	arch/arm/dts/imx93-imx91-toradex-osm-common.dtsi
+F:	arch/arm/dts/imx93-imx91-toradex-osm-dev-common.dtsi
+F:	arch/arm/dts/imx93-imx91-toradex-osm-dev-common-u-boot.dtsi
+F:	arch/arm/dts/imx93-toradex-osm.dtsi
+F:	arch/arm/dts/imx93-toradex-osm-dev.dts
+F:	arch/arm/dts/imx93-toradex-osm-dev-u-boot.dtsi
+F:	board/toradex/osm-imx93/
+F:	configs/toradex-osm-imx93_defconfig
+F:	doc/board/toradex/osm-imx93.rst
+F:	include/configs/toradex-osm-imx93.h
+M:	Francesco Dolcini <francesco.dolcini@toradex.com>
+L:	linux-bsp@toradex.com
+S:	Maintained
+W:	https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx93
diff --git a/board/toradex/osm-imx93/Makefile b/board/toradex/osm-imx93/Makefile
new file mode 100644
index 00000000000..165e4a3ae48
--- /dev/null
+++ b/board/toradex/osm-imx93/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Copyright (c) Toradex
+
+obj-y += osm-imx93.o
+
+ifdef CONFIG_XPL_BUILD
+obj-y += spl.o
+obj-y += lpddr4_timing.o
+endif
diff --git a/board/toradex/osm-imx93/lpddr4_timing.c b/board/toradex/osm-imx93/lpddr4_timing.c
new file mode 100644
index 00000000000..bc218924208
--- /dev/null
+++ b/board/toradex/osm-imx93/lpddr4_timing.c
@@ -0,0 +1,2000 @@
+/*
+ * Copyright 2026 NXP
+ *
+ * SPDX-License-Identifier: BSD-3-Clause
+ *
+ * Code generated with DDR Tool v3.9.0_8.7-.
+ * DDR PHY FW2022.01 
+ * Part number: osm-imx93
+ */
+
+#include <linux/kernel.h>
+#include <asm/arch/ddr.h>
+
+/* Initialize DDRC registers */
+static struct dram_cfg_param ddr_ddrc_cfg[] = {
+    {0x4e300110, 0x44100001},
+    {0x4e300000, 0x8000ff},
+    {0x4e300008, 0x0},
+    {0x4e300080, 0x80000512},
+    {0x4e300084, 0x0},
+    {0x4e300114, 0x1002},
+    {0x4e300260, 0x80},
+    {0x4e300f04, 0x80},
+    {0x4e300800, 0x43b30002},
+    {0x4e300804, 0x1f1f1f1f},
+    {0x4e301000, 0x0},
+    {0x4e301240, 0x0},
+    {0x4e301244, 0x0},
+    {0x4e301248, 0x0},
+    {0x4e30124c, 0x0},
+    {0x4e301250, 0x0},
+    {0x4e301254, 0x0},
+    {0x4e301258, 0x0},
+    {0x4e30125c, 0x0},
+};
+
+/* dram fsp cfg */
+static struct dram_fsp_cfg ddr_dram_fsp_cfg[] = {
+    {
+        {
+            {0x4e300100, 0x24AB321B},
+            {0x4e300104, 0xDAEE001B},
+            {0x4e300108, 0x2F2EE233},
+            {0x4e30010C, 0x0005E18B},
+            {0x4e300124, 0x1C030000},
+            {0x4e300160, 0x0000B102},
+            {0x4e30016C, 0x35F00000},
+            {0x4e300170, 0x8B0B0608},
+            {0x4e300250, 0x00000028},
+            {0x4e300254, 0x015B015B},
+            {0x4e300258, 0x00000008},
+            {0x4e30025C, 0x00000400},
+            {0x4e300300, 0x224F2213},
+            {0x4e300304, 0x015B2213},
+            {0x4e300308, 0x0A3C0E03},
+        },
+        {
+            {0x01, 0xE4},
+            {0x02, 0x36},
+            {0x03, 0x33},
+            {0x0b, 0x46},
+            {0x0c, 0x11},
+            {0x0e, 0x11},
+            {0x16, 0x04},
+        },
+        0,
+    },
+    {
+        {
+            {0x4e300100, 0x12552100},
+            {0x4e300104, 0xDA77000E},
+            {0x4e300108, 0x1816B4AA},
+            {0x4e30010C, 0x005101E6},
+            {0x4e300124, 0x0E030000},
+            {0x4e300160, 0x0000B101},
+            {0x4e30016C, 0x30900000},
+            {0x4e300170, 0x8A0A0508},
+            {0x4e300250, 0x00000014},
+            {0x4e300254, 0x00AA00AA},
+            {0x4e300258, 0x00000008},
+            {0x4e30025C, 0x00000400},
+        },
+        {
+            {0x01, 0xB4},
+            {0x02, 0x1B},
+            {0x03, 0x33},
+            {0x0b, 0x46},
+            {0x0c, 0x11},
+            {0x0e, 0x11},
+            {0x16, 0x04},
+        },
+        0,
+    },
+    {
+        {
+            {0x4e300100, 0x00061000},
+            {0x4e300104, 0xDA55000A},
+            {0x4e300108, 0x6E62FA48},
+            {0x4e30010C, 0x0031010D},
+            {0x4e300124, 0x04830000},
+            {0x4e300160, 0x0000B100},
+            {0x4e30016C, 0x30000000},
+            {0x4e300170, 0x89090408},
+            {0x4e300250, 0x00000007},
+            {0x4e300254, 0x00340034},
+            {0x4e300258, 0x00000008},
+            {0x4e30025C, 0x00000400},
+        },
+        {
+            {0x01, 0x94},
+            {0x02, 0x9},
+            {0x03, 0x33},
+            {0x0b, 0x46},
+            {0x0c, 0x11},
+            {0x0e, 0x11},
+            {0x16, 0x04},
+        },
+        1,
+    },
+
+};
+
+/* PHY Initialize Configuration */
+static struct dram_cfg_param ddr_ddrphy_cfg[] = {
+    {0x100a0, 0x0},
+    {0x100a1, 0x1},
+    {0x100a2, 0x3},
+    {0x100a3, 0x4},
+    {0x100a4, 0x6},
+    {0x100a5, 0x5},
+    {0x100a6, 0x7},
+    {0x100a7, 0x2},
+    {0x110a0, 0x0},
+    {0x110a1, 0x2},
+    {0x110a2, 0x4},
+    {0x110a3, 0x7},
+    {0x110a4, 0x6},
+    {0x110a5, 0x5},
+    {0x110a6, 0x3},
+    {0x110a7, 0x1},
+    {0x1005f, 0x1ff},
+    {0x1015f, 0x1ff},
+    {0x1105f, 0x1ff},
+    {0x1115f, 0x1ff},
+    {0x11005f, 0x1ff},
+    {0x11015f, 0x1ff},
+    {0x11105f, 0x1ff},
+    {0x11115f, 0x1ff},
+    {0x21005f, 0x1ff},
+    {0x21015f, 0x1ff},
+    {0x21105f, 0x1ff},
+    {0x21115f, 0x1ff},
+    {0x55, 0x1ff},
+    {0x1055, 0x1ff},
+    {0x2055, 0x1ff},
+    {0x200c5, 0x19},
+    {0x1200c5, 0xb},
+    {0x2200c5, 0x7},
+    {0x2002e, 0x2},
+    {0x12002e, 0x2},
+    {0x22002e, 0x2},
+    {0x90204, 0x0},
+    {0x190204, 0x0},
+    {0x290204, 0x0},
+    {0x20024, 0x1e3},
+    {0x2003a, 0x2},
+    {0x2007d, 0x212},
+    {0x2007c, 0x61},
+    {0x120024, 0x1e3},
+    {0x2003a, 0x2},
+    {0x12007d, 0x212},
+    {0x12007c, 0x61},
+    {0x220024, 0x1e3},
+    {0x2003a, 0x2},
+    {0x22007d, 0x212},
+    {0x22007c, 0x61},
+    {0x20056, 0x3},
+    {0x120056, 0x3},
+    {0x220056, 0x3},
+    {0x1004d, 0x600},
+    {0x1014d, 0x600},
+    {0x1104d, 0x600},
+    {0x1114d, 0x600},
+    {0x11004d, 0x600},
+    {0x11014d, 0x600},
+    {0x11104d, 0x600},
+    {0x11114d, 0x600},
+    {0x21004d, 0x600},
+    {0x21014d, 0x600},
+    {0x21104d, 0x600},
+    {0x21114d, 0x600},
+    {0x10049, 0xe3f},
+    {0x10149, 0xe3f},
+    {0x11049, 0xe3f},
+    {0x11149, 0xe3f},
+    {0x110049, 0xe3f},
+    {0x110149, 0xe3f},
+    {0x111049, 0xe3f},
+    {0x111149, 0xe3f},
+    {0x210049, 0xe3f},
+    {0x210149, 0xe3f},
+    {0x211049, 0xe3f},
+    {0x211149, 0xe3f},
+    {0x43, 0x7f},
+    {0x1043, 0x7f},
+    {0x2043, 0x7f},
+    {0x20018, 0x1},
+    {0x20075, 0x4},
+    {0x20050, 0x11},
+    {0x2009b, 0x2},
+    {0x20008, 0x3a5},
+    {0x120008, 0x1d3},
+    {0x220008, 0x9c},
+    {0x20088, 0x9},
+    {0x200b2, 0x10c},
+    {0x10043, 0x5a1},
+    {0x10143, 0x5a1},
+    {0x11043, 0x5a1},
+    {0x11143, 0x5a1},
+    {0x1200b2, 0x10c},
+    {0x110043, 0x5a1},
+    {0x110143, 0x5a1},
+    {0x111043, 0x5a1},
+    {0x111143, 0x5a1},
+    {0x2200b2, 0x10c},
+    {0x210043, 0x5a1},
+    {0x210143, 0x5a1},
+    {0x211043, 0x5a1},
+    {0x211143, 0x5a1},
+    {0x200fa, 0x2},
+    {0x1200fa, 0x2},
+    {0x2200fa, 0x2},
+    {0x20019, 0x1},
+    {0x120019, 0x1},
+    {0x220019, 0x1},
+    {0x200f0, 0x600},
+    {0x200f1, 0x0},
+    {0x200f2, 0x4444},
+    {0x200f3, 0x8888},
+    {0x200f4, 0x5655},
+    {0x200f5, 0x0},
+    {0x200f6, 0x0},
+    {0x200f7, 0xf000},
+    {0x1004a, 0x500},
+    {0x1104a, 0x500},
+    {0x20025, 0x0},
+    {0x2002d, 0x0},
+    {0x12002d, 0x0},
+    {0x22002d, 0x0},
+    {0x2002c, 0x0},
+    {0x20021, 0x0},
+    {0x200c7, 0x21},
+    {0x1200c7, 0x21},
+    {0x200ca, 0x24},
+    {0x1200ca, 0x24},
+};
+
+/* PHY trained csr */
+static struct dram_cfg_param ddr_ddrphy_trained_csr[] = {
+    {0x1005f, 0x0},
+    {0x1015f, 0x0},
+    {0x1105f, 0x0},
+    {0x1115f, 0x0},
+    {0x11005f, 0x0},
+    {0x11015f, 0x0},
+    {0x11105f, 0x0},
+    {0x11115f, 0x0},
+    {0x21005f, 0x0},
+    {0x21015f, 0x0},
+    {0x21105f, 0x0},
+    {0x21115f, 0x0},
+    {0x55, 0x0},
+    {0x1055, 0x0},
+    {0x2055, 0x0},
+    {0x200c5, 0x0},
+    {0x1200c5, 0x0},
+    {0x2200c5, 0x0},
+    {0x2002e, 0x0},
+    {0x12002e, 0x0},
+    {0x22002e, 0x0},
+    {0x90204, 0x0},
+    {0x190204, 0x0},
+    {0x290204, 0x0},
+    {0x20024, 0x0},
+    {0x2003a, 0x0},
+    {0x2007d, 0x0},
+    {0x2007c, 0x0},
+    {0x120024, 0x0},
+    {0x12007d, 0x0},
+    {0x12007c, 0x0},
+    {0x220024, 0x0},
+    {0x22007d, 0x0},
+    {0x22007c, 0x0},
+    {0x20056, 0x0},
+    {0x120056, 0x0},
+    {0x220056, 0x0},
+    {0x1004d, 0x0},
+    {0x1014d, 0x0},
+    {0x1104d, 0x0},
+    {0x1114d, 0x0},
+    {0x11004d, 0x0},
+    {0x11014d, 0x0},
+    {0x11104d, 0x0},
+    {0x11114d, 0x0},
+    {0x21004d, 0x0},
+    {0x21014d, 0x0},
+    {0x21104d, 0x0},
+    {0x21114d, 0x0},
+    {0x10049, 0x0},
+    {0x10149, 0x0},
+    {0x11049, 0x0},
+    {0x11149, 0x0},
+    {0x110049, 0x0},
+    {0x110149, 0x0},
+    {0x111049, 0x0},
+    {0x111149, 0x0},
+    {0x210049, 0x0},
+    {0x210149, 0x0},
+    {0x211049, 0x0},
+    {0x211149, 0x0},
+    {0x43, 0x0},
+    {0x1043, 0x0},
+    {0x2043, 0x0},
+    {0x20018, 0x0},
+    {0x20075, 0x0},
+    {0x20050, 0x0},
+    {0x2009b, 0x0},
+    {0x20008, 0x0},
+    {0x120008, 0x0},
+    {0x220008, 0x0},
+    {0x20088, 0x0},
+    {0x200b2, 0x0},
+    {0x10043, 0x0},
+    {0x10143, 0x0},
+    {0x11043, 0x0},
+    {0x11143, 0x0},
+    {0x1200b2, 0x0},
+    {0x110043, 0x0},
+    {0x110143, 0x0},
+    {0x111043, 0x0},
+    {0x111143, 0x0},
+    {0x2200b2, 0x0},
+    {0x210043, 0x0},
+    {0x210143, 0x0},
+    {0x211043, 0x0},
+    {0x211143, 0x0},
+    {0x200fa, 0x0},
+    {0x1200fa, 0x0},
+    {0x2200fa, 0x0},
+    {0x20019, 0x0},
+    {0x120019, 0x0},
+    {0x220019, 0x0},
+    {0x200f0, 0x0},
+    {0x200f1, 0x0},
+    {0x200f2, 0x0},
+    {0x200f3, 0x0},
+    {0x200f4, 0x0},
+    {0x200f5, 0x0},
+    {0x200f6, 0x0},
+    {0x200f7, 0x0},
+    {0x1004a, 0x0},
+    {0x1104a, 0x0},
+    {0x20025, 0x0},
+    {0x2002d, 0x0},
+    {0x12002d, 0x0},
+    {0x22002d, 0x0},
+    {0x2002c, 0x0},
+    {0xd0000, 0x0},
+    {0x90000, 0x0},
+    {0x90001, 0x0},
+    {0x90002, 0x0},
+    {0x90003, 0x0},
+    {0x90004, 0x0},
+    {0x90005, 0x0},
+    {0x90029, 0x0},
+    {0x9002a, 0x0},
+    {0x9002b, 0x0},
+    {0x9002c, 0x0},
+    {0x9002d, 0x0},
+    {0x9002e, 0x0},
+    {0x9002f, 0x0},
+    {0x90030, 0x0},
+    {0x90031, 0x0},
+    {0x90032, 0x0},
+    {0x90033, 0x0},
+    {0x90034, 0x0},
+    {0x90035, 0x0},
+    {0x90036, 0x0},
+    {0x90037, 0x0},
+    {0x90038, 0x0},
+    {0x90039, 0x0},
+    {0x9003a, 0x0},
+    {0x9003b, 0x0},
+    {0x9003c, 0x0},
+    {0x9003d, 0x0},
+    {0x9003e, 0x0},
+    {0x9003f, 0x0},
+    {0x90040, 0x0},
+    {0x90041, 0x0},
+    {0x90042, 0x0},
+    {0x90043, 0x0},
+    {0x90044, 0x0},
+    {0x90045, 0x0},
+    {0x90046, 0x0},
+    {0x90047, 0x0},
+    {0x90048, 0x0},
+    {0x90049, 0x0},
+    {0x9004a, 0x0},
+    {0x9004b, 0x0},
+    {0x9004c, 0x0},
+    {0x9004d, 0x0},
+    {0x9004e, 0x0},
+    {0x9004f, 0x0},
+    {0x90050, 0x0},
+    {0x90051, 0x0},
+    {0x90052, 0x0},
+    {0x90053, 0x0},
+    {0x90054, 0x0},
+    {0x90055, 0x0},
+    {0x90056, 0x0},
+    {0x90057, 0x0},
+    {0x90058, 0x0},
+    {0x90059, 0x0},
+    {0x9005a, 0x0},
+    {0x9005b, 0x0},
+    {0x9005c, 0x0},
+    {0x9005d, 0x0},
+    {0x9005e, 0x0},
+    {0x9005f, 0x0},
+    {0x90060, 0x0},
+    {0x90061, 0x0},
+    {0x90062, 0x0},
+    {0x90063, 0x0},
+    {0x90064, 0x0},
+    {0x90065, 0x0},
+    {0x90066, 0x0},
+    {0x90067, 0x0},
+    {0x90068, 0x0},
+    {0x90069, 0x0},
+    {0x9006a, 0x0},
+    {0x9006b, 0x0},
+    {0x9006c, 0x0},
+    {0x9006d, 0x0},
+    {0x9006e, 0x0},
+    {0x9006f, 0x0},
+    {0x90070, 0x0},
+    {0x90071, 0x0},
+    {0x90072, 0x0},
+    {0x90073, 0x0},
+    {0x90074, 0x0},
+    {0x90075, 0x0},
+    {0x90076, 0x0},
+    {0x90077, 0x0},
+    {0x90078, 0x0},
+    {0x90079, 0x0},
+    {0x9007a, 0x0},
+    {0x9007b, 0x0},
+    {0x9007c, 0x0},
+    {0x9007d, 0x0},
+    {0x9007e, 0x0},
+    {0x9007f, 0x0},
+    {0x90080, 0x0},
+    {0x90081, 0x0},
+    {0x90082, 0x0},
+    {0x90083, 0x0},
+    {0x90084, 0x0},
+    {0x90085, 0x0},
+    {0x90086, 0x0},
+    {0x90087, 0x0},
+    {0x90088, 0x0},
+    {0x90089, 0x0},
+    {0x9008a, 0x0},
+    {0x9008b, 0x0},
+    {0x9008c, 0x0},
+    {0x9008d, 0x0},
+    {0x9008e, 0x0},
+    {0x9008f, 0x0},
+    {0x90090, 0x0},
+    {0x90091, 0x0},
+    {0x90092, 0x0},
+    {0x90093, 0x0},
+    {0x90094, 0x0},
+    {0x90095, 0x0},
+    {0x90096, 0x0},
+    {0x90097, 0x0},
+    {0x90098, 0x0},
+    {0x90099, 0x0},
+    {0x9009a, 0x0},
+    {0x9009b, 0x0},
+    {0x9009c, 0x0},
+    {0x9009d, 0x0},
+    {0x9009e, 0x0},
+    {0x9009f, 0x0},
+    {0x900a0, 0x0},
+    {0x900a1, 0x0},
+    {0x900a2, 0x0},
+    {0x900a3, 0x0},
+    {0x900a4, 0x0},
+    {0x900a5, 0x0},
+    {0x900a6, 0x0},
+    {0x900a7, 0x0},
+    {0x900a8, 0x0},
+    {0x900a9, 0x0},
+    {0x40000, 0x0},
+    {0x40020, 0x0},
+    {0x40040, 0x0},
+    {0x40060, 0x0},
+    {0x40001, 0x0},
+    {0x40021, 0x0},
+    {0x40041, 0x0},
+    {0x40061, 0x0},
+    {0x40002, 0x0},
+    {0x40022, 0x0},
+    {0x40042, 0x0},
+    {0x40062, 0x0},
+    {0x40003, 0x0},
+    {0x40023, 0x0},
+    {0x40043, 0x0},
+    {0x40063, 0x0},
+    {0x40004, 0x0},
+    {0x40024, 0x0},
+    {0x40044, 0x0},
+    {0x40064, 0x0},
+    {0x40005, 0x0},
+    {0x40025, 0x0},
+    {0x40045, 0x0},
+    {0x40065, 0x0},
+    {0x40006, 0x0},
+    {0x40026, 0x0},
+    {0x40046, 0x0},
+    {0x40066, 0x0},
+    {0x40007, 0x0},
+    {0x40027, 0x0},
+    {0x40047, 0x0},
+    {0x40067, 0x0},
+    {0x40008, 0x0},
+    {0x40028, 0x0},
+    {0x40048, 0x0},
+    {0x40068, 0x0},
+    {0x40009, 0x0},
+    {0x40029, 0x0},
+    {0x40049, 0x0},
+    {0x40069, 0x0},
+    {0x4000a, 0x0},
+    {0x4002a, 0x0},
+    {0x4004a, 0x0},
+    {0x4006a, 0x0},
+    {0x4000b, 0x0},
+    {0x4002b, 0x0},
+    {0x4004b, 0x0},
+    {0x4006b, 0x0},
+    {0x4000c, 0x0},
+    {0x4002c, 0x0},
+    {0x4004c, 0x0},
+    {0x4006c, 0x0},
+    {0x4000d, 0x0},
+    {0x4002d, 0x0},
+    {0x4004d, 0x0},
+    {0x4006d, 0x0},
+    {0x4000e, 0x0},
+    {0x4002e, 0x0},
+    {0x4004e, 0x0},
+    {0x4006e, 0x0},
+    {0x4000f, 0x0},
+    {0x4002f, 0x0},
+    {0x4004f, 0x0},
+    {0x4006f, 0x0},
+    {0x40010, 0x0},
+    {0x40030, 0x0},
+    {0x40050, 0x0},
+    {0x40070, 0x0},
+    {0x40011, 0x0},
+    {0x40031, 0x0},
+    {0x40051, 0x0},
+    {0x40071, 0x0},
+    {0x40012, 0x0},
+    {0x40032, 0x0},
+    {0x40052, 0x0},
+    {0x40072, 0x0},
+    {0x40013, 0x0},
+    {0x40033, 0x0},
+    {0x40053, 0x0},
+    {0x40073, 0x0},
+    {0x40014, 0x0},
+    {0x40034, 0x0},
+    {0x40054, 0x0},
+    {0x40074, 0x0},
+    {0x40015, 0x0},
+    {0x40035, 0x0},
+    {0x40055, 0x0},
+    {0x40075, 0x0},
+    {0x40016, 0x0},
+    {0x40036, 0x0},
+    {0x40056, 0x0},
+    {0x40076, 0x0},
+    {0x40017, 0x0},
+    {0x40037, 0x0},
+    {0x40057, 0x0},
+    {0x40077, 0x0},
+    {0x40018, 0x0},
+    {0x40038, 0x0},
+    {0x40058, 0x0},
+    {0x40078, 0x0},
+    {0x40019, 0x0},
+    {0x40039, 0x0},
+    {0x40059, 0x0},
+    {0x40079, 0x0},
+    {0x4001a, 0x0},
+    {0x4003a, 0x0},
+    {0x4005a, 0x0},
+    {0x4007a, 0x0},
+    {0x900aa, 0x0},
+    {0x900ab, 0x0},
+    {0x900ac, 0x0},
+    {0x900ad, 0x0},
+    {0x900ae, 0x0},
+    {0x900af, 0x0},
+    {0x900b0, 0x0},
+    {0x900b1, 0x0},
+    {0x900b2, 0x0},
+    {0x900b3, 0x0},
+    {0x900b4, 0x0},
+    {0x900b5, 0x0},
+    {0x900b6, 0x0},
+    {0x900b7, 0x0},
+    {0x900b8, 0x0},
+    {0x900b9, 0x0},
+    {0x900ba, 0x0},
+    {0x900bb, 0x0},
+    {0x900bc, 0x0},
+    {0x900bd, 0x0},
+    {0x900be, 0x0},
+    {0x900bf, 0x0},
+    {0x900c0, 0x0},
+    {0x900c1, 0x0},
+    {0x900c2, 0x0},
+    {0x900c3, 0x0},
+    {0x900c4, 0x0},
+    {0x900c5, 0x0},
+    {0x900c6, 0x0},
+    {0x900c7, 0x0},
+    {0x900c8, 0x0},
+    {0x900c9, 0x0},
+    {0x900ca, 0x0},
+    {0x900cb, 0x0},
+    {0x900cc, 0x0},
+    {0x900cd, 0x0},
+    {0x900ce, 0x0},
+    {0x900cf, 0x0},
+    {0x900d0, 0x0},
+    {0x900d1, 0x0},
+    {0x900d2, 0x0},
+    {0x900d3, 0x0},
+    {0x900d4, 0x0},
+    {0x900d5, 0x0},
+    {0x900d6, 0x0},
+    {0x900d7, 0x0},
+    {0x900d8, 0x0},
+    {0x900d9, 0x0},
+    {0x900da, 0x0},
+    {0x900db, 0x0},
+    {0x900dc, 0x0},
+    {0x900dd, 0x0},
+    {0x900de, 0x0},
+    {0x900df, 0x0},
+    {0x900e0, 0x0},
+    {0x900e1, 0x0},
+    {0x900e2, 0x0},
+    {0x900e3, 0x0},
+    {0x900e4, 0x0},
+    {0x900e5, 0x0},
+    {0x900e6, 0x0},
+    {0x900e7, 0x0},
+    {0x900e8, 0x0},
+    {0x900e9, 0x0},
+    {0x900ea, 0x0},
+    {0x900eb, 0x0},
+    {0x900ec, 0x0},
+    {0x900ed, 0x0},
+    {0x900ee, 0x0},
+    {0x900ef, 0x0},
+    {0x900f0, 0x0},
+    {0x900f1, 0x0},
+    {0x900f2, 0x0},
+    {0x900f3, 0x0},
+    {0x900f4, 0x0},
+    {0x900f5, 0x0},
+    {0x900f6, 0x0},
+    {0x900f7, 0x0},
+    {0x900f8, 0x0},
+    {0x900f9, 0x0},
+    {0x900fa, 0x0},
+    {0x900fb, 0x0},
+    {0x900fc, 0x0},
+    {0x900fd, 0x0},
+    {0x900fe, 0x0},
+    {0x900ff, 0x0},
+    {0x90100, 0x0},
+    {0x90101, 0x0},
+    {0x90102, 0x0},
+    {0x90103, 0x0},
+    {0x90104, 0x0},
+    {0x90105, 0x0},
+    {0x90106, 0x0},
+    {0x90107, 0x0},
+    {0x90108, 0x0},
+    {0x90109, 0x0},
+    {0x9010a, 0x0},
+    {0x9010b, 0x0},
+    {0x9010c, 0x0},
+    {0x9010d, 0x0},
+    {0x9010e, 0x0},
+    {0x9010f, 0x0},
+    {0x90110, 0x0},
+    {0x90111, 0x0},
+    {0x90112, 0x0},
+    {0x90113, 0x0},
+    {0x90114, 0x0},
+    {0x90115, 0x0},
+    {0x90116, 0x0},
+    {0x90117, 0x0},
+    {0x90118, 0x0},
+    {0x90119, 0x0},
+    {0x9011a, 0x0},
+    {0x9011b, 0x0},
+    {0x9011c, 0x0},
+    {0x9011d, 0x0},
+    {0x9011e, 0x0},
+    {0x9011f, 0x0},
+    {0x90120, 0x0},
+    {0x90121, 0x0},
+    {0x90122, 0x0},
+    {0x90123, 0x0},
+    {0x90124, 0x0},
+    {0x90125, 0x0},
+    {0x90126, 0x0},
+    {0x90127, 0x0},
+    {0x90128, 0x0},
+    {0x90129, 0x0},
+    {0x9012a, 0x0},
+    {0x9012b, 0x0},
+    {0x9012c, 0x0},
+    {0x9012d, 0x0},
+    {0x9012e, 0x0},
+    {0x9012f, 0x0},
+    {0x90130, 0x0},
+    {0x90131, 0x0},
+    {0x90132, 0x0},
+    {0x90133, 0x0},
+    {0x90134, 0x0},
+    {0x90135, 0x0},
+    {0x90136, 0x0},
+    {0x90137, 0x0},
+    {0x90138, 0x0},
+    {0x90139, 0x0},
+    {0x9013a, 0x0},
+    {0x9013b, 0x0},
+    {0x9013c, 0x0},
+    {0x9013d, 0x0},
+    {0x9013e, 0x0},
+    {0x9013f, 0x0},
+    {0x90140, 0x0},
+    {0x90141, 0x0},
+    {0x90142, 0x0},
+    {0x90143, 0x0},
+    {0x90144, 0x0},
+    {0x90145, 0x0},
+    {0x90146, 0x0},
+    {0x90147, 0x0},
+    {0x90148, 0x0},
+    {0x90149, 0x0},
+    {0x9014a, 0x0},
+    {0x9014b, 0x0},
+    {0x9014c, 0x0},
+    {0x9014d, 0x0},
+    {0x9014e, 0x0},
+    {0x9014f, 0x0},
+    {0x90150, 0x0},
+    {0x90151, 0x0},
+    {0x90152, 0x0},
+    {0x90153, 0x0},
+    {0x90154, 0x0},
+    {0x90155, 0x0},
+    {0x90156, 0x0},
+    {0x90157, 0x0},
+    {0x90158, 0x0},
+    {0x90159, 0x0},
+    {0x9015a, 0x0},
+    {0x9015b, 0x0},
+    {0x9015c, 0x0},
+    {0x9015d, 0x0},
+    {0x9015e, 0x0},
+    {0x9015f, 0x0},
+    {0x90160, 0x0},
+    {0x90161, 0x0},
+    {0x90162, 0x0},
+    {0x90163, 0x0},
+    {0x90164, 0x0},
+    {0x90165, 0x0},
+    {0x90166, 0x0},
+    {0x90167, 0x0},
+    {0x90168, 0x0},
+    {0x90169, 0x0},
+    {0x9016a, 0x0},
+    {0x9016b, 0x0},
+    {0x9016c, 0x0},
+    {0x9016d, 0x0},
+    {0x9016e, 0x0},
+    {0x9016f, 0x0},
+    {0x90170, 0x0},
+    {0x90171, 0x0},
+    {0x90172, 0x0},
+    {0x90173, 0x0},
+    {0x90174, 0x0},
+    {0x90175, 0x0},
+    {0x90176, 0x0},
+    {0x90177, 0x0},
+    {0x90178, 0x0},
+    {0x90179, 0x0},
+    {0x9017a, 0x0},
+    {0x9017b, 0x0},
+    {0x9017c, 0x0},
+    {0x9017d, 0x0},
+    {0x9017e, 0x0},
+    {0x9017f, 0x0},
+    {0x90180, 0x0},
+    {0x90181, 0x0},
+    {0x90182, 0x0},
+    {0x90183, 0x0},
+    {0x90184, 0x0},
+    {0x90006, 0x0},
+    {0x90007, 0x0},
+    {0x90008, 0x0},
+    {0x90009, 0x0},
+    {0x9000a, 0x0},
+    {0x9000b, 0x0},
+    {0xd00e7, 0x0},
+    {0x90017, 0x0},
+    {0x9001f, 0x0},
+    {0x90026, 0x0},
+    {0x400d0, 0x0},
+    {0x400d1, 0x0},
+    {0x400d2, 0x0},
+    {0x400d3, 0x0},
+    {0x400d4, 0x0},
+    {0x400d5, 0x0},
+    {0x400d6, 0x0},
+    {0x400d7, 0x0},
+    {0x200be, 0x0},
+    {0x2000b, 0x0},
+    {0x2000c, 0x0},
+    {0x2000d, 0x0},
+    {0x2000e, 0x0},
+    {0x12000b, 0x0},
+    {0x12000c, 0x0},
+    {0x12000d, 0x0},
+    {0x12000e, 0x0},
+    {0x22000b, 0x0},
+    {0x22000c, 0x0},
+    {0x22000d, 0x0},
+    {0x22000e, 0x0},
+    {0x9000c, 0x0},
+    {0x9000d, 0x0},
+    {0x9000e, 0x0},
+    {0x9000f, 0x0},
+    {0x90010, 0x0},
+    {0x90011, 0x0},
+    {0x90012, 0x0},
+    {0x90013, 0x0},
+    {0x20010, 0x0},
+    {0x20011, 0x0},
+    {0x120010, 0x0},
+    {0x120011, 0x0},
+    {0x40080, 0x0},
+    {0x40081, 0x0},
+    {0x40082, 0x0},
+    {0x40083, 0x0},
+    {0x40084, 0x0},
+    {0x40085, 0x0},
+    {0x140080, 0x0},
+    {0x140081, 0x0},
+    {0x140082, 0x0},
+    {0x140083, 0x0},
+    {0x140084, 0x0},
+    {0x140085, 0x0},
+    {0x240080, 0x0},
+    {0x240081, 0x0},
+    {0x240082, 0x0},
+    {0x240083, 0x0},
+    {0x240084, 0x0},
+    {0x240085, 0x0},
+    {0x400fd, 0x0},
+    {0x400f1, 0x0},
+    {0x10011, 0x0},
+    {0x10012, 0x0},
+    {0x10013, 0x0},
+    {0x10018, 0x0},
+    {0x10002, 0x0},
+    {0x100b2, 0x0},
+    {0x101b4, 0x0},
+    {0x102b4, 0x0},
+    {0x103b4, 0x0},
+    {0x104b4, 0x0},
+    {0x105b4, 0x0},
+    {0x106b4, 0x0},
+    {0x107b4, 0x0},
+    {0x108b4, 0x0},
+    {0x11011, 0x0},
+    {0x11012, 0x0},
+    {0x11013, 0x0},
+    {0x11018, 0x0},
+    {0x11002, 0x0},
+    {0x110b2, 0x0},
+    {0x111b4, 0x0},
+    {0x112b4, 0x0},
+    {0x113b4, 0x0},
+    {0x114b4, 0x0},
+    {0x115b4, 0x0},
+    {0x116b4, 0x0},
+    {0x117b4, 0x0},
+    {0x118b4, 0x0},
+    {0x20089, 0x0},
+    {0xc0080, 0x0},
+    {0x200cb, 0x0},
+    {0x10068, 0x0},
+    {0x10069, 0x0},
+    {0x10168, 0x0},
+    {0x10169, 0x0},
+    {0x10268, 0x0},
+    {0x10269, 0x0},
+    {0x10368, 0x0},
+    {0x10369, 0x0},
+    {0x10468, 0x0},
+    {0x10469, 0x0},
+    {0x10568, 0x0},
+    {0x10569, 0x0},
+    {0x10668, 0x0},
+    {0x10669, 0x0},
+    {0x10768, 0x0},
+    {0x10769, 0x0},
+    {0x10868, 0x0},
+    {0x10869, 0x0},
+    {0x100aa, 0x0},
+    {0x10062, 0x0},
+    {0x10001, 0x0},
+    {0x100a0, 0x0},
+    {0x100a1, 0x0},
+    {0x100a2, 0x0},
+    {0x100a3, 0x0},
+    {0x100a4, 0x0},
+    {0x100a5, 0x0},
+    {0x100a6, 0x0},
+    {0x100a7, 0x0},
+    {0x11068, 0x0},
+    {0x11069, 0x0},
+    {0x11168, 0x0},
+    {0x11169, 0x0},
+    {0x11268, 0x0},
+    {0x11269, 0x0},
+    {0x11368, 0x0},
+    {0x11369, 0x0},
+    {0x11468, 0x0},
+    {0x11469, 0x0},
+    {0x11568, 0x0},
+    {0x11569, 0x0},
+    {0x11668, 0x0},
+    {0x11669, 0x0},
+    {0x11768, 0x0},
+    {0x11769, 0x0},
+    {0x11868, 0x0},
+    {0x11869, 0x0},
+    {0x110aa, 0x0},
+    {0x11062, 0x0},
+    {0x11001, 0x0},
+    {0x110a0, 0x0},
+    {0x110a1, 0x0},
+    {0x110a2, 0x0},
+    {0x110a3, 0x0},
+    {0x110a4, 0x0},
+    {0x110a5, 0x0},
+    {0x110a6, 0x0},
+    {0x110a7, 0x0},
+    {0x80, 0x0},
+    {0x1080, 0x0},
+    {0x2080, 0x0},
+    {0x10020, 0x0},
+    {0x10080, 0x0},
+    {0x10081, 0x0},
+    {0x100d0, 0x0},
+    {0x100d1, 0x0},
+    {0x1008c, 0x0},
+    {0x1008d, 0x0},
+    {0x10180, 0x0},
+    {0x10181, 0x0},
+    {0x101d0, 0x0},
+    {0x101d1, 0x0},
+    {0x1018c, 0x0},
+    {0x1018d, 0x0},
+    {0x100c0, 0x0},
+    {0x100c1, 0x0},
+    {0x101c0, 0x0},
+    {0x101c1, 0x0},
+    {0x102c0, 0x0},
+    {0x102c1, 0x0},
+    {0x103c0, 0x0},
+    {0x103c1, 0x0},
+    {0x104c0, 0x0},
+    {0x104c1, 0x0},
+    {0x105c0, 0x0},
+    {0x105c1, 0x0},
+    {0x106c0, 0x0},
+    {0x106c1, 0x0},
+    {0x107c0, 0x0},
+    {0x107c1, 0x0},
+    {0x108c0, 0x0},
+    {0x108c1, 0x0},
+    {0x100ae, 0x0},
+    {0x100af, 0x0},
+    {0x11020, 0x0},
+    {0x11080, 0x0},
+    {0x11081, 0x0},
+    {0x110d0, 0x0},
+    {0x110d1, 0x0},
+    {0x1108c, 0x0},
+    {0x1108d, 0x0},
+    {0x11180, 0x0},
+    {0x11181, 0x0},
+    {0x111d0, 0x0},
+    {0x111d1, 0x0},
+    {0x1118c, 0x0},
+    {0x1118d, 0x0},
+    {0x110c0, 0x0},
+    {0x110c1, 0x0},
+    {0x111c0, 0x0},
+    {0x111c1, 0x0},
+    {0x112c0, 0x0},
+    {0x112c1, 0x0},
+    {0x113c0, 0x0},
+    {0x113c1, 0x0},
+    {0x114c0, 0x0},
+    {0x114c1, 0x0},
+    {0x115c0, 0x0},
+    {0x115c1, 0x0},
+    {0x116c0, 0x0},
+    {0x116c1, 0x0},
+    {0x117c0, 0x0},
+    {0x117c1, 0x0},
+    {0x118c0, 0x0},
+    {0x118c1, 0x0},
+    {0x110ae, 0x0},
+    {0x110af, 0x0},
+    {0x90201, 0x0},
+    {0x90202, 0x0},
+    {0x90203, 0x0},
+    {0x90205, 0x0},
+    {0x90206, 0x0},
+    {0x90207, 0x0},
+    {0x90208, 0x0},
+    {0x20020, 0x0},
+    {0x100080, 0x0},
+    {0x101080, 0x0},
+    {0x102080, 0x0},
+    {0x110020, 0x0},
+    {0x110080, 0x0},
+    {0x110081, 0x0},
+    {0x1100d0, 0x0},
+    {0x1100d1, 0x0},
+    {0x11008c, 0x0},
+    {0x11008d, 0x0},
+    {0x110180, 0x0},
+    {0x110181, 0x0},
+    {0x1101d0, 0x0},
+    {0x1101d1, 0x0},
+    {0x11018c, 0x0},
+    {0x11018d, 0x0},
+    {0x1100c0, 0x0},
+    {0x1100c1, 0x0},
+    {0x1101c0, 0x0},
+    {0x1101c1, 0x0},
+    {0x1102c0, 0x0},
+    {0x1102c1, 0x0},
+    {0x1103c0, 0x0},
+    {0x1103c1, 0x0},
+    {0x1104c0, 0x0},
+    {0x1104c1, 0x0},
+    {0x1105c0, 0x0},
+    {0x1105c1, 0x0},
+    {0x1106c0, 0x0},
+    {0x1106c1, 0x0},
+    {0x1107c0, 0x0},
+    {0x1107c1, 0x0},
+    {0x1108c0, 0x0},
+    {0x1108c1, 0x0},
+    {0x1100ae, 0x0},
+    {0x1100af, 0x0},
+    {0x111020, 0x0},
+    {0x111080, 0x0},
+    {0x111081, 0x0},
+    {0x1110d0, 0x0},
+    {0x1110d1, 0x0},
+    {0x11108c, 0x0},
+    {0x11108d, 0x0},
+    {0x111180, 0x0},
+    {0x111181, 0x0},
+    {0x1111d0, 0x0},
+    {0x1111d1, 0x0},
+    {0x11118c, 0x0},
+    {0x11118d, 0x0},
+    {0x1110c0, 0x0},
+    {0x1110c1, 0x0},
+    {0x1111c0, 0x0},
+    {0x1111c1, 0x0},
+    {0x1112c0, 0x0},
+    {0x1112c1, 0x0},
+    {0x1113c0, 0x0},
+    {0x1113c1, 0x0},
+    {0x1114c0, 0x0},
+    {0x1114c1, 0x0},
+    {0x1115c0, 0x0},
+    {0x1115c1, 0x0},
+    {0x1116c0, 0x0},
+    {0x1116c1, 0x0},
+    {0x1117c0, 0x0},
+    {0x1117c1, 0x0},
+    {0x1118c0, 0x0},
+    {0x1118c1, 0x0},
+    {0x1110ae, 0x0},
+    {0x1110af, 0x0},
+    {0x190201, 0x0},
+    {0x190202, 0x0},
+    {0x190203, 0x0},
+    {0x190205, 0x0},
+    {0x190206, 0x0},
+    {0x190207, 0x0},
+    {0x190208, 0x0},
+    {0x120020, 0x0},
+    {0x200080, 0x0},
+    {0x201080, 0x0},
+    {0x202080, 0x0},
+    {0x210020, 0x0},
+    {0x210080, 0x0},
+    {0x210081, 0x0},
+    {0x2100d0, 0x0},
+    {0x2100d1, 0x0},
+    {0x21008c, 0x0},
+    {0x21008d, 0x0},
+    {0x210180, 0x0},
+    {0x210181, 0x0},
+    {0x2101d0, 0x0},
+    {0x2101d1, 0x0},
+    {0x21018c, 0x0},
+    {0x21018d, 0x0},
+    {0x2100c0, 0x0},
+    {0x2100c1, 0x0},
+    {0x2101c0, 0x0},
+    {0x2101c1, 0x0},
+    {0x2102c0, 0x0},
+    {0x2102c1, 0x0},
+    {0x2103c0, 0x0},
+    {0x2103c1, 0x0},
+    {0x2104c0, 0x0},
+    {0x2104c1, 0x0},
+    {0x2105c0, 0x0},
+    {0x2105c1, 0x0},
+    {0x2106c0, 0x0},
+    {0x2106c1, 0x0},
+    {0x2107c0, 0x0},
+    {0x2107c1, 0x0},
+    {0x2108c0, 0x0},
+    {0x2108c1, 0x0},
+    {0x2100ae, 0x0},
+    {0x2100af, 0x0},
+    {0x211020, 0x0},
+    {0x211080, 0x0},
+    {0x211081, 0x0},
+    {0x2110d0, 0x0},
+    {0x2110d1, 0x0},
+    {0x21108c, 0x0},
+    {0x21108d, 0x0},
+    {0x211180, 0x0},
+    {0x211181, 0x0},
+    {0x2111d0, 0x0},
+    {0x2111d1, 0x0},
+    {0x21118c, 0x0},
+    {0x21118d, 0x0},
+    {0x2110c0, 0x0},
+    {0x2110c1, 0x0},
+    {0x2111c0, 0x0},
+    {0x2111c1, 0x0},
+    {0x2112c0, 0x0},
+    {0x2112c1, 0x0},
+    {0x2113c0, 0x0},
+    {0x2113c1, 0x0},
+    {0x2114c0, 0x0},
+    {0x2114c1, 0x0},
+    {0x2115c0, 0x0},
+    {0x2115c1, 0x0},
+    {0x2116c0, 0x0},
+    {0x2116c1, 0x0},
+    {0x2117c0, 0x0},
+    {0x2117c1, 0x0},
+    {0x2118c0, 0x0},
+    {0x2118c1, 0x0},
+    {0x2110ae, 0x0},
+    {0x2110af, 0x0},
+    {0x290201, 0x0},
+    {0x290202, 0x0},
+    {0x290203, 0x0},
+    {0x290205, 0x0},
+    {0x290206, 0x0},
+    {0x290207, 0x0},
+    {0x290208, 0x0},
+    {0x220020, 0x0},
+    {0x20077, 0x0},
+    {0x20072, 0x0},
+    {0x20073, 0x0},
+    {0x400c0, 0x0},
+    {0x10040, 0x0},
+    {0x10140, 0x0},
+    {0x10240, 0x0},
+    {0x10340, 0x0},
+    {0x10440, 0x0},
+    {0x10540, 0x0},
+    {0x10640, 0x0},
+    {0x10740, 0x0},
+    {0x10840, 0x0},
+    {0x11040, 0x0},
+    {0x11140, 0x0},
+    {0x11240, 0x0},
+    {0x11340, 0x0},
+    {0x11440, 0x0},
+    {0x11540, 0x0},
+    {0x11640, 0x0},
+    {0x11740, 0x0},
+    {0x11840, 0x0},
+};
+
+/* P0 message block parameter for training firmware */
+static struct dram_cfg_param ddr_fsp0_cfg[] = {
+    {0xd0000, 0x0},
+    {0x54003, 0xe94},
+    {0x54004, 0x4},
+    {0x54006, 0x15},
+    {0x54008, 0x131f},
+    {0x54009, 0xc8},
+    {0x5400b, 0x4},
+    {0x5400d, 0x100},
+    {0x5400f, 0x100},
+    {0x54012, 0x110},
+    {0x54019, 0x36e4},
+    {0x5401a, 0x33},
+    {0x5401b, 0x1146},
+    {0x5401c, 0x1108},
+    {0x5401e, 0x4},
+    {0x5401f, 0x36e4},
+    {0x54020, 0x33},
+    {0x54021, 0x1146},
+    {0x54022, 0x1108},
+    {0x54024, 0x4},
+    {0x54032, 0xe400},
+    {0x54033, 0x3336},
+    {0x54034, 0x4600},
+    {0x54035, 0x811},
+    {0x54036, 0x11},
+    {0x54037, 0x400},
+    {0x54038, 0xe400},
+    {0x54039, 0x3336},
+    {0x5403a, 0x4600},
+    {0x5403b, 0x811},
+    {0x5403c, 0x11},
+    {0x5403d, 0x400},
+    {0xd0000, 0x1}
+};
+
+/* P1 message block parameter for training firmware */
+static struct dram_cfg_param ddr_fsp1_cfg[] = {
+    {0xd0000, 0x0},
+    {0x54002, 0x1},
+    {0x54003, 0x74a},
+    {0x54004, 0x4},
+    {0x54006, 0x15},
+    {0x54008, 0x121f},
+    {0x54009, 0xc8},
+    {0x5400b, 0x4},
+    {0x5400d, 0x100},
+    {0x5400f, 0x100},
+    {0x54012, 0x110},
+    {0x54019, 0x1bb4},
+    {0x5401a, 0x33},
+    {0x5401b, 0x1146},
+    {0x5401c, 0x1108},
+    {0x5401e, 0x4},
+    {0x5401f, 0x1bb4},
+    {0x54020, 0x33},
+    {0x54021, 0x1146},
+    {0x54022, 0x1108},
+    {0x54024, 0x4},
+    {0x54032, 0xb400},
+    {0x54033, 0x331b},
+    {0x54034, 0x4600},
+    {0x54035, 0x811},
+    {0x54036, 0x11},
+    {0x54037, 0x400},
+    {0x54038, 0xb400},
+    {0x54039, 0x331b},
+    {0x5403a, 0x4600},
+    {0x5403b, 0x811},
+    {0x5403c, 0x11},
+    {0x5403d, 0x400},
+    {0xd0000, 0x1}
+};
+
+/* P2 message block parameter for training firmware */
+static struct dram_cfg_param ddr_fsp2_cfg[] = {
+    {0xd0000, 0x0},
+    {0x54002, 0x102},
+    {0x54003, 0x270},
+    {0x54004, 0x4},
+    {0x54006, 0x15},
+    {0x54008, 0x121f},
+    {0x54009, 0xc8},
+    {0x5400b, 0x4},
+    {0x5400d, 0x100},
+    {0x5400f, 0x100},
+    {0x54012, 0x110},
+    {0x54019, 0x994},
+    {0x5401a, 0x33},
+    {0x5401b, 0x1146},
+    {0x5401c, 0x1100},
+    {0x5401e, 0x4},
+    {0x5401f, 0x994},
+    {0x54020, 0x33},
+    {0x54021, 0x1146},
+    {0x54022, 0x1100},
+    {0x54024, 0x4},
+    {0x54032, 0x9400},
+    {0x54033, 0x3309},
+    {0x54034, 0x4600},
+    {0x54035, 0x11},
+    {0x54036, 0x11},
+    {0x54037, 0x400},
+    {0x54038, 0x9400},
+    {0x54039, 0x3309},
+    {0x5403a, 0x4600},
+    {0x5403b, 0x11},
+    {0x5403c, 0x11},
+    {0x5403d, 0x400},
+    {0xd0000, 0x1}
+};
+
+
+/* P0 2D message block parameter for training firmware */
+static struct dram_cfg_param ddr_fsp0_2d_cfg[] = {
+    {0xd0000, 0x0},
+    {0x54003, 0xe94},
+    {0x54004, 0x4},
+    {0x54006, 0x15},
+    {0x54008, 0x61},
+    {0x54009, 0xc8},
+    {0x5400b, 0x4},
+    {0x5400d, 0x100},
+    {0x5400f, 0x100},
+    {0x54010, 0x2080},
+    {0x54012, 0x110},
+    {0x54019, 0x36e4},
+    {0x5401a, 0x33},
+    {0x5401b, 0x1146},
+    {0x5401c, 0x1108},
+    {0x5401e, 0x4},
+    {0x5401f, 0x36e4},
+    {0x54020, 0x33},
+    {0x54021, 0x1146},
+    {0x54022, 0x1108},
+    {0x54024, 0x4},
+    {0x54032, 0xe400},
+    {0x54033, 0x3336},
+    {0x54034, 0x4600},
+    {0x54035, 0x811},
+    {0x54036, 0x11},
+    {0x54037, 0x400},
+    {0x54038, 0xe400},
+    {0x54039, 0x3336},
+    {0x5403a, 0x4600},
+    {0x5403b, 0x811},
+    {0x5403c, 0x11},
+    {0x5403d, 0x400},
+    {0xd0000, 0x1}
+};
+
+/* DRAM PHY init engine image */
+static struct dram_cfg_param ddr_phy_pie[] = {
+    {0xd0000, 0x0},
+    {0x90000, 0x10},
+    {0x90001, 0x400},
+    {0x90002, 0x10e},
+    {0x90003, 0x0},
+    {0x90004, 0x0},
+    {0x90005, 0x8},
+    {0x90029, 0xb},
+    {0x9002a, 0x480},
+    {0x9002b, 0x109},
+    {0x9002c, 0x8},
+    {0x9002d, 0x448},
+    {0x9002e, 0x139},
+    {0x9002f, 0x8},
+    {0x90030, 0x478},
+    {0x90031, 0x109},
+    {0x90032, 0x0},
+    {0x90033, 0xe8},
+    {0x90034, 0x109},
+    {0x90035, 0x2},
+    {0x90036, 0x10},
+    {0x90037, 0x139},
+    {0x90038, 0xb},
+    {0x90039, 0x7c0},
+    {0x9003a, 0x139},
+    {0x9003b, 0x44},
+    {0x9003c, 0x633},
+    {0x9003d, 0x159},
+    {0x9003e, 0x14f},
+    {0x9003f, 0x630},
+    {0x90040, 0x159},
+    {0x90041, 0x47},
+    {0x90042, 0x633},
+    {0x90043, 0x149},
+    {0x90044, 0x4f},
+    {0x90045, 0x633},
+    {0x90046, 0x179},
+    {0x90047, 0x8},
+    {0x90048, 0xe0},
+    {0x90049, 0x109},
+    {0x9004a, 0x0},
+    {0x9004b, 0x7c8},
+    {0x9004c, 0x109},
+    {0x9004d, 0x0},
+    {0x9004e, 0x1},
+    {0x9004f, 0x8},
+    {0x90050, 0x30},
+    {0x90051, 0x65a},
+    {0x90052, 0x9},
+    {0x90053, 0x0},
+    {0x90054, 0x45a},
+    {0x90055, 0x9},
+    {0x90056, 0x0},
+    {0x90057, 0x448},
+    {0x90058, 0x109},
+    {0x90059, 0x40},
+    {0x9005a, 0x633},
+    {0x9005b, 0x179},
+    {0x9005c, 0x1},
+    {0x9005d, 0x618},
+    {0x9005e, 0x109},
+    {0x9005f, 0x40c0},
+    {0x90060, 0x633},
+    {0x90061, 0x149},
+    {0x90062, 0x8},
+    {0x90063, 0x4},
+    {0x90064, 0x48},
+    {0x90065, 0x4040},
+    {0x90066, 0x633},
+    {0x90067, 0x149},
+    {0x90068, 0x0},
+    {0x90069, 0x4},
+    {0x9006a, 0x48},
+    {0x9006b, 0x40},
+    {0x9006c, 0x633},
+    {0x9006d, 0x149},
+    {0x9006e, 0x0},
+    {0x9006f, 0x658},
+    {0x90070, 0x109},
+    {0x90071, 0x10},
+    {0x90072, 0x4},
+    {0x90073, 0x18},
+    {0x90074, 0x0},
+    {0x90075, 0x4},
+    {0x90076, 0x78},
+    {0x90077, 0x549},
+    {0x90078, 0x633},
+    {0x90079, 0x159},
+    {0x9007a, 0xd49},
+    {0x9007b, 0x633},
+    {0x9007c, 0x159},
+    {0x9007d, 0x94a},
+    {0x9007e, 0x633},
+    {0x9007f, 0x159},
+    {0x90080, 0x441},
+    {0x90081, 0x633},
+    {0x90082, 0x149},
+    {0x90083, 0x42},
+    {0x90084, 0x633},
+    {0x90085, 0x149},
+    {0x90086, 0x1},
+    {0x90087, 0x633},
+    {0x90088, 0x149},
+    {0x90089, 0x0},
+    {0x9008a, 0xe0},
+    {0x9008b, 0x109},
+    {0x9008c, 0xa},
+    {0x9008d, 0x10},
+    {0x9008e, 0x109},
+    {0x9008f, 0x9},
+    {0x90090, 0x3c0},
+    {0x90091, 0x149},
+    {0x90092, 0x9},
+    {0x90093, 0x3c0},
+    {0x90094, 0x159},
+    {0x90095, 0x18},
+    {0x90096, 0x10},
+    {0x90097, 0x109},
+    {0x90098, 0x0},
+    {0x90099, 0x3c0},
+    {0x9009a, 0x109},
+    {0x9009b, 0x18},
+    {0x9009c, 0x4},
+    {0x9009d, 0x48},
+    {0x9009e, 0x18},
+    {0x9009f, 0x4},
+    {0x900a0, 0x58},
+    {0x900a1, 0xb},
+    {0x900a2, 0x10},
+    {0x900a3, 0x109},
+    {0x900a4, 0x1},
+    {0x900a5, 0x10},
+    {0x900a6, 0x109},
+    {0x900a7, 0x5},
+    {0x900a8, 0x7c0},
+    {0x900a9, 0x109},
+    {0x40000, 0x811},
+    {0x40020, 0x880},
+    {0x40040, 0x0},
+    {0x40060, 0x0},
+    {0x40001, 0x4008},
+    {0x40021, 0x83},
+    {0x40041, 0x4f},
+    {0x40061, 0x0},
+    {0x40002, 0x4040},
+    {0x40022, 0x83},
+    {0x40042, 0x51},
+    {0x40062, 0x0},
+    {0x40003, 0x811},
+    {0x40023, 0x880},
+    {0x40043, 0x0},
+    {0x40063, 0x0},
+    {0x40004, 0x720},
+    {0x40024, 0xf},
+    {0x40044, 0x1740},
+    {0x40064, 0x0},
+    {0x40005, 0x16},
+    {0x40025, 0x83},
+    {0x40045, 0x4b},
+    {0x40065, 0x0},
+    {0x40006, 0x716},
+    {0x40026, 0xf},
+    {0x40046, 0x2001},
+    {0x40066, 0x0},
+    {0x40007, 0x716},
+    {0x40027, 0xf},
+    {0x40047, 0x2800},
+    {0x40067, 0x0},
+    {0x40008, 0x716},
+    {0x40028, 0xf},
+    {0x40048, 0xf00},
+    {0x40068, 0x0},
+    {0x40009, 0x720},
+    {0x40029, 0xf},
+    {0x40049, 0x1400},
+    {0x40069, 0x0},
+    {0x4000a, 0xe08},
+    {0x4002a, 0xc15},
+    {0x4004a, 0x0},
+    {0x4006a, 0x0},
+    {0x4000b, 0x625},
+    {0x4002b, 0x15},
+    {0x4004b, 0x0},
+    {0x4006b, 0x0},
+    {0x4000c, 0x4028},
+    {0x4002c, 0x80},
+    {0x4004c, 0x0},
+    {0x4006c, 0x0},
+    {0x4000d, 0xe08},
+    {0x4002d, 0xc1a},
+    {0x4004d, 0x0},
+    {0x4006d, 0x0},
+    {0x4000e, 0x625},
+    {0x4002e, 0x1a},
+    {0x4004e, 0x0},
+    {0x4006e, 0x0},
+    {0x4000f, 0x4040},
+    {0x4002f, 0x80},
+    {0x4004f, 0x0},
+    {0x4006f, 0x0},
+    {0x40010, 0x2604},
+    {0x40030, 0x15},
+    {0x40050, 0x0},
+    {0x40070, 0x0},
+    {0x40011, 0x708},
+    {0x40031, 0x5},
+    {0x40051, 0x0},
+    {0x40071, 0x2002},
+    {0x40012, 0x8},
+    {0x40032, 0x80},
+    {0x40052, 0x0},
+    {0x40072, 0x0},
+    {0x40013, 0x2604},
+    {0x40033, 0x1a},
+    {0x40053, 0x0},
+    {0x40073, 0x0},
+    {0x40014, 0x708},
+    {0x40034, 0xa},
+    {0x40054, 0x0},
+    {0x40074, 0x2002},
+    {0x40015, 0x4040},
+    {0x40035, 0x80},
+    {0x40055, 0x0},
+    {0x40075, 0x0},
+    {0x40016, 0x60a},
+    {0x40036, 0x15},
+    {0x40056, 0x1200},
+    {0x40076, 0x0},
+    {0x40017, 0x61a},
+    {0x40037, 0x15},
+    {0x40057, 0x1300},
+    {0x40077, 0x0},
+    {0x40018, 0x60a},
+    {0x40038, 0x1a},
+    {0x40058, 0x1200},
+    {0x40078, 0x0},
+    {0x40019, 0x642},
+    {0x40039, 0x1a},
+    {0x40059, 0x1300},
+    {0x40079, 0x0},
+    {0x4001a, 0x4808},
+    {0x4003a, 0x880},
+    {0x4005a, 0x0},
+    {0x4007a, 0x0},
+    {0x900aa, 0x0},
+    {0x900ab, 0x790},
+    {0x900ac, 0x11a},
+    {0x900ad, 0x8},
+    {0x900ae, 0x7aa},
+    {0x900af, 0x2a},
+    {0x900b0, 0x10},
+    {0x900b1, 0x7b2},
+    {0x900b2, 0x2a},
+    {0x900b3, 0x0},
+    {0x900b4, 0x7c8},
+    {0x900b5, 0x109},
+    {0x900b6, 0x10},
+    {0x900b7, 0x10},
+    {0x900b8, 0x109},
+    {0x900b9, 0x10},
+    {0x900ba, 0x2a8},
+    {0x900bb, 0x129},
+    {0x900bc, 0x8},
+    {0x900bd, 0x370},
+    {0x900be, 0x129},
+    {0x900bf, 0xa},
+    {0x900c0, 0x3c8},
+    {0x900c1, 0x1a9},
+    {0x900c2, 0xc},
+    {0x900c3, 0x408},
+    {0x900c4, 0x199},
+    {0x900c5, 0x14},
+    {0x900c6, 0x790},
+    {0x900c7, 0x11a},
+    {0x900c8, 0x8},
+    {0x900c9, 0x4},
+    {0x900ca, 0x18},
+    {0x900cb, 0xe},
+    {0x900cc, 0x408},
+    {0x900cd, 0x199},
+    {0x900ce, 0x8},
+    {0x900cf, 0x8568},
+    {0x900d0, 0x108},
+    {0x900d1, 0x18},
+    {0x900d2, 0x790},
+    {0x900d3, 0x16a},
+    {0x900d4, 0x8},
+    {0x900d5, 0x1d8},
+    {0x900d6, 0x169},
+    {0x900d7, 0x10},
+    {0x900d8, 0x8558},
+    {0x900d9, 0x168},
+    {0x900da, 0x1ff8},
+    {0x900db, 0x85a8},
+    {0x900dc, 0x1e8},
+    {0x900dd, 0x50},
+    {0x900de, 0x798},
+    {0x900df, 0x16a},
+    {0x900e0, 0x60},
+    {0x900e1, 0x7a0},
+    {0x900e2, 0x16a},
+    {0x900e3, 0x8},
+    {0x900e4, 0x8310},
+    {0x900e5, 0x168},
+    {0x900e6, 0x8},
+    {0x900e7, 0xa310},
+    {0x900e8, 0x168},
+    {0x900e9, 0xa},
+    {0x900ea, 0x408},
+    {0x900eb, 0x169},
+    {0x900ec, 0x6e},
+    {0x900ed, 0x0},
+    {0x900ee, 0x68},
+    {0x900ef, 0x0},
+    {0x900f0, 0x408},
+    {0x900f1, 0x169},
+    {0x900f2, 0x0},
+    {0x900f3, 0x8310},
+    {0x900f4, 0x168},
+    {0x900f5, 0x0},
+    {0x900f6, 0xa310},
+    {0x900f7, 0x168},
+    {0x900f8, 0x1ff8},
+    {0x900f9, 0x85a8},
+    {0x900fa, 0x1e8},
+    {0x900fb, 0x68},
+    {0x900fc, 0x798},
+    {0x900fd, 0x16a},
+    {0x900fe, 0x78},
+    {0x900ff, 0x7a0},
+    {0x90100, 0x16a},
+    {0x90101, 0x68},
+    {0x90102, 0x790},
+    {0x90103, 0x16a},
+    {0x90104, 0x8},
+    {0x90105, 0x8b10},
+    {0x90106, 0x168},
+    {0x90107, 0x8},
+    {0x90108, 0xab10},
+    {0x90109, 0x168},
+    {0x9010a, 0xa},
+    {0x9010b, 0x408},
+    {0x9010c, 0x169},
+    {0x9010d, 0x58},
+    {0x9010e, 0x0},
+    {0x9010f, 0x68},
+    {0x90110, 0x0},
+    {0x90111, 0x408},
+    {0x90112, 0x169},
+    {0x90113, 0x0},
+    {0x90114, 0x8b10},
+    {0x90115, 0x168},
+    {0x90116, 0x1},
+    {0x90117, 0xab10},
+    {0x90118, 0x168},
+    {0x90119, 0x0},
+    {0x9011a, 0x1d8},
+    {0x9011b, 0x169},
+    {0x9011c, 0x80},
+    {0x9011d, 0x790},
+    {0x9011e, 0x16a},
+    {0x9011f, 0x18},
+    {0x90120, 0x7aa},
+    {0x90121, 0x6a},
+    {0x90122, 0xa},
+    {0x90123, 0x0},
+    {0x90124, 0x1e9},
+    {0x90125, 0x8},
+    {0x90126, 0x8080},
+    {0x90127, 0x108},
+    {0x90128, 0xf},
+    {0x90129, 0x408},
+    {0x9012a, 0x169},
+    {0x9012b, 0xc},
+    {0x9012c, 0x0},
+    {0x9012d, 0x68},
+    {0x9012e, 0x9},
+    {0x9012f, 0x0},
+    {0x90130, 0x1a9},
+    {0x90131, 0x0},
+    {0x90132, 0x408},
+    {0x90133, 0x169},
+    {0x90134, 0x0},
+    {0x90135, 0x8080},
+    {0x90136, 0x108},
+    {0x90137, 0x8},
+    {0x90138, 0x7aa},
+    {0x90139, 0x6a},
+    {0x9013a, 0x0},
+    {0x9013b, 0x8568},
+    {0x9013c, 0x108},
+    {0x9013d, 0xb7},
+    {0x9013e, 0x790},
+    {0x9013f, 0x16a},
+    {0x90140, 0x1f},
+    {0x90141, 0x0},
+    {0x90142, 0x68},
+    {0x90143, 0x8},
+    {0x90144, 0x8558},
+    {0x90145, 0x168},
+    {0x90146, 0xf},
+    {0x90147, 0x408},
+    {0x90148, 0x169},
+    {0x90149, 0xd},
+    {0x9014a, 0x0},
+    {0x9014b, 0x68},
+    {0x9014c, 0x0},
+    {0x9014d, 0x408},
+    {0x9014e, 0x169},
+    {0x9014f, 0x0},
+    {0x90150, 0x8558},
+    {0x90151, 0x168},
+    {0x90152, 0x8},
+    {0x90153, 0x3c8},
+    {0x90154, 0x1a9},
+    {0x90155, 0x3},
+    {0x90156, 0x370},
+    {0x90157, 0x129},
+    {0x90158, 0x20},
+    {0x90159, 0x2aa},
+    {0x9015a, 0x9},
+    {0x9015b, 0x8},
+    {0x9015c, 0xe8},
+    {0x9015d, 0x109},
+    {0x9015e, 0x0},
+    {0x9015f, 0x8140},
+    {0x90160, 0x10c},
+    {0x90161, 0x10},
+    {0x90162, 0x8138},
+    {0x90163, 0x104},
+    {0x90164, 0x8},
+    {0x90165, 0x448},
+    {0x90166, 0x109},
+    {0x90167, 0xf},
+    {0x90168, 0x7c0},
+    {0x90169, 0x109},
+    {0x9016a, 0x0},
+    {0x9016b, 0xe8},
+    {0x9016c, 0x109},
+    {0x9016d, 0x47},
+    {0x9016e, 0x630},
+    {0x9016f, 0x109},
+    {0x90170, 0x8},
+    {0x90171, 0x618},
+    {0x90172, 0x109},
+    {0x90173, 0x8},
+    {0x90174, 0xe0},
+    {0x90175, 0x109},
+    {0x90176, 0x0},
+    {0x90177, 0x7c8},
+    {0x90178, 0x109},
+    {0x90179, 0x8},
+    {0x9017a, 0x8140},
+    {0x9017b, 0x10c},
+    {0x9017c, 0x0},
+    {0x9017d, 0x478},
+    {0x9017e, 0x109},
+    {0x9017f, 0x0},
+    {0x90180, 0x1},
+    {0x90181, 0x8},
+    {0x90182, 0x8},
+    {0x90183, 0x4},
+    {0x90184, 0x0},
+    {0x90006, 0x8},
+    {0x90007, 0x7c8},
+    {0x90008, 0x109},
+    {0x90009, 0x0},
+    {0x9000a, 0x400},
+    {0x9000b, 0x106},
+    {0xd00e7, 0x400},
+    {0x90017, 0x0},
+    {0x9001f, 0x2b},
+    {0x90026, 0x69},
+    {0x400d0, 0x0},
+    {0x400d1, 0x101},
+    {0x400d2, 0x105},
+    {0x400d3, 0x107},
+    {0x400d4, 0x10f},
+    {0x400d5, 0x202},
+    {0x400d6, 0x20a},
+    {0x400d7, 0x20b},
+    {0x2003a, 0x2},
+    {0x200be, 0x3},
+    {0x2000b, 0x41a},
+    {0x2000c, 0xe9},
+    {0x2000d, 0x91c},
+    {0x2000e, 0x2c},
+    {0x12000b, 0x20d},
+    {0x12000c, 0x74},
+    {0x12000d, 0x48e},
+    {0x12000e, 0x2c},
+    {0x22000b, 0xb0},
+    {0x22000c, 0x27},
+    {0x22000d, 0x186},
+    {0x22000e, 0x10},
+    {0x9000c, 0x0},
+    {0x9000d, 0x173},
+    {0x9000e, 0x60},
+    {0x9000f, 0x6110},
+    {0x90010, 0x2152},
+    {0x90011, 0xdfbd},
+    {0x90012, 0x2060},
+    {0x90013, 0x6152},
+    {0x20010, 0x5a},
+    {0x20011, 0x3},
+    {0x120010, 0x5a},
+    {0x120011, 0x3},
+    {0x40080, 0xe0},
+    {0x40081, 0x12},
+    {0x40082, 0xe0},
+    {0x40083, 0x12},
+    {0x40084, 0xe0},
+    {0x40085, 0x12},
+    {0x140080, 0xe0},
+    {0x140081, 0x12},
+    {0x140082, 0xe0},
+    {0x140083, 0x12},
+    {0x140084, 0xe0},
+    {0x140085, 0x12},
+    {0x240080, 0xe0},
+    {0x240081, 0x12},
+    {0x240082, 0xe0},
+    {0x240083, 0x12},
+    {0x240084, 0xe0},
+    {0x240085, 0x12},
+    {0x400fd, 0xf},
+    {0x400f1, 0xe},
+    {0x10011, 0x1},
+    {0x10012, 0x1},
+    {0x10013, 0x180},
+    {0x10018, 0x1},
+    {0x10002, 0x6209},
+    {0x100b2, 0x1},
+    {0x101b4, 0x1},
+    {0x102b4, 0x1},
+    {0x103b4, 0x1},
+    {0x104b4, 0x1},
+    {0x105b4, 0x1},
+    {0x106b4, 0x1},
+    {0x107b4, 0x1},
+    {0x108b4, 0x1},
+    {0x11011, 0x1},
+    {0x11012, 0x1},
+    {0x11013, 0x180},
+    {0x11018, 0x1},
+    {0x11002, 0x6209},
+    {0x110b2, 0x1},
+    {0x111b4, 0x1},
+    {0x112b4, 0x1},
+    {0x113b4, 0x1},
+    {0x114b4, 0x1},
+    {0x115b4, 0x1},
+    {0x116b4, 0x1},
+    {0x117b4, 0x1},
+    {0x118b4, 0x1},
+    {0x20089, 0x1},
+    {0x20088, 0x19},
+    {0xc0080, 0x0},
+    {0xd0000, 0x1},
+};
+
+static struct dram_fsp_msg ddr_dram_fsp_msg[] = {
+    {
+        /* P0 3733mts 1D */
+        .drate = 3733,
+        .fw_type = FW_1D_IMAGE,
+        .fsp_cfg = ddr_fsp0_cfg,
+        .fsp_cfg_num = ARRAY_SIZE(ddr_fsp0_cfg),
+    },
+    {
+        /* P1 1866mts 1D */
+        .drate = 1866,
+        .fw_type = FW_1D_IMAGE,
+        .fsp_cfg = ddr_fsp1_cfg,
+        .fsp_cfg_num = ARRAY_SIZE(ddr_fsp1_cfg),
+    },
+    {
+        /* P2 625mts 1D */
+        .drate = 625,
+        .fw_type = FW_1D_IMAGE,
+        .fsp_cfg = ddr_fsp2_cfg,
+        .fsp_cfg_num = ARRAY_SIZE(ddr_fsp2_cfg),
+    },
+    {
+        /* P0 3733mts 2D */
+        .drate = 3733,
+        .fw_type = FW_2D_IMAGE,
+        .fsp_cfg = ddr_fsp0_2d_cfg,
+        .fsp_cfg_num = ARRAY_SIZE(ddr_fsp0_2d_cfg),
+    },
+};
+
+/* ddr timing config params */
+struct dram_timing_info dram_timing = {
+    .ddrc_cfg = ddr_ddrc_cfg,
+    .ddrc_cfg_num = ARRAY_SIZE(ddr_ddrc_cfg),
+    .ddrphy_cfg = ddr_ddrphy_cfg,
+    .ddrphy_cfg_num = ARRAY_SIZE(ddr_ddrphy_cfg),
+    .fsp_msg = ddr_dram_fsp_msg,
+    .fsp_msg_num = ARRAY_SIZE(ddr_dram_fsp_msg),
+    .ddrphy_trained_csr = ddr_ddrphy_trained_csr,
+    .ddrphy_trained_csr_num = ARRAY_SIZE(ddr_ddrphy_trained_csr),
+    .ddrphy_pie = ddr_phy_pie,
+    .ddrphy_pie_num = ARRAY_SIZE(ddr_phy_pie),
+    .fsp_table = { 3733, 1866, 625, },
+    .fsp_cfg = ddr_dram_fsp_cfg,
+    .fsp_cfg_num = ARRAY_SIZE(ddr_dram_fsp_cfg),
+};
+
diff --git a/board/toradex/osm-imx93/osm-imx93.c b/board/toradex/osm-imx93/osm-imx93.c
new file mode 100644
index 00000000000..d5eb1310481
--- /dev/null
+++ b/board/toradex/osm-imx93/osm-imx93.c
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) Toradex */
+
+#include <fdt_support.h>
+
+#include "../common/tdx-common.h"
+
+#if IS_ENABLED(CONFIG_OF_BOARD_SETUP)
+int ft_board_setup(void *blob, struct bd_info *bd)
+{
+	return ft_common_board_setup(blob, bd);
+}
+#endif
diff --git a/board/toradex/osm-imx93/osm-imx93.env b/board/toradex/osm-imx93/osm-imx93.env
new file mode 100644
index 00000000000..9f025234fc8
--- /dev/null
+++ b/board/toradex/osm-imx93/osm-imx93.env
@@ -0,0 +1,21 @@
+boot_scripts=boot.scr
+boot_script_dhcp=boot.scr
+boot_targets=mmc1 mmc0 dhcp
+console=ttyLP0
+fdt_board=dev
+fdt_addr=0x8a500000
+fdt_addr_r=0x8a500000
+fit_addr_r=0x82800000
+kernel_addr_r=CONFIG_SYS_LOAD_ADDR
+kernel_comp_addr_r=0x82800000
+kernel_comp_size=0x2400000
+ramdisk_addr_r=0x8a900000
+scriptaddr=0x8a700000
+
+update_uboot=
+		askenv confirm Did you load flash.bin (y/N)?;
+		if test "$confirm" = y; then
+			setexpr blkcnt ${filesize} + 0x1ff && setexpr blkcnt
+			${blkcnt} / 0x200; mmc dev 0 1; mmc write ${loadaddr} 0x0
+			${blkcnt};
+		fi
diff --git a/board/toradex/osm-imx93/spl.c b/board/toradex/osm-imx93/spl.c
new file mode 100644
index 00000000000..2201b749526
--- /dev/null
+++ b/board/toradex/osm-imx93/spl.c
@@ -0,0 +1,126 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) Toradex */
+
+#include <init.h>
+#include <log.h>
+#include <spl.h>
+#include <stdio.h>
+#include <asm/arch/clock.h>
+#include <asm/arch/ddr.h>
+#include <asm/arch/mu.h>
+#include <asm/arch/sys_proto.h>
+#include <asm/arch/trdc.h>
+#include <asm/global_data.h>
+#include <asm/mach-imx/boot_mode.h>
+#include <asm/mach-imx/ele_api.h>
+#include <asm/sections.h>
+#include <linux/errno.h>
+#include <power/pf9453.h>
+#include <power/pmic.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+int spl_board_boot_device(enum boot_device boot_dev_spl)
+{
+	return BOOT_DEVICE_BOOTROM;
+}
+
+void spl_board_init(void)
+{
+	int ret;
+
+	ret = ele_start_rng();
+	if (ret)
+		printf("Fail to start RNG: %d\n", ret);
+}
+
+static void spl_dram_init(void)
+{
+	struct dram_timing_info *ptiming = &dram_timing;
+
+	printf("DDR: %uMTS\n", ptiming->fsp_msg[0].drate);
+	ddr_init(ptiming);
+}
+
+static int power_init_board(void)
+{
+	struct udevice *dev;
+	int ret;
+	unsigned int buck_val;
+
+	ret = pmic_get("pmic@32", &dev);
+	if (ret == -ENODEV) {
+		puts("No pmic@32\n");
+		return 0;
+	}
+	if (ret != 0)
+		return ret;
+
+	if (is_voltage_mode(VOLT_LOW_DRIVE)) {
+		buck_val = PF9453_BUCK2OUT_800MV;
+		printf("PMIC: Low Drive Voltage Mode\n");
+	} else if (is_voltage_mode(VOLT_NOMINAL_DRIVE)) {
+		buck_val = PF9453_BUCK2OUT_850MV;
+		printf("PMIC: Nominal Voltage Mode\n");
+	} else {
+		buck_val = PF9453_BUCK2OUT_900MV;
+		printf("PMIC: Over Drive Voltage Mode\n");
+	}
+	pmic_reg_write(dev, PF9453_BUCK2OUT, buck_val);
+
+	pmic_reg_write(dev, PF9453_BUCK2OUT_STBY, PF9453_BUCK2OUT_STBY_650MV);
+
+	pmic_clrsetbits(dev, PF9453_CONFIG1, PF9453_RESETKEY_TIMER_MASK, 0);
+
+	pmic_clrsetbits(dev, PF9453_RESET_CTRL,
+			PF9453_PMIC_RESET_WDOG_B_CFG_MASK,
+			PF9453_PMIC_RESET_WDOG_B_CFG_COLD);
+
+	return 0;
+}
+
+void board_init_f(ulong dummy)
+{
+	int ret;
+
+	/* Clear the BSS. */
+	memset(__bss_start, 0, __bss_end - __bss_start);
+
+	timer_init();
+
+	arch_cpu_init();
+
+	spl_early_init();
+
+	preloader_console_init();
+
+	ret = imx9_probe_mu();
+	if (ret)
+		printf("Fail to init ELE API\n");
+
+	debug("SOC: 0x%x\n", gd->arch.soc_rev);
+	debug("LC: 0x%x\n", gd->arch.lifecycle);
+
+	clock_init_late();
+
+	power_init_board();
+
+	if (!is_voltage_mode(VOLT_LOW_DRIVE))
+		set_arm_clk(get_cpu_speed_grade_hz());
+
+	/* Init power of mix */
+	soc_power_init();
+
+	/* Setup TRDC for DDR access */
+	trdc_init();
+
+	/* DDR initialization */
+	spl_dram_init();
+
+	/* Put M33 into CPUWAIT for following kick */
+	ret = m33_prepare();
+	if (ret)
+		printf("Fail to prepare M33\n");
+
+	board_init_r(NULL, 0);
+}
diff --git a/configs/toradex-osm-imx93_defconfig b/configs/toradex-osm-imx93_defconfig
new file mode 100644
index 00000000000..84cef52a2d7
--- /dev/null
+++ b/configs/toradex-osm-imx93_defconfig
@@ -0,0 +1,151 @@
+CONFIG_ARM=y
+CONFIG_ARCH_IMX9=y
+CONFIG_TEXT_BASE=0x80200000
+CONFIG_SYS_MALLOC_LEN=0x2000000
+CONFIG_SYS_MALLOC_F_LEN=0x18000
+CONFIG_SPL_LIBCOMMON_SUPPORT=y
+CONFIG_SPL_LIBGENERIC_SUPPORT=y
+CONFIG_NR_DRAM_BANKS=2
+CONFIG_ENV_SIZE=0x2000
+CONFIG_ENV_OFFSET=0xFFFFDE00
+CONFIG_DM_GPIO=y
+CONFIG_SPL_TEXT_BASE=0x2049A000
+CONFIG_DEFAULT_DEVICE_TREE="imx93-toradex-osm-dev"
+CONFIG_TARGET_TORADEX_OSM_IMX93=y
+CONFIG_OF_LIBFDT_OVERLAY=y
+CONFIG_SYS_MONITOR_LEN=524288
+CONFIG_SPL_SERIAL=y
+CONFIG_SPL_DRIVERS_MISC=y
+CONFIG_SPL_STACK=0x20519dd0
+CONFIG_SPL_HAS_BSS_LINKER_SECTION=y
+CONFIG_SPL_BSS_START_ADDR=0x2051a000
+CONFIG_SPL_BSS_MAX_SIZE=0x2000
+CONFIG_SYS_LOAD_ADDR=0x80400000
+# CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
+CONFIG_SPL_HAVE_INIT_STACK=y
+CONFIG_SPL=y
+CONFIG_SPL_IMX_ROMAPI_LOADADDR=0x88000000
+CONFIG_OF_BOARD_FIXUP=y
+CONFIG_SYS_MEMTEST_START=0x80000000
+CONFIG_SYS_MEMTEST_END=0x8c000000
+CONFIG_LTO=y
+CONFIG_REMAKE_ELF=y
+CONFIG_FIT=y
+CONFIG_FIT_VERBOSE=y
+CONFIG_BOOTSTD_FULL=y
+CONFIG_BOOTDELAY=1
+CONFIG_OF_SYSTEM_SETUP=y
+CONFIG_BOOTCOMMAND="bootflow scan -b"
+CONFIG_USE_PREBOOT=y
+CONFIG_PREBOOT="test -n \"${fdtfile}\" || setenv fdtfile imx93-toradex-osm-${fdt_board}.dtb"
+CONFIG_SYS_CBSIZE=2048
+CONFIG_SYS_PBSIZE=2074
+CONFIG_LOG=y
+# CONFIG_DISPLAY_BOARDINFO is not set
+CONFIG_DISPLAY_BOARDINFO_LATE=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_SPL_MAX_SIZE=0x26000
+CONFIG_SPL_BOARD_INIT=y
+CONFIG_SPL_BOOTROM_SUPPORT=y
+CONFIG_SPL_LOAD_IMX_CONTAINER=y
+CONFIG_IMX_CONTAINER_CFG="arch/arm/mach-imx/imx9/container.cfg"
+CONFIG_SPL_SYS_MALLOC=y
+CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
+CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x83200000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x80000
+CONFIG_SPL_I2C=y
+CONFIG_SPL_POWER=y
+CONFIG_SPL_WATCHDOG=y
+CONFIG_SYS_PROMPT="OSM iMX93 # "
+CONFIG_CMD_ASKENV=y
+CONFIG_CRC32_VERIFY=y
+CONFIG_CMD_MD5SUM=y
+CONFIG_MD5SUM_VERIFY=y
+CONFIG_CMD_MEMTEST=y
+CONFIG_CMD_CLK=y
+CONFIG_CMD_FUSE=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_I2C=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_USB=y
+CONFIG_CMD_USB_MASS_STORAGE=y
+CONFIG_CMD_BOOTCOUNT=y
+CONFIG_CMD_CACHE=y
+CONFIG_CMD_TIME=y
+CONFIG_CMD_SYSBOOT=y
+CONFIG_CMD_UUID=y
+CONFIG_CMD_REGULATOR=y
+CONFIG_CMD_HASH=y
+CONFIG_CMD_EXT4_WRITE=y
+# CONFIG_SPL_DOS_PARTITION is not set
+# CONFIG_SPL_EFI_PARTITION is not set
+CONFIG_OF_CONTROL=y
+CONFIG_SPL_OF_CONTROL=y
+CONFIG_ENV_OVERWRITE=y
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_RELOC_GD_ENV_ADDR=y
+CONFIG_ENV_MMC_EMMC_HW_PARTITION=1
+CONFIG_USE_ETHPRIME=y
+CONFIG_ETHPRIME="eth0"
+CONFIG_VERSION_VARIABLE=y
+CONFIG_IP_DEFRAG=y
+CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_TFTP_BLOCKSIZE=4096
+CONFIG_SPL_DM=y
+# CONFIG_SPL_BLK is not set
+CONFIG_BOOTCOUNT_LIMIT=y
+CONFIG_BOOTCOUNT_ENV=y
+CONFIG_SPL_CLK_IMX93=y
+CONFIG_CLK_IMX93=y
+CONFIG_USB_FUNCTION_FASTBOOT=y
+CONFIG_FASTBOOT_BUF_ADDR=0x82800000
+CONFIG_FASTBOOT_BUF_SIZE=0x6000000
+CONFIG_FASTBOOT_FLASH=y
+CONFIG_FASTBOOT_UUU_SUPPORT=y
+CONFIG_FASTBOOT_FLASH_MMC_DEV=0
+CONFIG_GPIO_HOG=y
+CONFIG_IMX_RGPIO2P=y
+CONFIG_DM_PCA953X=y
+CONFIG_DM_I2C=y
+CONFIG_SYS_I2C_IMX_LPI2C=y
+CONFIG_I2C_EEPROM=y
+# CONFIG_SPL_DM_MMC is not set
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_MMC_IO_VOLTAGE=y
+CONFIG_MMC_UHS_SUPPORT=y
+CONFIG_MMC_HS400_ES_SUPPORT=y
+CONFIG_MMC_HS400_SUPPORT=y
+CONFIG_FSL_USDHC=y
+CONFIG_DM_MDIO=y
+CONFIG_DM_ETH_PHY=y
+CONFIG_PHY_GIGE=y
+CONFIG_DWC_ETH_QOS=y
+CONFIG_DWC_ETH_QOS_IMX=y
+CONFIG_FEC_MXC=y
+CONFIG_MII=y
+CONFIG_PHY_TI_DP83867=y
+CONFIG_PINCTRL=y
+CONFIG_SPL_PINCTRL=y
+CONFIG_PINCTRL_IMX93=y
+CONFIG_DM_PMIC=y
+CONFIG_DM_PMIC_PF9453=y
+CONFIG_SPL_DM_PMIC_PF9453=y
+CONFIG_DM_REGULATOR=y
+CONFIG_DM_REGULATOR_PF9453=y
+CONFIG_DM_REGULATOR_FIXED=y
+CONFIG_DM_REGULATOR_GPIO=y
+CONFIG_DM_SERIAL=y
+CONFIG_FSL_LPUART=y
+CONFIG_SYSRESET=y
+CONFIG_SYSRESET_PSCI=y
+CONFIG_DM_THERMAL=y
+CONFIG_USB=y
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_GADGET=y
+CONFIG_USB_GADGET_MANUFACTURER="Toradex"
+CONFIG_USB_GADGET_VENDOR_NUM=0x1b67
+CONFIG_USB_GADGET_PRODUCT_NUM=0x4000
+CONFIG_CI_UDC=y
+CONFIG_ULP_WATCHDOG=y
+CONFIG_WDT=y
+CONFIG_LZO=y
diff --git a/doc/board/toradex/index.rst b/doc/board/toradex/index.rst
index f6ab1ea3b68..4020fe5beb2 100644
--- a/doc/board/toradex/index.rst
+++ b/doc/board/toradex/index.rst
@@ -12,6 +12,7 @@ Toradex
    colibri_imx7
    colibri-imx8x
    colibri_vf
+   osm-imx93
    osm-imx95
    smarc-imx8mp
    smarc-imx95
diff --git a/doc/board/toradex/osm-imx93.rst b/doc/board/toradex/osm-imx93.rst
new file mode 100644
index 00000000000..2a7f141d340
--- /dev/null
+++ b/doc/board/toradex/osm-imx93.rst
@@ -0,0 +1,67 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+OSM iMX93 Module
+================
+
+- SoM: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx93
+- Carrier board: https://www.toradex.com/products/carrier-board/osm-development-board
+
+Quick Start
+-----------
+
+- Get and Build the ARM Trusted firmware
+- Get the DDR firmware
+- Get ahab-container.img
+- Build U-Boot
+- Flash to eMMC
+
+Get and Build the ARM Trusted firmware
+--------------------------------------
+
+Note: srctree is U-Boot source directory
+Get ATF from: https://github.com/nxp-imx/imx-atf/
+branch: lf_v2.14
+
+.. code-block:: console
+
+   $ export CROSS_COMPILE="aarch64-linux-gnu-"
+   $ unset LDFLAGS
+   $ make PLAT=imx93 bl31
+   $ cp build/imx93/release/bl31.bin $(srctree)
+
+Get the DDR firmware
+--------------------
+
+.. code-block:: console
+
+   $ wget https://www.nxp.com/lgfiles/NMG/MAD/YOCTO/firmware-imx-8.32-1991416.bin
+   $ chmod +x firmware-imx-8.32-1991416.bin
+   $ ./firmware-imx-8.32-1991416.bin
+   $ cp firmware-imx-8.32-1991416/firmware/ddr/synopsys/lpddr4*.bin $(srctree)
+
+Get ahab-container.img
+----------------------
+
+.. code-block:: console
+
+   $ wget https://www.nxp.com/lgfiles/NMG/MAD/YOCTO/firmware-ele-imx-2.0.6-c0b284c.bin
+   $ chmod +x firmware-ele-imx-2.0.6-c0b284c.bin
+   $ ./firmware-ele-imx-2.0.6-c0b284c.bin
+   $ cp firmware-ele-imx-2.0.6-c0b284c/mx93a1-ahab-container.img $(srctree)
+
+Build U-Boot
+------------
+
+.. code-block:: console
+
+   $ export CROSS_COMPILE="aarch64-linux-gnu-"
+   $ make toradex-osm-imx93_defconfig
+   $ make
+
+Flash to eMMC
+-------------
+
+.. code-block:: console
+
+    > tftpboot ${loadaddr} flash.bin
+    > run update_uboot
diff --git a/include/configs/toradex-osm-imx93.h b/include/configs/toradex-osm-imx93.h
new file mode 100644
index 00000000000..fa78a4e2dd1
--- /dev/null
+++ b/include/configs/toradex-osm-imx93.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* Copyright (c) Toradex */
+
+#ifndef __TORADEX_OSM_IMX93_H
+#define __TORADEX_OSM_IMX93_H
+
+#include <asm/arch/imx-regs.h>
+#include <linux/sizes.h>
+
+#define CFG_SYS_INIT_RAM_ADDR	PHYS_SDRAM
+#define CFG_SYS_INIT_RAM_SIZE	SZ_2M
+
+#define CFG_SYS_SDRAM_BASE	PHYS_SDRAM
+#define PHYS_SDRAM		0x80000000
+#define PHYS_SDRAM_SIZE		SZ_2G
+
+#endif

---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261203-v1-osm-imx93-add-support-153ffe684454

Best regards,
-- 
Leonardo Costa <leonardo.costa@toradex.com>

