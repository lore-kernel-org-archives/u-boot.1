Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDAD606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 22:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o6860IBz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iriNP9ZU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0B7560648;
	Sat, 19 Dec 2026 22:13:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tA8KKBbMtp0V; Sat, 19 Dec 2026 22:13:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA74660641
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797718397;
	b=fn30VM5JYuG6Ylq3t1qn3lAZIgudL/OlGACmRs2cxthLD4HL0MQEb3XjKkfAmXvRL5k8
	 hjKhqnNsl1us1fxIpQCufl3IUHdzoY3j6w12+UiIRvOTPA4qpx87U7YJBfqBk/pUPW4Hs
	 ZeY/S5UuUoHhMTeI8fcWf4jONma6rcADWrvIZpk3mRKbSo6Bp3jPbh07Beqg6KV8/Strx
	 iw3uhQUCWimpjVQXAQT7d/eAGGmhauU1YqENS7CDAJ5NxuwxN5UjNk5+jZ1ZOjz62m1F6
	 GE2rDCg7nmSJxG+kzIk4uHPD8UZhX5lo00e2Em2FyabU24c3BeMhL1ZKnERrXJ2GYKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0AUvFYuwPIz1lVNovBsBSb87dhjBCZnj5OUaiKDHQnc=;
	b=s6nbJ65gLBkmwiOyAtclQIbg0zsiTWfV2iHpun3AICSvaIb4RdyZcM1HfOnDU7imWqWL
	 LKxob6D5X3VrBmLY5ZuKfxlgoKkDFayR0R6f+eZkNOTQqdU/4Pg5QZH/Yh8KdHq2x9xhg
	 gGUgUg8/aYMlGUf+P/HnyGMr1cx8zPm7kLvajTnlNaD481rucUbsGAgk+dcXv/+IRdCXd
	 Hsz+3o3oh9nZWSzzuhYQ/ZddTOfd8R+Zf5y/Q0ZicT39rhxSUfGpcB9ll7Fm+w6E7JtXJ
	 q20vOkt78iIMg12XcINdtyKBNmMoQe6gaitN7NsJpSFEBbOsVUm4ZEujBhFDLM3cOHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797718397;
	bh=0AUvFYuwPIz1lVNovBsBSb87dhjBCZnj5OUaiKDHQnc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=o6860IBz6D/tSgWNf8+fEg7IJHvjHf0y6bOKxLtiBdP5Hub4bcwAtrqXnaUjEL8eD
	 L3Wc2i1uDBe26YZ+dfR40SaaGIXgCqXDmhgoeB0X8rzzBUaHf9vrnlYTMatIH8vVcv
	 gpZ1WHqcTZd9qTzeGvm1UeDA8e+vf30sOWud85hmVKRmmzGWrkxuV01xhB7qjLqQI/
	 CDDH4t+30ZSdBKHi1k7fLnAOO1z++LbDrQYE4C9WnHuAPZn8VadKKSQhUD/ExoRDKJ
	 D3BXRGr/EbhDioeSCKujQ/EuOyF6YHuvELvu6vzl5todmzrRE+85hZepZq+PGv9sQ4
	 sszvTCictlxPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA74660641;
	Sat, 19 Dec 2026 22:13:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E0951A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:13:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4F7D640B47
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:13:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VNRwiNHUVFAd for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 22:13:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4CE4B40B02
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=iriNP9ZU
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4CE4B40B02
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 22:13:13 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso25418065e9.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797718390; x=1798323190;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0AUvFYuwPIz1lVNovBsBSb87dhjBCZnj5OUaiKDHQnc=;
 b=iriNP9ZUi3wOXTkoleBZQ2myvLLV3Ks5A9o0XNb34V39/Uw2Yy/QKneKylWwJmejLV
 abccAW9c+zWGEnrfRUfEJnSeDq4LWHL1urtsLjtdSNnMVW6O2HXkqOLVSV8gmsE+FAEM
 oFgT55EvEuPespwL3583D1WxzUlqU3iEVlMPWcsGczcqBXjonY4ja0yrZL6L8Arw9jBf
 l5t/UD+oa8UsHO3ThnnWPGdTtfsMnMZZFtaBHshSYNfbQWu++0XTPd30dKGawGAUeB8b
 jq24Li0YDii1HNMa6Ufie1ONrTNpU7Fd52iR/G01SLVWIhy94UNTi3kqi/+XsFZ3OkjS
 Kcxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797718390; x=1798323190;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0AUvFYuwPIz1lVNovBsBSb87dhjBCZnj5OUaiKDHQnc=;
 b=BbN+/66Zi+8HN6/iW17kCOK6th/UofJnXelH+pIOajwXN+yE/RAgPWaQNZ4++AzA9Z
 X8UK0NiD7wwuSS5CcpDX/b/YSyiixnoXp7J8VTetWrG84y3D7pJlAWvRbuujIEhBszAX
 +zBMuc0zXPeGh5ZVLdgOgsFuruh3W3eQurMmOPEQm9HDeIebU3nPonr8Nz7ZG7H4oUsu
 gxHfaVTR3M+IHUGV+bm0WtwTulbIiVTUHm6EG16ejDcWa5YXJAvApMbeAuiFJ7s3zjYO
 JFiDoMz4HjgeY9slmD8wQb8B7GpnEa0fjmxCGry3v5ccaYv4X9rig5qAW+V5FAgACQNR
 v3TA==
