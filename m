Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8764606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OKRynjli;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jGFSIoHs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA14686620;
	Thu,  3 Dec 2026 23:55:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QBGgVgS3YOmK; Thu,  3 Dec 2026 23:55:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0D4F86633
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796342104;
	b=Gp5O39iD3fOOivFZHw3x5WG/JQGP1Rp0XQsaSJtuMqQT+ju0jSOqCUecMILNRVwHWDvG
	 GxulrA3IZkjo0gZrRMJ2UA+Ph4gV4UCEN2oyb2Ck1icyVzmVwRjEm/Q3D+69hwh3tSUMz
	 QZPtKYCImKji8RdLT/61I9XeOOPm/lhjCW4Y7SExe2idbhK0pJt35MDVo+gcR26Ucra/7
	 PbstYhqEkCVPg1aAb7u71QOV1kkchvUwx4bn5SJssfNRwf+tU0bdFavQvAdkkItxL6iBr
	 IEgSQXhwdnUDxn9kcPQ+DsCX5tb24UZsBu2RgYkU21N4iuPr+rUCQF2stOWgtXDeSQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796342104;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UXItSTqWLNwPpG3AlxgvDdodcYvWtPyEz+RfhKiz0dI=;
	b=WjBJhkHwex6rHj+vOsQsVk3Ecmy3n7TRXmG2bWAGXtfRA9n6Gb4GQfni285k10bIhHWh
	 veYdbIktaaZknpH305/2Wmarc/rNcZK/m/8ToPuqhuHSkclRCxvxitdps7kJA4/BnEsD7
	 iZ5YQHOJTFAxApPM9OUeHNQmr4qwEC1Mhopb/q/+MwaqPf8mIJfe+Vmlxj6NmxIzqGJ/r
	 NRh1azYn6ASLM2F6+1bLNEOWe7pnKPBXUk3U8aMhmjgNo1jriI/2vcgaU+xKDyiMba4nE
	 4rlps+uxkaxS7yk3bKud2QZTG5W97xc0MWRuRR1QH6htkjK2GULikmNxwCrMEwVn8zg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796342104;
	bh=UXItSTqWLNwPpG3AlxgvDdodcYvWtPyEz+RfhKiz0dI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OKRynjliVWDy1EzLvtnqQ8J2nPF2WytOg2k8V/LzFw4VhC5arLmiGbERRekNLsU9O
	 kk12OUsFZuYBdFrvIczx413CvoDBzSXpYhlWieYG3/D6pOtFlj3s+X2sMOk++zUkUQ
	 D2zAuOGACvI5mx1oRO5TCXCLPbB5t0HDGTY+qCkhqe+TFrMLEV8mf1RGP26S8KXOrz
	 8t5dnmuIFUvAU1dAEuG/LZJGPqmhVtn3BKgwLvGPpm4xM1xJj+j13dkmBnYf7Ve5AW
	 WR93cTP57VXXK4KlEH2slamAfToIsWWyScKKlYfPlOvXUmI65xSX/nMHbcpu6kpfX5
	 4CyNBRt5Ssz3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0D4F86633;
	Thu,  3 Dec 2026 23:55:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 56D4236A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 54AE3405B3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vKYhK2bIg6V9 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:55:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C41140639
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=jGFSIoHs
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C41140639
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:01 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-862df509d48so286001a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796342101; x=1796946901;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UXItSTqWLNwPpG3AlxgvDdodcYvWtPyEz+RfhKiz0dI=;
 b=jGFSIoHsCVjujv8m6jZlwrfhZGZUIjSM2C6T53LSLMDTG0h6ZKMmxnU6kWccdHdPf3
 BjltOV6hHIVF1han+sGKYCQNwYkf3GilABLp/5pEWy/KUO/Ogvnz+fcacFDzKDm4NO/r
 R9Vu7DJVLks7yeGB8BOD76Nxf0G2FxA2s3tRWOqfTXmC9zZfhuWVC/Mablxv+0kZtGJY
 Yzlz0HM76Zl40J8pt57xoeOSJHGU4g1ODLzYEf0yIF/v2HPHJ/4Z6ZLUAvykZ6R1Jlcg
 S6AFKlejOBDYm8CtV8R9GZhjfaozAgNTz4N09LVnOo31Yf1tNXGcP4H0Y17CWxVYF8Ah
 t8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796342101; x=1796946901;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UXItSTqWLNwPpG3AlxgvDdodcYvWtPyEz+RfhKiz0dI=;
 b=bKnjzOLrSfCja55YxYQ+MRFDcIW+BlE1Vl/8RxJ/uARBi8WtyGvi+NO8+CJngDIPSb
 Lgm1NFthog8aEmEIxFtb7ER1YohhGTDBZIz95Tql8DED6qszFnGMNvS3ESPNYDf7Hrrx
 ZNVxHyJ3Kbpmp4bLmesjnq/i/m7+wIdY+xHo55V02c2YPeHtg/bzGxmhOfHC45btqsH4
 KJwhAokcOX0i4sjiN1mRrW7wd93hRmTCw4gGCY5/eNdwURti4j2XwJyTTy6mVUh4pRJt
 VrisaLVsjH2NK0+LUZTYomyWs2AuQsxLmatvvDlm13V0WFeomTQ9O/PdQQnDHEo4wSyr
 cvGw==
