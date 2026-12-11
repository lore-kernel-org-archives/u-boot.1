Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41D7606A32E
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H5W3W7u/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=La+YlEZL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8862F60B78;
	Fri, 11 Dec 2026 16:54:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DU-wRHgj0J8J; Fri, 11 Dec 2026 16:54:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D29460B1F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008043;
	b=PYfpZF7ozvOB9dRZ6cxs0ns/oHXwEy+7/HeeL2dkcxHe5fwTLU0ZfivbO8iw9eSoc0Qi
	 6aJFTb3LlIFu0tNjECGQQa0vHvxPUuyxqSql+J1vTg5Swvwbav8ZfTmZdsJZMFf3zJzHH
	 pHUQo7Rxsht/HYnxLPKUA+bR7S16V4qA2Mrfz4XjqtPQgQevgIJXdbcQNgajJUU+1a1iB
	 FxQk8x3KmPlFOrUyztD2nR3Tyfnp3T0ifrA+Mms2BNo772Lu0Dwbad1HhYD8ryRtHg2lL
	 PznYgVv/g1abzXygFMmXxFPl3yy2VWuFf2HTAGV8SiyOtsI3I7GhcGuyH66kUXeyfrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hTThfIRxZUbMzg7QEnIT4QWyZvYiVdy2NCcsjpA6xvs=;
	b=RuWprqiIrX5MLuMXlPqDZccjimdFYU5rf7cN7HwO4VjkGBIF828UpCbzyHIHOwbB2eDa
	 /TTTW2U9ZIwApOOAK79g/5B9vWZh9n6uWuLP8QvG73a2WPAO7CMduaR5ad/Xa4ShXqXju
	 ouGDZQY24lWmloflF/ombXdyWhKyC7iscdirHH9S0gdHqtz7V91qx7te60qSHqYqjQpEM
	 ttacQPleDb5zOnwe9daI6+n7/e3RUankDCkIDkoXW2C5lQOQrF5QsqbX7hRtE7qZ7Pu7q
	 KHA6yioba+Zhc+QT/IQ99/ziVwP8DHpOM1K5I0uX2BcgXdpU4GezXJBXTWk1aXqyuNw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008043;
	bh=hTThfIRxZUbMzg7QEnIT4QWyZvYiVdy2NCcsjpA6xvs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H5W3W7u/RixOFixkuouSs2FlJeVRQA9b5gkKFDRhnWQ19T0jBO0bwj1iQkVc+thE7
	 cC94E5OWXLQvqeBApzVfuZ9X0Sg6BcazgJWnIL+YNQxeQ2A4+SC1Ct55UTmYAtbl5y
	 hIKlW27RuNGqHa1aFKe66rDV/zYLFgBPzlzSwu2xyaO0cNV8w6RZUMEk3M2/yF9W8D
	 78IfGQlXCw7fWRMFMjBlJ+ozmZ2fhLvdHxYlFAYXKXkuYLIaZKijTgGQZ3q2BBq5aM
	 9sKm3jTZ/5qyq+TJpRSJxlY0d+NB4PvpNP+rjyQ+MI8GBFwRmbveKRFUf6pov+qy+u
	 sWeJid7GQDnTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D29460B1F;
	Fri, 11 Dec 2026 16:54:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 080C5762
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EC901812F5
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jnL_lzwn0xIx for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 16294812CA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=La+YlEZL
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 16294812CA
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:56 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-71b47eede22so688913eaf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008036; x=1797612836;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hTThfIRxZUbMzg7QEnIT4QWyZvYiVdy2NCcsjpA6xvs=;
 b=La+YlEZLYSQPNuHRKZFNywBqMEqKwINzppWKPr1tDfXSMqtFghJKnCz3G/1Fc6uhjl
 +OjJcWUJb6RRbR85a9oJci9rTdxnR8P1qCyy1zmhtPBS8K24I0NXEpu4EaqU+mrwOuj+
 nsIIOo2J+ON6LFXTxrKyc2js/rUtSD3wBxVYenjCVVk9Cjdg25CAs86rJcjdzD+IdXOv
 K1jXlXumGCoQeRLOyfh4gJ9l7/dFF+YObe/YNNWZHrJ3mvEwuCLO8QXG4e2UMJ578TqU
 0TXLIx4Yb4ZCjY+cJR4HaTgUSU1jlQlez6zwce4KGbjpQkJR5HKoIX9iyWvr8LpT1Rt8
 DYYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008036; x=1797612836;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hTThfIRxZUbMzg7QEnIT4QWyZvYiVdy2NCcsjpA6xvs=;
 b=tCcd7IzJEmPnc3cK4h0y6k1FVjxZ4WSJzMGa6cI4hGGwehJ5uO73g665VVhyaSSOZk
 Iqz/OAr5Txgrm1wcflBhYjtqXfWX5LwfB5sMbXpeg5e8UyzytXlCf3+epG8U8QdueCge
 qeclJa0CWVK9ilBe7oxtCWlvVkIBEcaniB3odLselyiDro7CQobpqIy4lK1k4peJp20U
 CNi3lj1K1LaIy8gmFXURmaw4N764710tg+H/YcX7iLdRuoWEU7OdhderAXdz3URWI7wP
 unKbowzZ5qdMtQPQzrgLY/JHAlpTjnz2Tt12C/2YWjT7QeXKUc5vgwX5IRRNgexiC/+d
 PlXg==
