Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16C8606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uf39b44x;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=leA7RvaG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34602865BD;
	Thu,  3 Dec 2026 23:27:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7pTzksj0sBBv; Thu,  3 Dec 2026 23:27:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 232498655D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796340418;
	b=YbDrzg0qD0e8Pqdkb1XB7YmhfMvYQMH00dIYSlVF+h5Zno0LZ9S+QBW5+tQI8+WZObzm
	 x8bCv/TTDMKWjX78drVmmbIttYbKfxAxZ0AXHLppek1pP9jmxU7b5K7ZZJkWfRjd4LsG8
	 z8upFqQw5R9lTjgPPNheY61ECdJjGJSxbP6BaxEli009XfIuNUgIEHac0+R1UQs4JET+4
	 skrPTqT3EzOJnAX+ugFW6DlW1LRu5RSPG/rEZJRjazztxeaHs1okPKHHEYZSjLYnBpNql
	 JJwi9fsaF1Ha4udeHRU+rTaNMAdfkV/vqwdc7mYsaWMPInPcB+4IG1wHsMDesuTKtQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=af7e7WABXER6qMmSLNlrV7iHTK7Gq+xN5blOk32TRHs=;
	b=g6TUqzVOQog8jqouFu9AzC0L+sPlQ3EnqgeZsPZIAR8dRGCvrMoFBAUuzx3e7ISevO7g
	 OL3NHgnCdYHCOyOsG0x1Y/fuh40S6JCU+PQ4o7D2lKH0Gt/CEbdl31zUjlsZNBX6xOgZX
	 NPOXe365xL1Rml0TIB3/gidOLxXW5nODYcj7dna1UKO+eKga2wOgcXs8zlXVsDeKeUtoK
	 o+gq6h93h3gulh+noJ0/+qY97mZt5t4kwQalFVe2DsypeGieTYWkkV3Ddp3Hz1fzfjmWZ
	 2sjVFT9EkvMuW+/Mjx/zk2PtH/x/Lmr0kK+4TW5gZwdo7IZiULH6FhLy7if9BWjHYhA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796340418;
	bh=af7e7WABXER6qMmSLNlrV7iHTK7Gq+xN5blOk32TRHs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uf39b44xKWcVEFybojWMyhk8QZ4AqcqZQcRAwAYmWQCxsZlxb6H3e8awVaLeOYukW
	 M1TrkapUgO8daC0QuiJKSOsCBflabI11aFjvW3qJjAUeqZsUn4qeSDfcIkd4miXacS
	 K2Zh5VvyKSdnKqFNL6L9q542U3oaArgsOeHWGNCY+/2/NvN/1dJ813f7kpUF0qY55y
	 ECRnaHTxSDF+EIJ4kW+dyIGsFEK51nl5UgpOaHK9dgFsjq/Re8rTrWtpEV/zDVws3+
	 E8uDNUKzBrKF8lgJcaFhEt8zayNT9keLnUoFm8RO3VzLw6L2StBB1Eukins4drE3Xn
	 CiXqhurbJWrmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 232498655D;
	Thu,  3 Dec 2026 23:26:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 604162C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:26:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 471D340107
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:26:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y_z_VgUYdRDb for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:26:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 504E1400E3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=leA7RvaG
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 504E1400E3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:26:53 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-862d919fb1cso246361a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796340413; x=1796945213;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=af7e7WABXER6qMmSLNlrV7iHTK7Gq+xN5blOk32TRHs=;
 b=leA7RvaGukB0Gpjt2stNLAHMUi5+cJyuohRgGZSJpzOWRm8P3K5eRDw+1UO+QEA5Lk
 q+24R0DnuIB6JbtXuVVTWfeKQi+kdzvk8TmngAyD31NqsAKWMSC2Dmdz2ODzX95fj1cx
 YOcgMgEAbtm0SoPOFxcfG5nhww+OpusHkkDGybyDxwqMyWOWC5jcjE+jmHxHjXmrOzxL
 CIRojW90MHYY0ADQzVSFMK3SQ5fp2909ZCfC4k5FgMaCDrubjgvn9g43WoTWuTknPk9a
 q9hIuTbZVPuRZVG65AGndtwB+N/mph1tI2Fs7BIJEMCbUjfyORoyNzzm15Bdandmf+qq
 MqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340413; x=1796945213;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=af7e7WABXER6qMmSLNlrV7iHTK7Gq+xN5blOk32TRHs=;
 b=lRgGVWdh1Z5QdM1/MV/BL9T2Ee6aoJQ2y2r3uDTVG/9ODIRmv4G5cYNTtWpQZcKh2E
 te8/GXjDFTgu3qJlMVXZF0rihjDIcJ7wU5XOov9sKVaTIrEk1dwqHF17kHy3SxWEMmob
 eWhJdrNyqVJgU+Fo0HpDgrvaUlbX6i5eqXDDLwKob99SeMDTd+HjOwn9BLlbfQHDRcFU
 PjpK8O3oHzWC0ALJpCULs1wpkDvPjJpuIoRtI2liFsYnPQ8Iv7eX/Letn/HWJtXRBh/G
 Br/50on18xJmikgExV9bkZqQwLmmJCYSaqJcTofFcMxWXYgQfUxreiOFjKzQpbY11Mvv
 Cqzw==
