Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD8E606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 16:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v+taI1sl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=H/EbUtAK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36ACA60AC0;
	Tue,  1 Dec 2026 16:52:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g7RbGaNclCt5; Tue,  1 Dec 2026 16:52:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E4E8F60ADF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796143951;
	b=hIu0HHfiuOlD1xE3Vf8vM28BqKs+xBvw06vN0DjyDYSaKX12InE2p7V5BuDlVDdu+SM6
	 jzvjrf7NPH1O5VyW9oKhaVkjRsWVueVPRxUP+F8rJvjhu75G2R1X9Rf2dslT22AzH3Ik8
	 lwi/DQMEo5IRRDugvgDsBvRRcKaFt/maIrkZMGqNEXZWi9wmuuOTQ/1id173cIJ2EAdzj
	 vzM1yXPL70fw4oeGhyLD1ZiHMkGp6RAD6y7oGDfriCpA5QaqNpwdJ0c95aZgo/03LWqgT
	 gMYj1YoZVcDTSb/1VojV/uWTwcbmKYilLblfCfJO0noLH4M8175E/H/xsaw+pYosoUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796143951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=jd7VK7vLl7VNUPIflwbttRQTUhpzDBlZzA2ogtnwc+Q=;
	b=ZpC87WjeGgPWKlLsnuxqPshZam4R6EZ0hLT5RQTdqFpHe/srfLa6+SoBa4kPxJTqhi02
	 p1mcLAxJcglgTxHmb4VkQgK/MYxd9z41EaUSwvcWjpJz9tmb2qbkzfg2N8I0DmzdNiSmb
	 0GEmYD5nFT4RdQtHxd/u4DUfkR8b3PLKCPGCbBqGak+i4mz7FEahfFw7y0+cB4qN9Lqq0
	 ZTI4J4kEmcEgkbmlSF9B8oEA8XOc4T0H2EPhqAvjjjM/2M+jhhQjrYPEIRCuycFStc+y1
	 ItgnfdQDQA/W6WOG+TH8fBu4hLsSnTDECRqOM7ZNA8GgUs1Gwm/4UfbV5+5+GzdBciw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="H/EbUtAK";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796143951;
	bh=jd7VK7vLl7VNUPIflwbttRQTUhpzDBlZzA2ogtnwc+Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v+taI1slwsegWsdDtOTDU7G8fhLZFFTv7zKdW/U46M5KKVutbXyKsqC2Wi0aEMMkM
	 S2vU0TmuOg4XprhZa3e0CulsbdESeRXwPoGaxpVHz1M5c0D7Zv5wJDeLHDTiYN0RYN
	 B+YdmXRQCLcl4F18SQx1+cJdagHWIb/Q4qbX50A4rnFLPsaYwWBfMZq6lV0ZDXm2fR
	 RKwZpE9pwaBQru3ArIDrk/KDIjv31Jy7fV7L1DhgB6u7eZux8kvNhFC6aZjhr8RJ8b
	 BEweGA5SXNjfyrLMQVe6DNLL/P/NmHChSpR9w4F5ldLcMyg8fuKK+MQ/gNTmvYBIII
	 Q7hnHkuNm2p5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4E8F60ADF;
	Tue,  1 Dec 2026 16:52:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E4C4FA0F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C859C60E1E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id knmh24r-rVmV for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 16:52:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0FD1960AC0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=jpanis@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=H/EbUtAK
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0FD1960AC0
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:52:24 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so6993830f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 08:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796143940; x=1796748740;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jd7VK7vLl7VNUPIflwbttRQTUhpzDBlZzA2ogtnwc+Q=;
 b=H/EbUtAKEelRRwquG9yGLIvmdwYPRn3/cUjCMsgnIMuW7niAbCoLHVFua9yhTzecCI
 7GLlv6R6SGlIdBEgLRBl3qOMbsOWeXqgQ2RFsBoMnmIM7h799L9sk+4UCFZ1yAoR4I2F
 MqJuRlAInLvnZu74Ktt6u+5s7TY8DeMBQ1W4MLPc57fn9sy+iYURfXilkSAhhr1LhZca
 0KvUohonWE9bl4/9JnG8xKZTNoAgtR53wftwFpCtYErEYd1GqrB3uISRUoC1PJC09ZkN
 lmh3imP7qHB3Hoe+5cOOLYmuRa/xvrU4hubOaqkFnHiEqpEfxUl57c9DPoDxhbeGWj4Z
 DmXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143940; x=1796748740;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jd7VK7vLl7VNUPIflwbttRQTUhpzDBlZzA2ogtnwc+Q=;
 b=b2U9W2eX13NneONSxMCVuzYh4P5hSkMcAVbqRI5MywCthZM/9avsUiy4ORlT5Foc6y
 +RYeaO4G6PQywhT6/ITgyjDSkXp+AxavH9XUXNKbSYzpOuIi0xC0J2GgRJIoXmwFmDAs
 A/Ntwpd1FxBYSAYSP7MaZWGpamSkxamWUP7I0FM5PGSF+j4zSujhu2BcYQO6Q/mh/ETW
 6O/2jo1OWxLrSAZyGyeGEmxdvSgRqjuFd1MWpjBtTSPYmP1c04fWNhU3gHGeU3iYAA1V
 UMt2kSqVdZqS6h3kmI9NYlvnuoKh2NFJCdT5MmQnug5VFZzVBZChJDzZeFxZt8OT1PYZ
 2m8A==
X-Forwarded-Encrypted: i=1;
 AL+hErHYj4lTqQBEdll4VXQ2SwN3NL4eosujbSb3iUArrj6X0BaMLG/gQx8YWw64XU9+6qykHhPlDzE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z89QfrQqR0UoUaLZ6255BbmQnLyMwRXN0wnliic3qboAMN9YMd4
 Pl1e/9NofSh0s8bADkjAZ9IohQlqFIrNeOFXI1s4j2Uvb/ghG+TyeD73VZ8cUP/A1ss=
X-Gm-Gg: AZFdTZdgZyeub4lVfxWNDMi1WEYGOqfNyb41qnR09AxcVAgKCi3hKMQZmIXJQTdKCkg
 MhaP7cctWsr3MzO4hENh9zmqzx5iE7MjBxZ3mviaC+wp0vGOyhr5ngTHiRKq5AzRZ2MBYuNn0DK
 5iDVE48ZSL8OQ7bO+0mPxFhHho9P2nyqBWnHHp0p3U9oYeUrsYfNSQTFog7MSD/hLkaGiz6JYoV
 6BCCoAnH6DvxnCSklS7cXnjjN+dWacmsIShMIDQYvEX1SXjXk4GTGJ1n1hRs8uU8+xX/WgmhzWe
 QOfRdhQdkL6QAReBmtf+vH+gC3fonBbsLhMYbIVbsM7yzns8wV5Q8i2InUbK1fqltdwmwsD1e1G
 i1eSMyr7QtyfB1+rDWVzDMtxKqC2KfRqF/9Gsa1U/WShmi7JaB3gwpPOcNj34789Ivaiws0sVDn
 UEatHomeMzR8A9m7z+JrpbRILW8zunt60MnRPOqaLVnRb5e9UVKkeUvQPrlo8G14O2ILUKZyQON
 ToZlaJu7HFqs/sDF0KXo8/tAqpXrI0zCVbD9o3jdBjRMiha+fodsm+AeuhRm/Qk/vV0PbJD9FX4
 lYnyqQNmxSNTq1fIpoi44zrK531p14onpYUq6YlK13aj0mrqz4MpCzUkqc8O5d/krmtgNS2OAQY
 eXcPiZ6U3EpneUeQ=
X-Received: by 2002:a05:6000:18a5:b0:48a:f0cd:8712 with SMTP id
 ffacd0b85a97d-4abb7f3e149mr71135393f8f.50.1796143940120; 
 Tue, 01 Dec 2026 08:52:20 -0800 (PST)
Received: from [127.0.1.1]
 (2a02-842a-9e22-0101-cd64-f814-bce7-9eba.rev.sfr.net.
 [2a02:842a:9e22:101:cd64:f814:bce7:9eba])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4abbd84e661sm66881165f8f.18.2026.12.01.08.52.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:52:19 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Tue, 01 Dec 2026 17:51:27 +0100
Subject: [PATCH 6/6] arm: dts: am57xx: Remove local devicetrees for
 migrated boards
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-6-c4a23003593e@baylibre.com>
References: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
In-Reply-To: <20261201-v2026-10-next-topic-am45-ofupstream-am5-of-upstream-v1-0-c4a23003593e@baylibre.com>
To: Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>, 
 Jagan Teki <jagan@openedev.com>, u-boot@lists.u-boot-project.org, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 "Julien Panis (TI)" <jpanis@baylibre.com>, Stefan Roese <sr@denx.de>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Adam Ford <aford173@gmail.com>, "Andrew F. Davis" <afd@ti.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Chris Packham <judge.packham@gmail.com>, Judith Mendez <jm@ti.com>, 
 Sebin Francis <sebin.francis@ti.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143929; l=51605;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=I/2hl4PcVlMRXqKBO34Kvvi9lyl6X/u77VgOaZ+j4XM=;
 b=hLsOvm7CYfVDhGyV8Hcn1e8Ioi4p0qty6R84Vb+gpRJq41fV/K34ml1rAZUqrhwFZE39cjnvb
 7VY6LZav2vzAk+gvV0/Iyj/Tv4bxQWof6vENNKVw1T9HoNtVMBGiyD1
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>

