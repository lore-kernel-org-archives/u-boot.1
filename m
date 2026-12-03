Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28130606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r/caLTXT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aaOo5fiI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F3026866AD;
	Thu,  3 Dec 2026 23:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ka7gdqsm2CMJ; Thu,  3 Dec 2026 23:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 33BB5866A9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796342110;
	b=HZALana2K9Fp45XRmuxkkVkVs9TVJnJI4vkSJU4E3wdor9+fp75yqJ8/ytNwf243Ya5S
	 gkk85CLqQzffW4R+qFkY1iDAeUtTCi/Q0KoU5SPwNC0GHb6aFYUAZGS4Hp1XDwSnW/IUP
	 FqaWGMqCJG+cq4iqBCuGQSrnLUK4NumlFiZiyyToq3UAm+KWYj9g1Udk/80AY5qTtdd10
	 40lz3ywbDLc3t184Kjxwcn6mNd0wHvgfFu3lb8UVq15yirHH96axzg1TWo6ViUzsRumVr
	 Ni7jtIe2f2LD4Td7EewLF1plfBzfZWur7puY4Ptt6/dzlXwRHuc0R+QgSJO3AKRV8mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796342110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wTDsjfAod8I+zzLJRT7cw6BUzj1Ub4zrao7qZz81LMk=;
	b=j7+q5YCIeRB/n4cD9OQnLE0l472hDkEAnOQwTDLVtYI7uyfoOmE2H9PH27nItqHzJL42
	 7hFfgrpWOvKluCtnPk6TEy8gV9eQ4nAvFIhOf805Unyh0/V5TurEH9Yma6fIM1Sijje3k
	 /Ereg4islyxzbjiMiPsLRrXGbo0iiNy7OKG/9HcXXMW0BzM7N8AD+tOMvmwHVuiMhalg4
	 GxtuvsDYmjQJkpRL6J5M3FZZpj49PFwV5zJArOEU0YuIprBG++jYVxaDmhkSllEg8ENDb
	 r6ZTtG2/DdA8MgNgs1eeNKs9FrgmVZOii+BioeTEtshh9IeYDHiGOKJK3aJYcVDVUYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796342110;
	bh=wTDsjfAod8I+zzLJRT7cw6BUzj1Ub4zrao7qZz81LMk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r/caLTXTx0erNawKvup2cNCRBbbbQyDgvXJhhFPvsNb+5le4PZPeSwmeSRLqD//Vk
	 xE7te0hfDxXva6W9JcVRLaOx0tdLqETB+KeTsi6w2NswhOcWN6MjR7BUBxWspsp/QZ
	 9/VKWt0SZBKcm10aofHlTcuuRJ0sE54xtmOrU8O6oUPo+Xw45P2tL9WDeHDKNqRJPC
	 6iNjfddpXlzxG8UEiWP5oJMJI065f9dl89vLobY6/VAHE34bfHW3w2RQ0K/Xd4fZOT
	 ZMSESGTzoIrVj9AHoZ81uO6rYmUalDt2zg9td30+yzpnTvK2Dv4oskm5GxO0UOSPlP
	 UJZE4dWQBERAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 33BB5866A9;
	Thu,  3 Dec 2026 23:55:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 92B5736A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 78673616F0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4xJvW8xLgrgG for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:55:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A9B8060853
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=aaOo5fiI
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A9B8060853
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:06 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-8629ef8613aso173973a34.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796342105; x=1796946905;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wTDsjfAod8I+zzLJRT7cw6BUzj1Ub4zrao7qZz81LMk=;
 b=aaOo5fiIFvI1gn3fNaqOBTZR4A4wn4lP64DKQzdiIuHy3Z3Ms7hjg8bkvsY6nXaN51
 GIw/cX/HbPyFvqUI9OQTMFyyl3+uHt5uni96RFZMWXCF5xlwVRIBZH3n4RD2DeAOvzFh
 AswhRsRTB42QqCQBbDpFZlf63+E+NUy4YEk1wCERyhpy2LRiP97JIC7R0wO4GlllUs5J
 ZY23sykjtWvyXqckq8/NU4Yahz8T1UiJFK4y+Hptz/L+moo8xpFwuYhpdpPXfW5bb0jb
 Ex9dn5xnrZaD1OWKAlhbRYYF8duSShLbycwG4nQTATQpRW5hUcNIag8f6ciaoNLBDraU
 cbIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796342105; x=1796946905;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wTDsjfAod8I+zzLJRT7cw6BUzj1Ub4zrao7qZz81LMk=;
 b=GIw9TvfwfVgRpUMXaICjQ1KItEnwyAzjckF6JqOcpXo0GgQopukvHGBchZiPw5JBns
 JU6LydUlhkgBtdMRRNpSLH9kZkYSo7dzRnFsMhJVwDYBfUCKzy2NUn1W62gUqzvbXV25
 YTeo7GlGBHkbG2/tHMsYQHRZPPCNptGUgttuCbVr4pwHpOFarPiJDh4Rcl1HUyNMlOua
 LRw2AtQyNYgS7EEiQrKaKj7Pp65IR15dqEC1hw5CTLrb36Y7kjelzWkOAzDWrbvfnJg8
 C5N+LLbtiMyfZFNnMuNgg0K5a8py2DAQRb5AqYKahM4KP6VEdiDL/2WsIXmUhj+poWet
 xwYw==
X-Gm-Message-State: APuU4Z8UKRnZCAp2dD7EcjMAAK3NDPEw7kI2i48wwQ5Q4QDlvfT7D36O
 xpQgFmLvxXWzEaTgdWYaeZWrQCRz9t5KIB50jSeg16UNcUfyj2rzJHa0IHzNZS9yv40=