X-Forwarded-Encrypted: i=1;
 AL+hErFGe0jteT+BYSvFwsscgXBm6N5XYmRe686vwW+P3ic4h6AZZy3h5OREZAw8DYuV8tku7ySUsPQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGrule6MEFaVXuMZ+mWUpEBSlt2sgjoGqntgKWtSGZPXvGBfnDP
 lDVomsT+Z/TwLxl5Rf7W638kzeMMhI86lE8P4XW6LJrZQpyvbwM2btGq
X-Gm-Gg: AZFdTZfcvKf1/ruteJ5SzXsPVraWRFF0tUyMpO8YhTObuPFqKT/cIYPScs3UiplmRYs
 Dy0wkyuouVdrqqiVeWvu96IPYkpr3iZP2xKtnRrCRY/g3ZnZI2f5lBMpwkmN+rzFEKRBuajhtAL
 gGtvgrEQHozc+j3xnwXtyen9g8vEH8aNfjUWhhYu37otTqlVFxe7TBSq4F1dnw9VjiT7TzsC3IQ
 UQN4bqEIuy9fWjQq0sBLv6CT6IQrkc0Hg6Kwxj5gLazwCQ7KugzknPyulkHVq4MvfT80UatNPx+
 R3eFgwueLZx58fJGSI4QzZp8PP42OkbIFEs+Z43h16k4imZ+3AzYVQl4bs82t0UXxzWbeIK+H6n
 0ZvSW7fVNuyMzhc2sFFyce2ov8FyMH9jHLHERtWxr/opGEiR6Fryd2UktpW+N96rgfrpkP7/nPe
 0ECRx8KqlW5qua8ttAYQasSgfO5RiAF4yuOtl2hmr3VfSso3RzuMB3GCx5ijm637qckyhNeCcWZ
 QNjJtm0R20+4HpjXtMcPs4rkBKmPNogC7TyR/2thQcH9GrN6vICDYT0klCdt7JyZa3xoub1cDed
 aQXhCMsMEJQYcdydR2SoMvGFqhbtWMHVBX98evBvJNNolcIgrU9kVmb+rZruXbF1yhOjrTzs
X-Received: by 2002:a05:600c:6748:b0:4bd:94ef:40a8 with SMTP id
 5b1f17b1804b1-4bdb259ec78mr45003195e9.31.1797718389703; 
 Sat, 19 Dec 2026 14:13:09 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda368faffsm178288825e9.0.2026.12.19.14.13.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 14:13:09 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2] sunxi: reset the MMC0 pins in the SPL
Date: Sat, 19 Dec 2026 23:13:07 +0100
Message-ID: <20261219221307.2140013-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a T113-S3 board with an SD NAND, the SPL fails to find the card
after about half of the resets:

  Card did not respond to voltage select! : -110

The BROM leaves the MMC0 pins in JTAG mode. Function 3 of PF0, PF1,
PF3 and PF5 is the Cortex-A7 JTAG (T113-S3 User Manual V1.0, section
9.7.5.26; T113-S3 Datasheet V1.0, table 4-4):
- PF0 (D1): JTAG-MS
- PF1 (D0): JTAG-DI
- PF3 (CMD): JTAG-DO, an output
- PF5 (D2): JTAG-CK

In the SPL, before any code touches port F, PF_CFG0 reads 0x0F3F3F33.
Its reset value is 0x0FFFFFFF. PF2 (CLK) and PF4 (D3) are disabled. No
pull is set.

A dump of the BROM, read at address 0 from U-Boot, shows where this
comes from. The MMC0 exit code writes 0x0F3F3F33 to PF_CFG0 and clears
the PF pulls. The hand-over code sets PF0, PF1, PF3 and PF5 to JTAG
before it jumps to the SPL. No fuse or pin is checked. While it uses the
card, the BROM pulls the clock down.

CMD is then connected to a SoC output, and the clock floats while the
SPL sets up the DRAM. The card can take a start bit and part of a
command. CMD0 completes that frame and is lost, so CMD8 gets no answer.

In 50 resets, the SPL fails 27 times with the pins as the BROM leaves
them, and never with PF0, PF1, PF3 and PF5 out of JTAG.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes in v2:
- New patch, after the review of [Tanmay Kathpalia]. v1 was "mmc: send
  CMD0 again when CMD8 times out".
- Never fails in 50 resets and in 50 mmc write + reset. MASK_DATA0 and
  bit 17 around mmc_update_clk(), or a host reset before CMD0, still
  fail 12 times in 25.

 arch/arm/mach-sunxi/board.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/mach-sunxi/board.c b/arch/arm/mach-sunxi/board.c
index 432b1c10f92..e4e58a23fc9 100644
--- a/arch/arm/mach-sunxi/board.c
+++ b/arch/arm/mach-sunxi/board.c
@@ -469,6 +469,18 @@ u32 spl_mmc_boot_mode(struct mmc *mmc, const u32 boot_device)
 	return result;
 }
 
+/* The BROM leaves the MMC0 pins in JTAG mode: reset them */
+static void sunxi_mmc0_pins_reset(void)
+{
+	int pin;
+
+	if (sunxi_get_boot_source() != SUNXI_BOOTED_FROM_MMC0)
+		return;
+
+	for (pin = SUNXI_GPF(0); pin <= SUNXI_GPF(5); pin++)
+		sunxi_gpio_set_cfgpin(pin, SUNXI_GPIO_DISABLE);
+}
+
 void board_init_f(ulong dummy)
 {
 	sunxi_sram_init();
@@ -479,6 +491,7 @@ void board_init_f(ulong dummy)
 	timer_init();
 	clock_init();
 	gpio_init();
+	sunxi_mmc0_pins_reset();
 
 	spl_init();
 	preloader_console_init();
-- 
2.53.0

