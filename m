Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322AD606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xq8ha7BO;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XEg3GTIi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B658866C9;
	Thu,  3 Dec 2026 17:19:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yAy0K_WJjdBC; Thu,  3 Dec 2026 17:19:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A8D28865F9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318376;
	b=tZiet4swIsjkuiBReNVUAagSIgcTF3yFJfLiItWT48CpfZjSNFm0dMT+Wwa6If6iby3c
	 8/APsf/Sm8plvo7Tcuc0X8am5aEz++IOyqNbyoU0f9/zEznbX6uv6GvYQ6XVRnvxzMUFd
	 L3lbiq34rTnxYlOcZerUPo/hM9RRQcsPJbz0Sk3WSlrmfsYL48iSfweeG5OiwzsRelNJ/
	 8ARrOXlVz7FPP0oCMP25s7JIpCAtRyqOqDYENy6W0x1UnuqrcHeob0LBWPTbkJ2+xj/0w
	 ZTN+fDklmOcIk+CqhLs0c51BLMU5EX1Mx8Q3gLtE/aqhCffN3SJiuLJBMKZ277x7C+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yVglleHJr50nJjOfAZiN68jsAQhepsUZHpndLyT8FWA=;
	b=oW23kc85/hWrPTewiYaKoZcvumC3ISriphI+0gJ8Y1Eh3ejgWoglvhIWSqfx3Hh9ugdO
	 s5VhVXqaeiyq6PnK9zyQKJG+Poup+Bj6X39pwSCtjpXUq3UuyDihP+QPXsom1+SmN+PIh
	 plrszlWRYDGG6AAG9oSMhLILqGOcfFWUOnbku0hgpJO0F3Pl6HB3Z20p1gFqxupt3d119
	 QDOJ9rujpBdu51p/pnx2RkznWvc/tmD4VeuakRn10wPWCZIpoofrcNhh4XV2HKQCXW7kF
	 JLDQxZbe3nwh/oMSinEzQhyhuYIK0nbkXZxwgx3WsvA0vudClNqDF/OAAQqrirj9Kcg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318376;
	bh=yVglleHJr50nJjOfAZiN68jsAQhepsUZHpndLyT8FWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xq8ha7BOKXK/sCMV0GNRv6wWL44hVjCqHjAoMGeT+//kNlvQ0ltK4bzCDMFhk88MN
	 f0XJYGSs1T/uFRHe1AycwUac43jyLmTXl8CxNcWKiGLtJUB8S3lzPjBDfy9a/Fy6Rp
	 UYEyoo9VMwFWGXZWQThdEIorG0qrkBXPxqyBHR12KKg+521396q0SO24yI15NIK3qW
	 8R3O1h+VP7/zcrF8u8ZCwoq7kzWkxawzehI5cB3tS2+gU1bo/rxnmTB1dOD7RtLucm
	 CAI0IPSZjd/9Nlwd1c0NSyni+9e2hDb37RxHDgz6YJqEMefQGiXYFHxa1JNwN44ol4
	 CwZY3O+T+sbqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A8D28865F9;
	Thu,  3 Dec 2026 17:19:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E854109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E945740312
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id een3v7ldUkaI for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C2D6F40401
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=XEg3GTIi
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C2D6F40401
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:20 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so100204745e9.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318359; x=1796923159;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yVglleHJr50nJjOfAZiN68jsAQhepsUZHpndLyT8FWA=;
 b=XEg3GTIiq9x/UTcN0DqejrTKP8IfK//+JJOSxEizrUixNDyKJL3+Q/9wkb7tZPRB3S
 99o0xdTmEKYlJjhH/USbB2dTwK6Fan6rtzd/mWR4lagFczPngqDh+xRJAZHkH8Vtvr4l
 2WS5HqBDrATzOT/aUbsq6GAlgejp6bXE3NRQA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318359; x=1796923159;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yVglleHJr50nJjOfAZiN68jsAQhepsUZHpndLyT8FWA=;
 b=vwEEJM/luOr1EK++VJHeqEtY9p/6GaOFioxlpjFi2i3cBHD7NVSbh9Zhwi+WjUjVkc
 0uon/etxNabRYhtvh+ffoIG6hhURtHbQXwOymmosLH4Ee+Uk9ksIdXS6t6iZL6+yuG3y
 sa0GbdsoH5vTAfswVP2qObcqHNko7T6JTnMzS/9YauwKDPaqJ7ZW8DWBSJ/MIC9sFSg+
 YLbBP3DfuoUFhC5T3KeFBI1GX2+v7eS5sgnBChFIFVf8bbjF2hyWj5O6VBq3ZwG2gFWJ
 vixcSO4aKwlCOcAscttCJIrWu0aI+u6au32/D8hpEAp7U3lrzmzZahLZFvHeboh2+x/X
 cziQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGu4GMfc27n1CKQSJ1XFNwvXLCEevP1IwokJ6t74aAKUrskPHOXFBBV/eIaAFoH/eBBcCCP1pw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+Fv8GEcoGTA7309Sa7QPLDRUPsbg/5mYWNhQ70dDWKI25i7212
 dHeUDGp4g7OUAQVpd/F2VFcgxx6r8fMqIOfHZjnRhVQjTCbf6/gFVYc48zPXVTVdRNk=