X-Gm-Message-State: APuU4Z+2IYbgKuL6kDzA3IsnX/58fbNGNB8ha6JAomAemi0WxNRTr+nv
 /1AJ3Cl5QKvC8j36sUNzyAfCzEaSULa2ExdLzixrp+V3lRS9tsjflnoeaOo+yJ9tuK8=
X-Gm-Gg: AZFdTZfL/Ts9mJVO8tuLTCQwdKY5H8QgQWNm/0TKwyFmowJtCcah3P2li34MTLpx34r
 iEuuV/CIPU6NSs/UwEFgFsC7shEpLTKTf53EB/acVyUFtpD1CJ9a8Pday7SBHqqD42vMaMiT8cX
 1yCyOR2mkwSTQjZujixukgUluqRV62Amu07A2rCqRwNmEfIPxar01Rq6cV73BynjQDI8yXTYWhm
 cz4XzLe6/N4nxCs+ImyyfbuBzJAjyAMra2nTxKcRavrGZACcR0LrUWf62TeE/9T0/TffLmtIk9H
 Hf2QMKLWFb5QwpnjxfZWUFI2SnKpdPVYuroSbjgQK+dTxwE4xiGFyrUX2STJrDZ7DldHAq4bqFN
 obzSrrsuZKaAyhgZDUMTG86SaboxeefzCfOW8GlxYH2uzV3qoL6VNvC6fAJcur9dr3Z5V97ixqP
 Ch5sNseMbcvOwljiSwjBNr7TvAs2Q82WSTaHqrdb3obhANTM5J6rI2cOUSrRKsJqY5JRkcRK/Kl
 Wfscd9m0c0FUlXP4o/pSqi6XWwRaddYgcuX0Cf5cdYv3HzkmROPmw6pLNdYRx28wt2VLs4lXqTr
 F4ScnElyf2AN8IqRf9yWXntYPaCS6ZfTrA==
X-Received: by 2002:a05:6830:25d1:b0:863:f35e:bf8e with SMTP id
 46e09a7af769-863f8a6d952mr343706a34.31.1796340412730; 
 Thu, 03 Dec 2026 15:26:52 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm483765a34.2.2026.12.03.15.26.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:26:52 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:26:02 -0600
Subject: [PATCH v2 1/7] arm: mediatek: map DRAM from the DRAM banks on
 Genio SoCs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-one-defconfig-per-soc-v2-1-b172a2eab274@baylibre.com>