X-Gm-Message-State: APuU4Z8h/QSAPV0VP3o8MR505cv2uR9ADn/Z2cA/E9InWnqaLVP88BGE
 yfK34quwnN4MznmLPBCaB2EzLZCFkNG5x21BQrQh/a/7TtKEn4rsudud81TQIE5MtSI=
X-Gm-Gg: AZFdTZe9qqb7aWcZf1CK5zBtLW7kPlo1uuPa00em5phfxzViM0h0fQKwNHpkgdk5avt
 ubilCRJ6usbij4tG30GjuSk3Ssxej7g/kJ0p28XNtI6YoSWVFUOPWzTR7sx1VsF1tIThNcdAJby
 JTycjcoQpAVqonAbxWmA0rQyWXyhzBXu6l5PgRXZr3FIiIKJw1KOWje8xeeFYiHFDIjsS+g+NeK
 jDX7ZrHMSbXI0Fw7E4f8HyoMNQAHrH22qCKo3yyqCJM4sJ59LuX+GLChVRSHXXDROY/vtPp5Fyg
 iHyu2YBataReB4VvgUoKGf9eILD4whNM1qbUNA1mXWWVjriaFc9mMz3xnu3d+laXAcDZushMsDw
 TjWWDmhCAo+3yRaR8zUW5jEkPLKic6pq5pM8OvzFciMzHd482CsZZ0dxj8aNfnPD/S42jT3tu5+
 lyxv2bomflCcj0Soktd/IaJ4eA3C6xYSKVBQmW/FQgsqqSZCIT2QeodA9TWK2U2hoDB2xvs6Jh4
 cHWLtjvSYi1azBWtH/YPBUOzsyr05hvOkTWKccMzxN+hjLfXf2s0wTE/iNhGvm169bKhTthXlKJ
 nsHRKeThMd563GSHr+NYpvn2+w7X8kw3Y3msXkbV19O9CznsEEiMACk=
X-Received: by 2002:a4a:ee0b:0:b0:717:da:ba31 with SMTP id
 006d021491bc7-71c4cfac1e0mr2209033eaf.78.1797008035500; 
 Fri, 11 Dec 2026 08:53:55 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:54 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 11 Dec 2026 10:51:56 -0600
Subject: [PATCH 6/8] arm: dts: mediatek: drop the mediatek,hwver nodes from
 MT798x
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mt7988-bpi-r4-v1-6-92c9dd8019d9@baylibre.com>
References: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
In-Reply-To: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4277; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=s1SCB0/oA4X1wjlMDHsu7t2yOjQQzhN/k1dK/t2vXRI=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHCqLBaceuH8d8vYSop67BgydIhJ2lz+sCr1ed
 JmUXzPDQFiJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqixYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AxAIH/A3GxJl5r3rEhCp+70l9W+rKLhOeJYf5D212NqB
 8OJk0Q7dBn2fhosCV/qKoJkYxS3q4cDKTfNT7WMA33M5tjo/kZqDTWL47J9SAE7FJrU/rBIbvkw
 EXPlQEAdAS9Gjx389uMVSKM9Dfb1TVHvnScdfI008eNckhwsvEptsv8vLRw/tQIUF1H3OS02Tsh
 lb+VaDS8vcSwALuxyVVK0bfs5X3kdj9p4Rn0COWvtRWtAzrSXbUn85cjvl4xvXykLhvCs6gS63p
 IiZdGRk/Hi2kuj01d77ZyvFymbjzAVUmQXI8RouiFuHKcw9uKQTvpUd/3mS7ABpr5Jwc4NYEMa1
 E9lY=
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove the hwver syscon nodes and the mediatek,hwver properties of the
CPU nodes from the MT7981, MT7986, MT7987 and MT7988 devicetrees.

The MediaTek CPU driver now reads the chip ID register directly, so
nothing uses them anymore. The property has no upstream binding.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 arch/arm/dts/mt7981.dtsi         |  7 -------
 arch/arm/dts/mt7986.dtsi         |  9 ---------
 arch/arm/dts/mt7987.dtsi         |  5 -----
 arch/arm/dts/mt7987a-u-boot.dtsi | 18 ------------------
 arch/arm/dts/mt7988.dtsi         |  9 ---------
 5 files changed, 48 deletions(-)

diff --git a/arch/arm/dts/mt7981.dtsi b/arch/arm/dts/mt7981.dtsi
index 675b14a0b7e..59d9d888db6 100644
--- a/arch/arm/dts/mt7981.dtsi
+++ b/arch/arm/dts/mt7981.dtsi
@@ -23,13 +23,11 @@
 			device_type = "cpu";
 			compatible = "arm,cortex-a53";
 			reg = <0x0>;