X-Gm-Message-State: APuU4Z8eYQ7t45vg5AkTpbexH0iHt/QSzCX0KjWf45G0u065Qmg/ynvj
 bsZZjTmBBc8cY1JEjdGjeVz/hYbqD2qN12H6xL7vTIpfV+uaVIw3RXHDt6JKSQa8tSU=
X-Gm-Gg: AZFdTZdbR/Yjhl1QxvbbSlbP2abVx849sALcFDxpgYKmONFuhA1dWfgSOUZTSQNpfGo
 dE1XSZCfXRaMXoPZiVSpCMGAAnFd5g3e+/mwRDXw4swTkJZnkR3tZWEzKh3YE/xvl2Pe2rcgyRA
 5ER0qgXluK+i+ZRlNv3Y5EII0PBTfGYj8V/l5gZxmBqYhJ4bZbAqtcqL2MMiUeKnkycXwk0T9Ja
 uUOEViy1z+pRLXofxy0R5Af5SclPXYVE8+UVrMeCFkuFgHGBZsdSHVCZLbqeyQLsdM+um/I2vHw
 C04blZKHlKrlvr0vjldmXS6Cy9LeBKlbUylbhTf6Wdm0RRvoupHfsO24W8TE9KRPeGazFliaFTq
 CdL5AuZnkXNmubgBTfaSGOpXaiTP1OvLEQDxBRGLPbNznwOnkqAxgd3wstHTskvnK4v/4ptUxiC
 dC9taINP/YaBJ0UMXv6Fw7TsbQD66fytAz0QhJ8i9u50GupgpX0Nx5TTUZVhnbxeOR2M9EVceha
 /rRRFIR+Y6R7VCk/1uYXAzHDjTGL/k+BDYZExC/tTFKllAWSyKz+0knjae8LEmHwBFH1OY14Mqp
 psCuAtlqd0vm2U4rgC9KA7O5tckhWcZwHUA=
X-Received: by 2002:a05:6830:650f:b0:85c:e511:ee04 with SMTP id
 46e09a7af769-863ec13ddf4mr2743829a34.16.1796342101099; 
 Thu, 03 Dec 2026 15:55:01 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f81fbe50sm467104a34.12.2026.12.03.15.54.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:55:00 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:54:24 -0600
Subject: [PATCH 1/5] arm: dts: mediatek: mt8189: describe USB0 as a
 dual-role controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-720-spl-da-v1-1-f67db2e1ef11@baylibre.com>
