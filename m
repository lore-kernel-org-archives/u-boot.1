Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1021606A330
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XWiZ4qYI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7nxxD4r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 38E7C6074F;
	Mon, 14 Dec 2026 06:31:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d-RU57nP1Nwu; Mon, 14 Dec 2026 06:31:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39F0960710
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797229916;
	b=ooAK3wLCfQgSDjO2ektupbpgZ/KYeVgwjKN1f9Wj/cJwnCC5Y0aaP7oyHrdKBC2qXwUf
	 eR9psjPwFZoBsH1faLTsDolUE2L5pvlrNb2XP91T+68LLVAUiuyhlZr/SmtoRf9I/io0B
	 L3l6TkmluYHvtCOcTdDc4ZWKuqqKdHidmq9DIuL4qqLdj6StkJDMhnN/HDj18u3j1qe3v
	 SRndSFXTu3+8qWpdvLTclKIn58nJig1E8hD78Yaee/FmRMg1Volx+BuuVNEbvPa5lOQd9
	 eZzwWdiF1KC7k3VYDGJ3O0jXC2JNdkAQJgg0wWTnzK/IOjVzbRXbzN5pebjMzRjomnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797229916;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:X-Google-Original-From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=f7w2dASWQ782YM78PB2b6Ma+2bHNh1wSDxSuN0Oe2vU=;
	b=ri7BahZx5TEJk7FLqZny05ibFaOHl/wcRdy/7auUO6R4av5Fd1Li4ekbdNwOVHlFaveD
	 CodjD5CTslVDlZ9UL77cdDISCtERDjmQ462HtDvkTKZMWmiPzqKkrCcPez3SoqaGH29Hp
	 s93SBIHlD1fBK/hLP0HvpiewSS4S7OrN286mBomFGHgFEMMgnWu+eP9KK1eH4tQxV3eLo
	 7xcV89QIDnSqx1mmhfjM9N672s+ujWm3yVmiJoL5xSvpj8JQuRigWKfQCWcmdemRc8zCi
	 XhQJAdRJE9DdxcpAjXj122TY6Drf4216n64rCOBbsiUGtjSKJUtmX9o+YHAe1T1xunA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7nxxD4r;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797229916;
	bh=f7w2dASWQ782YM78PB2b6Ma+2bHNh1wSDxSuN0Oe2vU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XWiZ4qYImGkW15h2sLfX9sld+hb+oDUgBjtfo5z1WLAx0/3r+JY+VXL7SWuazS1lw
	 xSDBi14wIDd8dVjSLuUGAm/l2xEAT2PTGpAMZQTC25U+kUAmxPdtKJrKoEzqHjmzYh
	 RwADx28g1s6rqMX/gR7GWRNsix3+Cop3DPtryP5Qhy1Tze+hA5JSDUGDdP/AYJke1u
	 0q2CGVZ8FZM5/idFyiPaBXMlBDiQ+r4V7/v/si02s4A8SBkkY9BfqZmaC70J1w9q5L
	 MfLvWU4udL90hAaHXdkJuYkvAg60aZzTj5htPnpQjZkdo2oddJWUStHzPKc9gwYAw+
	 BOfmw0DtlezDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39F0960710;
	Mon, 14 Dec 2026 06:31:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EEDEB111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:07:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D4A9A6070E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:07:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nc07D8s61fjr for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 06:07:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39EC560606
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com;
 envelope-from=chou.cosmo@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=a7nxxD4r