-			mediatek,hwver = <&hwver>;
 		};
 		cpu1: cpu@1 {
 			device_type = "cpu";
 			compatible = "arm,cortex-a53";
 			reg = <0x1>;
-			mediatek,hwver = <&hwver>;
 		};
 	};
 
@@ -40,11 +38,6 @@
 		bootph-all;
 	};
 
-	hwver: hwver {
-		compatible = "mediatek,hwver", "syscon";
-		reg = <0x8000000 0x1000>;
-	};
-
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupt-parent = <&gic>;
diff --git a/arch/arm/dts/mt7986.dtsi b/arch/arm/dts/mt7986.dtsi
index 5b62d8917ac..39e7abc7171 100644
--- a/arch/arm/dts/mt7986.dtsi
+++ b/arch/arm/dts/mt7986.dtsi
@@ -28,25 +28,21 @@
 			device_type = "cpu";
 			compatible = "arm,cortex-a53";
 			reg = <0x0>;
-			mediatek,hwver = <&hwver>;
 		};
 		cpu1: cpu@1 {
 			device_type = "cpu";
 			compatible = "arm,cortex-a53";
 			reg = <0x1>;
-			mediatek,hwver = <&hwver>;
 		};
 		cpu2: cpu@2 {
 			device_type = "cpu";
 			compatible = "arm,cortex-a53";
 			reg = <0x2>;
-			mediatek,hwver = <&hwver>;
 		};
 		cpu3: cpu@3 {
 			device_type = "cpu";
 			compatible = "arm,cortex-a53";
 			reg = <0x3>;
-			mediatek,hwver = <&hwver>;
 		};
 	};
 
@@ -58,11 +54,6 @@
 		bootph-all;
 	};
 
-	hwver: hwver {
-		compatible = "mediatek,hwver", "syscon";
-		reg = <0x8000000 0x1000>;
-	};
-
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupt-parent = <&gic>;
diff --git a/arch/arm/dts/mt7987.dtsi b/arch/arm/dts/mt7987.dtsi
index 4c1d597499c..d7ae46c4a37 100644
--- a/arch/arm/dts/mt7987.dtsi
+++ b/arch/arm/dts/mt7987.dtsi
@@ -317,11 +317,6 @@
 		compatible = "simple-bus";
 		ranges;
 
-		hwver: hwver@8000000 {
-			compatible = "mediatek,hwver", "syscon";
-			reg = <0 0x8000000 0 0x1000>;
-		};
-
 		gic: interrupt-controller@c000000 {
 			compatible = "arm,gic-v3";
 			#interrupt-cells = <3>;
diff --git a/arch/arm/dts/mt7987a-u-boot.dtsi b/arch/arm/dts/mt7987a-u-boot.dtsi
index a1cb42a9675..3a4a7c71d20 100644
--- a/arch/arm/dts/mt7987a-u-boot.dtsi
+++ b/arch/arm/dts/mt7987a-u-boot.dtsi
@@ -7,24 +7,6 @@
 #include "mt7987-pinctrl-u-boot.dtsi"
 
 / {
-	cpus {
-		cpu@0 {
-			mediatek,hwver = <&hwver>;
-		};
-
-		cpu@1 {
-			mediatek,hwver = <&hwver>;
-		};
-
-		cpu@2 {
-			mediatek,hwver = <&hwver>;
-		};
-
-		cpu@3 {
-			mediatek,hwver = <&hwver>;
-		};
-	};
-
 	reserved-memory {
 		/delete-node/ wmcpu-reserved@50000000;
 	};
diff --git a/arch/arm/dts/mt7988.dtsi b/arch/arm/dts/mt7988.dtsi
index 0f7a85230d4..4fc74b92700 100644
--- a/arch/arm/dts/mt7988.dtsi
+++ b/arch/arm/dts/mt7988.dtsi
@@ -26,28 +26,24 @@
 			device_type = "cpu";
 			compatible = "arm,cortex-a73";
 			reg = <0x0>;
-			mediatek,hwver = <&hwver>;
 		};
 
 		cpu1: cpu@1 {
 			device_type = "cpu";
 			compatible = "arm,cortex-a73";
 			reg = <0x1>;
-			mediatek,hwver = <&hwver>;
 		};
 
 		cpu2: cpu@2 {
 			device_type = "cpu";
 			compatible = "arm,cortex-a73";
 			reg = <0x2>;
-			mediatek,hwver = <&hwver>;
 		};
 
 		cpu3: cpu@3 {
 			device_type = "cpu";
 			compatible = "arm,cortex-a73";
 			reg = <0x3>;
-			mediatek,hwver = <&hwver>;
 		};
 	};
 
@@ -63,11 +59,6 @@
 		#clock-cells = <0>;
 	};
 
-	hwver: hwver {
-		compatible = "mediatek,hwver", "syscon";
-		reg = <0 0x8000000 0 0x1000>;
-	};
-
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupt-parent = <&gic>;

-- 
2.53.0