X-Gm-Gg: AZFdTZd5QJDGS8y3vZXaIGOddYBFv+eK1bu81NEP5qLgJl1oMrfXGTwUBvH7995dNnD
 1F1iVselez+iglndjoxi+13S9Xvu31Jh6gFofcdbnuSZQq2BxxT3h31jCuj0LOJEM3C/F3kwYTK
 6KGNoaRrwWjQ3toreK67ljVp35slYXGj9xPmLxmuKie19CWSy/tysjmXVQyCMeL8YaOFU2XnQsk
 nxgD2amrLu6VZrlhASYMEMaX/LSlV8vW8OYIT5Gs1MGIZWhSVlIg1sAfsABmOYDeCYFtYf0visk
 YKzG999lhPfOqjeTmZ48GhwGqFMB7Jsi+yFeGvXgod3a4ZAMLjgR7t7pGoW27ohfgTqmhp9OBiN
 skrmYvgFv3LWQY7VNVi43Ep5F9mX5aoy+NUWCzueYx4VMHdHUO8CwP3MrbnNAodflTC7ia42hT5
 pLf8YUvjmTCPrR1Hxx/KgaC4Lts7Zvf5I1WcKFL7H0wjsuOP6QksqNUAOtkgeX+aqT9YY2YXL/e
 GnoGBZJ6Zw6y3K9fdkhFQYOjZ1RBKvjgX4rASCS36kMjZVJXj48fuLMB8NzMYequ/Gy974sRFiv
 NKKmtttGTMqm+o2ET3NE3RGXuAEw0vHws7Q7tzDBN9Mlm8JIVMtyAf3ldBwp9ndbULfQtBr1gEL
 bYdB2hgTAi1ZAxEXlR4Mf1Dl1qJ3WEAsesKXxhPBZ7Utp6t0kpZ2V/URz05anB6P+OG59a3iIoz
 GEJUcsYJL9aAQGckGdUrrlGB+qTx087Nut5V1rHaTzQhv/Zaw=
X-Received: by 2002:a05:600d:6510:10b0:4a1:811c:8078 with SMTP id
 5b1f17b1804b1-4bb8881de57mr631264455e9.26.1796318358757; 
 Thu, 03 Dec 2026 09:19:18 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:18 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 11/29] arm64: dts: st: add sdmmc2 pins for stm32mp25
Date: Thu,  3 Dec 2026 18:17:56 +0100
Message-ID: <20261203171852.62649-12-dario.binacchi@amarulasolutions.com>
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

Add the sdmmc2 pins used on MicroGEA-STM32MP257D-RMM board.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-12-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 17d813da16896a7ced144acf41bf7edc419a9fe5 ]

(cherry picked from commit 9bf2959090b5831f7ac2caf05aa880768def9f32)
---

(no changes since v1)

 .../src/arm64/st/stm32mp25-pinctrl.dtsi       | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
index 002fbc724b9d..c816a6aece47 100644
--- a/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp25-pinctrl.dtsi
@@ -622,6 +622,86 @@
 		};
 	};
 