X-Gm-Gg: AZFdTZdtjISW/KdUaThwBn5fpZMSMSaIoET6+yaF8KdP/d2N4i8x7LqxhyT/EjVuXdO
 qrGIpp0cIk9w1lBSzgMygaoKA8cHMbY6HQhgUcpJ6hEzUBFvRD/38jMfc9+yYj8gMFzvgGIIqPL
 5dRz0WYK7MDIi5SQlrBdO2it8rH79n6Vjx5LMCZJX7tgyeqdmreow+qKlYH/J1rVCNb7ELJeHyr
 bgkCJPXDOf0WXbRGm6HtG2MLT3V+ahhbP9ottr5bX78jc6OPRl5PlDVFzORN6ouSuQXBgHPBIhe
 mx5oSHaYI7RoNZVuOnMkL+qSQZOqLwQFJ18H+0r9jG4ymd2vvUV9oJZduFm9K08Fg12j3fQqv70
 FjGcG9zGOkfQhmhTlA0ZrGNKTiKS9/wjl+NkL9Na7/TIY8r5xgdXPTgk54EWsvLf5aPvXkk5cx0
 21V8hW/O8roYDvlW6XaKibJv7O4zmXyu3J/Pi3H/50sGxp3rL7gLzDU2p64e5yVKBtVC56HrItz
 /UGWcuhRBfflVufUB9rGqOSZ4jeA7tizc3/5BBod+QJh5VA3SfCwEoSbuT+m24cwity4m3ScJmE
 Znq/aj5ERumkV/FbWc8ziz02G8BRp3N5lw==
X-Received: by 2002:a05:6830:4428:b0:862:e7cf:187b with SMTP id
 46e09a7af769-863f899b503mr417098a34.7.1796342105255; 
 Thu, 03 Dec 2026 15:55:05 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f81fbe50sm467104a34.12.2026.12.03.15.55.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:55:03 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:54:26 -0600
Subject: [PATCH 3/5] arm: dts: mediatek: genio-520/720: run USB0 as a
 device in the download agent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-720-spl-da-v1-3-f67db2e1ef11@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1805; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=QAxr3caR/T5/z+MO4m+oM31WwF1N8MGTIjQw8LpDX2U=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEgFCm5XmdDsYfMALp0xLnBu9BhU2Zcbt82cnR
 NkVahx9yPCJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxIBQhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AP5wH+wc7AC0nwxPJA74nYjbj01KMgbg3t/C6cN2ESc0
 sFhObzyr2U65fkqOoQpANTi/wk4wg3pTQ8tvAS18Y+LZ73w3CN3HLtZAywFVDJj28TxfjHKe1KB
 nL4g62CYGYeNGhZN7ydPs4CqYyd0nU8mpdr+dZZpIjMNWrEbHJs2CnGTbWiyNp9tmpl/KAdEswk
 YH2Zw+9XfmS5ucTY2jnVafszoDW+AwVh6bVJrPnqeQUXrHaq4qGdjvDlh0VpO3geJpD2GmEGEo6
 ydSPa20umW8srokWS8nDzPFquycWwazL7jE237saC52wgWnr3o9y4cHQxmXolZIJ7clhujYLuDK
 9fNA=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch the first USB port of the Genio 520 and 720 EVKs to device mode
and make it, its PHYs and its VBUS valid pin available to SPL when
building the SPL download agent.

The BootROM downloads the agent over this port, and the agent then runs
USB fastboot on it from SPL.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 arch/arm/dts/mt8371-genio-common-u-boot.dtsi |  6 +++++
 arch/arm/dts/mt8371-genio-da-u-boot.dtsi     | 34 ++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/arch/arm/dts/mt8371-genio-common-u-boot.dtsi b/arch/arm/dts/mt8371-genio-common-u-boot.dtsi
index 7785400384e..8153805ff53 100644
--- a/arch/arm/dts/mt8371-genio-common-u-boot.dtsi
+++ b/arch/arm/dts/mt8371-genio-common-u-boot.dtsi
@@ -3,6 +3,12 @@
  * Copyright (C) 2026 MediaTek Inc.
  */
 
+#include <config.h>
+
+#ifdef CONFIG_SPL_MTK_BROM_DOWNLOAD_AGENT_FASTBOOT
+#include "mt8371-genio-da-u-boot.dtsi"
+#endif
+
 &mmc1 {
 	/* U-Boot driver doesn't support UHS yet. */
 	/delete-property/ sd-uhs-sdr50;
diff --git a/arch/arm/dts/mt8371-genio-da-u-boot.dtsi b/arch/arm/dts/mt8371-genio-da-u-boot.dtsi
new file mode 100644
index 00000000000..f1a81756074
--- /dev/null
+++ b/arch/arm/dts/mt8371-genio-da-u-boot.dtsi
@@ -0,0 +1,34 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Copyright (c) 2026 BayLibre, SAS.
+ */
+
+/*
+ * The download agent runs USB fastboot in SPL on the port the BootROM
+ * downloaded it through.
+ */
+
+&ssusb0 {
+	bootph-pre-ram;
+	dr_mode = "peripheral";
+};
+
+&u3phy0 {
+	bootph-pre-ram;
+};
+
+&u2port0 {
+	bootph-pre-ram;
+};
+
+&u3port0 {
+	bootph-pre-ram;
+};
+
+&usb0_default_pins {
+	bootph-pre-ram;
+
+	pins-vbus-valid {
+		bootph-pre-ram;
+	};
+};

-- 
2.53.0

