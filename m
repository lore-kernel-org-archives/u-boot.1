Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A955606A332
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rzOquTju;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=V76QsVaP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A992A86667;
	Thu,  3 Dec 2026 17:19:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1-43YE-TFaAt; Thu,  3 Dec 2026 17:19:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4C2EB8666A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318370;
	b=G5un1KJ6CpxNWwmF2v2XTQDF3+KEzSnFCT5tpnhpDFhxTPcl4He+fFxp698ZWvrHow+X
	 8s3cKAU/ObD5KvdVl3XDdP8YJ1pOBHVCDhOXgaCBGaBn7P7LHd7bCeGJTUp26FYHHe6zy
	 90CjLjOyXhfBlZ1RPP9w1U/UgeZqSsJyqgxET82LhAQRjKcfmsYHjWAKREViw3EvhSphj
	 91K1TEFVUXCsWzcxoqndcjS5wZrkDjNGk2UT+qkOqskpig1tt+WJbl7KT8CBlpVmioj3e
	 0A57byMfJkiEBWyDOah6aG2VI6tupIWWkKDjytbaD1bT35o9d5Mvl2jTig5D821SWkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318370;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FUdSv3RxlH36yKMiiAby8OEqtkPZHXBnKMkOE9MiMyY=;
	b=O9kThVsA8FbHU51a+HajCojwQSabpowFbXzpfnuw5y8Y+VATD8AI/NgON8cE6917OOQb
	 nuC5aOD0SLJP9K7meRMJcnzWcEvMhwssfQ2SLAO59pa6V6ASH70Jr/DVWt9MRRb4+8PFV
	 VlOi1Vz5OkLq8AfmTyjl3UJqgO7k3xsXBXbsP4ldVboAg+avbJClbFv2K1vJMb4BeeIl5
	 WX+qWH0wI6Ag57Nb9VJ6OJEVzqtyjbNSOR8uU4Q4mHWEXeHXV9KfvipKFfMbdS87w4GOP
	 SPZIncMI8n9YdmtfxSKqK5OOa6AcTtO47O5FHWRm9GCkcuewsYobqHW//CoSOoNUviQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318370;
	bh=FUdSv3RxlH36yKMiiAby8OEqtkPZHXBnKMkOE9MiMyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rzOquTjucMby8yxU+PZ935MfyC9vrj++w/6xETG+rEADoHPQuBNh58v7hEjKEPBHS
	 dqJZtWxatVz9ZVeVEZ9gA2WYOCNCZ9+yZPofbwZMPS26DhTtZlY8BGpNsU8vZibmmG
	 l+HvEhL+A/n/bs/Zou4BzBmSr9JKHJ2Ri+x+UcXEk/2Sic9/ra9Iu0c7D41Z5JmZoi
	 JlsQmJvFviLS3ooKTqKXfiy6LEE6w4/drAPVIzE00AsZRYmyxifR++fIf6zycYRZs1
	 i8B80D9E+6ZwJefFOjVbzAON7OgfXhO/Ou4F1M55zZaBEYgj8KIubrzpU50cLe806D
	 sAY6vRJ3mH7rQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C2EB8666A;
	Thu,  3 Dec 2026 17:19:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A6282109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9856840B13
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MJLLwhaVYI5D for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7D4FD40AE6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=V76QsVaP
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7D4FD40AE6
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:17 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so79205f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318355; x=1796923155;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FUdSv3RxlH36yKMiiAby8OEqtkPZHXBnKMkOE9MiMyY=;
 b=V76QsVaPEYZQQ1drp/kF+DISYZ4JiHxHaEL1RMTIguL7cEPGBUUDnAYlwzhN9g4SQk
 ILGS1XFUueieIQNPcoNT6rGwH1fNlnPc0alfMTLXjpHjNxJmF5YWYyEA4+sgxzHmOtM2
 ums4DZdgDrQa/s8frdYvMestqmWLoOPcuLPVU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318355; x=1796923155;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FUdSv3RxlH36yKMiiAby8OEqtkPZHXBnKMkOE9MiMyY=;
 b=SAQHa7w9ts8LUxHEILwejR5pS/LieJcQQl2ttJY42w997wog0WGhlbyt5lTaMXX+09
 C+mZYYGXLRgIWcWMH0DVvz2ldew8QRDaFxRHeq55kXm+eRxM2Ii/rPTe3JBbBFBPsWJt
 p4G/OsqFLfcq7ePVi1J4El6B6obkBMckAaIrxwl0Q5ajqOpTKzpzpfFkfzgeXmGHh5sx
 8yxTpDHtwfnnxnO/LuPmOLTmTaACLiIknouyBKa+3Gz6ZKOhHMfOwMxiXQhqGZrjrANg
 os3Vwci1sf9K6Ejj0Wwhs7inN0aAkHmouQU5E1yCfBsH267zgUUGcPKpyry/qSmeVv3N
 BshA==