Remove these unused devicetrees that were replaced by upstream
devicetrees.

Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 MAINTAINERS                                |   1 -
 arch/arm/dts/Makefile                      |   8 -
 arch/arm/dts/am571x-idk.dts                | 112 ------
 arch/arm/dts/am5729-beagleboneai.dts       | 577 ----------------------------
 arch/arm/dts/am572x-idk-common.dtsi        | 100 -----
 arch/arm/dts/am572x-idk.dts                |  31 --
 arch/arm/dts/am574x-idk.dts                |  37 --
 arch/arm/dts/am57xx-beagle-x15-common.dtsi | 587 -----------------------------
 arch/arm/dts/am57xx-beagle-x15-revb1.dts   |  36 --
 arch/arm/dts/am57xx-beagle-x15-revc.dts    |  31 --
 arch/arm/dts/am57xx-beagle-x15.dts         |  43 ---
 arch/arm/dts/am57xx-commercial-grade.dtsi  |  24 --
 arch/arm/dts/am57xx-idk-common.dtsi        | 483 ------------------------
 arch/arm/dts/am57xx-industrial-grade.dtsi  |  24 --
 14 files changed, 2094 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 28d090d3c363..a12189c958ca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -716,7 +716,6 @@ ARM TI
 M:	Tom Rini <trini@konsulko.com>
 S:	Maintained
 T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-ti.git
-F:	arch/arm/dts/am57xx*
 F:	arch/arm/dts/dra7*
 F:	arch/arm/mach-davinci/
 F:	arch/arm/mach-k3/
diff --git a/arch/arm/dts/Makefile b/arch/arm/dts/Makefile
index 099e3f082b63..430169f9b629 100644
--- a/arch/arm/dts/Makefile
+++ b/arch/arm/dts/Makefile
@@ -440,14 +440,6 @@ dtb-$(CONFIG_ARCH_SOCFPGA) +=				\
 
 dtb-$(CONFIG_TARGET_DRA7XX_EVM) += dra72-evm.dtb dra7-evm.dtb	\
 	dra72-evm-revc.dtb dra71-evm.dtb dra76-evm.dtb
-dtb-$(CONFIG_TARGET_AM57XX_EVM) += am57xx-beagle-x15.dtb \
-	am57xx-beagle-x15-revb1.dtb \
-	am57xx-beagle-x15-revc.dtb \
-	am5729-beagleboneai.dtb \
-	am574x-idk.dtb \
-	am572x-idk.dtb	\
-	am571x-idk.dtb
-
 dtb-$(CONFIG_ARCH_LS1021A) += ls1021a-qds-duart.dtb \
 	ls1021a-qds-lpuart.dtb \
 	ls1021a-twr-duart.dtb ls1021a-twr-lpuart.dtb \
