Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C888606A32A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zV08t6E/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M9Cz8bj4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1F67810E8;
	Tue,  1 Dec 2026 14:26:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EhQF7L5SEbmb; Tue,  1 Dec 2026 14:26:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB11A810E5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135207;
	b=ACcLZzrcSCs9OiKBJLzJwe8jVBvDD4BpUTZ6jFHKY4o+WYL6DwVpBYWTAHRIoeMmTpDq
	 dBayMpdC8J1gUq2JENlGD04pj6zkSkseNQ7iC19NlQXA1CrxX4tjATnr48E+Dhg24UJIs
	 PmF87e/GfNEX2iNoeaW1EP/HoF9uyA8PJb13uY7do6UBoM5qYzE1YQt2RLRQpQxsTC4p4
	 Fw21OsSZ5KfmcWFd80EghX+x2XRhR8lAoWH9NSltkFeO/4f3fm55zdzPZc7BrXEzfL8pW
	 P1wg4lABtnBVV409dIrelNf+kbfluaJ49qdLZTFp8l7lKSj8YZc3YhRFNxpiOBzIm0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=WW3jRxFuzrcKmN9X8ewmQo5N2L/yEX/I4p+Yfb1HX0c=;
	b=aL44UZ5b165M1QvMdJwrMOxve0zr/EUGaFRQWcgCJ98LpWwew9cyeAEmodbR+haJynGe
	 bL+NVARpYfyK0V2d4dwtshco0ZQwlR9CG4C4Xu0gR3sJJ2rNnWnar4/a9UfE2G04FLw+x
	 8MGRwQEE/ESLb7Avvv7ChYj4ONTbdSB9m0TmZO62FzFni8ZUFZf2JBqPnOHZyGb1PVKwK
	 w8v20NdOCMkdTFMAURfUlP/Uw9U+wf0awj86M/GkjE0Rlyqn3xRNwrEcggvXbpF/HHRg/
	 7Q2oA0Mwt/Q9hhy9UxivMjQdgzJMgRIptKMzO229mLvZbVoE+lkdF7pzPhw6aFn3n6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135207;
	bh=WW3jRxFuzrcKmN9X8ewmQo5N2L/yEX/I4p+Yfb1HX0c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zV08t6E/H06B3L5dqNtkpo/CQ0qXmF8OtNQH1+7CFSs3/WN0MfKqKWJxBQiu89Xn/
	 onY9TqGnP8Hxz9soRpOE8S2GAHDe36hO+3ifO49RgjbKNUeFJEKkdGuwHIRCPG6hW9
	 +hmr1f1gOnBRxaJMDKcl5R/ObX3y5n6dVG4bN1B9fiYNxzjXGGrglsQNghnvZ227qq
	 ubNvv1lpjWg2GYqpS00x2zTe2I5BaEzl7QRFYntTUsyghUCFyRcXOdNhHacYsSn4Vm
	 aaxQTLvVyq++YLciC5L3LvTjChMa9qS83Vz8Eu2g4Gyj2bZRbF5vKCvZJxcCCIXsSZ
	 9gIGl2Bg629pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB11A810E5;
	Tue,  1 Dec 2026 14:26:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E419373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0481240079
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O83RSpODLO-h for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 25EF240211
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::a2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2e; helo=mail-vk1-xa2e.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=M9Cz8bj4
Received: from mail-vk1-xa2e.google.com (mail-vk1-xa2e.google.com
 [IPv6:2607:f8b0:4864:20::a2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 25EF240211
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:42 +0000 (UTC)
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-5eaaa9b1591so8169163e0c.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135202; x=1796740002;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WW3jRxFuzrcKmN9X8ewmQo5N2L/yEX/I4p+Yfb1HX0c=;
 b=M9Cz8bj4AaQpz3Tp1FML5MTnysCap2amzXvqkHO9zeRt4OcZSgEN5M140ZUL8ZCCpg
 jUTx2rtE9DtwlleD4yh9pRk7R+1KZ4LcFocexoDKqhkxLpAedPzehAGPCkHDmUHthVXo
 JdC8WM0s6LrUcw7eKjFJvPK3cQIWgG2JaBrvLpRWMdtnMTlXSkydcNE4n9FK6DEurSpx
 lhHjPGpbFjiPO5cApFN+H/zmkskAtyalXTTaTvBBadYWodsz55cGUVEWoyphCX/OfJ4m
 wp0PVLuam0yNUbW39C+BvCvVHCoKMUpKT9/2WvE7elpmTLn+Jl3rCN4yMO+k8NWGPhLS
 qGRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135202; x=1796740002;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WW3jRxFuzrcKmN9X8ewmQo5N2L/yEX/I4p+Yfb1HX0c=;
 b=AjvnyeUMFtX6kzqMAhvwCETKaVGS6Gwn+awk8c4S2mvRKB5pbUgvhhBwFIw0ZBBf6+
 EIyiCt026VoYNIdp0Ouh3SjXprPSNTepGOvA5wBn0dO3T0d0Ko250uF+MQ7dIPl+dqNM
 beoJHWihwIt2hUg70FIV/QYlHZqQLsh/IbDAcI9mt2KHuj8Q9hbLzqbVHh4LsuPj5VOO
 AOXM0Xp8Uz7ypTvOE7mLaVSMBXYVtq8qUbf0yToQFEzxntDsYVup0PDIDm3QnNnLypTQ
 TPmIv/Shm3QcXsjlSx5fJbzaWdE902KhowrjJvnsfDHnWYYGeUU5XU61bMp6UnshjSic
 Ze7Q==
X-Gm-Message-State: APuU4Z8KA+q8koA3zcbyYENU6a3pGBRH7VTYQ2+7cwqUvCIp2bbcEQvh
 dGkdW9QD5dbaJg34oiYyzO7GnipHKJqyGIlrBQV/vvrrmaZ91TpiO0xCUOL50XWjgRI=
X-Gm-Gg: AZFdTZcTDMCGLeawdoO05sbmkBtsUO54KCMq1FgU7rZaBBi8E/KrLC74uTqsNzIS9WR
 MD3uE7q3HYAYGU49fGf5obYx4wDcnXYOi2nR5nsPOk6M/MNrSiqCyAEUC8saajRiniS00NL4248
 5PWcclk1ZBeU6QOMgBcUESMTcA0TDL0KkzWRHqQ0ukeS5tnjqGfm12mNsPPB5+/Irb4ygs14LMP
 bJxSfC3DbqLHBUaiMShIJdNo2q6RBjHvUyPx8uBwM7bLurk5IbOhYSL2MEzV0y8HeUmtQDn9JMI
 wvLH6jMUW0+RRhmi7CitDwmJCUQpCXLLaIvp28Z/WcypFwNCUhBm1iOP+HUXO0UKB35WwwZd9Bd
 lYS1xoU4dqT+EUtLQ1ryE4WYZ6Qh/RYikYc7U2+pfUO5CzIif/Z1Oa6ZoPcTvUxMdWuC9qn1N8E
 3kCgHA0NT1MV022nkEJJq0z8XJS2rokAo6zrvI3g4SC4PbiYzk75vZ1cK/QwzcNnEnvLue8Hrcd
 0rB0M58CIhxsRWCzY8123Q1N1QmdumOL/pA871NGZMmD3G9PCBBUh4X86e2jJgz/vfsTPq/KosI
 Fdad5KFFiGacibhzXBT/pUlFlx5nlLhlkg9x55aDxi7H187gAiyhuNtGQUNjZ2TbTJBo5ENEqdg
 +vHG81/OuCED8CfFjcinXkSyRb1lhz9Q=
X-Received: by 2002:a05:6122:3b84:b0:5ea:ea07:b119 with SMTP id
 71dfb90a1353d-5ee8af7df7bmr26108699e0c.16.1796135201754; 
 Tue, 01 Dec 2026 06:26:41 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:41 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:25:47 -0300
Subject: [PATCH v2 7/9] rtc: cv1800b: configure RTC power and reset in
 probe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-milkv-duo-spl-v2-7-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
X-Mailer: b4 0.14.2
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

Let the RTC power domain handle shutdown, warm reset, power-cycle and
watchdog reset requests, and stop the board from powering up again by
itself after a power off.

Without this, the reset and poweroff paths are left in their BootROM
defaults, which do not match what the vendor FSBL configures. Configure
the RTC domain from the RTC driver probe using the register map provided
by the RTC devicetree node.

Suggested-by: João Paulo Gonçalves <jpaulo.silvagoncalves@gmail.com>
Suggested-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 board/sophgo/milkv_duo/board.c | 10 +++++++
 drivers/rtc/cv1800b.c          | 67 +++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/board/sophgo/milkv_duo/board.c b/board/sophgo/milkv_duo/board.c
index f8a6e66bdb83f815b562a2cba27918b0399fcf75..ee262c49d89d49d9891993a62522b53c47fbc8c7 100644
--- a/board/sophgo/milkv_duo/board.c
+++ b/board/sophgo/milkv_duo/board.c
@@ -4,6 +4,7 @@
  */
 
 #include <clk/sophgo-cv1800b.h>
+#include <dm.h>
 
 #include "../common/ethernet.h"
 
@@ -16,6 +17,15 @@ int board_init(void)
 			printf("Failed to initialize the PLLs: %d\n", ret);
 	}
 
+	if (IS_ENABLED(CONFIG_RTC_CV1800B)) {
+		struct udevice *dev;
+		int ret;
+
+		ret = uclass_get_device(UCLASS_RTC, 0, &dev);
+		if (ret)
+			printf("Failed to probe the RTC: %d\n", ret);
+	}
+
 	if (IS_ENABLED(CONFIG_NET_LEGACY))
 		cv1800b_ephy_init();
 
diff --git a/drivers/rtc/cv1800b.c b/drivers/rtc/cv1800b.c
index 4ef73ca05e8029c4f21f1e47eebb6604759d53cc..00e22fbf05b322471b3f15ed7de9f6441f050bb2 100644
--- a/drivers/rtc/cv1800b.c
+++ b/drivers/rtc/cv1800b.c
@@ -21,6 +21,21 @@
 #define SEC_CNTR_VAL		0x1018
 #define MACRO_RG_SET_T		0x1498
 
+#define RTC_EN_SHDN_REQ		0x10c0
+#define RTC_EN_PWR_CYC_REQ	0x10c8
+#define RTC_EN_WARM_RST_REQ	0x10cc
+#define RTC_EN_PWR_VBAT_DET	0x10d0
+#define RTC_EN_WDT_RST_REQ	0x10e0
+#define RTC_CTRL_UNLOCKKEY	0x0004
+#define RTC_CTRL		0x0008
+#define RTC_POR_RST_CTRL	0x00ac
+
+#define RTC_CTRL_UNLOCKKEY_VAL	0xab18
+#define RTC_CTRL_WRITE_MASK	GENMASK(31, 16)
+#define RTC_CTRL_HW_WDG_RST_EN	BIT(11)
+#define RTC_EN_PWR_VBAT_DET_PWR_UP BIT(2)
+#define RTC_EN_REQ_TIMEOUT_MS	100
+
 #define SEL_SEC_PULSE		BIT(31)
 
 struct cv1800b_rtc_priv {
@@ -72,6 +87,52 @@ static int cv1800b_rtc_bind(struct udevice *dev)
 					  "sysreset", dev_ofnode(dev), NULL);
 }
 
