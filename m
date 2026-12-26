Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A9F606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 04:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O5e31XrL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vm2mtKiR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C112605F3;
	Sat, 26 Dec 2026 04:38:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7lnNXoZ4a9Bj; Sat, 26 Dec 2026 04:38:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7E710605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798259892;
	b=jEubS1j/+qWIdfHwhl3Ej0XtWCYaeB1WN5QiYTgJ+6Id+FY77KowW/A0aamwPBZBimHP
	 hru5/pllYCHnTnFwUuWCfH6Hly4fgAxM5M2sQ6tI3RGRukGlpQPPpjF8fdsgJwCT9Z5yM
	 OxdxlZkU+wUj9JJ5ERhwfwqxqly0tq+RnWUlty94Xp/F5dDSSqu7y9Zz53p/NkQuNJeFX
	 o+LYrJSznp+AJc+2kDIUe/LBf24rT3WRHht5vQfIdDuEf1Wyba3luFmvWWeHKlfM5gwUz
	 OW3t+TSN7ciIQxgvWfKswkbKeCHJjfrMlZ4Htfw8hVb8Bpxm/yAKtDh6a0IJkgOBhnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798259892;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CxRO2H4OLaW8+e751sI1uVwfdgauyq5EZiRxn5ecHA4=;
	b=oO6l4tatmMqEow0XaAiBZnKJkCDr80ds/wNMULOpm48kaJM+e7FxXUwWpdJ8IPKPaOW9
	 oFo+q2jBEyD2+ZaJnZqt8St8qq4PMeLvilebxsIqhrIHI6h9cIY34SZY4ZXJcBP/h7eHH
	 dpGZFuIM55S0TTI9Rgljveyec9cV8bk09OJ58lF7OiB2AHpURmJxSjpuf95yo82y6TNo/
	 0VbAVy1he60bzzjd0tqOQUKQSJf9iJOfqE97wury/ct9b9E7uov4UkKtiit1kjNW+7yfM
	 kpVrGWHn1D56NIHfWyKM3hVM7Cp/kDL5RzR1tKYRlTMgOHF7YLe3moJmACEQCy53YDw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vm2mtKiR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798259892;
	bh=CxRO2H4OLaW8+e751sI1uVwfdgauyq5EZiRxn5ecHA4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=O5e31XrLOx3wEXmr/JACsAxuWKP4Q7O8pNkENEC6wJO4d5VL9L4xiPp3Wr/JnLG2k
	 vI3E5vWOe3uM4iKieen9f9RwDyz/imFx68Wz3WemUL1ZFuPr91g2DSAC9dIvtm0Uql
	 EwQg3ZuLmIkRbZR2wF9wgFBaZVTX0ge86KD8U66UFybRHOS6BydU4gEnOefKCQcgOC
	 Li6BAT7xy42ezqEizLZy+ZYiH8vLkZOci0KZqNfs1plpJGdZJ2JQcUlYQaoL/csXG0
	 IcePjps+hiB28Cs5vdCgk150oVphgA0qv2xYLP6VUYN2JKlsnCIaE2LKzVKxNMenPU
	 b5YLDjvkbpjPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E710605F8;
	Sat, 26 Dec 2026 04:38:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C34C345
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:38:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 82ADA605F8
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:38:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XdYZeFRRToHa for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 04:38:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 95FDE605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com;
 envelope-from=alan.tseng.cs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=vm2mtKiR
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com
 [IPv6:2607:f8b0:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 95FDE605F3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 04:38:08 +0000 (UTC)
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so1972116b3a.0
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 20:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798259888; x=1798864688;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CxRO2H4OLaW8+e751sI1uVwfdgauyq5EZiRxn5ecHA4=;
 b=vm2mtKiRrPpm09zV68q8wv/npDPySHHcH9XItuWWUJ5DSaoxWdHKWIQJpozsJBbqmR
 HmXyTexUhQZJAW3ZU4z4YpGzkcJB7/M2gt14Ff2B9gCMMzJvLyPHeJVf2Rw/eTzrkm1Q
 obPFBen+GWyNIvOP+CMV3i62tnB2dycaFH3IebcnEJG2Yys4WBOGg4HZLiYEXDkqGm2a
 bcMWHI7ctLTViV0YrBgE57od2MoTwW+cuBXIRSWpNJznFv7dmnEBl3kFTfGeZjYc8klS
 MO4t9ZzAsinKcCo87L66q1vQLMi2ZOUGBkzwwvNcWwVDpWAmWfHhxHqJyP0nVGDYdmOL
 pqeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798259888; x=1798864688;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CxRO2H4OLaW8+e751sI1uVwfdgauyq5EZiRxn5ecHA4=;
 b=FbRTfPHhbzzGvDCgtt2Q2wUKz9/8Mp2y0/J2PB/vTplT69dk/EXxwItqutHOVUM+lY
 8QybSu6b3z2awVS4G2D1i4Q0pDpYslA76jOBcdr/vSXvieNbnKUChPd7BOEEtKSgsiRk
 WdJ1bPljuMazopHygydqfIfMQGfrGMP5Xjfu5oeFEPblSulVsqvYNUS1MevyFWjgaYGX
 vuyFxTouaKVet1Y7IT/E1mR7/8jOjrm38vuzqZagvvNdefsMPOy8zp9mupAL5mBKjaEQ
 BjQwMJlxiO5wRqcT02DUsON+I+W1+l7JkimSaKtcUQCYbrKdpZwUu6dfgs/Gc7iyOty6
 hSXA==
X-Forwarded-Encrypted: i=1;
 AL+hErGvIRBv3qcybyAg20YTmXpYlT5Uf5Hi3adHyABB7dXrVoHM3o+nmIXaZVZ/rbIJ/VjxTe4FqpU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGdeIUlZFTKJayUAahNFkpTNaT3z085b8+gBWZ0hgwwBM16T6sp
 LgjJ0vsx0AFeb7ZAZvw8LLJFtzo2EqqSo8g61KMylbL7bIwg2LzfWwcH
X-Gm-Gg: AZFdTZeTXehl6dAWn/Rb7Fw+nOJxmt4CwnlxDRNB8ay2q2rW3kKTxHaOPGkcJozV0Ia
 cXNDA8HkfxvXiqdlbHCyqKzX0CSwXkbeup/mdb6q/eAFIsh9tr/W/iDNebsQdNbzeHf2YhzlXc8
 zriOEEEMAsq8uS2ZBDfjAFnIhzLiqHts650K1g6/Or615++/h2oetuFo0YMtd8TE4e2+PNiEiha
 b5d4T1JA40N00Nh6h0qis7Nxa+fQD750gs7DMptGHFoo97PiQATJc3rkiWblQkG/Via48OwTkRy
 GtWtLwF+YhU3JsNCxlpLp7UNa1fbUpqweUME/qXZtwiX6cszq57dj8di0LzJqRsLZ5tNoIlZ72S
 I5cFdLqqS+G+Kfbc3sWiDmBwZfSuvp3xlGK5Y3e7fckN7ZXqCm00kyzckg41bBHpMu6lkppfV5H
 OrFUOAEnu0NcNkyqgKRUe0jLfSB12TokKVY0HVd0rqApRxhAzQOFZSrRXZXrmfSjMYJhGZdd/oT
 wDLhMPhnID6LmYgjBeYcIwXb1z1yvWABNS+M1egmP17fatvzQV5+Iy0tZrzC74e8/1Z5FIkVWYI
 2MMVor9jzhzt9ozia6rmtTDyvht4U7ESxcy5YQdov4CPuRlF9YFoxIKjFJrRTSzQWT4fSf5LE3s
 NUXU4BsaZDuxE3rGLGbxeEyoc7KhlHJUQLtaqjz/JSqM8bAjUFPjRkntq2XV2nDE5amTTof8D8a
 5SaID+7s3B4nIXbT5Z1mqGy1bgK1CmyCU=
X-Received: by 2002:a05:6a00:1a94:b0:8f2:2a2e:fb1c with SMTP id
 d2e1a72fcca58-8f274e1da19mr7846174b3a.24.1798259887702; 
 Fri, 25 Dec 2026 20:38:07 -0800 (PST)
Received: from alanhc-14700.tailb22ec2.ts.net
 (180-177-138-120.dynamic.kbronet.com.tw. [180.177.138.120])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246287a43sm15947285b3a.43.2026.12.25.20.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 20:38:07 -0800 (PST)
From: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: Yixun Lan <dlan@kernel.org>,
	Eric Chung <eric.chung@riscstar.com>
Cc: E Shattow <e@freeshell.de>, Tom Rini <trini@konsulko.com>,
 Leo Liang <leo.liang@sifive.com>, Tim Ouyang <tim609@andestech.com>,
 Yao Zi <me@ziyao.cc>, Guodong Xu <guodong.xu@linux.dev>,
 Raymond Mao <raymond.mao@riscstar.com>, u-boot-spacemit@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2] spacemit: k1: add Milk-V Jupiter
