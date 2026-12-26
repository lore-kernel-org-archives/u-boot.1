Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72350606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 19:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qXIF3O1l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jst+GytS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4D8F0409E2;
	Sat, 26 Dec 2026 19:05:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HIJTJm1_okLQ; Sat, 26 Dec 2026 19:05:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5503A406BE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798311919;
	b=BDCdOfCuKImPNpq+p0BfAyS0CiwuxdwrrZdHDMPcP3DSr/kPXR5gCTZqk3W9Facu7idD
	 TLUA/aHpA9ux+Tb3nG0dqUF7IAs2CxafsQlrpHT17PE6ZBQiIcDm4Bf6S5xK5KM4+Ac36
	 aXS+6B4/e63zpZxCHmRprZ38S/TWDcGNpNFfHvYBIiJqvKFX6/IA1qlYAG0GJGzW8qRyx
	 +MftYftAfqLl5LEYg1sT6pJeOSOfLtUhCle/jcpCY+1IOACF1rP9B6GAMrerorFAWk5A9
	 63evTQwhwE4ZHdUa0iDchyHq/UH3dedjtoeaysxrMGy9gzdr3lsGjCpWkTI2CwSN95w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798311919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=X3XKjomwhVHCUHUEA/cJnFQSO55UUxkH/+fC9QXAR6M=;
	b=rst5W4GldVI889ko3yr1dFREmKkzmUV3zEnwLNVjwG8wWFj5dtPKPy+cqZvDGEbXP1lL
	 6oUkGZOT6auUnfDlDqjIMMog793At5NChwXKDuwB1QdMA0eVhi3Eiz/ihy978TX58Y3G8
	 BmYVmjD9wO+0qvAf+VDYwaXSoXnxQ6ZU37scvgBlRi3LIxCiAHuaBsU/BfTmYiPcCNbAa
	 O3TXivhft+SAbyMtmJ45nNF2xFj26Cuo/26qrRZDQVcmSkltMb0z6Ro/tB40K+CuOLk39
	 lhG0zlnHJqFTRuo8kk44ypmhmKR2xpZ9DktTPM2ujqi8vlppxcrsgWo/TJyQ+bBwucg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798311919;
	bh=X3XKjomwhVHCUHUEA/cJnFQSO55UUxkH/+fC9QXAR6M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qXIF3O1lJhpuuyl1jxboZ6U5MSp50JIsxIfFlDbYeRsV1aCovcgXIHH9zoqfDUhiT
	 eWZlB/AdhY+etfgDtmGb+VkghEtkw7vVJd+UAi2WGQg+zIcmkSrwgqHO7phjaO/ZiB
	 RejB6AvMzllm9L8ghYl0+w244oUtj9t29n+de4R/ltvr/H8zh+JiMhHkxbf9M7v4s1
	 Z3PSEpO5AYVA7LXX9TP03bthdcHDrbwy88+9ztCiH3U17QcUS2ZU88y64CpNAITXF/
	 yi3HD/dOh5P7Y112r7/63XCgwElipW5k9ekwPaJ1T+9ftG256NvJKqvmo+dKCZ/zOh
	 VlgbQSMJyn4Kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5503A406BE;
	Sat, 26 Dec 2026 19:05:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A6A7D1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:05:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2094980AD0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:05:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FrXJdW-eiy61 for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 19:05:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 07B3C80AC8
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=prasanth.padarthi10@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jst+GytS
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 07B3C80AC8
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:05:15 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id B00C5847E6; Sat, 26 Dec 2026 20:05:13 +0100 (CET)
Received: from mail-dl1-x122d.google.com (mail-dl1-x122d.google.com
 [IPv6:2607:f8b0:4864:20::122d])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id AC2D68056B
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 20:05:02 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so4938278c88.0
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 11:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798311901; x=1798916701; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X3XKjomwhVHCUHUEA/cJnFQSO55UUxkH/+fC9QXAR6M=;
 b=jst+GytSYmQPJ3wH8FqrmAgz3B8GbZlIUYqvqrd0OGyvKaIBjkDtMA7bKSMPaEI1qA
 ajt15vRkwhWFsnYShWbUTHMxnopKFl1dCdyycpLlUaBHt1OBAFRWhHBrjAOxILyhUXrQ
 SK1l0QnEOmhpRlcSdiO76plxskRg82wXugVF3RJD5uGZ51sTT/V1syd4qoYtG/NCMmcx
 /4HK3uU4iFq+jNJnOAyZjPZVcHGcHwAOOvaKvapZH4pQXbA+OW8eNukapzEGhvfYw6zM
 eTpOCZfnTAP49L05SixMuGsAhPZAg/IMGbD8fctSayDjh/sYmurfvliNv4/MKzUOiYge
 Fn8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798311901; x=1798916701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X3XKjomwhVHCUHUEA/cJnFQSO55UUxkH/+fC9QXAR6M=;
 b=rYHB5a5lOKAm47Cj3GY4peTjT8pbcXLtcEPuBKgEIF/z6DUKA2WYQCKBS0H4+DGmFX
 c5Oh/WsHShvCpeqX9irgY+5SXMtXktsx4TGeUjBWIH0ToU3yvh4t6SxLOpD3nkYZc7gb
 8TRpgV3kYMPQErfvNyD5AelDuLQKdT5bRESklB+lpPxgyp2PQjKyNFirw5Vf3PfZdvNc
 7S0xiNrb18DrCdl4dDr57L/fD07AwPklWoGMzPspWQwK9IskJDzdIrvWsJ4Qi9SKlQMd
 xDO0ti1yijJ7Zk6OtvoKpqn8PM2Fm/sds3DPrUnfIaN+BKJJEBhVwIbJEsJsKBxPB3fT
 nuaw==