+static int cv1800b_rtc_init(struct udevice *dev)
+{
+	struct cv1800b_rtc_priv *priv = dev_get_priv(dev);
+	static const u32 en_reqs[] = {
+		RTC_EN_SHDN_REQ, RTC_EN_WARM_RST_REQ,
+		RTC_EN_PWR_CYC_REQ, RTC_EN_WDT_RST_REQ,
+	};
+	u32 val;
+	int i, ret;
+
+	/* Let the RTC domain handle power off, reset and watchdog requests */
+	for (i = 0; i < ARRAY_SIZE(en_reqs); i++) {
+		ret = regmap_write(priv->regmap, en_reqs[i], 1);
+		if (ret)
+			return ret;
+
+		ret = regmap_read_poll_timeout(priv->regmap, en_reqs[i], val,
+					       val == 1, 10,
+					       RTC_EN_REQ_TIMEOUT_MS);
+		if (ret)
+			return ret;
+	}
+
+	ret = regmap_write(priv->regmap, RTC_POR_RST_CTRL, 1);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(priv->regmap, RTC_CTRL_UNLOCKKEY,
+			   RTC_CTRL_UNLOCKKEY_VAL);
+	if (ret)
+		return ret;
+
+	/* BIT(6) is set as in the vendor FSBL */
+	ret = regmap_update_bits(priv->regmap, RTC_CTRL,
+				 RTC_CTRL_WRITE_MASK |
+				 RTC_CTRL_HW_WDG_RST_EN | BIT(6),
+				 RTC_CTRL_WRITE_MASK |
+				 RTC_CTRL_HW_WDG_RST_EN | BIT(6));
+	if (ret)
+		return ret;
+
+	/* Do not power up again after a power off */
+	return regmap_update_bits(priv->regmap, RTC_EN_PWR_VBAT_DET,
+				  RTC_EN_PWR_VBAT_DET_PWR_UP, 0);
+}
+
 static int cv1800b_rtc_probe(struct udevice *dev)
 {
 	struct cv1800b_rtc_priv *priv = dev_get_priv(dev);
@@ -86,7 +147,11 @@ static int cv1800b_rtc_probe(struct udevice *dev)
 	if (ret)
 		return ret;
 
-	return clk_enable(&clk);
+	ret = clk_enable(&clk);
+	if (ret)
+		return ret;
+
+	return cv1800b_rtc_init(dev);
 }
 
 static const struct rtc_ops cv1800b_rtc_ops = {

-- 
2.47.3