diff --git a/arch/arm/dts/am571x-idk.dts b/arch/arm/dts/am571x-idk.dts
deleted file mode 100644
index b3592b22a0c1..000000000000
--- a/arch/arm/dts/am571x-idk.dts
+++ /dev/null
@@ -1,112 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2015-2016 Texas Instruments Incorporated - https://www.ti.com/
- */
-/dts-v1/;
-
-#include "dra72x.dtsi"
-#include <dt-bindings/gpio/gpio.h>
-#include <dt-bindings/interrupt-controller/irq.h>
-#include "am57xx-idk-common.dtsi"
-#include "dra7-mmc-iodelay.dtsi"
-#include "dra72x-mmc-iodelay.dtsi"
-
-/ {
-	model = "TI AM5718 IDK";
-	compatible = "ti,am5718-idk", "ti,am5718", "ti,dra7";
-
-	memory@80000000 {
-		device_type = "memory";
-		reg = <0x0 0x80000000 0x0 0x40000000>;
-	};
-
-	leds {
-		compatible = "gpio-leds";
-		cpu0-led {
-			label = "status0:red:cpu0";
-			gpios = <&gpio2 25 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "cpu0";
-		};
-
-		usr0-led {
-			label = "status0:green:usr";
-			gpios = <&gpio2 26 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		heartbeat-led {
-			label = "status0:blue:heartbeat";
-			gpios = <&gpio2 27 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "heartbeat";
-		};
-
-		usr1-led {
-			label = "status1:red:usr";
-			gpios = <&gpio2 28 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		usr2-led {
-			label = "status1:green:usr";
-			gpios = <&gpio2 21 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		mmc0-led {
-			label = "status1:blue:mmc0";
-			gpios = <&gpio2 19 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "mmc0";
-		};
-	};
-};
-
-&omap_dwc3_2 {
-	extcon = <&extcon_usb2>;
-};
-
-&extcon_usb2 {
-	id-gpio = <&gpio5 7 GPIO_ACTIVE_HIGH>;
-	vbus-gpio = <&gpio7 22 GPIO_ACTIVE_HIGH>;
-};
-
-&mailbox5 {
-	status = "okay";
-	mbox_ipu1_ipc3x: mbox-ipu1-ipc3x {
-		status = "okay";
-	};
-	mbox_dsp1_ipc3x: mbox-dsp1-ipc3x {
-		status = "okay";
-	};
-};
-
-&mailbox6 {
-	status = "okay";
-	mbox_ipu2_ipc3x: mbox-ipu2-ipc3x {
-		status = "okay";
-	};
-};
-
-&pcie1_rc {
-	status = "okay";
-	gpios = <&gpio3 23 GPIO_ACTIVE_HIGH>;
-};
-
-&pcie1_ep {
-	gpios = <&gpio3 23 GPIO_ACTIVE_HIGH>;
-};
-
-&mmc1 {
-	pinctrl-names = "default", "hs";
-	pinctrl-0 = <&mmc1_pins_default_no_clk_pu>;
-	pinctrl-1 = <&mmc1_pins_hs>;
-};
-
-&mmc2 {
-	pinctrl-names = "default", "hs", "ddr_1_8v";
-	pinctrl-0 = <&mmc2_pins_default>;
-	pinctrl-1 = <&mmc2_pins_hs>;
-	pinctrl-2 = <&mmc2_pins_ddr_rev20 &mmc2_iodelay_ddr_conf>;
-};
diff --git a/arch/arm/dts/am5729-beagleboneai.dts b/arch/arm/dts/am5729-beagleboneai.dts
deleted file mode 100644
index 75a29e65e10f..000000000000
--- a/arch/arm/dts/am5729-beagleboneai.dts
+++ /dev/null
@@ -1,577 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Copyright (C) 2014-2019 Texas Instruments Incorporated - https://www.ti.com/
- */
-
-/dts-v1/;
-
-#include "dra74x.dtsi"
-#include "dra74x-mmc-iodelay.dtsi"
-#include <dt-bindings/gpio/gpio.h>
-#include <dt-bindings/interrupt-controller/irq.h>
-#include <dt-bindings/pinctrl/dra.h>
-
-/ {
-	model = "BeagleBoard.org BeagleBone AI";
-	compatible = "beagle,am5729-beagleboneai", "ti,am5728",
-		     "ti,dra742", "ti,dra74", "ti,dra7";
-
-	aliases {
-		rtc0 = &tps659038_rtc;
-		rtc1 = &rtc;
-		display0 = &hdmi_conn;
-	};
-
-	chosen {
-		stdout-path = &uart1;
-	};
-
-	memory@0 {
-		device_type = "memory";
-		reg = <0x0 0x80000000 0x0 0x40000000>;
-	};
-
-	vdd_adc: gpioregulator-vdd_adc {
-		compatible = "regulator-gpio";
-		regulator-name = "vdd_adc";
-		vin-supply = <&vdd_5v>;
-		regulator-min-microvolt = <1800000>;
-		regulator-max-microvolt = <3300000>;
-		regulator-always-on;
-		regulator-boot-on;
-		gpios = <&gpio3 27 GPIO_ACTIVE_HIGH>;
-		states = <1800000 0
-			3300000 1>;
-	};
-
-	vdd_5v: fixedregulator-vdd_5v {
-		compatible = "regulator-fixed";
-		regulator-name = "vdd_5v";
-		regulator-min-microvolt = <5000000>;
-		regulator-max-microvolt = <5000000>;
-		regulator-always-on;
-		regulator-boot-on;
-	};
-
-	vtt_fixed: fixedregulator-vtt {
-		/* TPS51200 */
-		compatible = "regulator-fixed";
-		regulator-name = "vtt_fixed";
-		vin-supply = <&vdd_ddr>;
-		regulator-min-microvolt = <3300000>;
-		regulator-max-microvolt = <3300000>;
-		regulator-always-on;
-		regulator-boot-on;
-	};
-
-	leds {
-		compatible = "gpio-leds";
-
-		led0 {
-			label = "beaglebone:green:usr0";
-			gpios = <&gpio3 17 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "heartbeat";
-			default-state = "off";
-		};
-
-		led1 {
-			label = "beaglebone:green:usr1";
-			gpios = <&gpio5 5 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "mmc0";
-			default-state = "off";
-		};
-
-		led2 {
-			label = "beaglebone:green:usr2";
-			gpios = <&gpio3 15 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "cpu";
-			default-state = "off";
-		};
-
-		led3 {
-			label = "beaglebone:green:usr3";
-			gpios = <&gpio3 14 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "mmc1";
-			default-state = "off";
-		};
-
-		led4 {
-			label = "beaglebone:green:usr4";
-			gpios = <&gpio3 7 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "netdev";
-			default-state = "off";
-		};
-	};
-
-	hdmi_conn: connector@0 {
-		compatible = "hdmi-connector";
-		label = "hdmi";
-		type = "a";
-
-		port {
-			hdmi_connector_in: endpoint {
-				remote-endpoint = <&hdmi_encoder_out>;
-			};
-		};
-	};
-
-	hdmi_enc: encoder@0 {
-		/* "ti,tpd12s016" software compatible with "ti,tpd12s015"
-		 *  no need for individual driver
-		 */
-		compatible = "ti,tpd12s015";
-		gpios = <0>,
-			<0>,
-			<&gpio7 12 GPIO_ACTIVE_HIGH>;
-
-		ports {
-			#address-cells = <0x1>;
-			#size-cells = <0x0>;
-
-			port@0 {
-				reg = <0x0>;
-
-				hdmi_encoder_in: endpoint@0 {
-					remote-endpoint = <&hdmi_out>;
-				};
-			};
-
-			port@1 {
-				reg = <0x1>;
-
-				hdmi_encoder_out: endpoint@0 {
-					remote-endpoint = <&hdmi_connector_in>;
-				};
-			};
-		};
-	};
-
-	emmc_pwrseq: emmc_pwrseq {
-		compatible = "mmc-pwrseq-emmc";
-		reset-gpios = <&gpio5 7 GPIO_ACTIVE_LOW>;
-	};
-
-	brcmf_pwrseq: brcmf_pwrseq {
-		compatible = "mmc-pwrseq-simple";
-		reset-gpios = <&gpio3 22 GPIO_ACTIVE_LOW>,	/* BT-REG-ON */
-				<&gpio3 18 GPIO_ACTIVE_LOW>;	/* WL-REG-ON */
-	};
-
-	extcon_usb1: extcon_usb1 {
-		compatible = "linux,extcon-usb-gpio";
-		ti,enable-id-detection;
-		id-gpio = <&gpio3 13 GPIO_ACTIVE_HIGH>;
-	};
-};
-
-&i2c1 {
-	status = "okay";
-	clock-frequency = <400000>;
-
-	tps659038: tps659038@58 {
-		compatible = "ti,tps659038";
-		reg = <0x58>;
-		interrupt-parent = <&gpio6>;
-		interrupts = <16 IRQ_TYPE_LEVEL_LOW>;
-
-		#interrupt-cells = <2>;
-		interrupt-controller;
-
-		ti,system-power-controller;
-		ti,palmas-override-powerhold;
-
-		tps659038_pmic {
-			compatible = "ti,tps659038-pmic";
-
-			smps12-in-supply = <&vdd_5v>;
-			smps3-in-supply = <&vdd_5v>;
-			smps45-in-supply = <&vdd_5v>;
-			smps6-in-supply = <&vdd_5v>;
-			smps7-in-supply = <&vdd_5v>;
-			mps3-in-supply = <&vdd_5v>;
-			smps8-in-supply = <&vdd_5v>;
-			smps9-in-supply = <&vdd_5v>;
-			ldo1-in-supply = <&vdd_5v>;
-			ldo2-in-supply = <&vdd_5v>;
-			ldo3-in-supply = <&vdd_5v>;
-			ldo4-in-supply = <&vdd_5v>;
-			ldo9-in-supply = <&vdd_5v>;
-			ldoln-in-supply = <&vdd_5v>;
-			ldousb-in-supply = <&vdd_5v>;
-			ldortc-in-supply = <&vdd_5v>;
-
-			regulators {
-				vdd_mpu: smps12 {
-					/* VDD_MPU */
-					regulator-name = "smps12";
-					regulator-min-microvolt = <850000>;
-					regulator-max-microvolt = <1250000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_ddr: smps3 {
-					/* VDD_DDR EMIF1 EMIF2 */
-					regulator-name = "smps3";
-					regulator-min-microvolt = <1350000>;
-					regulator-max-microvolt = <1350000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_dspeve: smps45 {
-					/* VDD_DSPEVE on AM572 */
-					regulator-name = "smps45";
-					regulator-min-microvolt = < 850000>;
-					regulator-max-microvolt = <1250000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_gpu: smps6 {
-					/* VDD_GPU */
-					regulator-name = "smps6";
-					regulator-min-microvolt = < 850000>;
-					regulator-max-microvolt = <1250000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_core: smps7 {
-					/* VDD_CORE */
-					regulator-name = "smps7";
-					regulator-min-microvolt = < 850000>;	/*** 1.15V */
-					regulator-max-microvolt = <1150000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_iva: smps8 {
-					/* VDD_IVAHD */				/*** 1.06V */
-					regulator-name = "smps8";
-				};
-
-				vdd_3v3: smps9 {
-					/* VDD_3V3 */
-					regulator-name = "smps9";
-					regulator-min-microvolt = <3300000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_sd: ldo1 {
-					/* VDDSHV8 - VSDMMC  */
-					regulator-name = "ldo1";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-boot-on;
-					regulator-always-on;
-				};
-
-				vdd_1v8: ldo2 {
-					/* VDDSH18V */
-					regulator-name = "ldo2";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_1v8_phy_ldo3: ldo3 {
-					/* R1.3a 572x V1_8PHY_LDO3: USB, SATA */
-					regulator-name = "ldo3";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_1v8_phy_ldo4: ldo4 {
-					/* R1.3a 572x V1_8PHY_LDO4: PCIE, HDMI*/
-					regulator-name = "ldo4";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				/* LDO5-8 unused */
-
-				vdd_rtc: ldo9 {
-					/* VDD_RTC  */
-					regulator-name = "ldo9";
-					regulator-min-microvolt = < 840000>;
-					regulator-max-microvolt = <1160000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				vdd_1v8_pll: ldoln {
-					/* VDDA_1V8_PLL */
-					regulator-name = "ldoln";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldousb_reg: ldousb {
-					/* VDDA_3V_USB: VDDA_USBHS33 */
-					regulator-name = "ldousb";
-					regulator-min-microvolt = <3300000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldortc_reg: ldortc {
-					/* VDDA_RTC  */
-					regulator-name = "ldortc";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				regen1: regen1 {
-					/* VDD_3V3_ON */
-					regulator-name = "regen1";
-					regulator-boot-on;
-					regulator-always-on;
-				};
-
-				regen2: regen2 {
-					/* Needed for PMIC internal resource */
-					regulator-name = "regen2";
-					regulator-boot-on;
-					regulator-always-on;
-				};
-			};
-		};
-
-		tps659038_rtc: tps659038_rtc {
-			compatible = "ti,palmas-rtc";
-			interrupt-parent = <&tps659038>;
-			interrupts = <8 IRQ_TYPE_EDGE_FALLING>;
-			wakeup-source;
-		};
-
-		tps659038_pwr_button: tps659038_pwr_button {
-			compatible = "ti,palmas-pwrbutton";
-			interrupt-parent = <&tps659038>;
-			interrupts = <1 IRQ_TYPE_EDGE_FALLING>;
-			wakeup-source;
-			ti,palmas-long-press-seconds = <12>;
-		};
-
-		tps659038_gpio: tps659038_gpio {
-			compatible = "ti,palmas-gpio";
-			gpio-controller;
-			#gpio-cells = <2>;
-		};
-	};
-};
-
-&mcspi3 {
-	status = "okay";
-	ti,pindir-d0-out-d1-in;
-
-	sn65hvs882: sn65hvs882@0 {
-		compatible = "pisosr-gpio";
-		gpio-controller;
-		#gpio-cells = <2>;
-
-		reg = <0>;
-		spi-max-frequency = <1000000>;
-		spi-cpol;
-	};
-};
-
-&cpu0 {
-	vdd-supply = <&vdd_mpu>;
-	voltage-tolerance = <1>;
-};
-
-&uart1 {
-	status = "okay";
-};
-
-&davinci_mdio {
-	reset-gpios = <&gpio2 23 GPIO_ACTIVE_LOW>;
-	reset-delay-us = <2>;
-
-	phy0: ethernet-phy@1 {
-		reg = <4>;
-		eee-broken-100tx;
-		eee-broken-1000t;
-	};
-};
-
-&mac {
-	slaves = <1>;
-	status = "okay";
-};
-
-&cpsw_emac0 {
-	phy-handle = <&phy0>;
-	phy-mode = "rgmii";
-};
-
-&mmc1 {
-	status = "okay";
-	vmmc-supply = <&vdd_3v3>;
-	vqmmc-supply = <&vdd_sd>;
-	bus-width = <4>;
-	cd-gpios = <&gpio6 27 GPIO_ACTIVE_LOW>; /* gpio 219 */
-
-	pinctrl-names = "default";
-	pinctrl-0 = <&mmc1_pins_default>;
-};
-
-&mmc2 {
-	status = "okay";
-	vmmc-supply = <&vdd_1v8>;
-	vqmmc-supply = <&vdd_1v8>;
-	bus-width = <8>;
-	ti,non-removable;
-	non-removable;
-	mmc-pwrseq = <&emmc_pwrseq>;
-
-	ti,needs-special-reset;
-	dmas = <&sdma_xbar 47>, <&sdma_xbar 48>;
-	dma-names = "tx", "rx";
-
-	pinctrl-names = "default", "hs", "ddr_1_8v", "hs200_1_8v";
-	pinctrl-0 = <&mmc2_pins_default>;
-	pinctrl-1 = <&mmc2_pins_hs>;
-	pinctrl-2 = <&mmc2_pins_ddr_rev20>;
-	pinctrl-3 = <&mmc2_pins_hs200>;
-
-};
-
-&mmc4 {
-	/* DS: Default speed (DS) up to 25 MHz, including 1- and 4-bit modes (3.3 V signaling). */
-	/* HS: High speed up to 50 MHz (3.3 V signaling). */
-	/* SDR12: SDR up to 25 MHz (1.8 V signaling). */
-	/* SDR25: SDR up to 50 MHz (1.8 V signaling). */
-	/* SDR50: SDR up to 100 MHz (1.8 V signaling). */
-	/* SDR104: SDR up to 208 MHz (1.8 V signaling) */
-	/* DDR50: DDR up to 50 MHz (1.8 V signaling). */
-	status = "okay";
-
-	ti,needs-special-reset;
-	vmmc-supply = <&vdd_3v3>;
-	cap-power-off-card;
-	keep-power-in-suspend;
-	bus-width = <4>;
-	ti,non-removable;
-	non-removable;
-	no-1-8-v;
-	max-frequency = <24000000>;
-
-	#address-cells = <1>;
-	#size-cells = <0>;
-	mmc-pwrseq = <&brcmf_pwrseq>;
-
-	brcmf: wifi@1 {
-		status = "okay";
-		reg = <1>;
-		compatible = "brcm,bcm4329-fmac";
-
-		brcm,sd-head-align = <4>;
-		brcm,sd_head_align = <4>;
-		brcm,sd_sgentry_align = <512>;
-
-		interrupt-parent = <&gpio3>;
-		interrupts = <23 IRQ_TYPE_LEVEL_LOW>;
-		interrupt-names = "host-wake";
-	};
-};
-
-&usb2_phy1 {
-	phy-supply = <&ldousb_reg>;
-};
-
-&usb2_phy2 {
-	phy-supply = <&ldousb_reg>;
-};
-
-&usb1 {
-	status = "okay";
-	dr_mode = "otg";
-};
-
-&omap_dwc3_1 {
-	extcon = <&extcon_usb1>;
-};
-
-&usb2 {
-	status = "okay";
-	dr_mode = "host";
-};
-
-&dss {
-	status = "okay";
-	vdda_video-supply = <&vdd_1v8_pll>;
-};
-
-&hdmi {
-	status = "okay";
-	vdda-supply = <&vdd_1v8_phy_ldo4>;
-
-	port {
-		hdmi_out: endpoint {
-			remote-endpoint = <&hdmi_encoder_in>;
-		};
-	};
-};
-
-&bandgap {
-	status = "okay";
-};
-
-&cpu_alert0 {
-	temperature = <55000>; /* milliCelsius */
-};
-
-&cpu_crit {
-	temperature = <85000>; /* milliCelsius */
-};
-
-&gpu_crit {
-	temperature = <85000>; /* milliCelsius */
-};
-
-&core_crit {
-	temperature = <85000>; /* milliCelsius */
-};
-
-&dspeve_crit {
-	temperature = <85000>; /* milliCelsius */
-};
-
-&iva_crit {
-	temperature = <85000>; /* milliCelsius */
-};
-
-&sata {
-	status = "disabled";
-};
-
-&sata_phy {
-	status = "disabled";
-};
-
-/* bluetooth */
-&uart6 {
-	status = "okay";
-};
-
-/* cape header stuff */
-&i2c4 {
-	status = "okay";
-	clock-frequency = <100000>;
-};
-
-#include "omap5-u-boot.dtsi"
diff --git a/arch/arm/dts/am572x-idk-common.dtsi b/arch/arm/dts/am572x-idk-common.dtsi
deleted file mode 100644
index c7dc8445d682..000000000000
--- a/arch/arm/dts/am572x-idk-common.dtsi
+++ /dev/null
@@ -1,100 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Copyright (C) 2017 Texas Instruments Incorporated - https://www.ti.com/
- */
-
-#include <dt-bindings/gpio/gpio.h>
-#include <dt-bindings/interrupt-controller/irq.h>
-#include "am57xx-idk-common.dtsi"
-
-/ {
-	memory@0 {
-		device_type = "memory";
-		reg = <0x0 0x80000000 0x0 0x80000000>;
-	};
-
-	status-leds {
-		compatible = "gpio-leds";
-		cpu0-led {
-			label = "status0:red:cpu0";
-			gpios = <&gpio4 0 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "cpu0";
-		};
-
-		usr0-led {
-			label = "status0:green:usr";
-			gpios = <&gpio3 11 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		heartbeat-led {
-			label = "status0:blue:heartbeat";
-			gpios = <&gpio3 12 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "heartbeat";
-		};
-
-		cpu1-led {
-			label = "status1:red:cpu1";
-			gpios = <&gpio3 10 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "cpu1";
-		};
-
-		usr1-led {
-			label = "status1:green:usr";
-			gpios = <&gpio7 23 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		mmc0-led {
-			label = "status1:blue:mmc0";
-			gpios = <&gpio7 22 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-			linux,default-trigger = "mmc0";
-		};
-	};
-};
-
-&omap_dwc3_2 {
-	extcon = <&extcon_usb2>;
-};
-
-&extcon_usb2 {
-	id-gpio = <&gpio3 16 GPIO_ACTIVE_HIGH>;
-	vbus-gpio = <&gpio3 26 GPIO_ACTIVE_HIGH>;
-};
-
-&sn65hvs882 {
-	load-gpios = <&gpio3 19 GPIO_ACTIVE_LOW>;
-};
-
-&pcie1_rc {
-	status = "okay";
-	gpios = <&gpio3 23 GPIO_ACTIVE_HIGH>;
-};
-
-&pcie1_ep {
-	gpios = <&gpio3 23 GPIO_ACTIVE_HIGH>;
-};
-
-&mailbox5 {
-	status = "okay";
-	mbox_ipu1_ipc3x: mbox-ipu1-ipc3x {
-		status = "okay";
-	};
-	mbox_dsp1_ipc3x: mbox-dsp1-ipc3x {
-		status = "okay";
-	};
-};
-
-&mailbox6 {
-	status = "okay";
-	mbox_ipu2_ipc3x: mbox-ipu2-ipc3x {
-		status = "okay";
-	};
-	mbox_dsp2_ipc3x: mbox-dsp2-ipc3x {
-		status = "okay";
-	};
-};
diff --git a/arch/arm/dts/am572x-idk.dts b/arch/arm/dts/am572x-idk.dts
deleted file mode 100644
index ed9b91205b15..000000000000
--- a/arch/arm/dts/am572x-idk.dts
+++ /dev/null
@@ -1,31 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2015-2016 Texas Instruments Incorporated - https://www.ti.com/
- */
-
-/dts-v1/;
-
-#include "dra74x.dtsi"
-#include "am572x-idk-common.dtsi"
-#include "am57xx-idk-common.dtsi"
-#include "dra7-mmc-iodelay.dtsi"
-#include "dra74x-mmc-iodelay.dtsi"
-
-/ {
-	model = "TI AM5728 IDK";
-	compatible = "ti,am5728-idk", "ti,am5728", "ti,dra742", "ti,dra74",
-		     "ti,dra7";
-};
-
-&mmc1 {
-	pinctrl-names = "default", "hs";
-	pinctrl-0 = <&mmc1_pins_default_no_clk_pu>;
-	pinctrl-1 = <&mmc1_pins_hs>;
-};
-
-&mmc2 {
-	pinctrl-names = "default", "hs", "ddr_1_8v";
-	pinctrl-0 = <&mmc2_pins_default>;
-	pinctrl-1 = <&mmc2_pins_hs>;
-	pinctrl-2 = <&mmc2_pins_ddr_rev20>;
-};
diff --git a/arch/arm/dts/am574x-idk.dts b/arch/arm/dts/am574x-idk.dts
deleted file mode 100644
index dd3f2ac36c0e..000000000000
--- a/arch/arm/dts/am574x-idk.dts
+++ /dev/null
@@ -1,37 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * Copyright (C) 2017 Texas Instruments Incorporated - https://www.ti.com/
- */
-
-
-/dts-v1/;
-
-#include "dra76x.dtsi"
-#include "dra7-mmc-iodelay.dtsi"
-#include "dra76x-mmc-iodelay.dtsi"
-#include "am572x-idk-common.dtsi"
-
-/ {
-	model = "TI AM5748 IDK";
-	compatible = "ti,am5728-idk", "ti,dra762", "ti,dra7";
-};
-
-&qspi {
-	spi-max-frequency = <96000000>;
-	m25p80@0 {
-		spi-max-frequency = <96000000>;
-	};
-};
-
-&mmc1 {
-	pinctrl-names = "default", "hs";
-	pinctrl-0 = <&mmc1_pins_default_no_clk_pu>;
-	pinctrl-1 = <&mmc1_pins_hs>;
-};
-
-&mmc2 {
-	pinctrl-names = "default", "hs", "ddr_1_8v";
-	pinctrl-0 = <&mmc2_pins_default>;
-	pinctrl-1 = <&mmc2_pins_default>;
-	pinctrl-2 = <&mmc2_pins_default>;
-};
diff --git a/arch/arm/dts/am57xx-beagle-x15-common.dtsi b/arch/arm/dts/am57xx-beagle-x15-common.dtsi
deleted file mode 100644
index 22d8d3d0d53e..000000000000
--- a/arch/arm/dts/am57xx-beagle-x15-common.dtsi
+++ /dev/null
@@ -1,587 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2014-2016 Texas Instruments Incorporated - https://www.ti.com/
- */
-/dts-v1/;
-
-#include "dra74x.dtsi"
-#include "am57xx-commercial-grade.dtsi"
-#include "dra74x-mmc-iodelay.dtsi"
-#include <dt-bindings/gpio/gpio.h>
-#include <dt-bindings/interrupt-controller/irq.h>
-
-/ {
-	compatible = "ti,am572x-beagle-x15", "ti,am5728", "ti,dra742", "ti,dra74", "ti,dra7";
-
-	aliases {
-		rtc0 = &mcp_rtc;
-		rtc1 = &tps659038_rtc;
-		rtc2 = &rtc;
-		display0 = &hdmi0;
-	};
-
-	chosen {
-		stdout-path = &uart3;
-	};
-
-	memory@0 {
-		device_type = "memory";
-		reg = <0x0 0x80000000 0x0 0x80000000>;
-	};
-
-	vdd_3v3: fixedregulator-vdd_3v3 {
-		compatible = "regulator-fixed";
-		regulator-name = "vdd_3v3";
-		vin-supply = <&regen1>;
-		regulator-min-microvolt = <3300000>;
-		regulator-max-microvolt = <3300000>;
-	};
-
-	aic_dvdd: fixedregulator-aic_dvdd {
-		compatible = "regulator-fixed";
-		regulator-name = "aic_dvdd_fixed";
-		vin-supply = <&vdd_3v3>;
-		regulator-min-microvolt = <1800000>;
-		regulator-max-microvolt = <1800000>;
-	};
-
-	vtt_fixed: fixedregulator-vtt {
-		/* TPS51200 */
-		compatible = "regulator-fixed";
-		regulator-name = "vtt_fixed";
-		vin-supply = <&smps3_reg>;
-		regulator-min-microvolt = <3300000>;
-		regulator-max-microvolt = <3300000>;
-		regulator-always-on;
-		regulator-boot-on;
-		enable-active-high;
-		gpio = <&gpio7 11 GPIO_ACTIVE_HIGH>;
-	};
-
-	leds {
-		compatible = "gpio-leds";
-
-		led0 {
-			label = "beagle-x15:usr0";
-			gpios = <&gpio7 9 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "heartbeat";
-			default-state = "off";
-		};
-
-		led1 {
-			label = "beagle-x15:usr1";
-			gpios = <&gpio7 8 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "cpu0";
-			default-state = "off";
-		};
-
-		led2 {
-			label = "beagle-x15:usr2";
-			gpios = <&gpio7 14 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "mmc0";
-			default-state = "off";
-		};
-
-		led3 {
-			label = "beagle-x15:usr3";
-			gpios = <&gpio7 15 GPIO_ACTIVE_HIGH>;
-			linux,default-trigger = "disk-activity";
-			default-state = "off";
-		};
-	};
-
-	gpio_fan: gpio_fan {
-		/* Based on 5v 500mA AFB02505HHB */
-		compatible = "gpio-fan";
-		gpios =  <&tps659038_gpio 2 GPIO_ACTIVE_HIGH>;
-		gpio-fan,speed-map = <0     0>,
-				     <13000 1>;
-		#cooling-cells = <2>;
-	};
-
-	hdmi0: connector {
-		compatible = "hdmi-connector";
-		label = "hdmi";
-
-		type = "a";
-
-		port {
-			hdmi_connector_in: endpoint {
-				remote-endpoint = <&tpd12s015_out>;
-			};
-		};
-	};
-
-	tpd12s015: encoder {
-		compatible = "ti,tpd12s015";
-
-		ports {
-			#address-cells = <1>;
-			#size-cells = <0>;
-
-			port@0 {
-				reg = <0>;
-
-				tpd12s015_in: endpoint {
-					remote-endpoint = <&hdmi_out>;
-				};
-			};
-
-			port@1 {
-				reg = <1>;
-
-				tpd12s015_out: endpoint {
-					remote-endpoint = <&hdmi_connector_in>;
-				};
-			};
-		};
-	};
-
-	sound0: sound0 {
-		compatible = "simple-audio-card";
-		simple-audio-card,name = "BeagleBoard-X15";
-		simple-audio-card,widgets =
-			"Line", "Line Out",
-			"Line", "Line In";
-		simple-audio-card,routing =
-			"Line Out",	"LLOUT",
-			"Line Out",	"RLOUT",
-			"MIC2L",	"Line In",
-			"MIC2R",	"Line In";
-		simple-audio-card,format = "dsp_b";
-		simple-audio-card,bitclock-master = <&sound0_master>;
-		simple-audio-card,frame-master = <&sound0_master>;
-		simple-audio-card,bitclock-inversion;
-
-		simple-audio-card,cpu {
-			sound-dai = <&mcasp3>;
-		};
-
-		sound0_master: simple-audio-card,codec {
-			sound-dai = <&tlv320aic3104>;
-			clocks = <&clkout2_clk>;
-		};
-	};
-};
-
-&i2c1 {
-	status = "okay";
-	clock-frequency = <400000>;
-
-	tps659038: tps659038@58 {
-		compatible = "ti,tps659038";
-		reg = <0x58>;
-		interrupt-parent = <&gpio1>;
-		interrupts = <0 IRQ_TYPE_LEVEL_LOW>;
-
-		#interrupt-cells = <2>;
-		interrupt-controller;
-
-		ti,system-power-controller;
-		ti,palmas-override-powerhold;
-
-		tps659038_pmic {
-			compatible = "ti,tps659038-pmic";
-
-			regulators {
-				smps12_reg: smps12 {
-					/* VDD_MPU */
-					regulator-name = "smps12";
-					regulator-min-microvolt = < 850000>;
-					regulator-max-microvolt = <1250000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				smps3_reg: smps3 {
-					/* VDD_DDR */
-					regulator-name = "smps3";
-					regulator-min-microvolt = <1350000>;
-					regulator-max-microvolt = <1350000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				smps45_reg: smps45 {
-					/* VDD_DSPEVE, VDD_IVA, VDD_GPU */
-					regulator-name = "smps45";
-					regulator-min-microvolt = < 850000>;
-					regulator-max-microvolt = <1250000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				smps6_reg: smps6 {
-					/* VDD_CORE */
-					regulator-name = "smps6";
-					regulator-min-microvolt = <850000>;
-					regulator-max-microvolt = <1150000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				/* SMPS7 unused */
-
-				smps8_reg: smps8 {
-					/* VDD_1V8 */
-					regulator-name = "smps8";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				/* SMPS9 unused */
-
-				ldo1_reg: ldo1 {
-					/* VDD_SD / VDDSHV8  */
-					regulator-name = "ldo1";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-boot-on;
-					regulator-always-on;
-				};
-
-				ldo2_reg: ldo2 {
-					/* VDD_SHV5 */
-					regulator-name = "ldo2";
-					regulator-min-microvolt = <3300000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldo3_reg: ldo3 {
-					/* VDDA_1V8_PHYA */
-					regulator-name = "ldo3";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldo4_reg: ldo4 {
-					/* VDDA_1V8_PHYB */
-					regulator-name = "ldo4";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldo9_reg: ldo9 {
-					/* VDD_RTC */
-					regulator-name = "ldo9";
-					regulator-min-microvolt = <1050000>;
-					regulator-max-microvolt = <1050000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldoln_reg: ldoln {
-					/* VDDA_1V8_PLL */
-					regulator-name = "ldoln";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldousb_reg: ldousb {
-					/* VDDA_3V_USB: VDDA_USBHS33 */
-					regulator-name = "ldousb";
-					regulator-min-microvolt = <3300000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-boot-on;
-				};
-
-				regen1: regen1 {
-					/* VDD_3V3_ON */
-					regulator-name = "regen1";
-					regulator-boot-on;
-					regulator-always-on;
-				};
-			};
-		};
-
-		tps659038_rtc: tps659038_rtc {
-			compatible = "ti,palmas-rtc";
-			interrupt-parent = <&tps659038>;
-			interrupts = <8 IRQ_TYPE_EDGE_FALLING>;
-			wakeup-source;
-		};
-
-		tps659038_pwr_button: tps659038_pwr_button {
-			compatible = "ti,palmas-pwrbutton";
-			interrupt-parent = <&tps659038>;
-			interrupts = <1 IRQ_TYPE_EDGE_FALLING>;
-			wakeup-source;
-			ti,palmas-long-press-seconds = <12>;
-		};
-
-		tps659038_gpio: tps659038_gpio {
-			compatible = "ti,palmas-gpio";
-			gpio-controller;
-			#gpio-cells = <2>;
-		};
-
-		extcon_usb2: tps659038_usb {
-			compatible = "ti,palmas-usb-vid";
-			ti,enable-vbus-detection;
-			vbus-gpio = <&gpio4 21 GPIO_ACTIVE_HIGH>;
-		};
-
-	};
-
-	tmp102: tmp102@48 {
-		compatible = "ti,tmp102";
-		reg = <0x48>;
-		interrupt-parent = <&gpio7>;
-		interrupts = <16 IRQ_TYPE_LEVEL_LOW>;
-		#thermal-sensor-cells = <1>;
-	};
-
-	tlv320aic3104: tlv320aic3104@18 {
-		#sound-dai-cells = <0>;
-		compatible = "ti,tlv320aic3104";
-		reg = <0x18>;
-		assigned-clocks = <&clkoutmux2_clk_mux>;
-		assigned-clock-parents = <&sys_clk2_dclk_div>;
-
-		status = "okay";
-		adc-settle-ms = <40>;
-
-		AVDD-supply = <&vdd_3v3>;
-		IOVDD-supply = <&vdd_3v3>;
-		DRVDD-supply = <&vdd_3v3>;
-		DVDD-supply = <&aic_dvdd>;
-	};
-
-	eeprom: eeprom@50 {
-		compatible = "atmel,24c32";
-		reg = <0x50>;
-	};
-};
-
-&i2c3 {
-	status = "okay";
-	clock-frequency = <400000>;
-
-	mcp_rtc: rtc@6f {
-		compatible = "microchip,mcp7941x";
-		reg = <0x6f>;
-		interrupts-extended = <&crossbar_mpu GIC_SPI 2 IRQ_TYPE_EDGE_RISING>,
-				      <&dra7_pmx_core 0x424>;
-		interrupt-names = "irq", "wakeup";
-
-		vcc-supply = <&vdd_3v3>;
-		wakeup-source;
-	};
-};
-
-&gpio7 {
-	ti,no-reset-on-init;
-	ti,no-idle-on-init;
-};
-
-&cpu0 {
-	cpu0-supply = <&smps12_reg>;
-	voltage-tolerance = <1>;
-};
-
-&uart3 {
-	status = "okay";
-	interrupts-extended = <&crossbar_mpu GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
-			      <&dra7_pmx_core 0x3f8>;
-};
-
-&davinci_mdio {
-	phy0: ethernet-phy@1 {
-		reg = <1>;
-	};
-
-	phy1: ethernet-phy@2 {
-		reg = <2>;
-	};
-};
-
-&mac {
-	status = "okay";
-	dual_emac;
-};
-
-&cpsw_emac0 {
-	phy-handle = <&phy0>;
-	phy-mode = "rgmii";
-	dual_emac_res_vlan = <1>;
-};
-
-&cpsw_emac1 {
-	phy-handle = <&phy1>;
-	phy-mode = "rgmii";
-	dual_emac_res_vlan = <2>;
-};
-
-&mmc1 {
-	status = "okay";
-
-	pinctrl-names = "default";
-	pinctrl-0 = <&mmc1_pins_default>;
-
-	bus-width = <4>;
-	cd-gpios = <&gpio6 27 GPIO_ACTIVE_LOW>; /* gpio 219 */
-	no-1-8-v;
-};
-
-&mmc2 {
-	status = "okay";
-
-	pinctrl-names = "default";
-	pinctrl-0 = <&mmc2_pins_default>;
-
-	vmmc-supply = <&vdd_3v3>;
-	bus-width = <8>;
-	ti,non-removable;
-	cap-mmc-dual-data-rate;
-};
-
-&sata {
-	status = "okay";
-};
-
-&usb2_phy1 {
-	phy-supply = <&ldousb_reg>;
-};
-
-&usb2_phy2 {
-	phy-supply = <&ldousb_reg>;
-};
-
-&usb1 {
-	dr_mode = "host";
-};
-
-&omap_dwc3_2 {
-	extcon = <&extcon_usb2>;
-};
-
-&usb2 {
-	/*
-	 * Stand alone usage is peripheral only.
-	 * However, with some resistor modifications
-	 * this port can be used via expansion connectors
-	 * as "host" or "dual-role". If so, provide
-	 * the necessary dr_mode override in the expansion
-	 * board's DT.
-	 */
-	dr_mode = "peripheral";
-};
-
-&cpu_trips {
-	cpu_alert1: cpu_alert1 {
-		temperature = <50000>; /* millicelsius */
-		hysteresis = <2000>; /* millicelsius */
-		type = "active";
-	};
-};
-
-&cpu_cooling_maps {
-	map1 {
-		trip = <&cpu_alert1>;
-		cooling-device = <&gpio_fan THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-	};
-};
-
-&thermal_zones {
-	board_thermal: board_thermal {
-		polling-delay-passive = <1250>; /* milliseconds */
-		polling-delay = <1500>; /* milliseconds */
-
-				/* sensor       ID */
-		thermal-sensors = <&tmp102     0>;
-
-		board_trips: trips {
-			board_alert0: board_alert {
-				temperature = <40000>; /* millicelsius */
-				hysteresis = <2000>; /* millicelsius */
-				type = "active";
-			};
-
-			board_crit: board_crit {
-				temperature = <105000>; /* millicelsius */
-				hysteresis = <0>; /* millicelsius */
-				type = "critical";
-			};
-		};
-
-		board_cooling_maps: cooling-maps {
-			map0 {
-				trip = <&board_alert0>;
-				cooling-device =
-				  <&gpio_fan THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
-			};
-		};
-       };
-};
-
-&dss {
-	status = "okay";
-
-	vdda_video-supply = <&ldoln_reg>;
-};
-
-&hdmi {
-	status = "okay";
-	vdda-supply = <&ldo4_reg>;
-
-	port {
-		hdmi_out: endpoint {
-			remote-endpoint = <&tpd12s015_in>;
-		};
-	};
-};
-
-&pcie1_rc {
-	status = "okay";
-	gpios = <&gpio2 8 GPIO_ACTIVE_LOW>;
-};
-
-&pcie1_ep {
-	gpios = <&gpio2 8 GPIO_ACTIVE_LOW>;
-};
-
-&mcasp3 {
-	#sound-dai-cells = <0>;
-	assigned-clocks = <&mcasp3_ahclkx_mux>;
-	assigned-clock-parents = <&sys_clkin2>;
-	status = "okay";
-
-	op-mode = <0>;	/* MCASP_IIS_MODE */
-	tdm-slots = <2>;
-	/* 4 serializers */
-	serial-dir = <	/* 0: INACTIVE, 1: TX, 2: RX */
-		1 2 0 0
-	>;
-	tx-num-evt = <32>;
-	rx-num-evt = <32>;
-};
-
-&mailbox5 {
-	status = "okay";
-	mbox_ipu1_ipc3x: mbox-ipu1-ipc3x {
-		status = "okay";
-	};
-	mbox_dsp1_ipc3x: mbox-dsp1-ipc3x {
-		status = "okay";
-	};
-};
-
-&mailbox6 {
-	status = "okay";
-	mbox_ipu2_ipc3x: mbox-ipu2-ipc3x {
-		status = "okay";
-	};
-	mbox_dsp2_ipc3x: mbox-dsp2-ipc3x {
-		status = "okay";
-	};
-};
diff --git a/arch/arm/dts/am57xx-beagle-x15-revb1.dts b/arch/arm/dts/am57xx-beagle-x15-revb1.dts
deleted file mode 100644
index 9f65d362c6c2..000000000000
--- a/arch/arm/dts/am57xx-beagle-x15-revb1.dts
+++ /dev/null
@@ -1,36 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2014-2016 Texas Instruments Incorporated - https://www.ti.com/
- */
-
-#include "am57xx-beagle-x15-common.dtsi"
-
-/ {
-	model = "TI AM5728 BeagleBoard-X15 rev B1";
-};
-
-&tpd12s015 {
-	gpios = <&gpio7 10 GPIO_ACTIVE_HIGH>,	/* gpio7_10, CT CP HPD */
-		<&gpio2 30 GPIO_ACTIVE_HIGH>,	/* gpio2_30, LS OE */
-		<&gpio7 12 GPIO_ACTIVE_HIGH>;	/* gpio7_12/sp1_cs2, HPD */
-};
-
-&mmc1 {
-	pinctrl-names = "default", "hs";
-	pinctrl-0 = <&mmc1_pins_default>;
-	pinctrl-1 = <&mmc1_pins_hs>;
-	vmmc-supply = <&vdd_3v3>;
-	vqmmc-supply = <&ldo1_reg>;
-};
-
-&mmc2 {
-	pinctrl-names = "default", "hs", "ddr_1_8v";
-	pinctrl-0 = <&mmc2_pins_default>;
-	pinctrl-1 = <&mmc2_pins_hs>;
-	pinctrl-2 = <&mmc2_pins_ddr_3_3v_rev11 &mmc2_iodelay_ddr_3_3v_rev11_conf>;
-};
-
-/* errata i880 "Ethernet RGMII2 Limited to 10/100 Mbps" */
-&phy1 {
-	max-speed = <100>;
-};
diff --git a/arch/arm/dts/am57xx-beagle-x15-revc.dts b/arch/arm/dts/am57xx-beagle-x15-revc.dts
deleted file mode 100644
index 803c7f4ec903..000000000000
--- a/arch/arm/dts/am57xx-beagle-x15-revc.dts
+++ /dev/null
@@ -1,31 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2014-2017 Texas Instruments Incorporated - https://www.ti.com/
- */
-
-#include "am57xx-beagle-x15-common.dtsi"
-
-/ {
-	model = "TI AM5728 BeagleBoard-X15 rev C";
-};
-
-&tpd12s015 {
-	gpios = <&gpio7 10 GPIO_ACTIVE_HIGH>,	/* gpio7_10, CT CP HPD */
-		<&gpio2 30 GPIO_ACTIVE_HIGH>,	/* gpio2_30, LS OE */
-		<&gpio7 12 GPIO_ACTIVE_HIGH>;	/* gpio7_12/sp1_cs2, HPD */
-};
-
-&mmc1 {
-	pinctrl-names = "default", "hs";
-	pinctrl-0 = <&mmc1_pins_default>;
-	pinctrl-1 = <&mmc1_pins_hs>;
-	vmmc-supply = <&vdd_3v3>;
-	vqmmc-supply = <&ldo1_reg>;
-};
-
-&mmc2 {
-	pinctrl-names = "default", "hs", "ddr_1_8v";
-	pinctrl-0 = <&mmc2_pins_default>;
-	pinctrl-1 = <&mmc2_pins_hs>;
-	pinctrl-2 = <&mmc2_pins_ddr_rev20>;
-};
diff --git a/arch/arm/dts/am57xx-beagle-x15.dts b/arch/arm/dts/am57xx-beagle-x15.dts
deleted file mode 100644
index 637369744d38..000000000000
--- a/arch/arm/dts/am57xx-beagle-x15.dts
+++ /dev/null
@@ -1,43 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2014-2016 Texas Instruments Incorporated - https://www.ti.com/
- */
-
-#include "am57xx-beagle-x15-common.dtsi"
-
-/ {
-	/* NOTE: This describes the "original" pre-production A2 revision */
-	model = "TI AM5728 BeagleBoard-X15";
-};
-
-&tpd12s015 {
-	gpios = <&gpio7 10 GPIO_ACTIVE_HIGH>,	/* gpio7_10, CT CP HPD */
-		<&gpio6 28 GPIO_ACTIVE_HIGH>,	/* gpio6_28, LS OE */
-		<&gpio7 12 GPIO_ACTIVE_HIGH>;	/* gpio7_12/sp1_cs2, HPD */
-};
-
-&mmc1 {
-	pinctrl-names = "default", "hs";
-	pinctrl-0 = <&mmc1_pins_default>;
-	pinctrl-1 = <&mmc1_pins_hs>;
-
-	vmmc-supply = <&ldo1_reg>;
-	/delete-property/ sd-uhs-sdr104;
-	/delete-property/ sd-uhs-sdr50;
-	/delete-property/ sd-uhs-ddr50;
-	/delete-property/ sd-uhs-sdr25;
-	/delete-property/ sd-uhs-sdr12;
-};
-
-&mmc2 {
-	pinctrl-names = "default", "hs", "ddr_1_8v";
-	pinctrl-0 = <&mmc2_pins_default>;
-	pinctrl-1 = <&mmc2_pins_hs>;
-	pinctrl-2 = <&mmc2_pins_ddr_3_3v_rev11 &mmc2_iodelay_ddr_3_3v_rev11_conf>;
-	/delete-property/ mmc-hs200-1_8v;
-};
-
-/* errata i880 "Ethernet RGMII2 Limited to 10/100 Mbps" */
-&phy1 {
-	max-speed = <100>;
-};
diff --git a/arch/arm/dts/am57xx-commercial-grade.dtsi b/arch/arm/dts/am57xx-commercial-grade.dtsi
deleted file mode 100644
index 3eed6e09c884..000000000000
--- a/arch/arm/dts/am57xx-commercial-grade.dtsi
+++ /dev/null
@@ -1,24 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-&cpu_alert0 {
-	temperature = <80000>; /* milliCelsius */
-};
-
-&cpu_crit {
-	temperature = <90000>; /* milliCelsius */
-};
-
-&gpu_crit {
-	temperature = <90000>; /* milliCelsius */
-};
-
-&core_crit {
-	temperature = <90000>; /* milliCelsius */
-};
-
-&dspeve_crit {
-	temperature = <90000>; /* milliCelsius */
-};
-
-&iva_crit {
-	temperature = <90000>; /* milliCelsius */
-};
diff --git a/arch/arm/dts/am57xx-idk-common.dtsi b/arch/arm/dts/am57xx-idk-common.dtsi
deleted file mode 100644
index b83c9e9e6e13..000000000000
--- a/arch/arm/dts/am57xx-idk-common.dtsi
+++ /dev/null
@@ -1,483 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2015-2016 Texas Instruments Incorporated - https://www.ti.com/
- */
-
-#include "am57xx-industrial-grade.dtsi"
-
-/ {
-	aliases {
-		rtc0 = &tps659038_rtc;
-		rtc1 = &rtc;
-	};
-
-	chosen {
-		stdout-path = &uart3;
-	};
-
-	vmain: fixedregulator-vmain {
-		compatible = "regulator-fixed";
-		regulator-name = "VMAIN";
-		regulator-min-microvolt = <5000000>;
-		regulator-max-microvolt = <5000000>;
-		regulator-always-on;
-		regulator-boot-on;
-	};
-
-	v3_3d: fixedregulator-v3_3d {
-		compatible = "regulator-fixed";
-		regulator-name = "V3_3D";
-		vin-supply = <&smps9_reg>;
-		regulator-min-microvolt = <3300000>;
-		regulator-max-microvolt = <3300000>;
-		regulator-always-on;
-		regulator-boot-on;
-	};
-
-	vtt_fixed: fixedregulator-vtt {
-		/* TPS51200 */
-		compatible = "regulator-fixed";
-		regulator-name = "vtt_fixed";
-		vin-supply = <&v3_3d>;
-		regulator-min-microvolt = <3300000>;
-		regulator-max-microvolt = <3300000>;
-		regulator-always-on;
-		regulator-boot-on;
-	};
-
-	leds-iio {
-		status = "disabled";
-		compatible = "gpio-leds";
-		led-out0 {
-			label = "out0";
-			gpios = <&tpic2810 0 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		led-out1 {
-			label = "out1";
-			gpios = <&tpic2810 1 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		led-out2 {
-			label = "out2";
-			gpios = <&tpic2810 2 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		led-out3 {
-			label = "out3";
-			gpios = <&tpic2810 3 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		led-out4 {
-			label = "out4";
-			gpios = <&tpic2810 4 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		led-out5 {
-			label = "out5";
-			gpios = <&tpic2810 5 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		led-out6 {
-			label = "out6";
-			gpios = <&tpic2810 6 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-
-		led-out7 {
-			label = "out7";
-			gpios = <&tpic2810 7 GPIO_ACTIVE_HIGH>;
-			default-state = "off";
-		};
-	};
-};
-
-&dra7_pmx_core {
-	dcan1_pins_default: dcan1_pins_default {
-		pinctrl-single,pins = <
-			DRA7XX_CORE_IOPAD(0x37d0, PIN_OUTPUT_PULLUP | MUX_MODE0)	/* dcan1_tx */
-			DRA7XX_CORE_IOPAD(0x37d4, PIN_INPUT_PULLUP | MUX_MODE0)		/* dcan1_rx */
-		>;
-	};
-
-	dcan1_pins_sleep: dcan1_pins_sleep {
-		pinctrl-single,pins = <
-			DRA7XX_CORE_IOPAD(0x37d0, MUX_MODE15 | PULL_UP)	/* dcan1_tx.off */
-			DRA7XX_CORE_IOPAD(0x37d4, MUX_MODE15 | PULL_UP)	/* dcan1_rx.off */
-		>;
-	};
-};
-
-&i2c1 {
-	status = "okay";
-	clock-frequency = <400000>;
-
-	tps659038: tps659038@58 {
-		compatible = "ti,tps659038";
-		reg = <0x58>;
-		interrupts-extended = <&gpio6 16 IRQ_TYPE_LEVEL_HIGH
-			       &dra7_pmx_core 0x418>;
-		#interrupt-cells = <2>;
-		interrupt-controller;
-		ti,system-power-controller;
-		ti,palmas-override-powerhold;
-
-		tps659038_pmic {
-			compatible = "ti,tps659038-pmic";
-
-			smps12-in-supply = <&vmain>;
-			smps3-in-supply = <&vmain>;
-			smps45-in-supply = <&vmain>;
-			smps6-in-supply = <&vmain>;
-			smps7-in-supply = <&vmain>;
-			smps8-in-supply = <&vmain>;
-			smps9-in-supply = <&vmain>;
-			ldo1-in-supply = <&vmain>;
-			ldo2-in-supply = <&vmain>;
-			ldo3-in-supply = <&vmain>;
-			ldo4-in-supply = <&vmain>;
-			ldo9-in-supply = <&vmain>;
-			ldoln-in-supply = <&vmain>;
-			ldousb-in-supply = <&vmain>;
-			ldortc-in-supply = <&vmain>;
-
-			regulators {
-				smps12_reg: smps12 {
-					/* VDD_MPU */
-					regulator-name = "smps12";
-					regulator-min-microvolt = <850000>;
-					regulator-max-microvolt = <1250000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				smps3_reg: smps3 {
-					/* VDD_DDR EMIF1 EMIF2 */
-					regulator-name = "smps3";
-					regulator-min-microvolt = <1350000>;
-					regulator-max-microvolt = <1350000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				smps45_reg: smps45 {
-					/* VDD_DSPEVE on AM572 */
-					/* VDD_IVA + VDD_DSP on AM571 */
-					regulator-name = "smps45";
-					regulator-min-microvolt = <850000>;
-					regulator-max-microvolt = <1250000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				smps6_reg: smps6 {
-					/* VDD_GPU */
-					regulator-name = "smps6";
-					regulator-min-microvolt = <850000>;
-					regulator-max-microvolt = <1250000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				smps7_reg: smps7 {
-					/* VDD_CORE */
-					regulator-name = "smps7";
-					regulator-min-microvolt = <850000>;
-					regulator-max-microvolt = <1150000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				smps8_reg: smps8 {
-					/* 5728 - VDD_IVAHD */
-					/* 5718 - N.C. test point */
-					regulator-name = "smps8";
-				};
-
-				smps9_reg: smps9 {
-					/* VDD_3_3D */
-					regulator-name = "smps9";
-					regulator-min-microvolt = <3300000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldo1_reg: ldo1 {
-					/* VDDSHV8 - VSDMMC  */
-					/* NOTE: on rev 1.3a, data supply */
-					regulator-name = "ldo1";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-boot-on;
-					regulator-always-on;
-				};
-
-				ldo2_reg: ldo2 {
-					/* VDDSH18V */
-					regulator-name = "ldo2";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldo3_reg: ldo3 {
-					/* R1.3a 572x V1_8PHY_LDO3: USB, SATA */
-					regulator-name = "ldo3";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldo4_reg: ldo4 {
-					/* R1.3a 572x V1_8PHY_LDO4: PCIE, HDMI*/
-					regulator-name = "ldo4";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				/* LDO5-8 unused */
-
-				ldo9_reg: ldo9 {
-					/* VDD_RTC  */
-					regulator-name = "ldo9";
-					regulator-min-microvolt = <840000>;
-					regulator-max-microvolt = <1160000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldoln_reg: ldoln {
-					/* VDDA_1V8_PLL */
-					regulator-name = "ldoln";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldousb_reg: ldousb {
-					/* VDDA_3V_USB: VDDA_USBHS33 */
-					regulator-name = "ldousb";
-					regulator-min-microvolt = <3300000>;
-					regulator-max-microvolt = <3300000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				ldortc_reg: ldortc {
-					/* VDDA_RTC  */
-					regulator-name = "ldortc";
-					regulator-min-microvolt = <1800000>;
-					regulator-max-microvolt = <1800000>;
-					regulator-always-on;
-					regulator-boot-on;
-				};
-
-				regen1: regen1 {
-					/* VDD_3V3_ON */
-					regulator-name = "regen1";
-					regulator-boot-on;
-					regulator-always-on;
-				};
-
-				regen2: regen2 {
-					/* Needed for PMIC internal resource */
-					regulator-name = "regen2";
-					regulator-boot-on;
-					regulator-always-on;
-				};
-			};
-		};
-
-		tps659038_rtc: tps659038_rtc {
-			compatible = "ti,palmas-rtc";
-			interrupt-parent = <&tps659038>;
-			interrupts = <8 IRQ_TYPE_EDGE_FALLING>;
-			wakeup-source;
-		};
-
-		tps659038_pwr_button: tps659038_pwr_button {
-			compatible = "ti,palmas-pwrbutton";
-			interrupt-parent = <&tps659038>;
-			interrupts = <1 IRQ_TYPE_EDGE_FALLING>;
-			wakeup-source;
-			ti,palmas-long-press-seconds = <12>;
-		};
-
-		tps659038_gpio: tps659038_gpio {
-			compatible = "ti,palmas-gpio";
-			gpio-controller;
-			#gpio-cells = <2>;
-		};
-
-		extcon_usb2: tps659038_usb {
-			compatible = "ti,palmas-usb-vid";
-			ti,enable-vbus-detection;
-			ti,enable-id-detection;
-			/* ID & VBUS GPIOs provided in board dts */
-		};
-	};
-
-	tpic2810: tpic2810@60 {
-		compatible = "ti,tpic2810";
-		reg = <0x60>;
-		gpio-controller;
-		#gpio-cells = <2>;
-	};
-};
-
-&mcspi3 {
-	status = "okay";
-	ti,pindir-d0-out-d1-in;
-
-	sn65hvs882: sn65hvs882@0 {
-		compatible = "pisosr-gpio";
-		gpio-controller;
-		#gpio-cells = <2>;
-
-		reg = <0>;
-		spi-max-frequency = <1000000>;
-		spi-cpol;
-	};
-};
-
-&uart3 {
-	status = "okay";
-	interrupts-extended = <&crossbar_mpu GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH
-			       &dra7_pmx_core 0x248>;
-};
-
-&rtc {
-	status = "okay";
-	ext-clk-src;
-};
-
-&mac {
-	status = "okay";
-	dual_emac;
-};
-
-&cpsw_emac0 {
-	phy-handle = <&ethphy0>;
-	phy-mode = "rgmii";
-	dual_emac_res_vlan = <1>;
-};
-
-&cpsw_emac1 {
-	phy-handle = <&ethphy1>;
-	phy-mode = "rgmii";
-	dual_emac_res_vlan = <2>;
-};
-
-&davinci_mdio {
-	ethphy0: ethernet-phy@0 {
-		reg = <0>;
-	};
-
-	ethphy1: ethernet-phy@1 {
-		reg = <1>;
-	};
-};
-
-&usb2_phy1 {
-	phy-supply = <&ldousb_reg>;
-};
-
-&usb2_phy2 {
-	phy-supply = <&ldousb_reg>;
-};
-
-&usb1 {
-	dr_mode = "host";
-};
-
-&usb2 {
-	dr_mode = "peripheral";
-};
-
-&mmc1 {
-	status = "okay";
-	vmmc-supply = <&v3_3d>;
-	vqmmc-supply = <&ldo1_reg>;
-	bus-width = <4>;
-	cd-gpios = <&gpio6 27 GPIO_ACTIVE_LOW>; /* gpio 219 */
-	no-1-8-v;
-};
-
-&mmc2 {
-	status = "okay";
-	vmmc-supply = <&v3_3d>;
-	bus-width = <8>;
-	ti,non-removable;
-	max-frequency = <96000000>;
-	no-1-8-v;
-	/delete-property/ mmc-hs200-1_8v;
-};
-
-&dcan1 {
-	status = "okay";
-	pinctrl-names = "default", "sleep", "active";
-	pinctrl-0 = <&dcan1_pins_sleep>;
-	pinctrl-1 = <&dcan1_pins_sleep>;
-	pinctrl-2 = <&dcan1_pins_default>;
-};
-
-&qspi {
-	status = "okay";
-
-	spi-max-frequency = <76800000>;
-	flash@0 {
-		compatible = "s25fl256s1", "jedec,spi-nor";
-		spi-max-frequency = <76800000>;
-		reg = <0>;
-		spi-tx-bus-width = <1>;
-		spi-rx-bus-width = <4>;
-		#address-cells = <1>;
-		#size-cells = <1>;
-
-		/* MTD partition table.
-		 * The ROM checks the first four physical blocks
-		 * for a valid file to boot and the flash here is
-		 * 64KiB block size.
-		 */
-		partition@0 {
-			label = "QSPI.SPL";
-			reg = <0x00000000 0x00040000>;
-		};
-		partition@1 {
-			label = "QSPI.u-boot";
-			reg = <0x00040000 0x00100000>;
-		};
-		partition@2 {
-			label = "QSPI.u-boot-spl-os";
-			reg = <0x00140000 0x00080000>;
-		};
-		partition@3 {
-			label = "QSPI.u-boot-env";
-			reg = <0x001c0000 0x00010000>;
-		};
-		partition@4 {
-			label = "QSPI.u-boot-env.backup1";
-			reg = <0x001d0000 0x0010000>;
-		};
-		partition@5 {
-			label = "QSPI.kernel";
-			reg = <0x001e0000 0x0800000>;
-		};
-		partition@6 {
-			label = "QSPI.file-system";
-			reg = <0x009e0000 0x01620000>;
-		};
-	};
-};
diff --git a/arch/arm/dts/am57xx-industrial-grade.dtsi b/arch/arm/dts/am57xx-industrial-grade.dtsi
deleted file mode 100644
index 422f953fc8d8..000000000000
--- a/arch/arm/dts/am57xx-industrial-grade.dtsi
+++ /dev/null
@@ -1,24 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-&cpu_alert0 {
-	temperature = <90000>; /* milliCelsius */
-};
-
-&cpu_crit {
-	temperature = <105000>; /* milliCelsius */
-};
-
-&gpu_crit {
-	temperature = <105000>; /* milliCelsius */
-};
-
-&core_crit {
-	temperature = <105000>; /* milliCelsius */
-};
-
-&dspeve_crit {
-	temperature = <105000>; /* milliCelsius */
-};
-
-&iva_crit {
-	temperature = <105000>; /* milliCelsius */
-};

-- 
2.43.0