Received: from mail-pg1-x52d.google.com (mail-pg1-x52d.google.com
 [IPv6:2607:f8b0:4864:20::52d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 39EC560606
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:07:29 +0000 (UTC)
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ce1bc747a59so743133a12.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 22:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797228449; x=1797833249;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f7w2dASWQ782YM78PB2b6Ma+2bHNh1wSDxSuN0Oe2vU=;
 b=a7nxxD4r6H4X0y7dcvqD6Ey4++uPOZp91vyhBLYqS/tfffcZPYAF1ENg8T4Hgz5J3H
 5AF9UV//3cj4L0MDSYe4jIIe4GSnC1ICkv9PuK/tds1BgNRsTgOjAbuEw+anfjIjU7h6
 q389wI5/PV8To7LPZRxSbX0Ag+J7brX7hISiGhTAfnppUyREJ/jdpK0FNnTIlBZe7gyj
 3Kv14ChjdSjnHNszm4bDHwwadz49ijK4pU87foj+oRyHqUClE1AjJWY+YYJRmCOomW5W
 4KxN6fLLcff2OXoLmD/8PKr7oOsagVFfS3cqleYadbiyboPhKacK8N3tWFltaAffGxEL
 35ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797228449; x=1797833249;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f7w2dASWQ782YM78PB2b6Ma+2bHNh1wSDxSuN0Oe2vU=;
 b=czD/zvD9oZVmPNsCReuIwVpYAtJmLq0nTU7F+KA+PVjz2hH7/D94JOl9fSxsStkrO/
 C993dgC2fSfCVe1oxSvvACHHfTzH3k86c26ed4Nx17hVt+71Z/kR6gk9j1Q/z0+reLFc
 wlceJZI754C/fR0FtMmv5UnlEK5a4z82hU2HyPQNerD3Z6yvp/mHinG4amaqkLqLKr7u
 RlOUh/BXahAKeFBjzCJgLVHiqgQVXfH9NjuPPMca7LU2uu/wV52iO1yOdh5DM3/uTDeN
 A00SMWzHXdcf7REdHKRUBitMRE61ZtPxyZVAdikEg2/Mjslm8KA3uoVPw4OFBGnvgiDS
 A9fQ==
X-Gm-Message-State: APuU4Z/CMp9GFMpgfDUUig9Ag/fY3T7VbP0jP4gj3L7E3MULP54t09+J
 S6/OFczIIXvJLuJ753zK6njX7CrMyymfST7pJVN8XH3MI6uQCJpNClkQDmTf9w==
X-Gm-Gg: AZFdTZfKrkR6Q6utjfqJPDbsdiHjyNt+fYkcriyJPldR6oqd1C3R4vFy/UcB6u5spXx
 pytN+3dDvBuZUncOAjrakR5tUuKxSu+ZzR3Wtjul8tp7cxpuyh9mcaJ+YzMoxCC7YNDW76dhvAx
 tWXf/dbH60S/hn8DIbF5UDrq3TUibWC0n8TXFeTALFJh4pC9p7UsXMrzx6iCv4I6ixga6TDSpMu
 0ajjMToSZWLjlXRcpwmRuolK3REK8JKy5pT1Vjpv190UrRlCl//PR/57g9W6yq+FqKe2HfBacGh
 1UGQbHTUW2lVAO4llkjrRTNLG/q4RXUq1k0A5mb8nvRkFpcQO6X8t7uiwsJ5qoCUO4+8YEok6Qz
 A35By4wSOBX1ItQe3SKAMwr+E9nvEznmfMoexUn12PsU5gxnc406LdCYvUP5MeDGgsw0NIJGm2O
 IsRRsZAfUTXvEHdHX6xJOrAcIMhiKFMP6ss2IgagqBav4FmACqGzm7CqnZpp7K6ngZy+7MD2apG
 UiIaT2rtBtS9eoQdWeMRpiigc5xEiF3Udm7NL1zYYrJYLgOnwrMu/yFV9mfh1+pFQIxItYy+aAC
 2APD6ew/VtYFyPoSfRthZ8Lzo+/TU52fc7sYP78wGj1NiVdpO2wcyKmEFW3wMy9kIwwiBR44njR
 QrpMu
X-Received: by 2002:a05:6a20:c884:b0:3fa:7d10:d1d0 with SMTP id
 adf61e73a8af0-42341f1ac3fmr4417699637.15.1797228448867; 
 Sun, 13 Dec 2026 22:07:28 -0800 (PST)
Received: from cosmo-ubuntu-2404.. (61-220-246-151.hinet-ip.hinet.net.
 [61.220.246.151]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1bbc0064csm2484472a12.28.2026.12.13.22.07.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:07:28 -0800 (PST)
From: Cosmo Chou <chou.cosmo@gmail.com>
X-Google-Original-From: Cosmo Chou <cosmo.chou@quantatw.com>
To: u-boot@lists.u-boot-project.org, ryan_chen@aspeedtech.com,
 chiawei_wang@aspeedtech.com
Cc: BMC-SW@aspeedtech.com, joel@jms.id.au, trini@konsulko.com,
 ilias.apalodimas@linaro.org, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, cosmo.chou@quantatw.com, Cosmo Chou <chou.cosmo@gmail.com>
Subject: [PATCH] ram: aspeed: ast2700: fix the DRAM size with ECC enabled
Date: Mon, 14 Dec 2026 14:06:59 +0800
Message-ID: <20261214060659.630228-1-cosmo.chou@quantatw.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 06:31:53 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cosmo Chou <chou.cosmo@gmail.com>

When the boot MCU enables ECC, the check bytes are stored above the
protected range programmed in ecc_addr_range, but the driver still
reports the DRAM size minus the VGA memory, so U-Boot and Linux use
the check byte area as normal memory.

Report the protected range instead, which already excludes the VGA
memory, and skip the size detection. Align it down to 1 MiB, as it is
only 16-byte aligned.

Signed-off-by: Cosmo Chou <chou.cosmo@gmail.com>
---
 arch/arm/include/asm/arch-aspeed/sdram.h    | 3 +++
 arch/riscv/include/asm/arch-ast2700/sdram.h | 3 +++
 drivers/ram/aspeed/sdram_ast2700.c          | 8 ++++++++
 3 files changed, 14 insertions(+)

diff --git a/arch/arm/include/asm/arch-aspeed/sdram.h b/arch/arm/include/asm/arch-aspeed/sdram.h
index daf48dd6ed1..a8776a32036 100644
--- a/arch/arm/include/asm/arch-aspeed/sdram.h
+++ b/arch/arm/include/asm/arch-aspeed/sdram.h
@@ -84,6 +84,9 @@ struct sdrammc_regs {
 #define DRAMC_IRQSTA_MR_DONE			BIT(1)
 #define DRAMC_IRQSTA_PHY_INIT_DONE		BIT(0)
 
+/* offset 0x10 */
+#define DRAMC_MCFG_ECC_EN			BIT(6)
+
 /* offset 0x14 */
 #define DRAMC_MCTL_WB_SOFT_RESET		BIT(24)
 #define DRAMC_MCTL_PHY_CLK_DIS			BIT(18)
diff --git a/arch/riscv/include/asm/arch-ast2700/sdram.h b/arch/riscv/include/asm/arch-ast2700/sdram.h
index daf48dd6ed1..a8776a32036 100644
--- a/arch/riscv/include/asm/arch-ast2700/sdram.h
+++ b/arch/riscv/include/asm/arch-ast2700/sdram.h
@@ -84,6 +84,9 @@ struct sdrammc_regs {
 #define DRAMC_IRQSTA_MR_DONE			BIT(1)
 #define DRAMC_IRQSTA_PHY_INIT_DONE		BIT(0)
 
+/* offset 0x10 */
+#define DRAMC_MCFG_ECC_EN			BIT(6)
+
 /* offset 0x14 */
 #define DRAMC_MCTL_WB_SOFT_RESET		BIT(24)
 #define DRAMC_MCTL_PHY_CLK_DIS			BIT(18)
diff --git a/drivers/ram/aspeed/sdram_ast2700.c b/drivers/ram/aspeed/sdram_ast2700.c
index 8605a92abb2..a145b767483 100644
--- a/drivers/ram/aspeed/sdram_ast2700.c
+++ b/drivers/ram/aspeed/sdram_ast2700.c
@@ -11,6 +11,7 @@
 #include <linux/bitfield.h>
 #include <linux/delay.h>
 #include <linux/err.h>
+#include <linux/kernel.h>
 #include <linux/sizes.h>
 #include <ram.h>
 
@@ -162,6 +163,13 @@ static int sdrammc_calc_size(struct sdrammc *sdrammc)
 		{ 0x80000000UL,	{472, 880} }, /* 2GB */
 	};
 
+	/* only the ECC protected range is usable */
+	if (readl(&regs->mcfg) & DRAMC_MCFG_ECC_EN) {
+		sdrammc->info.base = CFG_SYS_SDRAM_BASE;
+		sdrammc->info.size = ALIGN_DOWN((size_t)readl(&regs->ecc_addr_range) << 4, SZ_1M);
+		return 0;
+	}
+
 	/* Configure ram size to max to enable whole area */
 	val = readl(&regs->mcfg);
 	val &= ~(0x7 << 2);
-- 
2.43.0