X-Forwarded-Encrypted: i=1;
 AL+hErEG3wq89ru0gKld8N6Fae9w7XY6y9IS2pcO2zvOfmHMQMPAnk1UQ1DWaN5kVa74Pf+poDNgbSk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8RdWefZzVJchtJbetK7o4FUot9wUMvg/2PdOsz7Vxm7jpg5zLS
 vG2f26xgxfTYPPMHhsnetoFbaObZtZfLbPZirfUXB7DDmcJFoHRSBec+wbBhzhfLhFQ=
X-Gm-Gg: AZFdTZetY0N4zh47v6TWVkb6q+Dq50RggepreWjI2yTp/3Ahd8Wz1hFv0L//gunTsU2
 wKWwOEsjIMSIAQS/xNuB3c/9E9za9EEdXrD9GquxquWx4ffBLL4SEEOmi+jVdaKBsWUCYz4h+YL
 V8vHRg/c0sNy8+j88lzKni2TKD/MnHlEeYnFU/JEXFHTrJzvA92FwU9pAZq2JCyXG9Mf3V6GczF
 r387cNDaNXW3C9s5y84ZcdVRGGbduOyJ3SmYFeL5xcsUyT1mYTgGlF2jTUEJTxW0YtvlMNQurq/
 VTE3in5AWddJN0k/HA0SXqbadJc6pttqvIX1klHqaqT4JoT1OfblatmKuVyGiV0mIuilxXkUufS
 5UwrWCrAQiC4eeEWusPPZBWKIDE3Dt/XJWwjVMGOUrpEQd3b0sDVXmBTFiVWsbL1EoRKHk0fVnl
 Mk6so5oQKiY7XPfG8oOJ0E8Y2+ivVxePRXx9b/FzJkdt4ROouQfGG3K5bAycfMuSk6BvhfNEYs4
 9zVG8CZLxcg/7iAr6+1r11AKchZ6pMN7z9tT+dD3wireyZzF+AhQjXDGHnYj559ITW4X+30ed6C
 3F9bh42Kwerm0SvFB2D39o2vxEUwP0r1nv5K+u/Ipd7nLt78nAa94NbqOgeaZyDvMKP0/qq+ymF
 MbJUXem7DEI9YeHKP8Cb7VU+SD6tnwQPdD44g7yE7ggHSuyic4ct42GBuMnN7Fi1rK1Ql5Y6VL7
 or8pFmLtPttfElomjCOC5rg0Yn3d8=
X-Received: by 2002:a05:6000:454f:b0:4a6:d298:832a with SMTP id
 ffacd0b85a97d-4abb31ade9cmr53251121f8f.30.1796318355410; 
 Thu, 03 Dec 2026 09:19:15 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:14 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 09/29] arm64: dts: st: add pwm2/pwm4 pins for stm32mp25
Date: Thu,  3 Dec 2026 18:17:54 +0100
Message-ID: <20261203171852.62649-10-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the pwm2 and pwm4 pins used on MicroGEA-STM32MP257D-RMM board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-10-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 3c7876c003f01223e111444a93d5861d86d8022c ]

(cherry picked from commit 1d936c8ac7bcd3a7d8aa42ca88f8fbaaf3e63194)
---

(no changes since v1)

 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
index 6482dd47e977..695c9d771853 100644
--- a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
@@ -433,6 +433,23 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	pwm2_pins_a: pwm2-0 {
+		pins {
+			pinmux = <STM32_PINMUX('I', 7, AF7)>; /* TIM2_CH1 */
+			bias-pull-down;
+			drive-push-pull;
+			slew-rate = <0>;
+		};
+	};
+
+	/omit-if-no-ref/
+	pwm2_sleep_pins_a: pwm2-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('I', 7, ANALOG)>; /* TIM2_CH1 */
+		};
+	};
+
 	/omit-if-no-ref/
 	pwm3_pins_a: pwm3-0 {
 		pins {
@@ -450,6 +467,23 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	pwm4_pins_a: pwm4-0 {
+		pins {
+			pinmux = <STM32_PINMUX('A', 12, AF7)>; /* TIM4_CH1 */
+			bias-pull-down;
+			drive-push-pull;
+			slew-rate = <0>;
+		};
+	};
+
+	/omit-if-no-ref/
+	pwm4_sleep_pins_a: pwm4-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('A', 12, ANALOG)>; /* TIM4_CH1 */
+		};
+	};
+
 	/omit-if-no-ref/
 	pwm8_pins_a: pwm8-0 {
 		pins {
-- 
2.43.0

