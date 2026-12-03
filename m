Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAA7606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PMG+QeXb;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lzBvvm3k
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C355B86672;
	Thu,  3 Dec 2026 17:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AtIX6rtzR7C7; Thu,  3 Dec 2026 17:19:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6060586667
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318365;
	b=OP0L0vI7zQaNlb+dYe4vYvT9wuR0kbmGWmMQVYnn6Xoys9m9yyCOijkZl4bylpoUVWRK
	 SgKV0l0Wv8KECxOFIlC0qhpVV4SFxzsDX8AMQ3Ek8LPVDBMM92/QpRTwGjzXboQasp9KV
	 9vlVcadwpVYZZT3T6+As2LDhpU/r9K2fOfd5NjpTOzh96aBvctqok2FL32M7/n2yOVlop
	 +CMDQX8Id+YHHIHfBR2H258aLsf3+sBcwqfP2AexJ8CoJHGhyt3XVDCgAeVAnIiDWWkPZ
	 L5S1Km63BLnXUximk7fcbmJTjL9Fltmj+Hie2QBRpZ2rlkHQnRIrpC7gp3XTDsxrlQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318365;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fJG+SY80IKQjKhoqPH+1C9bBVUCowaqerSlez/bj1Cg=;
	b=WU4WnGfSzOUs7PYrHfJjbBh2IoYzRAa8Nwd7Bg9WXGpg3NxFSkCXFAhQBsQm6ZGLh6N7
	 pM6sKZPZVeWwaqurPc0939QjJ96kKlyS63u2fJlc6LIJSHeGlRHQWfzFrKJlfgW9/xPcd
	 KWFumod0PSJiB30eQ68s1euYbKlG4D9gWOPvc9BtF7H969fa2ju7KDL9rAgu3jN6T2g1M
	 MidXHbohfsitAuSvUXKYsMfyQ61aqJk+w0+6CkjhzXdpOfJs0/uLn0Z9o976o8wcUJ91V
	 qxkBDzNMewpJPaAN3YjZI+sGzEil8kN7qeBhSxL2f2qln0Tjgg5QmL8qHf20eRZKbvg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lzBvvm3k;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318365;
	bh=fJG+SY80IKQjKhoqPH+1C9bBVUCowaqerSlez/bj1Cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PMG+QeXbwOdIA2RJU1o7b6cobhpAMg3vUzudYLRKo3GKvgM/63rfhAgybfMe2Rt9Z
	 2rLkVCCV/O8SawXNUcO1lBEk/MVFR5kC04LWg51FR1dJ899DPkiDteIHS53o1jCPiF
	 MeMIezCSynoFfy7tiva9BS3pu2xOTuDQdGOVdNFTYngxmKQPWxEdTCzKUEhGvAm3oE
	 G250PrdG7FUvZV92AlIW9hEEMDyBjBYg4+LTT301N3uNcfuE/SN38s35U+fQMzaunR
	 ffPLgQfNJu44tN8sbCawsZaROKAI8AcY7zmxraf7784gJxQZ8YTFARJGAMf849m9QW
	 wHfk72mleqL3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6060586667;
	Thu,  3 Dec 2026 17:19:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4ED212B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C613865FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RvtIP570Iz97 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE86D865CB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=lzBvvm3k
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BE86D865CB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:13 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so62352f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318352; x=1796923152;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fJG+SY80IKQjKhoqPH+1C9bBVUCowaqerSlez/bj1Cg=;
 b=lzBvvm3kraEhiUSjoTejYaH5UUVQlA3jfATn+Xd6rGto+KXcY3M4Buxz2FoaEwb5dO
 hBYGG6f/jCoD7QfR7yJPaF3++KYxLxFK1DClqhYwwqvErXYVJaQnjs4QLrXoCSPa4Sne
 qCIA/+6eLgbiUgxsMud3kMUJ6TlJn985kVZLg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318352; x=1796923152;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fJG+SY80IKQjKhoqPH+1C9bBVUCowaqerSlez/bj1Cg=;
 b=Qa/LE2hKOD/0jb4IZ4GZRLfGCafbClZoSqTTBq8JlNu+OuUiCxF3I8K2s627xEDSQf
 0SEcYJ3n3iFjoFW3l1IqLEpmziNB4BgxodXleXplanxajSScVaLe+0UgclDqeuMU0w/6
 sHYt5vQVyd+wClVFmXACXkEVb24yB4aY7o3C81uzlJtlZgLvPf71NY1AbFHsRruMPriK
 nZ0vVNUWHzXeTHw1Zg2gMaFJcphnaTdHB9i7IhH1QxChdq2d8cXDIxFFctK21scnjfeC
 qTpkpVbeVwHSWWe57NnGySHhltcNOKp0mapIkjEnexLDmDnler6FtNivg6VnQOkPJVtZ
 3gOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH12umE6oFAbx59rgRNKYDum+WmJJJNKEntQs1WWQMItne+dtVtyJ3nfZJG5AfgAnO2D1o2Cv8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+Je2bYZr1t+1Kqj57BSXnqwzev16Ae7FtfEn7sbYKIS02HOeOE
 xB8NIb6o7xin7jenNG7oS8tKlOq4VbLl/nbF8YJLe3cj6xGVTwqTPmTz+HEYSdD2/vU=
