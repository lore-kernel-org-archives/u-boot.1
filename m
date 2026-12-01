Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E201606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yc2lceuj;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=B/Gy0uSS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5208E810BD;
	Tue,  1 Dec 2026 14:26:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xbAawZRdgvHR; Tue,  1 Dec 2026 14:26:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 56A94810B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135185;
	b=WWFDFEv7BxOsjoSA8a/z8xo2AaEvlcTD9g9vFgYPif6zgK1V2pC5auFSX2rrmmdEgyHU
	 lMKJnCK6d3DvCxsQ2rh2Cv3sX9mKAVwK9eecVVVN2bkY2i2JgBksrtm8EPL9bCAxwHlzG
	 NfLiaTcepts56VDvRr4tt8LPIHQpVw1MyCN1GBoDAKHqGdAvpWd37OPIJ8v+TD0+CHrvl
	 8kcTGjbD8b9iD9geGbB3C9Iqdcjkb3DvDt5azUMeqRBFvwX25DP+zTzTPsK79135NXmae
	 K1zr8OP/+j/BObw/QQnsZgoDKiOlxNJZRh8SKlqtW1zTDsd6P/pkeqe/PaOaE9TP2Ww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=BJTR/EmIic+KDKjkThp4PP+BF+TPtWXckbilCoeIvd4=;
	b=FHNHHQijXDxoFIElt+w5ROIfdd+CAKReSqEKoRjwFdaNWPcQhPjBl8KgbfepEITFsAFH
	 VhhuJCApsh1YYyvHflGboAiEq7RCJe8zU1NnMhn+SWhjFTt6BISjnt1ZBIekNL6GGMdxK
	 rt+e+DcWwv+YMOCUK/pKacMh6uimNOumL20CJjhrpy1Gf0hhk4Nov4MpKrUhlo+9ginQO
	 c0M7/QVqguKZPKkQHuu0aTU9xo3wDyVKcuTcnB1myZqI0I5ldczegX67JJ7arXC1vmNB/
	 ZdByF0q77bNJIkpiDsNiysg/xERZPakjp2zBGvM/MhuwYeS7VXdzdP2nXBpGaMwj90g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135185;
	bh=BJTR/EmIic+KDKjkThp4PP+BF+TPtWXckbilCoeIvd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yc2lceuj3MzA2iSBXdFB3ft00WxeAyxzqOI5y0RdNQGZuyeEJjjW4twVfk8j81AK+
	 YSWy7QrZ/6jlPdoFz+TqlioBJTR4O1ugyiFFbtiswxjX5wQvR68oGmrpFyFt1Zdaju
	 hbSoeFSWzZXcCRfLYnVHYckbkTHYA3CRWtXen5e/zL1a2E/Uw0JEMBENtwztV+fWm3
	 hU/oVvvaTVTaq14TzOO0aZD+19hfQnDOlqcircxq8zXHbepes5SyXfK2/lWosKVfcK
	 wTJRO/P5JTz12pjrMExXgUVDG/GWwi5JLggpJQeqrJ8JtxFqrcpslnYRnXjuukiPe+
	 BG1InDt4heWFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56A94810B5;
	Tue,  1 Dec 2026 14:26:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C39549E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0DC07608F6
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o5PuD8XoH9If for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 192D6608F1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::a30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a30; helo=mail-vk1-xa30.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=B/Gy0uSS
Received: from mail-vk1-xa30.google.com (mail-vk1-xa30.google.com
 [IPv6:2607:f8b0:4864:20::a30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 192D6608F1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:22 +0000 (UTC)
Received: by mail-vk1-xa30.google.com with SMTP id
 71dfb90a1353d-5eac6c5f927so4798012e0c.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135181; x=1796739981;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BJTR/EmIic+KDKjkThp4PP+BF+TPtWXckbilCoeIvd4=;
 b=B/Gy0uSSmMrY7FtcAX81zmpegY4fM/1RY5pdAxLSJsPG85KToMGgWM4+5jn1amuIuB
 P9DThr++2VCisJHNI2L5DcoU6j60jjW6rAJ4PMmTTcau1IyyIGAwCxtKYkYqkQElSIs8
 iN2MIDrquON3u9/CRu0nZtatfshm4PNCtIeiPGc/5b8aNzOrlsErYL16iJECgVERC0PJ
 3rPlC+NyPuLQA45GsJIyocFYHBz+5vL5lObGKTiMJeUhC0yg2UgNnA+cegC/cwA0mHCH
 PQgQ213aSZ2H00ZxudC19JwxjqxlE1fY6ZZde6c7iynep+285GjBYiVWu3yaNdQNfQOp
 4EoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135181; x=1796739981;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BJTR/EmIic+KDKjkThp4PP+BF+TPtWXckbilCoeIvd4=;
 b=Sdvma7t1jUxPrmU+/Jrueh1RrfaeX8OZco3E6PTpSbFMHHP1qZVDQfjfxuccEEi9BY
 ohiM7apMCMAF6RmAmVilFLNxoD4A+lj68nxVMsFKuLEr+yNi6TawSIywj9Jffr1H/yig
 skHdQoKOVzuLDP/BIvv7Waf1HibjdOR7S/uJmomkCA1o4u2TpiaU1PM0ZwKT/K64bOws
 qeIMqVhZrN0EUfnEbojukENyQg95nPdaBc7jMxjWsz7EDWaY0L1BnRtmMCcCW76+ZNd/
 yJbhFf8b+jkjX2GGYpY3tkGAjypEZVu+byBuhKuK0axLT5VRlC+4JFrk1XARqVsIsG3L
 scAg==
X-Gm-Message-State: APuU4Z+FzOCyM4v5I2gUSSbo2XyMhhTauq/LXAC3WFnJ8elCzaY5h0gh
 5tvpe6AQumOHGo1CYI7mmGZDJqe9AGpA2x0/FFLQvyyxLPB9MPQcbUoAZ480JOnd93c=
X-Gm-Gg: AZFdTZeg6gk1OiWgb3jJmDR2UzXoJUJwPXpBE9qoBOPzIA7+TcwD0myuZK5VEvEBqPT
 ezsC6v89mdVgoymnSMwXN5qmLI1n232JgEv8ECWbHqbf5SRczAAqkKwvDmP4xdrbWK9FJn7oBcM
 0AWzuJG7ruv+O3QIXtLYlcirXvCVbEQNzk7kK0wtOWtiA1IPYfMzsMQGyQ6BLX5AlG2LSXwdK6z
 WS1WkZ/9L0FJJH1DSfTdKo9vrgyoczvpfAVIb56rI3tYwSG890YNT9s1D72/jTussYyvIn5/dID
 TBqTcU98DYCRUv3ANXnAHq36bFchNV1qrskDcHnUtoMMeYkdC2BgTwA9TqLothw4aSxtcEg6GgZ
 tJNcBxrHIvil8STxp4g6YFE6IJIMB0Xl53aGP3viHkQGMZo6RNqh1F97A4t716rVfkLt8QB4MIK
 79aXPohpvXXhB2k+NECNG0VIyhUISo4ShhwAdsQHQQlerB3kIfWV8RuHjlioF1mc5ceoNNwNVL1
 ZVr8VH7dakbddruCTAxHsYpBavYAci3/HMv9Wlv+el4IMBpom/XzOzfKO1jIFX0SnIvBzdGrfs6
 KoXzPK2hTopEx3W0c97n9OOb9ipcs13tUb1UljTayArYK6gekb87wsYG/TFpkBZ0OowSDRdn+W9
 O/s4AmTnfZw==
X-Received: by 2002:a05:6123:10b:b0:5ea:c6c1:8dd4 with SMTP id
 71dfb90a1353d-5ee8aea6de3mr23639816e0c.5.1796135181324; 
 Tue, 01 Dec 2026 06:26:21 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:20 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:25:42 -0300
Subject: [PATCH v2 2/9] riscv: move T-HEAD cache operations to lib
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-milkv-duo-spl-v2-2-23f9131f7b73@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The C906, C908, C910 and C920 cores all implement the instruction and
data cache enable bits in the MHCR CSR. Move the existing TH1520
implementation from arch/riscv/cpu/th1520/cache.c to lib/thead_cache.c so
it can be shared with other T-HEAD based SoCs, build it only when
CONFIG_THEAD_CACHE is selected, and select it from the TH1520 and CV1800B
CPU support.

Use csr_set() to update MHCR so that only the cache enable bits are
changed, and add thead_cache_enable() to set both bits in a single CSR
update. The C906 does not reliably bring up the caches when the bits are
written separately.

Suggested-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 MAINTAINERS                                        |  1 +
 arch/riscv/Kconfig                                 |  6 ++++++
 arch/riscv/cpu/cv1800b/Kconfig                     |  1 +
 arch/riscv/cpu/th1520/Kconfig                      |  1 +
 arch/riscv/cpu/th1520/Makefile                     |  1 -
 arch/riscv/include/asm/cache.h                     |  1 +
 lib/Makefile                                       |  1 +
 arch/riscv/cpu/th1520/cache.c => lib/thead_cache.c | 17 +++++++++++++++--
 8 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 76616ab09c2586d6cd5d7d954bc5485468aac960..ec6564fab5398163843610f9ad4c3b83861b0e6d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1542,6 +1542,7 @@ M:	Yao Zi <me@ziyao.cc>
 S:	Maintained
 F:	arch/riscv/cpu/th1520/
 F:	drivers/clk/thead/clk-th1520-ap.c
+F:	lib/thead_cache.c
 F:	drivers/net/dwmac_thead.c
 F:	drivers/pinctrl/pinctrl-th1520.c
 F:	drivers/ram/thead/th1520_ddr.c
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 386241efd4a0b4bfb79794224ed76e36b2bf2c0e..2802009d100c44766821ecdded2f27a59d06e94d 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -97,6 +97,12 @@ config SYS_CACHE_THEAD_CMO
 	  Support for non-standard cache management operations on SoCs based on
 	  T-Head C906/C910 cores.
 
+config THEAD_CACHE
+	bool
+	help
+	  Enable the T-HEAD cache helpers for the C906, C908, C910 and C920
+	  cores. Selected by SoCs that use the MHCR cache enable bits.
+
 config SPL_SYS_DCACHE_OFF
 	bool "Do not enable dcache in SPL"
 	depends on SPL
diff --git a/arch/riscv/cpu/cv1800b/Kconfig b/arch/riscv/cpu/cv1800b/Kconfig
index 57f724ae043e17423a97360eda0961a7e55cd679..75cec6570fc521ec3231aa000b5b4a2a8de5e53e 100644
--- a/arch/riscv/cpu/cv1800b/Kconfig
+++ b/arch/riscv/cpu/cv1800b/Kconfig
@@ -7,6 +7,7 @@ config SOPHGO_CV1800B
 	select ARCH_EARLY_INIT_R
 	select SYS_CACHE_SHIFT_6
 	select SYS_CACHE_THEAD_CMO
+	select THEAD_CACHE
 	imply CPU
 	imply CPU_RISCV
 	imply RISCV_TIMER
diff --git a/arch/riscv/cpu/th1520/Kconfig b/arch/riscv/cpu/th1520/Kconfig
index a02f5f2490670d512f10a806e4abd9b41ecacef7..0593d276dfe2053bc7587c24a776ded60a004a49 100644
--- a/arch/riscv/cpu/th1520/Kconfig
+++ b/arch/riscv/cpu/th1520/Kconfig
@@ -10,6 +10,7 @@ config THEAD_TH1520
 	select SUPPORT_SPL
 	select BINMAN if SPL
 	select SYS_CACHE_THEAD_CMO
+	select THEAD_CACHE
 	select CLK_THEAD
 	select PINCTRL_TH1520
 	imply CPU
diff --git a/arch/riscv/cpu/th1520/Makefile b/arch/riscv/cpu/th1520/Makefile
index d971ea7390db95598879a25c467b74f964e089d1..2b7253867a4112a372ac3610983edbc787e45a00 100644
--- a/arch/riscv/cpu/th1520/Makefile
+++ b/arch/riscv/cpu/th1520/Makefile
@@ -2,7 +2,6 @@
 #
 # Copyright (C) 2025, Yao Zi <ziyao@disroot.org>
 
-obj-y += cache.o
 obj-y += cpu.o
 obj-y += dram.o
 obj-$(CONFIG_SPL_BUILD) += spl.o
diff --git a/arch/riscv/include/asm/cache.h b/arch/riscv/include/asm/cache.h
index 874963d731169d38c91400d22aab401376940b26..533fe7fabf0bbdfe5d5b135a27fdb8145b48ef4e 100644
--- a/arch/riscv/include/asm/cache.h
+++ b/arch/riscv/include/asm/cache.h
@@ -9,6 +9,7 @@
 
 /* cache */
 void cache_flush(void);
+void thead_cache_enable(void);
 
 /*
  * The current upper bound for RISCV L1 data cache line sizes is 32 bytes.
diff --git a/lib/Makefile b/lib/Makefile
index 925cb6198071daac953cdb4f62b01f5496d60c8f..09e3563131358b570ddbedd8041aa6f75d83d1fd 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -56,6 +56,7 @@ endif
 
 obj-$(CONFIG_$(PHASE_)IMAGE_SPARSE) += image-sparse.o
 obj-$(CONFIG_$(PHASE_)OF_LIVE) += of_live.o
+obj-$(CONFIG_THEAD_CACHE) += thead_cache.o
 obj-$(CONFIG_$(PHASE_)TPM) += tpm-common.o
 ifeq ($(CONFIG_$(PHASE_)TPM),y)
 obj-$(CONFIG_TPM) += tpm_api.o
diff --git a/arch/riscv/cpu/th1520/cache.c b/lib/thead_cache.c
similarity index 53%
rename from arch/riscv/cpu/th1520/cache.c
rename to lib/thead_cache.c
index b2fec229363b9d2f5024fa30af71fabb9de6f4e6..bcb7c84c025a2aa6bd4090a6745866dce12ec9bb 100644
--- a/arch/riscv/cpu/th1520/cache.c
+++ b/lib/thead_cache.c
@@ -1,6 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0+
 /*
  * Copyright (c) 2025 Yao Zi <ziyao@disroot.org>
+ *
+ * T-HEAD cache operations shared between the C906, C908, C910 and C920
+ * cores. They all implement the instruction and data cache enable bits in
+ * the MHCR CSR (0x7c1).
  */
 
 #include <asm/io.h>
@@ -12,14 +16,23 @@
 #define  CSR_MHCR_DE		BIT(1)
 
 #if CONFIG_IS_ENABLED(RISCV_MMODE)
+void thead_cache_enable(void)
+{
+	/*
+	 * The C906 does not like the I-cache and D-cache being enabled in
+	 * separate writes, so set both bits in a single CSR update.
+	 */
+	csr_set(CSR_MHCR, CSR_MHCR_IE | CSR_MHCR_DE);
+}
+
 void icache_enable(void)
 {
-	csr_write(CSR_MHCR, csr_read(CSR_MHCR) | CSR_MHCR_IE);
+	csr_set(CSR_MHCR, CSR_MHCR_IE);
 }
 
 void dcache_enable(void)
 {
-	csr_write(CSR_MHCR, csr_read(CSR_MHCR) | CSR_MHCR_DE);
+	csr_set(CSR_MHCR, CSR_MHCR_DE);
 }
 
 int icache_status(void)

-- 
2.47.3

