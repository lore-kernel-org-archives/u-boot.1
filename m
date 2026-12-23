Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4940D606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 13:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WZPBKJ2W;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LeynXc3L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 133F781006;
	Wed, 23 Dec 2026 13:44:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hYUiDfzadPNj; Wed, 23 Dec 2026 13:44:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1C04580FBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798033451;
	b=PxZSpBPi66OC4T32/b3aw+A4hzhUMMaLWXcvuwNOx7NSnkYCztrWV/XXlMuGVYfEjw4L
	 voGWHhfB8tGfQEWbHR6GEytV2f5So4JBm8xyetUtqs5TxA6gtRKeK6Wk/fGXgOFjtpi/p
	 Abx2qsMfBZDG+qO7amywQ5R409IQoD1xqYNxHdXaw3X1DNy38w3CQrhyivT2EdrbIy0Po
	 HxIqYGDV3z7yMnj7/epgqWipk2+ch4kqFYK2NkN/RSlFBcMZ1rmQbL6GzUnTextf9RWqo
	 7hF4GtXTkiBbPHsyqojBgjgMasQoF7/ybSLauuG7jifsrJrP53xwBbi5wHz4fAggZZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798033451;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=G1pwKoiBM2VGdeLBWrakPq4/46Sd+KjCwOy5Tr1Ue+4=;
	b=LFxR52pwcvVy/od//vpIfUqWWSDZHoYq7OUvSPZDJd1XFGUoFbgoZTxqIt/3jQjsKujZ
	 LKP6Dpeit59/djtTmggB8IW649BDPc3NPTT1l/rDzJ0RmyCCRb9DDx4KFjROWx+nsBn7z
	 C6OOMlP2xMZtpVQ6BWjezSkwqKiOxniXgzzmskhPgFd+IeDahpYDB+PQioZICH4ubAluf
	 Yopc9Fv4KB6BXvX6N+LKZK1u+ekWxWZAAhvgWCYGRUEZGJ/Ruk0UzvvWf1RwuavmKCAyl
	 b0Y7fEHMQme4p3rqbBfIBPlI1weMecGettPbodYa8Hyo+fRcp3Ff/bn5Ua/niwI3Pxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798033451;
	bh=G1pwKoiBM2VGdeLBWrakPq4/46Sd+KjCwOy5Tr1Ue+4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WZPBKJ2WjOeTR6ulsDeK3JeFCJt3wLK18bCY6Z4K+cqdq1VNfoEpVmT2k+bNEFadW
	 33N6GgjIkIqwqntx70KooMK+ImEAnjsfmVfLZvUkk4/wv/a5gcZvX3l/EIb3Yz9nsP
	 AJ8UnKh5RQxGIHm+CZatU86/PQv/oOtUK+fNtB0l9ft6aNvqyeeUt+iLpOxJ2EudN0
	 7PSZGAuYVUdKnQ4JnJsdah40OcPRyA3vY1l2dJy7xF0ygBgM3h2BMaWkLufW1Q9SYd
	 ZjEGL5+zwe5xpxdoldtF2MUGdpab4NSjsk9bWso51CCzZEN3sxFMLS5G+JZWHlQ/1E
	 0SIPbzgRmPXaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C04580FBA;
	Wed, 23 Dec 2026 13:44:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 721552A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 57E4C6073D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rbg-vYsm945n for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:38:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7BA4D606A8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=LeynXc3L
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com
 [IPv6:2607:f8b0:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7BA4D606A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:38:58 +0000 (UTC)
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so1023004b3a.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798025937; x=1798630737;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=G1pwKoiBM2VGdeLBWrakPq4/46Sd+KjCwOy5Tr1Ue+4=;
 b=LeynXc3LjWRCmf9sXGg0RV8+kqsvQwbvvFUFG+7D9LpHB5E8PMxGFGjS4hMl2B3kRS
 tvz56B7N7q5c5iJb013ua6AGzGPLTmXdYsrzCe8/u/KfFsS1OtiJGyp5CpJc7D/bZbLW
 1s4jtOksETyZ4yLhFEvDZRFpxQBF1yldaoGcvn+GVZf+1T3K8kg8Qa/bCNlUg+tE+s46
 t9FVzBBI8cupbztzuNnPzMK9NsxaJOrkO/T0ZL1UKQH1SdCE1rzKlUUGf+JBQNAxj24k
 gk82fgRJh3t4ucFGCtz5G2CR1H5CSERAEtdom451IlaSYKnfBqzzC6yrhOH1J0+bvjAH
 nfNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798025937; x=1798630737;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G1pwKoiBM2VGdeLBWrakPq4/46Sd+KjCwOy5Tr1Ue+4=;
 b=ne5EVxNJbyxlTU9AKyyiY7ZJ6vKZRSSnwamGnx90KBNBJMyIcqm8Gt4D5JeFOt3ezo
 wItiaA7a11cL5tsx+D+BzUQBaj8yZNMV0X+xRJZAeHd/GmoNgbydlYwPQCrBaUCAGp7A
 IJwxElmxwb84MOrS9YPSV0IgAymaP+GG0qZvvre+kxE/3PtZg164F02QLknC+i6/Z4uF
 qvD8EF0SwZM2C+HFVtnqfXfeBUAWMo2/tY1S8iLJp0/Nb4oxMyo16oeX/ruZ/8w5GB6J
 xnsu2N/N2BBCLbYq4gmFIsme2UHq7hlqV6zB2ZGOjTzFb2cg06A0STtC8z8FY2IaJP6w
 UihQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG0guvrWixpnm163FMqZILeHyz/tisHr7c2NP70LXJG+ZtyqMFNoQVgWjRP32qzCTB+ZaZ2BMI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGAeP8Wq5K6UaUJ0RH9bN16qBaEQPpcXN9hpCGr0AQSiow26Drr
 JwhHKaq5O4j/QrlkaVoKPVkjIkxUdsCFm3rmhNcOUOfP7Gc8KaBueieJ9LkHrLV9cg==
X-Gm-Gg: AZFdTZfY2Z81D1R1KhaeIul1IakRRBXun/o5LDiBtavhZgH9tfhEsazpyYyWnCbIbRf
 3YjW2Ee98Xo+eCGDH7MYQdqihkBuMwcsh3XT3xw8oC1HVbGRtXUbw1ZiqdCHEFFU6O7tM7kCaOT
 7ioLkLdkDdYVl1KY/sN/uYw1Fvyn0Ze9lyjBo3Y6G52AjfoC0+tJbsjRUcEobNUEKtxmH4+Fp/s
 3N0n6PgWtYcWtB9GiadZcDarHzhfjXE0fpXd0ZBEY85MTjwTJ0Q04xjJAoOhRdFFTkPBxcRakEr
 lq0E5h0JcEM2YUuTL7yKGhriABjSO9KZS0JyYc4bJ1re8XeOCoLfTjXvr7aAfdJQX9SeIZcuAM2
 RGSv7dgngkt/wajVXd2LmcIIYMmVbWNXi7yFCQpSCvRDW+8fdQf87/nFS6C68k3Nx0a9tSClwHS
 EHDwWg53to5Tfrd124bNPb+Wx8NHrHtmR2sBJtPX64D2cr9MyVhbrmZtG+wjXpXNWekmgsAAfrB
 dj8reX1gcjCkreao8lfoLVibx3Ngi1fILitMgvPU9xyPgPpT+e7htYV0JO/Wu410o88pMnIIvL3
 f+L5rYREPSgoV49chJE96fGmC5ngAn5SFmlu31s3n6jVcbVIHQ7pDHmwyzEM1gDb86cofdgNlyN
 I248hGyePG2x9ugL7QSgXDCIbM6cuoo+OIc4klQ==
X-Received: by 2002:a17:90b:4c92:b0:3bb:ad97:4c25 with SMTP id
 98e67ed59e1d1-3bbbbbd0e86mr4454824a91.67.1798025937409; 
 Wed, 23 Dec 2026 03:38:57 -0800 (PST)
Received: from cantal.lan ([58.136.75.69]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm23191769a91.3.2026.12.23.03.38.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:38:57 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH] arm: dts: socfpga: Fix the DE25-Nano HPS LED wiring
Date: Wed, 23 Dec 2026 18:38:53 +0700
Message-ID: <20261223113853.2638863-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 13:44:01 +0000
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DE25-Nano device tree describes the three HPS LEDs of the
Agilex 5 SoCDK on GPIO1 pins 20, 19 and 21. The DE25-Nano has
only one HPS LED, on GPIO1_IO17 (pin AD71) according to table 3-19
of the Terasic DE25-Nano User Manual. The other user LEDs are
wired to the FPGA.

Terasic's U-Boot tree has the correct pin but marks it active low.
On the board, driving GPIO1_IO17 high lights the LED and driving it
low turns it off. Upstream Linux describes the same behaviour.

Move hps_led0 to GPIO1_IO17, keep it active high and remove the two
nonexistent LEDs.

Tested on a DE25-Nano in U-Boot and Linux; active-high controlled the
LED, while active-low left it dark.

Fixes: 25cc8807d93c ("arm: dts: socfpga: Add Terasic DE-25 Nano Board Support")
Link: https://lore.kernel.org/r/20261126005120.176307-1-jjc@jclark.com
Link: https://git.kernel.org/linus/a9cf6778d8641a145228770fc0e158aac9d47099
Signed-off-by: James Clark <jjc@jclark.com>
---
 arch/arm/dts/socfpga_agilex5_de25_nano.dts | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/arch/arm/dts/socfpga_agilex5_de25_nano.dts b/arch/arm/dts/socfpga_agilex5_de25_nano.dts
index 32406f1..38e5687 100644
--- a/arch/arm/dts/socfpga_agilex5_de25_nano.dts
+++ b/arch/arm/dts/socfpga_agilex5_de25_nano.dts
@@ -16,17 +16,7 @@
 		compatible = "gpio-leds";
 		hps0 {
 			label = "hps_led0";
-			gpios = <&portb 20 GPIO_ACTIVE_HIGH>;
-		};
-
-		hps1 {
-			label = "hps_led1";
-			gpios = <&portb 19 GPIO_ACTIVE_HIGH>;
-		};
-
-		hps2 {
-			label = "hps_led2";
-			gpios = <&portb 21 GPIO_ACTIVE_HIGH>;
+			gpios = <&portb 17 GPIO_ACTIVE_HIGH>;
 		};
 	};
 
-- 
2.56.1

