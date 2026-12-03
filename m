Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84ACB606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Gzt+ZJ82;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Sf2/gse6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53F738675D;
	Thu,  3 Dec 2026 17:19:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q0MiVHidnM-j; Thu,  3 Dec 2026 17:19:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BE468672F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318389;
	b=TshPAc4OxNBGIELb/5W9KiHyivM4bVExspWLEEFMoF39m4KC5Fzm8Mv/dCqUuUWOn6aM
	 pclniVQmurJEChmQE6tOgNebw/icr0piOcHUtCdvrc1CfKm3JK2ATVNdgOzW7YvzqM6Ev
	 bqGLWvKZPVFBChbnv4WVCQN69pX4xzmis2zEDbf1Vnei9xPyehagvBLSj/N1dImhUJXT8
	 X1OQLqX2SKvMJx/f35mGwe0UkIWt4o/HV6z695/Sl30KROClUoJk8qqfOWfAdqdokMbsa
	 fCRlGvs/iSSm8hMOvhvBOBqRGT/pD86zyjrvP2+6ig3Kg1vyWJyWdIGJcOAq8ItguAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mLeabquhLypPwGKl0y42DOfxQ184ltG1ldGGGUT4CXo=;
	b=GG1F5pIVBVIy/NWXYHtG/ExetnlZEBeKw3J7YaQfryuPudeF58z6I+2X9+NltXiJ1ThY
	 R8KsEalYrnrJPPYuhGHC3UD9xAG6CILp1/sIB5N6Lq+nUFs/3IA+0mYGUMKlnEl/xBXmW
	 Xg+47RD4lt2EK+0IY3xs1TWsgApzdmCCT05cgYW6ktGfvfEBJFmhArx5vL9bhR9Qn0C6L
	 JUp9TkMC5GVJ8qgIQxp82RM4AxXXouZ5j+sEymHvuhaQcGD8NEGU1nEqZtBhtN3r8fqCV
	 I5ADsqa+6jU6m+vtTxiEvHdyRmbbcIv+v+PWoN7lMGwo+zSZeoGSxzWElGKdmIFy1Ig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318389;
	bh=mLeabquhLypPwGKl0y42DOfxQ184ltG1ldGGGUT4CXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gzt+ZJ829ZBe1PSxlCHt60lapNkCum+QuJjQiSIXk6j1NDmtx7yix4Nd4gYAPICd2
	 GA1IZt6Rw1iTzaQO8RxV1sG+TjD23BRDlIc4UD7IoyChqdjpXec8G20umM0oOrr3VC
	 +fRVrupjFQvZPfa5CXdwMLCpHXJCOtYpu1fi3zlirgdd/yyQZwaI8QqmmwPX+LF2FK
	 CRyso23nT3nuFndsyx/x2A4XwyOshuftP45dwLhXcd0Dj2j+BkInK+tABoHOGMUCjr
	 /eQCfJHlye9qpGK3hCI9XVZ5Ht1rMSMiblRdJU1tnedeAY64jfAqy8iaQqf+qqSbCj
	 PYMITVgMSW7xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BE468672F;
	Thu,  3 Dec 2026 17:19:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C0E363DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B2BA361352
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jWFHkHmBxM9n for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8CBB561330
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Sf2/gse6
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8CBB561330
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:30 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-491971ac844so79945f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318369; x=1796923169;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mLeabquhLypPwGKl0y42DOfxQ184ltG1ldGGGUT4CXo=;
 b=Sf2/gse6sBv3IdmRvC2tFOomnYxkWMyceqXCevveOCGLCSxIsHzLw8apKW9ec3qyjN
 zGlxKmZ7ruJA5US7i9vaGpu4QKhQUbFfod97yNEtxYTWOG5V59AmhTJQBlEAzWxh5ttl
 cULBKU/0PKNmFNFAuyLm7dUgYfE5w7N6pSZaM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318369; x=1796923169;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mLeabquhLypPwGKl0y42DOfxQ184ltG1ldGGGUT4CXo=;
 b=ImxSAQVePcfb5cMgRBjc5ShHzi4uDMfIlZ0lwfWH4G8Wf/tUpAo6Eb5wJsQBz3vJyF
 s6Wp2kvmrLR05jBe3ubZpUptAcnBKS6pn6RyeSBpKmUybW2OPH9MmpOQvXCup4bnpjcr
 rYXpy+nHO3885WiV8UsinG4ddW0P17fYDKIgwl8FnyhRmxT+cncObB5s31Qoa+/t61ir
 Lypw/1AAv8NHUXijlm2GrBrt6PYmtRXL72zoOq8XEw/x6aWbi0oGOiZoUx33ODsWZkzg
 sv4gB07r2ynbrHMHYshggR0hzwlanv6bzChBtPI7sw0jRGHAOLPhhCXFFeyKjgETsCcz
 l2KQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEgmDriRSH0QHrFpCyoR5TL4xkCBdqo0iv9HPfu8QBT32wL9jM/2wZYSHk6A+eGR20jUIgClsg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/X5gSF0/ouedOmuUXbareEJeJSVTqcd8plCv6Wwb0ikln0jGKU
 2s53fMPbJvN4nk6C3xyKyDo2gKHtJiL1XEF6jwtXTFKd+Cx8QdU30zBl7EetEhoTRi4=