+	/omit-if-no-ref/
+	sdmmc2_b4_pins_a: sdmmc2-b4-0 {
+		pins1 {
+			pinmux = <STM32_PINMUX('E', 13, AF12)>, /* SDMMC2_D0 */
+				 <STM32_PINMUX('E', 11, AF12)>, /* SDMMC2_D1 */
+				 <STM32_PINMUX('E', 8, AF12)>, /* SDMMC2_D2 */
+				 <STM32_PINMUX('E', 12, AF12)>, /* SDMMC2_D3 */
+				 <STM32_PINMUX('E', 15, AF12)>; /* SDMMC2_CMD */
+			slew-rate = <1>;
+			drive-push-pull;
+			bias-pull-up;
+		};
+		pins2 {
+			pinmux = <STM32_PINMUX('E', 14, AF12)>; /* SDMMC2_CK */
+			slew-rate = <2>;
+			drive-push-pull;
+			bias-disable;
+		};
+	};
+
+	/omit-if-no-ref/
+	sdmmc2_b4_od_pins_a: sdmmc2-b4-od-0 {
+		pins1 {
+			pinmux = <STM32_PINMUX('E', 13, AF12)>, /* SDMMC2_D0 */
+				 <STM32_PINMUX('E', 11, AF12)>, /* SDMMC2_D1 */
+				 <STM32_PINMUX('E', 8, AF12)>, /* SDMMC2_D2 */
+				 <STM32_PINMUX('E', 12, AF12)>; /* SDMMC2_D3 */
+			slew-rate = <1>;
+			drive-push-pull;
+			bias-pull-up;
+		};
+		pins2 {
+			pinmux = <STM32_PINMUX('E', 14, AF12)>; /* SDMMC2_CK */
+			slew-rate = <2>;
+			drive-push-pull;
+			bias-disable;
+		};
+		pins3 {
+			pinmux = <STM32_PINMUX('E', 15, AF12)>; /* SDMMC2_CMD */
+			slew-rate = <1>;
+			drive-open-drain;
+			bias-pull-up;
+		};
+	};
+
+	/omit-if-no-ref/
+	sdmmc2_b4_sleep_pins_a: sdmmc2-b4-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('E', 13, ANALOG)>, /* SDMMC2_D0 */
+				 <STM32_PINMUX('E', 11, ANALOG)>, /* SDMMC2_D1 */
+				 <STM32_PINMUX('E', 8, ANALOG)>, /* SDMMC2_D2 */
+				 <STM32_PINMUX('E', 12, ANALOG)>, /* SDMMC2_D3 */
+				 <STM32_PINMUX('E', 14, ANALOG)>, /* SDMMC2_CK */
+				 <STM32_PINMUX('E', 15, ANALOG)>; /* SDMMC2_CMD */
+		};
+	};
+
+	/omit-if-no-ref/
+	sdmmc2_d47_pins_a: sdmmc2-d47-0 {
+		pins {
+			pinmux = <STM32_PINMUX('E', 10, AF12)>, /* SDMMC2_D4 */
+				 <STM32_PINMUX('E', 9, AF12)>, /* SDMMC2_D5 */
+				 <STM32_PINMUX('E', 6, AF12)>, /* SDMMC2_D6 */
+				 <STM32_PINMUX('E', 7, AF12)>; /* SDMMC2_D7 */
+			slew-rate = <1>;
+			drive-push-pull;
+			bias-pull-up;
+		};
+	};
+
+	/omit-if-no-ref/
+	sdmmc2_d47_sleep_pins_a: sdmmc2-d47-sleep-0 {
+		pins {
+			pinmux = <STM32_PINMUX('E', 10, ANALOG)>, /* SDMMC2_D4 */
+				 <STM32_PINMUX('E', 9, ANALOG)>, /* SDMMC2_D5 */
+				 <STM32_PINMUX('E', 6, ANALOG)>, /* SDMMC2_D6 */
+				 <STM32_PINMUX('E', 7, ANALOG)>; /* SDMMC2_D7 */
+		};
+	};
+
 	/omit-if-no-ref/
 	spi3_pins_a: spi3-0 {
 		pins1 {
-- 
2.43.0

