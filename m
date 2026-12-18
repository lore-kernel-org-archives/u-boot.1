Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DE5606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s+tm6Iuo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7B1B824D4;
	Fri, 18 Dec 2026 14:20:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nB8RweDVNp_F; Fri, 18 Dec 2026 14:20:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6836782435
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797603600;
	b=Vh4ZA1ryupIVUp/0VL3G//9QzizRsLwH9rp2Y4QgOWTW5H/dt74MdbuZprXq1nKJybqG
	 20K+Mr2VmYG5Ok4kuGgdzBicYQDBdw7nVKUqcHLhyVxZ+bIXD/zPVp+w/8wClxd8WOT/F
	 Yjo+dbp+ZalaLsqoL10DIPiDW3CDHelnur9HwTrkEF9wwckE8ApKgwOG51tDlNcFsJf4M
	 h6XJu5TQ6NNV7xDooDrfj84AJHsUfgpp2LPokso6B8Vg8JvArypZg3x5TYYNWrf+RlhY1
	 6JhrkuZ4OegdCbgRF77nHcgCMr+flJ40kaVV8i4uzknAFziyDfKJVg98BndDJi1/+YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797603600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uYsXzZUtTkrSKvJ805UWV0VfCOAkl345/KW5BukJN9g=;
	b=XFjy3ztSnC7vtHLyZizMk1XfBDfqGWrndzsLer6g+zukc/+rpeHhMv1GchGFpDOULXBc
	 XGrXsn4pml87Og7CCJm4fTKJEe8Zvvmvncz6y0ybx3U0JRCkbQ9xPMj0TNJYUsFNM2n0B
	 eyvZKzayzQA/XRwFDbZzvXgMW3fHKUU1mLYziSj7xhbaT7GVtUv9j6yQkBcZ1xuAi0GJ6
	 Ib4voTbOLMqk9lfo5Gf+XowQTW3nemmBCk7VlTVWaJGxbghd7F6msni/L+t1nDQ0rxriG
	 eP5lWo8ucKBgTGX38R736WEASW914oaK421jsV+wKZ+ckmGHGASdeDF7kWSucZ3ozDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797603600;
	bh=uYsXzZUtTkrSKvJ805UWV0VfCOAkl345/KW5BukJN9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s+tm6IuopwpOfyLOcp0upbvM8aVovXS7Ak2ekEq7g5/2dXgKQ/SobBdS1WD6ih9ky
	 lgnelAcCKmvSVViOBLkI5Ko8DZGepAdq3JYYGyAi+iJnlrTp3fypt89BMxuyG+qyag
	 zNwnxNLPYUDeCLD9DCTPB/hBgCiAAP/MXHPR/UL5GFah+BxZdP1VedfZX/b4RtF5nF
	 6vKVePl0/RUWSECedmkyT2LlADOcBwM6PZQOocsQGFfgz2SfsxHBcQNtcUW0VARxqH
	 vlryyidtIOIiIla+8+bHFvjTdPI4NLZNQQFnYmdPEHe0zH6kh1YCMH//4Kv09BHhH+
	 pGdhAqlHWAr7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6836782435;
	Fri, 18 Dec 2026 14:20:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 406561A6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 327E8402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c6AED4suDaEm for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:56:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6AD5440128
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=46.4.11.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=46.4.11.11;
 helo=nbd.name; envelope-from=john@phrozen.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=phrozen.org
Received: from nbd.name (nbd.name [46.4.11.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6AD5440128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:45 +0000 (UTC)
Received: from [2a04:4540:1403:8cfc:d688:c316:b1ca:69e2] (helo=bertha10..)
 by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <john@phrozen.org>) id 1xeY1K-00ASNf-1V;
 Fri, 18 Dec 2026 14:29:14 +0100
From: John Crispin <john@phrozen.org>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vignesh R <vigneshr@ti.com>
Cc: Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>, Yixun Lan <dlan@kernel.org>,
 Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: [PATCH 12/16] arm: dts: add the DSP Group DVF99
Date: Fri, 18 Dec 2026 14:28:55 +0100
Message-Id: <20261218132859.1113365-13-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218132859.1113365-1-john@phrozen.org>
References: <20261218132859.1113365-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 14:19:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a device tree include file for the DVF99 with the blocks that
U-Boot has drivers for: the clock management unit, the system
configuration block, the pin controller, the QSPI controller, the
SP804 timer and the two UARTs.

No device tree exists for this SoC, so the file is local to U-Boot.

Signed-off-by: John Crispin <john@phrozen.org>
---
 arch/arm/dts/dvf99.dtsi | 86 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 arch/arm/dts/dvf99.dtsi

diff --git a/arch/arm/dts/dvf99.dtsi b/arch/arm/dts/dvf99.dtsi
new file mode 100644
index 00000000000..268e8783658
--- /dev/null
+++ b/arch/arm/dts/dvf99.dtsi
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <dt-bindings/clock/dspg,dvf99-cmu.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/reset/dspg,dvf99-cmu.h>
+
+/ {
+	#address-cells = <1>;
+	#size-cells = <1>;
+	compatible = "dspg,dvf99";
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,arm926ej-s";
+			reg = <0>;
+		};
+	};
+
+	soc {
+		compatible = "simple-bus";
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		pinctrl: pinctrl@5000000 {
+			compatible = "dspg,dvf99-pinctrl";
+			reg = <0x05000000 0x2b0>;
+			dspg,syscfg = <&syscfg>;
+			gpio-controller;
+			#gpio-cells = <2>;
+		};
+
+		syscfg: syscon@5200000 {
+			compatible = "dspg,dvf99-syscfg", "syscon";
+			reg = <0x05200000 0x300>;
+		};
+
+		cmu: clock-controller@5300000 {
+			compatible = "dspg,dvf99-cmu";
+			reg = <0x05300000 0x100>;
+			#clock-cells = <1>;
+			#reset-cells = <1>;
+		};
+
+		qspi: spi@5500000 {
+			compatible = "dspg,dvf99-qspi";
+			reg = <0x05500000 0x800>, <0x80000000 0x10000000>,
+			      <0xa0000000 0x10000000>;
+			reg-names = "qspi", "cs0", "cs1";
+			clocks = <&cmu DVF99_CLK_QSPI>;
+			resets = <&cmu DVF99_RST_QSPI>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
+		timer: timer@5800000 {
+			compatible = "dspg,dvf99-timer", "arm,sp804";
+			reg = <0x05800000 0x40>;
+			clocks = <&cmu DVF99_CLK_TIMER1>, <&cmu DVF99_CLK_TIMER2>,
+				 <&cmu DVF99_CLK_AHB>;
+			clock-names = "timer1", "timer2", "apb_pclk";
+		};
+
+		uart1: serial@5a00000 {
+			compatible = "dspg,dvf99-uart";
+			reg = <0x05a00000 0x200>;
+			clocks = <&cmu DVF99_CLK_UART1>;
+			status = "disabled";
+		};
+
+		uart2: serial@5b00000 {
+			compatible = "dspg,dvf99-uart";
+			reg = <0x05b00000 0x200>;
+			clocks = <&cmu DVF99_CLK_UART2>;
+			status = "disabled";
+		};
+	};
+};
-- 
2.34.1