References: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
In-Reply-To: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
To: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Julien Masson <jmasson@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5122; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=tLXe9FG9SQvL48lfSX7acGsyV+U/9xHw/33AT2o6VLw=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEfqYJ5szBbwfiqQ/O7skEmPCYwnMn/p7Z1LUd
 gCL1BfMuDeJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxH6mBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AYawIAJ5KUWQ6YzL+DGMILEkHzDyAt71+IsBAggWsi6Q
 GWB5wLY2Im4DO3k5L+ndzBqpHwbEg2yWhSUewzREYo6rq6Dt0Up0MVP9BfOO7RiHqo1YCFcQ14W
 soJTVZJbXEvCEcGhy0QtJhPL+egGK2iPKNZpSqfv3TbdVF5uBdBKfhSlqmBwIcsq8+Y4JPhHyBj
 txk67IGB7+esOsvGbgcWz5ZIOtrxOoZBpis1eFe1UXBvZI/FMcWBwdiPeBekydAamLgo+gwalb0
 hwtTZ1xOPyMAyii83iW6Tvr3B/ZtghCLZZ1UVoima/zEamoEokD4hALPgcBP7I9UomiSRU+PNcW
 EXmw=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Map DRAM in the MMU table from the DRAM banks in the devicetree in
U-Boot proper on MT8188, MT8189, MT8195, MT8365 and MT8366, instead of
using the fixed CONFIG_MTK_MEM_MAP_DDR_SIZE. Other MediaTek SoCs keep
the fixed size.

The fixed size comes from the configuration, so boards with different
amounts of DRAM, such as the Genio 510 (4 GiB) and Genio 700 (8 GiB),
need separate configurations that differ only in the default devicetree
and this value, and a board with less DRAM than the configured size maps
memory that does not exist. dram_init() already takes the DRAM size from
the devicetree, so build the map from the same source.

Fill in the DRAM entries in dram_init_banksize(), which runs before
arch_reserve_mmu() sizes the page tables. They replace the fixed entry,
which is kept for SPL and for U-Boot before relocation, where the DRAM
banks are not known yet. Lower its default to 4 GiB on MT8188 and set
4 GiB on MT8189 (which had the generic 512 MiB default), the smallest
amount of DRAM on boards with these SoCs (the Genio 510, and Genio 520
boards fitted with 4 GiB instead of the usual 8 GiB), so that it does
not map memory that does not exist.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 arch/arm/mach-mediatek/Kconfig         | 18 ++++++++++++--
 arch/arm/mach-mediatek/armv8-mem-map.c | 44 ++++++++++++++++++++++++++--------
 2 files changed, 50 insertions(+), 12 deletions(-)

diff --git a/arch/arm/mach-mediatek/Kconfig b/arch/arm/mach-mediatek/Kconfig
index 45026aaa542..d949563e487 100644
--- a/arch/arm/mach-mediatek/Kconfig
+++ b/arch/arm/mach-mediatek/Kconfig
@@ -159,6 +159,15 @@ endchoice
 
 if ARM64
 
+config MTK_MEM_MAP_FROM_DRAM_BANKS
+	bool
+	default y if TARGET_MT8188 || TARGET_MT8189 || TARGET_MT8195 || \
+		     TARGET_MT8365 || TARGET_MT8366
+	help
+	  Map DRAM in mem_map from the DRAM banks in the devicetree instead
+	  of a fixed size, so that one configuration can serve boards with
+	  different amounts of DRAM.
+
 config MTK_MEM_MAP_DDR_BASE_PHY
 	hex "DDR physical base address"
 	default 0x40000000
@@ -167,8 +176,8 @@ config MTK_MEM_MAP_DDR_BASE_PHY
 
 config MTK_MEM_MAP_DDR_SIZE
 	hex "DDR .size in mem_map"
-	default 0x200000000 if TARGET_MT7987 || TARGET_MT7988 || TARGET_MT8188 || TARGET_MT8195
-	default 0x100000000 if TARGET_MT8366
+	default 0x200000000 if TARGET_MT7987 || TARGET_MT7988 || TARGET_MT8195
+	default 0x100000000 if TARGET_MT8188 || TARGET_MT8189 || TARGET_MT8366
 	default 0xc0000000 if TARGET_MT8365
 	default 0x80000000 if TARGET_MT7981 || TARGET_MT7986 || TARGET_MT8183
 	default 0x40000000 if TARGET_MT7622 || TARGET_MT8512