References: <20261203-mtk-genio-720-spl-da-v1-0-f67db2e1ef11@baylibre.com>
In-Reply-To: <20261203-mtk-genio-720-spl-da-v1-0-f67db2e1ef11@baylibre.com>
To: Macpaul Lin <macpaul.lin@mediatek.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4393; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=OUHiWOGXDH9rNjWZyjgUSynOofGFDQBBTuu9DsxgCis=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEgE5wA6FjrJSLCwPbJ4I5TtgSNELlYJwhnZFz
 lJoAW8OAQiJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxIBORYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AX0AIAJV878uBJuUjp5j0Flo7NJCGJ+H1CGTR6GXc9Pl
 uUG95sEHy24cuabr69S6WwASZTc1C+5LmY4k75G6PVwpktvL9FsoNOzuhppE8kMvYJiLg9bgJyP
 dZZI4anxfiszuBWB0cXnvG6aBJ1TCG9VZWrhnjPtFGv1b+HAzVDJ2uBzlVSoTN8hdi3HutXxD/I
 QsauVsOGRYTeArnncoJ7mms3j+SwoKeYBJu3SdsKKOTgtK8hOZXns9tQXdllYahvHha/TvuB1r2
 qV22C9NMu4ML9f3VAaqrRY/gfASiKKSAXfaxFdXMiVN/Z7RHWKyrv3kdQWKG7hepDX5BYrv52yl
 /DZs=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the first USB controller as an MTU3 dual-role controller with
its xHCI host as a child node, instead of as a host-only xHCI
controller. Enable the MTU3 glue driver on MT8189 and keep the Genio
520 and 720 EVKs in host mode on that port.

The port is also the one the BootROM uses for USB download, so a U-Boot
download agent has to run it in device mode, which the xHCI-only
description cannot express. The layout follows MT8188: the device MAC
and the IPPC registers belong to the MTU3 node and the xHCI MAC sits
below it at the start of the controller's register range.

The mediatek,mt8189-mtu3 compatible and wakeup glue version 110 follow
the Linux binding patch "dt-bindings: usb: mtu3: Add support for MT8189
SoC", which is not merged yet. The boards also mux the VBUS valid pin to
the controller and supply its 3.3 V rail.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 arch/arm/dts/mt8189.dtsi              | 29 ++++++++++++++++++++++-------
 arch/arm/dts/mt8371-genio-common.dtsi | 16 +++++++++++++++-
 configs/mt8189.config                 |  1 +
 3 files changed, 38 insertions(+), 8 deletions(-)

diff --git a/arch/arm/dts/mt8189.dtsi b/arch/arm/dts/mt8189.dtsi
index 9cc764b9738..63961af2dc4 100644
--- a/arch/arm/dts/mt8189.dtsi
+++ b/arch/arm/dts/mt8189.dtsi
@@ -259,16 +259,21 @@
 			status = "disabled";
 		};
 