Date: Sat, 26 Dec 2026 12:38:02 +0800
Message-ID: <20261226043802.525206-1-alan.tseng.cs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

The SPL already maps the Milk-V Jupiter EEPROM product name
"k1-x_milkv-jupiter" to "spacemit/k1-milkv-jupiter", and the upstream
device tree for the board is in dts/upstream, but the board is not in
CONFIG_OF_LIST. board_fit_config_name_match() therefore finds no
configuration for it and U-Boot proper starts with the default
(Banana Pi BPI-F3) device tree.

Add a u-boot.dtsi for the board and list it in CONFIG_OF_LIST. The
board is close to the BPI-F3: the EEPROM is at 0x50 on i2c2 and the P1
PMIC at 0x41 on i2c8, with the same buck1/buck3/aldo1 rails, so the
dtsi follows k1-bananapi-f3-u-boot.dtsi. Like the MusePi Pro, the
Jupiter has an SPI NOR flash on the QSPI controller, so mark it
bootph-pre-ram as well.

Signed-off-by: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
---
Changes in v2:
- Rebase on next.
- Drop the "vdd_1v8_mmc" regulator-name from aldo1 and update the
  comment, following commit e07305ad2636 ("spacemit: k1: do not force
  the SD I/O rail to 1.8 V in SPL").
- Tested on hardware; v1 was compile-tested only.

v1: https://lore.kernel.org/u-boot/20261012151530.1564771-1-alan.tseng.cs@gmail.com/

E Shattow asked for the bootph-pre-ram nodes to go to Linux first. I
have not sent that series yet. Yixun suggested targeting Jupiter support
at next now, so this v2 still carries the nodes in the u-boot.dtsi, as
the BPI-F3 and MusePi Pro do. Once they are accepted in Linux, they can
be dropped from here.

Tested on a 4 GiB Milk-V Jupiter (K1), with the signed SPL and
u-boot.itb booted from an SD card:

  U-Boot SPL 2027.01-rc5-g6573287b2592 (Dec 26 2026 - 12:22:19 +0800)
  Get board name:k1-x_milkv-jupiter
  vdd_core, value:900000
  vdd_1v8, value:1800000
  DDR firmware: [0xc081f5c0]:0xf0227179, size:0x8d98
  DDR is ready
  Trying to boot from MMC2
  ...
  DRAM:  4 GiB
  => fdt addr ${fdtcontroladdr}; fdt print / model
  Working FDT set to 7ef1cd10
  model = "Milk-V Jupiter (K1)"

Loading the SPL over USB fastboot, and booting from eMMC or SPI NOR,
were not tested.

 arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi | 132 ++++++++++++++++++++
 configs/spacemit_k1_defconfig               |   2 +-
 2 files changed, 133 insertions(+), 1 deletion(-)
 create mode 100644 arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi

diff --git a/arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi b/arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi
new file mode 100644
index 00000000000..69ddf006e59
--- /dev/null
+++ b/arch/riscv/dts/k1-milkv-jupiter-u-boot.dtsi
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0+ OR MIT
+/*
+ * Copyright (C) 2026 RISCstar Ltd.
+ * Copyright (C) 2026 Hung-Chun Tseng <alan.tseng.cs@gmail.com>
+ *
+ * Based on k1-bananapi-f3-u-boot.dtsi.
+ */
+
+#include "binman.dtsi"
+
+/ {
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x00000000 0x00000000 0x80000000>;
+	};
+};
+
+&uart0 {
+	bootph-pre-ram;
+};
+
+&osc_32k {
+	bootph-pre-ram;
+};
+
+&vctcxo_1m {
+	bootph-pre-ram;
+};
+
+&vctcxo_3m {
+	bootph-pre-ram;
+};
+
+&vctcxo_24m {
+	bootph-pre-ram;
+};
+
+&syscon_mpmu {
+	bootph-pre-ram;
+};
+
+&pll {
+	bootph-pre-ram;
+};
+
+&syscon_apmu {
+	bootph-pre-ram;
+};
+
+&syscon_apbc {
+	bootph-pre-ram;
+};
+
+&i2c2 {
+	bootph-pre-ram;
+
+	eeprom@50 {
+		bootph-pre-ram;
+	};
+};
+
+/*
+ * The kernel pmic@41 nodes use the standard regulator-* properties only.
+ * The SPL board code looks up the bucks that DDR training depends on by
+ * `regulator-name`, so carry the U-Boot-specific names (vdd_core /
+ * vdd_1v8) here. aldo1 is the vqmmc-supply of sdhci0 and is needed in
+ * SPL as well.
+ */
+&i2c8 {
+	bootph-pre-ram;
+
+	pmic@41 {
+		bootph-pre-ram;
+
+		regulators {
+			buck1 {
+				regulator-name = "vdd_core";
+				bootph-pre-ram;
+			};
+
+			buck3 {
+				regulator-name = "vdd_1v8";
+				bootph-pre-ram;
+			};
+
+			aldo1 {
+				bootph-pre-ram;
+			};
+		};
+	};
+};
+
+&qspi {
+	bootph-pre-ram;
+
+	flash@0 {
+		bootph-pre-ram;
+	};
+};
+
+&emmc {
+	bootph-pre-ram;
+	max-frequency = <204800000>;
+};
+
+&sdhci0 {
+	bootph-pre-ram;
+	max-frequency = <204800000>;
+};
+
+&binman {
+	u-boot-spl-ddr {
+		type = "section";
+		filename = "u-boot-spl-ddr.bin";
+		pad-byte = <0xff>;
+
+		u-boot-spl {
+		};
+
+		ddr-fw {
+			type = "blob";
+			filename = "ddr_fw.bin";
+			align = <64>;
+		};
+
+		u-boot-any {
+			type = "section";
+			size = <0>;
+			offset = <0>;
+		};
+	};
+};
diff --git a/configs/spacemit_k1_defconfig b/configs/spacemit_k1_defconfig
index d9cb6c8cebc..e7a48ac06b4 100644
--- a/configs/spacemit_k1_defconfig
+++ b/configs/spacemit_k1_defconfig
@@ -66,7 +66,7 @@ CONFIG_CMD_EXT4=y
 CONFIG_CMD_FAT=y
 CONFIG_EFI_PARTITION=y
 CONFIG_OF_UPSTREAM=y
-CONFIG_OF_LIST="spacemit/k1-bananapi-f3 spacemit/k1-musepi-pro"
+CONFIG_OF_LIST="spacemit/k1-bananapi-f3 spacemit/k1-milkv-jupiter spacemit/k1-musepi-pro"
 CONFIG_MULTI_DTB_FIT=y
 CONFIG_ENV_OVERWRITE=y
 CONFIG_SPL_DM_SEQ_ALIAS=y
-- 
2.56.1