@@ -176,6 +185,11 @@ config MTK_MEM_MAP_DDR_SIZE
 	help
 	  Target-specific DDR region size in mem_map.
 
+	  With MTK_MEM_MAP_FROM_DRAM_BANKS, this region is only used until
+	  the DRAM banks are known, i.e. in SPL and in U-Boot before
+	  relocation, so it must not be larger than the smallest amount of
+	  DRAM fitted to any board with this SoC.
+
 config MTK_MEM_MAP_MMIO_SIZE
 	hex "MMIO .size in mem_map"
 	default 0x40000000 if TARGET_MT7622 || TARGET_MT7981 || TARGET_MT7986 || TARGET_MT7987 || TARGET_MT7988 || TARGET_MT8512
diff --git a/arch/arm/mach-mediatek/armv8-mem-map.c b/arch/arm/mach-mediatek/armv8-mem-map.c
index cbaa9b4c267..b9980a75fac 100644
--- a/arch/arm/mach-mediatek/armv8-mem-map.c
+++ b/arch/arm/mach-mediatek/armv8-mem-map.c
@@ -1,24 +1,48 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <fdtdec.h>
+#include <init.h>
 #include <asm/armv8/mmu.h>
+#include <linux/kernel.h>
 
-static struct mm_region mediatek_mem_map[] = {
+#define MTK_MEM_MAP_DRAM_IDX	1
+#define MTK_MEM_MAP_DRAM_ATTRS \
+	(PTE_BLOCK_MEMTYPE(MT_NORMAL) | PTE_BLOCK_OUTER_SHARE)
+
+static struct mm_region mediatek_mem_map[MTK_MEM_MAP_DRAM_IDX +
+					 CONFIG_NR_DRAM_BANKS + 1] = {
 	{
-		/* DDR */
-		.virt = CONFIG_MTK_MEM_MAP_DDR_BASE_PHY,
-		.phys = CONFIG_MTK_MEM_MAP_DDR_BASE_PHY,
-		.size = CONFIG_MTK_MEM_MAP_DDR_SIZE,
-		.attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) | PTE_BLOCK_OUTER_SHARE,
-	}, {
 		.virt = 0x00000000UL,
 		.phys = 0x00000000UL,
 		.size = CONFIG_MTK_MEM_MAP_MMIO_SIZE,
 		.attrs = PTE_BLOCK_MEMTYPE(MT_DEVICE_NGNRNE) |
 			 PTE_BLOCK_NON_SHARE |
 			 PTE_BLOCK_PXN | PTE_BLOCK_UXN
-	}, {
-		/* List terminator */
-	}
+	},
+	{
+		/* DDR */
+		.virt = CONFIG_MTK_MEM_MAP_DDR_BASE_PHY,
+		.phys = CONFIG_MTK_MEM_MAP_DDR_BASE_PHY,
+		.size = CONFIG_MTK_MEM_MAP_DDR_SIZE,
+		.attrs = MTK_MEM_MAP_DRAM_ATTRS,
+	},
+	/* The remaining entries are zero, which terminates the list. */
 };
 
 struct mm_region *mem_map = mediatek_mem_map;
+
+/* SPL keeps the fixed entry, since there is no SPL_ version of this option. */
+#if CONFIG_IS_ENABLED(MTK_MEM_MAP_FROM_DRAM_BANKS)
+int dram_init_banksize(void)
+{
+	int ret;
+
+	ret = fdtdec_setup_memory_banksize();
+	if (ret)
+		return ret;
+
+	return mem_map_from_dram_banks(MTK_MEM_MAP_DRAM_IDX,
+				       ARRAY_SIZE(mediatek_mem_map),
+				       MTK_MEM_MAP_DRAM_ATTRS);
+}
+#endif

-- 
2.53.0