X-Gm-Message-State: AB4q+uF1Qa55AvCoCnC8wVQVIT3nKxRmM0SZ/R66bpYHePP3T+eYlB1K
 1hNt1TXEBOQIuEiWkMNzaRf94nkjdEv7zyrf6JcW++WZSM8+DwYOd2TIAQlSFA==
X-Gm-Gg: AZFdTZfAnDAGib/NLiT3BlCmBJ220UaZ69P7+yz0GqpvCYL5xo4wXzRonEwsJ3wUcVq
 d5mxGcRbsn7bN3r0FY0zN/gBGVOzbBrE8vEfoRR8KltxMTMHdiZ3gkL378rOnImDhKtFLbov2Hv
 HXgIkbil9hW8WJ3+CdiihYCgNszcPr2GsXVZgC/8llgbaJUCpKdwmdTX22eyTRF+zeb/wA/+Q3E
 y0XZVg1GP2Ou8mbO+64f0Huwpl349clDCPzhGcicKPX0K20zBKRWyii9cBVmFQKIEYcM/k6RekV
 +t7+nqTPrs/uUn+Cm7Cs5cNKwuZAAjMaercFO+76EnqNwaS+BcogQhBqio/0Y+CAcI/AzDUlYRZ
 zmhcwIb4mKEp/R0HMaXStpA0kvAWDSiH+WG1Uv2fiZmQ83gH23g6EjBN7zy1znfwsYuB2Qipjyo
 ML7V7jzHn64ryjurZ8e1arG56FSndQxQBMHAIM2kriRq9jR2hSvALZzFOkAgvamifU+sCHeFuNj
 wSyM8LjEOya7lrK+BgGfStb4fxeGemqMWuwvXG+uRGp9GKGK/vQPAkCEzfaRLfrpHjoQr3Ry2WP
 OJC4eQH0gghw+tn91y8TaGv9dIouAyh+NiVwcHVTTCZ7JrpN3L2aJmtVvXQc3Cxi5A==
X-Received: by 2002:a05:7022:b156:10b0:1b7:75f6:3212 with SMTP id
 a92af1059eb24-1c9b26d24a6mr13227971c88.4.1798311900786; 
 Sat, 26 Dec 2026 11:05:00 -0800 (PST)
Received: from debian.prasanth ([103.177.82.98])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm67367006c88.13.2026.12.26.11.04.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:05:00 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, ryan_chen@aspeedtech.com,
 chiawei_wang@aspeedtech.com, BMC-SW@aspeedtech.com, joel@jms.id.au,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 4/4] ast2600: spl: protect the OP-TEE DRAM before loading the
 image
Date: Sun, 27 Dec 2026 00:33:20 +0530
Message-ID: <20261226190320.179319-5-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
References: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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

The AST2600 AHB controller can restrict a DRAM region to chosen masters,
but nothing programs it in the SPL. The OP-TEE image is therefore loaded
into DRAM that DMA masters and the Non-secure world can still access
until OP-TEE sets up its own protection.

When booting an OP-TEE image, program TrustZone memory region 1 for
ASPEED_AST2600_OPTEE_TZDRAM_BASE and _SIZE so that only the CPU can
access it, and lock the region registers, right after DRAM is
initialised. A region that is already active and locked is kept if it is
identical, otherwise the SPL stops. The SPL also stops if the region does
not lie inside the DRAM.

Other boards and configurations without CONFIG_SPL_OPTEE_IMAGE are
unchanged.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/mach-aspeed/ast2600/Kconfig | 13 ++++++-
 arch/arm/mach-aspeed/ast2600/spl.c   | 58 +++++++++++++++++++++++++++-
 2 files changed, 68 insertions(+), 3 deletions(-)

diff --git a/arch/arm/mach-aspeed/ast2600/Kconfig b/arch/arm/mach-aspeed/ast2600/Kconfig
index c622c977429..bde5a0066e9 100644
--- a/arch/arm/mach-aspeed/ast2600/Kconfig
+++ b/arch/arm/mach-aspeed/ast2600/Kconfig
@@ -13,13 +13,22 @@ config TARGET_EVB_AST2600
 	  20 pin JTAG, pinouts for 14 I2Cs, 3 SPIs and eSPI, 8 PWMs.
 
 config ASPEED_AST2600_OPTEE_TZDRAM_BASE