X-Gm-Gg: AZFdTZf7Jvq6VHAO4KFYiEYpRZWSepdNba+hwqeRvgVVK+m1RwoB8nDDL6PGjg4edBr
 DN7b7R1zJxQBbOPN/6ZaMpESCga/t8MaK2ONep0p8WYKyudXzqcSokceRurcUEACXgUBPE6Hk7a
 UcgTleOWNNVagraXUtGAXd17KyE6RIZgpaHLdFtEh+Nbwlo9aKFE2CkW/kQ9sCU4OIZ9X63HrrF
 jhqcj3u6HPRbdBr1c+Wd5iDNulh5f42rzuoaNAk4KXEd+Ok+yCTMmFSon0RYvYkix1xUh9g6Bwz
 bPKGmV3a1x0uaUv7LyYNwmQXTDZP5lI8EDYFjsuxsFueyfIvV95FW4A88MnLyvTzr8HcChKzQ00
 cdUxIoan9wo+3HiroXyR/ePg2mVsZfoujQ55GTYC/rwlAhEEF5edDhGGGvvWpFzTI4Ts/tQgE70
 JQHPvnFeyHyh8EvZFLTP+d0lpn2QyqcJfQagWtTym2T1ihFY4tXNPWwF4OM5wQDUpbZNFj/Z+pv
 bIunvVkHaSgUtYsHMQA8+JY/am06nhzrdPqiDnZYYoxZi6NngXPWBtPfPkZFcBbkOq/SXB3c3Gm
 a8n2XAT5TmCbsc0BmXXV7bTWRMTJqNL0XSV/3+eM+9S1M2ceNhQINX2wbFxd1rLsT8ZatexlRxE
 IQRwfWVuLtjZUMNRyv2OburzLUN47gg1h33Ik5GFfHKH1InWYxKNv2lDZpD5v32i6YFitjzrTS/
 wiSaVY6UaK6aGnFepnf0vUIfF0xA==
X-Received: by 2002:a05:6000:1846:b0:4af:e519:ccce with SMTP id
 ffacd0b85a97d-4afe519cec9mr91333581f8f.6.1796318351698; 
 Thu, 03 Dec 2026 09:19:11 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:11 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 07/29] arm64: dts: st: add ltdc pins for stm32mp25
Date: Thu,  3 Dec 2026 18:17:52 +0100
Message-ID: <20261203171852.62649-8-dario.binacchi@amarulasolutions.com>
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

Add the LTDC pins used on MicroGEA-STM32MP257D-RMM board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-8-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 0183a9f7ba2de9fc9c1e0ee53e4cc7b049e69181 ]

(cherry picked from commit 24128ab8c8a3c29003deb325424d39d31ee08165)
---

(no changes since v1)

 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