-		xhci0: usb@11200000 {
-			compatible = "mediatek,mt8189-xhci", "mediatek,mtk-xhci";
-			reg = <0 0x11200000 0 0x1000>,
+		ssusb0: usb@11201000 {
+			compatible = "mediatek,mt8189-mtu3", "mediatek,mtu3";
+			reg = <0 0x11201000 0 0x2e00>,
 			      <0 0x11203e00 0 0x0100>;
 			reg-names = "mac", "ippc";
-			interrupts-extended = <&gic GIC_SPI 385 IRQ_TYPE_LEVEL_HIGH 0>,
+			ranges = <0 0 0 0x11200000 0 0x3f00>;
+			#address-cells = <2>;
+			#size-cells = <2>;
+			interrupts-extended = <&gic GIC_SPI 384 IRQ_TYPE_LEVEL_HIGH 0>,
 					      <&pio 207 IRQ_TYPE_LEVEL_HIGH>;
-			interrupt-names = "host","wakeup";
+			interrupt-names = "device", "wakeup";
 			phys = <&u2port0 PHY_TYPE_USB2>,
 			       <&u3port0 PHY_TYPE_USB3>;
+			assigned-clocks = <&topckgen_clk CLK_TOP_USB_TOP_P0_SEL>;
+			assigned-clock-parents = <&topckgen_clk CLK_TOP_UNIVPLL_D5_D4>;
 			clocks = <&pericfg_ao_clk CLK_PERAO_SSUSB0_SYS>,
 				 <&pericfg_ao_clk CLK_PERAO_SSUSB0_REF>,
 				 <&pericfg_ao_clk CLK_PERAO_SSUSB0_H>,
@@ -277,11 +282,21 @@
 				 <&pericfg_ao_clk CLK_PERAO_SSUSB0_FRMCNT>;
 			clock-names = "sys_ck", "ref_ck", "mcu_ck",
 				      "dma_ck", "xhci_ck", "frmcnt_ck";
-			#address-cells = <1>;
-			#size-cells = <0>;
 			wakeup-source;
 			mediatek,syscon-wakeup = <&pericfg_ao_clk 0x214 110>;
 			status = "disabled";
+
+			xhci0: usb@0 {
+				compatible = "mediatek,mt8189-xhci", "mediatek,mtk-xhci";
+				reg = <0 0 0 0x1000>;
+				reg-names = "mac";
+				interrupts = <GIC_SPI 385 IRQ_TYPE_LEVEL_HIGH 0>;
+				assigned-clocks = <&topckgen_clk CLK_TOP_USB_XHCI_P0_SEL>;
+				assigned-clock-parents = <&topckgen_clk CLK_TOP_UNIVPLL_D5_D4>;
+				clocks = <&pericfg_ao_clk CLK_PERAO_SSUSB0_XHCI>;
+				clock-names = "sys_ck";
+				status = "disabled";
+			};
 		};
 
 		xhci1: usb@11210000 {
diff --git a/arch/arm/dts/mt8371-genio-common.dtsi b/arch/arm/dts/mt8371-genio-common.dtsi
index d24277f9cc7..99a04047c1d 100644
--- a/arch/arm/dts/mt8371-genio-common.dtsi
+++ b/arch/arm/dts/mt8371-genio-common.dtsi
@@ -590,6 +590,12 @@
 		};
 	};
 
+	usb0_default_pins: usb0-default-pins {
+		pins-vbus-valid {
+			pinmux = <PINMUX_GPIO83__FUNC_VBUSVALID>;
+		};
+	};
+
 	eth_default_pins: eth-default-pins {
 		txd-pins {
 			pinmux = <PINMUX_GPIO119__FUNC_GBE_TXD3>,
@@ -665,7 +671,15 @@
 	interrupts-extended = <&pio 194 IRQ_TYPE_LEVEL_HIGH>;
 };
 
-&xhci0{
+&ssusb0 {
+	dr_mode = "host";
+	vusb33-supply = <&mt6359_vusb_ldo_reg>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&usb0_default_pins>;
+	status = "okay";
+};
+
+&xhci0 {
 	vbus-supply = <&usb_p0_vbus>;
 	status = "okay";
 };
diff --git a/configs/mt8189.config b/configs/mt8189.config
index 63fdbad8baa..64c14973756 100644
--- a/configs/mt8189.config
+++ b/configs/mt8189.config
@@ -61,6 +61,7 @@ CONFIG_OPTEE=y
 CONFIG_USB=y
 CONFIG_USB_XHCI_HCD=y
 CONFIG_USB_XHCI_MTK=y
+CONFIG_USB_MTU3=y
 CONFIG_UFS=y
 CONFIG_UFS_MEDIATEK=y
 CONFIG_VIDEO=y

-- 
2.53.0