-	hex "Base address of the OP-TEE TrustZone DRAM"
-	depends on SPL_OPTEE_IMAGE
+	hex "Base address of the OP-TEE TrustZone DRAM" if SPL_OPTEE_IMAGE
+	default 0x0 if !SPL_OPTEE_IMAGE
 	help
 	  Physical base address of the DRAM reserved for OP-TEE. It is the
 	  OP-TEE entry point that the secondary CPU is released to. It must
 	  match the load and entry addresses of the OP-TEE image in the FIT.
 
+config ASPEED_AST2600_OPTEE_TZDRAM_SIZE
+	hex "Size of the OP-TEE TrustZone DRAM" if SPL_OPTEE_IMAGE
+	default 0x0
+	help
+	  Size of the DRAM reserved for OP-TEE, starting at
+	  ASPEED_AST2600_OPTEE_TZDRAM_BASE. The SPL protects this region from
+	  the Non-secure world before the OP-TEE image is loaded. It must be
+	  a multiple of 4 KiB and lie inside the DRAM.
+
 source "board/aspeed/evb_ast2600/Kconfig"
 
 endif
diff --git a/arch/arm/mach-aspeed/ast2600/spl.c b/arch/arm/mach-aspeed/ast2600/spl.c
index 60f2c5d291e..6708188903f 100644
--- a/arch/arm/mach-aspeed/ast2600/spl.c
+++ b/arch/arm/mach-aspeed/ast2600/spl.c
@@ -4,18 +4,74 @@
  */
 #include <debug_uart.h>
 #include <dm.h>
+#include <hang.h>
 #include <spl.h>
 #include <init.h>
 #include <linux/err.h>
 #include <asm/io.h>
 #include <asm/arch/scu_ast2600.h>
+#include <asm/global_data.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+#define TZ_BASE			CONFIG_ASPEED_AST2600_OPTEE_TZDRAM_BASE
+#define TZ_SIZE			CONFIG_ASPEED_AST2600_OPTEE_TZDRAM_SIZE
+
+/* AHB controller TrustZone memory region 1, AST2600 A3 datasheet v1.2 */
+#define AHBC_BASE		0x1e600000
+#define AHBC_TZ_WR_PROT		0x204
+#define AHBC_TZ_WR_PROT_RGN1	BIT(16)
+#define AHBC_TZ_RGN1_START	0x300
+#define AHBC_TZ_RGN1_END	0x304
+#define AHBC_TZ_RGN1_MASTER	0x308
+#define AHBC_TZ_RGN_EN		BIT(0)
+#define AHBC_TZ_MASTER_CPU	BIT(5)	/* DRAM REQ5, CPU read/write */
+
+static_assert(!IS_ENABLED(CONFIG_SPL_OPTEE_IMAGE) ||
+	      (TZ_BASE && TZ_SIZE && !(TZ_BASE & 0xfff) && !(TZ_SIZE & 0xfff)));
+static_assert(!IS_ENABLED(CONFIG_SPL_OPTEE_IMAGE) ||
+	      (u64)TZ_BASE + TZ_SIZE <= BIT_ULL(32));
+
+/*
+ * Allow only the CPU to access the OP-TEE DRAM and lock the region before the
+ * image is loaded. An identical region that is already active is kept.
+ */
+static void protect_tzdram(void)
+{
+	void __iomem *ahbc = (void __iomem *)AHBC_BASE;
+	u32 start = TZ_BASE | AHBC_TZ_RGN_EN;
+	u32 end = TZ_BASE + TZ_SIZE - 0x1000;
+
+	if (!(readl(ahbc + AHBC_TZ_WR_PROT) & AHBC_TZ_WR_PROT_RGN1) &&
+	    !(readl(ahbc + AHBC_TZ_RGN1_START) & AHBC_TZ_RGN_EN)) {
+		writel(AHBC_TZ_MASTER_CPU, ahbc + AHBC_TZ_RGN1_MASTER);
+		writel(end, ahbc + AHBC_TZ_RGN1_END);
+		writel(start, ahbc + AHBC_TZ_RGN1_START);
+	}
+	if (readl(ahbc + AHBC_TZ_RGN1_START) != start ||
+	    readl(ahbc + AHBC_TZ_RGN1_END) != end ||
+	    readl(ahbc + AHBC_TZ_RGN1_MASTER) != AHBC_TZ_MASTER_CPU)
+		hang();
+
+	writel(AHBC_TZ_WR_PROT_RGN1, ahbc + AHBC_TZ_WR_PROT);
+	if (!(readl(ahbc + AHBC_TZ_WR_PROT) & AHBC_TZ_WR_PROT_RGN1))
+		hang();
+}
 
 void board_init_f(ulong dummy)
 {
 	spl_early_init();
 	preloader_console_init();
 	timer_init();
-	dram_init();
+	if (!IS_ENABLED(CONFIG_SPL_OPTEE_IMAGE)) {
+		dram_init();
+		return;
+	}
+
+	if (dram_init() || (u64)TZ_BASE < (u64)CFG_SYS_SDRAM_BASE ||
+	    (u64)TZ_BASE + TZ_SIZE > (u64)CFG_SYS_SDRAM_BASE + gd->ram_size)
+		hang();
+	protect_tzdram();
 }
 
 /*
-- 
2.47.3