index db485b9ed904..50f454630cf2 100644
--- a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
@@ -260,6 +260,77 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	ltdc_pins_a: ltdc-0 {
+		pins {
+			pinmux = <STM32_PINMUX('C',  6, AF14)>, /* LCD_CLK */
+				 <STM32_PINMUX('G',  2, AF13)>, /* LCD_HSYNC */
+				 <STM32_PINMUX('G',  1, AF13)>, /* LCD_VSYNC */
+				 <STM32_PINMUX('C',  5, AF14)>, /* LCD_DE */
+				 <STM32_PINMUX('H',  4, AF10)>, /* LCD_R0 */
+				 <STM32_PINMUX('F',  7, AF13)>, /* LCD_R1 */
+				 <STM32_PINMUX('C', 11, AF13)>, /* LCD_R2 */
+				 <STM32_PINMUX('A',  1, AF11)>, /* LCD_R3 */
+				 <STM32_PINMUX('B', 15, AF13)>, /* LCD_R4 */
+				 <STM32_PINMUX('G',  3, AF13)>, /* LCD_R5 */
+				 <STM32_PINMUX('A', 10, AF12)>, /* LCD_R6 */
+				 <STM32_PINMUX('G',  7, AF13)>, /* LCD_R7 */
+				 <STM32_PINMUX('F',  8, AF13)>, /* LCD_G0 */
+				 <STM32_PINMUX('H',  5, AF10)>, /* LCD_G1 */
+				 <STM32_PINMUX('C',  9, AF13)>, /* LCD_G2 */
+				 <STM32_PINMUX('C', 10, AF13)>, /* LCD_G3 */
+				 <STM32_PINMUX('A',  6, AF10)>, /* LCD_G4 */
+				 <STM32_PINMUX('G', 11, AF13)>, /* LCD_G5 */
+				 <STM32_PINMUX('G', 12, AF13)>, /* LCD_G6 */
+				 <STM32_PINMUX('A',  9, AF12)>, /* LCD_G7 */
+				 <STM32_PINMUX('F',  6, AF13)>, /* LCD_B0 */
+				 <STM32_PINMUX('A',  3, AF11)>, /* LCD_B1 */
+				 <STM32_PINMUX('G', 15, AF13)>, /* LCD_B2 */
+				 <STM32_PINMUX('I',  0, AF13)>, /* LCD_B3 */
+				 <STM32_PINMUX('I',  1, AF13)>, /* LCD_B4 */
+				 <STM32_PINMUX('A',  7, AF10)>, /* LCD_B5 */
+				 <STM32_PINMUX('F',  5, AF13)>, /* LCD_B6 */
+				 <STM32_PINMUX('I',  4, AF13)>; /* LCD_B7 */
+			bias-disable;
+			drive-push-pull;
+			slew-rate = <1>;
+		};
+	};
+
+	/omit-if-no-ref/
+	ltdc_sleep_pins_a: ltdc-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('C',  6, ANALOG)>, /* LCD_CLK */
+				 <STM32_PINMUX('G',  2, ANALOG)>, /* LCD_HSYNC */
+				 <STM32_PINMUX('G',  1, ANALOG)>, /* LCD_VSYNC */
+				 <STM32_PINMUX('C',  5, ANALOG)>, /* LCD_DE */
+				 <STM32_PINMUX('H',  4, ANALOG)>, /* LCD_R0 */
+				 <STM32_PINMUX('F',  7, ANALOG)>, /* LCD_R1 */
+				 <STM32_PINMUX('C', 11, ANALOG)>, /* LCD_R2 */
+				 <STM32_PINMUX('A',  1, ANALOG)>, /* LCD_R3 */
+				 <STM32_PINMUX('B', 15, ANALOG)>, /* LCD_R4 */
+				 <STM32_PINMUX('G',  3, ANALOG)>, /* LCD_R5 */
+				 <STM32_PINMUX('A', 10, ANALOG)>, /* LCD_R6 */
+				 <STM32_PINMUX('G',  7, ANALOG)>, /* LCD_R7 */
+				 <STM32_PINMUX('F',  8, ANALOG)>, /* LCD_G0 */
+				 <STM32_PINMUX('H',  5, ANALOG)>, /* LCD_G1 */
+				 <STM32_PINMUX('C',  9, ANALOG)>, /* LCD_G2 */
+				 <STM32_PINMUX('C', 10, ANALOG)>, /* LCD_G3 */
+				 <STM32_PINMUX('A',  6, ANALOG)>, /* LCD_G4 */
+				 <STM32_PINMUX('G', 11, ANALOG)>, /* LCD_G5 */
+				 <STM32_PINMUX('G', 12, ANALOG)>, /* LCD_G6 */
+				 <STM32_PINMUX('A',  9, ANALOG)>, /* LCD_G7 */
+				 <STM32_PINMUX('F',  6, ANALOG)>, /* LCD_B0 */
+				 <STM32_PINMUX('A',  3, ANALOG)>, /* LCD_B1 */
+				 <STM32_PINMUX('G', 15, ANALOG)>, /* LCD_B2 */
+				 <STM32_PINMUX('I',  0, ANALOG)>, /* LCD_B3 */
+				 <STM32_PINMUX('I',  1, ANALOG)>, /* LCD_B4 */
+				 <STM32_PINMUX('A',  7, ANALOG)>, /* LCD_B5 */
+				 <STM32_PINMUX('F',  5, ANALOG)>, /* LCD_B6 */
+				 <STM32_PINMUX('I',  4, ANALOG)>; /* LCD_B7 */
+		};
+	};
+
 	/omit-if-no-ref/
 	ospi_port1_clk_pins_a: ospi-port1-clk-0 {
 		pins {
-- 
2.43.0