X-Gm-Gg: AZFdTZcg+3sCfTSmZPNLf1dheNuHqIaDR4kZSSueg0FUSZPKwWILrA93NYyAQxaoccZ
 RgEGAbFG0pSHSPrlRA46zU1Hf0e8pKDN05GQQewhnlsWX/oaDqtcN5ZCIX7lS9IC1dlpw3irzwZ
 N18EYQR4vG7om7FvSVMuYqIGjCdc8NvntUJLcOwCe4zd9HLYjgeuZGgE7F9dhHwkAFqVoupe1ko
 2eGcE3jRGhqqkA8g0RKq31DYhDCsTZ0DlUaA5JFaPMy5+Yw/myRk77sGr3LTiZ7KByYWW4JPNXs
 hOD0XT3p2pTUh7WCVk7tssjer1yRUl2hI+JEGjSy0w6hCWPIqjR6M+VebJls4fzX0mBjpWNUGje
 zGRvBcyeKKmF1eVzxYF/06rxxGyVmp6tmrtJUb9LE/wymnfZlyCiHgnhF5LMG/39KLngzpYHc2m
 xRqlXolAuH4SqiiMhaCLLGbjHu+9Hqssab1d2KfA+SIG4+ajcjXMowp8CKo03REFxJYG1mgqIUD
 AJER82jBSGwCiHrqYFvM+BTcEyzL7rLrlkED6XGZbQMmS9+b4BUKSBgp3+dgkfLmp4Ewjgdgde9
 0/iyL/hami94S/rjG+GNc7ec0DEoZ7mQvtuzc55oTV6fOPI2bqMdJ3OiXlhNonvHsAUfbXyYKl1
 C44zKvdfadfxQjMNVG5fAI9m0Rxd3gSPBtXmWv+9MJRD9zH3gvkobnGEShqMNSfSXwiRlkuDvEi
 5C/qgaZa2WuVu1cG8+Eu6TY8t+0Hc=
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id
 ffacd0b85a97d-4bcae6f3c91mr42420682f8f.13.1796318368800; 
 Thu, 03 Dec 2026 09:19:28 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:28 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 17/29] arm64: dts: st: add Engicam MicroGEA-STM32MP257D-RMM
 LVDS display overlay
Date: Thu,  3 Dec 2026 18:18:02 +0100
Message-ID: <20261203171852.62649-18-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an overlay for the variant fitted with the AM-1280800W8TZQW-T00H
10.1" 1280x800 LVDS panel. Its touchscreen is connected over USB, so
there is no touchscreen node.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260923155333.610134-3-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 29ee49c0f82fffb8b0eed14b4ef3ff19ab89f455 ]

(cherry picked from commit 535f863022c1f9491a2d224023f5a6e3419ebc6f)
---

(no changes since v1)

 ...gea-rmm-overlay-am-1280800w8tzqw-t00h.dtso | 67 +++++++++++++++++++
 .../st/stm32mp257d-engicam-microgea-rmm.dts   |  2 +-
 2 files changed, 68 insertions(+), 1 deletion(-)
 create mode 100644 dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtso

diff --git a/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtso b/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtso
new file mode 100644
index 000000000000..7655c1bf56b1
--- /dev/null
+++ b/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm-overlay-am-1280800w8tzqw-t00h.dtso
@@ -0,0 +1,67 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
+ * Copyright (C) 2026 Engicam srl
+ *
+ * Ampire AM-1280800W8TZQW-T00H 10.1" 1280x800 LVDS panel. Its touchscreen
+ * controller is connected over USB.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/st,stm32mp25-rcc.h>
+
+&{/} {
+	panel-lvds {
+		compatible = "ampire,am-1280800w8tzqw-t00h";
+		backlight = <&backlight>;
+		power-supply = <&reg_3v3>;
+
+		port {
+			panel_in: endpoint {
+				remote-endpoint = <&lvds_out>;
+			};
+		};
+	};
+};
+
+&framebuffer {
+	clocks = <&rcc CK_BUS_LTDC>, <&rcc CK_KER_LTDC>,
+		 <&rcc CK_BUS_LVDS>, <&rcc CK_KER_LVDSPHY>;
+};
+
+&ltdc {
+	status = "okay";
+
+	port {
+		ltdc_out: endpoint {
+			remote-endpoint = <&lvds_in>;
+		};
+	};
+};
+
+&lvds {
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			lvds_in: endpoint {
+				remote-endpoint = <&ltdc_out>;
+			};
+		};
+
+		port@1 {
+			reg = <1>;
+
+			lvds_out: endpoint {
+				remote-endpoint = <&panel_in>;
+			};
+		};
+	};
+};
diff --git a/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts b/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts
index faedddc2c914..96b7cb6b5bc1 100644
--- a/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts
+++ b/dts/upstream/src/arm64/st/stm32mp257d-engicam-microgea-rmm.dts
@@ -43,7 +43,7 @@
 		#size-cells = <2>;
 		ranges;
 
-		framebuffer {
+		framebuffer: framebuffer {
 			compatible = "simple-framebuffer";
 			clocks = <&rcc CK_BUS_LTDC>, <&rcc CK_KER_LTDC>;
 			lcd-supply = <&reg_3v3>;
-- 
2.43.0

