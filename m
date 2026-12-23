Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94760606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=meFOoToF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fn6AkJij
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A4E140BB3;
	Wed, 23 Dec 2026 20:14:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FTXZ2bMCKbzT; Wed, 23 Dec 2026 20:14:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E6DB740BF5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056881;
	b=TUR7MiHFqtEQ1X0Vf00hBbMrqGoR/IEBXlLIC9imCgtgEK6UeBii8EgJvNjWeuhvIjpt
	 08B8KEYC2Hweb3bza/A5FD2iRn6+a30vrSes5qA7OS663THoe5puI5oajPhsPA0tX1Ft8
	 QudGgRHXGqkYpkUw3DUnAibUBcOYMSZENcxXnib6MwrxNFOXzKyzIkOHnRgL0HVgb0i4S
	 35mHhWnavK9rNHLXIJUkFGtL0EAa5do9O5U9tTbdBk/A8n5SlZafP3FOxOgujgFjPFXWh
	 cKdqEWftEGPT0XRqL7av59KUKhvsuFv0LFZMqbejwEjfhuv5DOvjACdll9hLDmHTofA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056881;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=WLFd3lsPAWNc0nhBkm4sli2gIpohtx3mYKGxEMtJb8U=;
	b=M2I72KeD4Nu1oNODiJxyZjpstur7JAfPYZf3c4aDBZRX6aBNgM8QKP+DE0gRFs5nF1+I
	 z7M2QKhWwkoOUJmcaMac5LQ9XZd0XHWyuD2QFuYk6OUp3SHYCkTnHeIWg9jU4mqgT9y4n
	 P+JoSqq65QCt5sUzaJR/uQtwqH9ny514iPkWXElPuBNuWFu7F9GWxkYi3c1HdivVOKxdu
	 5Ucah2EnvlDMKJElvpZUCuQbL7WZZEaFvR6BAbSCoCuTD/IH2+XP9IVmxmj12iZY3cdg5
	 x5ZqLmhBVHbSf8i2m3gzmelra3JPt3BqVxbcSjRc+nuSQQI32XSO6r8FORi18dVDz2w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056881;
	bh=WLFd3lsPAWNc0nhBkm4sli2gIpohtx3mYKGxEMtJb8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=meFOoToFHzRkaMrUdc3szxc+oyXvbw+PXap//p84p58q8uPNTK+CechTwvdLG9h3K
	 YgUPV35r9fT0hHZNOl/+CRxxRUgP4QhscnaN+VC3jkNcCtahalG+ULF7N6wx3MoUaz
	 fYUHFG8pQvCdkDbBMKEyIRAwxGChiHwsYUvgpcvp24B3xM7mk4CJLVFcsbieHEYX7Y
	 KeiMMHmHrXKd15I7di8W3Po5018tEtf2WFNXrUC77wv1I5S8tbv7vfsJqiQHtqBjkJ
	 6fyVc5ZjzAVjIN17Jq6qM85xiiRDnuLxY6d3kOeFlDXebLylBjN59D50DHaKjpCZEl
	 Z2fXbWSUCJC5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6DB740BF5;
	Wed, 23 Dec 2026 20:14:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AA543F1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8901F80E95
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xXObL5y7XRMA for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:56:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3A60B80FB0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=fn6AkJij
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A60B80FB0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EA8F5618F1;
 Wed, 23 Dec 2026 19:56:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 001191F000DD;
 Wed, 23 Dec 2026 19:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055804;
 bh=WLFd3lsPAWNc0nhBkm4sli2gIpohtx3mYKGxEMtJb8U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fn6AkJij727Yt4uWdu8G/PF5WdxcOg8ip0zEUJmJFF1tYRXU01BO/2Qe4+RGTxP3o
 fpBPz5sBkR/x6LAyrv40xVwLfEgE1338gbVbfTOn6EKkcUlINaZ6+MDNjF5e/tHfU6
 39i3keTeTHwDbrs2SBeo88MY9F4Rx7wj4cuFr+Y9JJ8epv0Hu8cvCUSv32SOV7+XGm
 AQem7TlA0wA+PGOjhkABM115thBOgvXjPilndKvBsl67AK15eG/X0ZWevC+3/rTngU
 lqQg6XIApLeOsvWBnpPsZwjX0j05yNgYH0830XlO4wHDqqjjRnuZwAl8pJPfK3x/fb
 dPdk9bUKlX7iQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7C60157136;
 Wed, 23 Dec 2026 19:56:42 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 11:55:36 -0800
Subject: [PATCH 4/8] ARM: tegra20: warmboot: save the PLLX and SDRAM
 settings for LP0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-tegra-lp0-v1-4-635d7889fcad@proton.me>
References: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
In-Reply-To: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
To: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=16042;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=vdnGqxuIa0pqTQpDQ8WAmmViyK/GnDGQyROXiZO6qWs=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk66mUrL3Bk/jy1TmHmKec7gfdiTsrcPb9z331WlUfXj
 TXyrFX+dJSyMIhxMciKKbKwNhimzj/BFlCoP+8QzBxWJpAhDFycAjCRkgUM/3QVWZZ8NFnc2v/s
 4JOmXX+nmJ19Lc82ue/ZnojvS3luF1cy/FN8nOmXbSRdv5stdc2KiJeWv41+Ho2c/MBR5Ya1E4d
 0BD8A
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 20:14:26 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: jerome.berclaz@proton.me
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jerome Berclaz <jerome.berclaz@proton.me>

On LP0 exit, the Tegra20 boot ROM restores PLLX and brings SDRAM out of
self-refresh with the settings in the PMC scratch registers before it
runs the warm boot code. warmboot_save_sdram_params() only fills
SCRATCH2, SCRATCH4 and SCRATCH24, and init_pmc_scratch() clears
SCRATCH1-23 at boot, so the boot ROM finds zero SDRAM timings and the
system never comes back from LP0. The NVIDIA downstream kernel filled
the other registers itself (pm-t2.c), which the mainline kernel does
not.

Fill SCRATCH3, SCRATCH5-23, SCRATCH25, SCRATCH35, SCRATCH36 and
SCRATCH40 the way the downstream kernel does, from the live clock, EMC,
MC, AHB and pad registers. warmboot_avp also reads the PLLX settings
from SCRATCH3.

The table is the one of the downstream kernel, with the same register
addresses (the downstream AHB base is 0x6000c004, so its offset 0xdc
becomes 0xe0 here).

This overwrites the ODMDATA copy that init_pmc_scratch() leaves in
SCRATCH20, as the downstream kernel did. Only the kernel's
TEGRA_DEBUG_UART_AUTO_ODMDATA low-level debug option reads it from
there.

Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 arch/arm/include/asm/arch-tegra20/tegra.h |   1 +
 arch/arm/mach-tegra/tegra20/warmboot.c    | 302 ++++++++++++++++++++++++++++++
 2 files changed, 303 insertions(+)

diff --git a/arch/arm/include/asm/arch-tegra20/tegra.h b/arch/arm/include/asm/arch-tegra20/tegra.h
index 3fecbcdb6..1244654d9 100644
--- a/arch/arm/include/asm/arch-tegra20/tegra.h
+++ b/arch/arm/include/asm/arch-tegra20/tegra.h
@@ -9,6 +9,7 @@
 
 #define NV_PA_SDRAM_BASE	0x00000000
 #define NV_PA_MC_BASE		0x7000F000
+#define NV_PA_AHB_BASE		0x6000C000
 
 #include <asm/arch-tegra/tegra.h>
 
diff --git a/arch/arm/mach-tegra/tegra20/warmboot.c b/arch/arm/mach-tegra/tegra20/warmboot.c
index 153d74e03..4e50c2ece 100644
--- a/arch/arm/mach-tegra/tegra20/warmboot.c
+++ b/arch/arm/mach-tegra/tegra20/warmboot.c
@@ -6,6 +6,7 @@
 
 #include <asm/global_data.h>
 #include <asm/io.h>
+#include <linux/bitops.h>
 #include <linux/errno.h>
 #include <asm/arch/clock.h>
 #include <asm/arch/emc.h>
@@ -115,6 +116,305 @@ union scratch24_reg {
 	u32 word;
 };
 
+/*
+ * On LP0 exit the boot ROM restores PLLX and brings SDRAM out of self-refresh
+ * with the settings in these PMC scratch registers. Each field is copied from
+ * a live register: bits [start, end] of addr go to bit dst of the scratch
+ * register. The layout is the one of the NVIDIA downstream kernel (pm-t2.c).
+ */
+struct pmc_scratch_field {
+	u32 addr;
+	u32 mask;
+	u8 shift_src;
+	u8 shift_dst;
+};
+
+#define field(reg, start, end, dst)					\
+	{								\
+		.addr = (reg),						\
+		.mask = GENMASK((end) - (start), 0),			\
+		.shift_src = (start),					\
+		.shift_dst = (dst),					\
+	}
+
+static const struct pmc_scratch_field pllx[] = {
+	field(NV_PA_CLK_RST_BASE + 0xe0, 20, 22, 15), /* PLLX_DIVP */
+	field(NV_PA_CLK_RST_BASE + 0xe0, 8, 17, 5), /* PLLX_DIVN */
+	field(NV_PA_CLK_RST_BASE + 0xe0, 0, 4, 0), /* PLLX_DIVM */
+	field(NV_PA_CLK_RST_BASE + 0xe4, 8, 11, 22), /* PLLX_CPCON */
+	field(NV_PA_CLK_RST_BASE + 0xe4, 4, 7, 18), /* PLLX_LFCON */
+	field(NV_PA_APB_MISC_BASE + 0x8e4, 24, 27, 27), /* XM2CFGC_VREF_DQ */
+	field(NV_PA_APB_MISC_BASE + 0x8c8, 3, 3, 26), /* XM2CFGC_SCHMT_EN */
+	field(NV_PA_APB_MISC_BASE + 0x8d0, 2, 2, 31), /* XM2CLKCFG_PREEMP_EN */
+};
+
+static const struct pmc_scratch_field emc_0[] = {
+	field(NV_PA_EMC_BASE + 0x3c, 0, 4, 27), /* R2W */
+	field(NV_PA_EMC_BASE + 0x34, 0, 5, 15), /* RAS */
+	field(NV_PA_EMC_BASE + 0x2c, 0, 5, 0), /* RC */
+	field(NV_PA_EMC_BASE + 0x30, 0, 8, 6), /* RFC */
+	field(NV_PA_EMC_BASE + 0x38, 0, 5, 21), /* RP */
+};
+
+static const struct pmc_scratch_field emc_1[] = {
+	field(NV_PA_EMC_BASE + 0x44, 0, 4, 5), /* R2P */
+	field(NV_PA_EMC_BASE + 0x4c, 0, 5, 15), /* RD_RCD */
+	field(NV_PA_EMC_BASE + 0x54, 0, 3, 27), /* RRD */
+	field(NV_PA_EMC_BASE + 0x48, 0, 4, 10), /* W2P */
+	field(NV_PA_EMC_BASE + 0x40, 0, 4, 0), /* W2R */
+	field(NV_PA_EMC_BASE + 0x50, 0, 5, 21), /* WR_RCD */
+};
+
+static const struct pmc_scratch_field emc_2[] = {
+	field(NV_PA_EMC_BASE + 0x2b8, 2, 2, 31), /* CLKCHANGE_SR_ENABLE */
+	field(NV_PA_EMC_BASE + 0x2b8, 10, 10, 30), /* USE_ADDR_CLK */
+	field(NV_PA_EMC_BASE + 0x80, 0, 4, 25), /* PCHG2PDEN */
+	field(NV_PA_EMC_BASE + 0x64, 0, 3, 12), /* QRST */
+	field(NV_PA_EMC_BASE + 0x68, 0, 3, 16), /* QSAFE */
+	field(NV_PA_EMC_BASE + 0x60, 0, 3, 8), /* QUSE */
+	field(NV_PA_EMC_BASE + 0x6c, 0, 4, 20), /* RDV */
+	field(NV_PA_EMC_BASE + 0x58, 0, 3, 0), /* REXT */
+	field(NV_PA_EMC_BASE + 0x5c, 0, 3, 4), /* WDV */
+};
+
+static const struct pmc_scratch_field emc_3[] = {
+	field(NV_PA_EMC_BASE + 0x74, 0, 3, 16), /* BURST_REFRESH_NUM */
+	field(NV_PA_EMC_BASE + 0x7c, 0, 3, 24), /* PDEX2RD */
+	field(NV_PA_EMC_BASE + 0x78, 0, 3, 20), /* PDEX2WR */
+	field(NV_PA_EMC_BASE + 0x70, 0, 4, 0), /* REFRESH_LO */
+	field(NV_PA_EMC_BASE + 0x70, 5, 15, 5), /* REFRESH */
+	field(NV_PA_EMC_BASE + 0xa0, 0, 3, 28), /* TCLKSTABLE */
+};
+
+static const struct pmc_scratch_field emc_4[] = {
+	field(NV_PA_EMC_BASE + 0x84, 0, 4, 0), /* ACT2PDEN */
+	field(NV_PA_EMC_BASE + 0x88, 0, 4, 5), /* AR2PDEN */
+	field(NV_PA_EMC_BASE + 0x8c, 0, 5, 10), /* RW2PDEN */
+	field(NV_PA_EMC_BASE + 0x94, 0, 3, 28), /* TCKE */
+	field(NV_PA_EMC_BASE + 0x90, 0, 11, 16), /* TXSR */
+};
+
+static const struct pmc_scratch_field emc_5[] = {
+	field(NV_PA_EMC_BASE + 0x8, 10, 10, 30), /* AP_REQ_BUSY_CTRL */
+	field(NV_PA_EMC_BASE + 0x8, 24, 24, 31), /* CFG_PRIORITY */
+	field(NV_PA_EMC_BASE + 0x8, 2, 2, 26), /* FORCE_UPDATE */
+	field(NV_PA_EMC_BASE + 0x8, 4, 4, 27), /* MRS_WAIT */
+	field(NV_PA_EMC_BASE + 0x8, 5, 5, 28), /* PERIODIC_QRST */
+	field(NV_PA_EMC_BASE + 0x8, 9, 9, 29), /* READ_DQM_CTRL */
+	field(NV_PA_EMC_BASE + 0x8, 0, 0, 24), /* READ_MUX */
+	field(NV_PA_EMC_BASE + 0x8, 1, 1, 25), /* WRITE_MUX */
+	field(NV_PA_EMC_BASE + 0xa4, 0, 3, 6), /* TCLKSTOP */
+	field(NV_PA_EMC_BASE + 0xa8, 0, 13, 10), /* TREFBW */
+	field(NV_PA_EMC_BASE + 0x9c, 0, 5, 0), /* TRPAB */
+};
+
+static const struct pmc_scratch_field emc_6[] = {
+	field(NV_PA_EMC_BASE + 0xfc, 0, 1, 0), /* DQSIB_DLY_MSB_BYTE_0 */
+	field(NV_PA_EMC_BASE + 0xfc, 8, 9, 2), /* DQSIB_DLY_MSB_BYTE_1 */
+	field(NV_PA_EMC_BASE + 0xfc, 16, 17, 4), /* DQSIB_DLY_MSB_BYTE_2 */
+	field(NV_PA_EMC_BASE + 0xfc, 24, 25, 6), /* DQSIB_DLY_MSB_BYTE_3 */
+	field(NV_PA_EMC_BASE + 0x110, 0, 1, 8), /* QUSE_DLY_MSB_BYTE_0 */
+	field(NV_PA_EMC_BASE + 0x110, 8, 9, 10), /* QUSE_DLY_MSB_BYTE_1 */
+	field(NV_PA_EMC_BASE + 0x110, 16, 17, 12), /* QUSE_DLY_MSB_BYTE_2 */
+	field(NV_PA_EMC_BASE + 0x110, 24, 25, 14), /* QUSE_DLY_MSB_BYTE_3 */
+	field(NV_PA_EMC_BASE + 0xac, 0, 3, 22), /* QUSE_EXTRA */
+	field(NV_PA_EMC_BASE + 0x98, 0, 5, 16), /* TFAW */
+	field(NV_PA_APB_MISC_BASE + 0x8e4, 5, 5, 30), /* XM2CFGC_VREF_DQ_EN */
+	field(NV_PA_APB_MISC_BASE + 0x8e4, 16, 19, 26), /* XM2CFGC_VREF_DQS */
+};
+
+static const struct pmc_scratch_field emc_dqsib_dly[] = {
+	field(NV_PA_EMC_BASE + 0xf8, 0, 31, 0), /* DQSIB_DLY_BYTE_0-3 */
+};
+
+static const struct pmc_scratch_field emc_quse_dly[] = {
+	field(NV_PA_EMC_BASE + 0x10c, 0, 31, 0), /* QUSE_DLY_BYTE_0-3 */
+};
+
+static const struct pmc_scratch_field emc_clktrim[] = {
+	field(NV_PA_EMC_BASE + 0x2d0, 0, 29, 0), /* DATA0-3, MCLK_ADDR_CLKTRIM */
+};
+
+static const struct pmc_scratch_field emc_autocal_fbio[] = {
+	field(NV_PA_EMC_BASE + 0x2a4, 29, 29, 29), /* AUTO_CAL_ENABLE */
+	field(NV_PA_EMC_BASE + 0x2a4, 30, 30, 30), /* AUTO_CAL_OVERRIDE */
+	field(NV_PA_EMC_BASE + 0x2a4, 8, 12, 14), /* AUTO_CAL_PD_OFFSET */
+	field(NV_PA_EMC_BASE + 0x2a4, 0, 4, 9), /* AUTO_CAL_PU_OFFSET */
+	field(NV_PA_EMC_BASE + 0x2a4, 16, 25, 19), /* AUTO_CAL_STEP */
+	field(NV_PA_EMC_BASE + 0xf4, 16, 16, 0), /* CFG_DEN_EARLY */
+	field(NV_PA_EMC_BASE + 0x104, 8, 8, 8), /* CTT_TERMINATION */
+	field(NV_PA_EMC_BASE + 0x104, 7, 7, 7), /* DIFFERENTIAL_DQS */
+	field(NV_PA_EMC_BASE + 0x104, 9, 9, 31), /* DQS_PULLD */
+	field(NV_PA_EMC_BASE + 0x104, 0, 1, 4), /* DRAM_TYPE */
+	field(NV_PA_EMC_BASE + 0x104, 4, 4, 6), /* DRAM_WIDTH */
+	field(NV_PA_EMC_BASE + 0x114, 0, 2, 1), /* CFG_QUSE_LATE */
+};
+
+static const struct pmc_scratch_field emc_autocal_interval[] = {
+	field(NV_PA_EMC_BASE + 0x2a8, 0, 27, 0), /* AUTOCAL_INTERVAL */
+	field(NV_PA_EMC_BASE + 0x2b8, 1, 1, 29), /* CLKCHANGE_PD_ENABLE */
+	field(NV_PA_EMC_BASE + 0x2b8, 0, 0, 28), /* CLKCHANGE_REQ_ENABLE */
+	field(NV_PA_EMC_BASE + 0x2b8, 8, 9, 30), /* PIN_CONFIG */
+};
+
+static const struct pmc_scratch_field emc_cfgs[] = {
+	field(NV_PA_EMC_BASE + 0x10, 8, 9, 3), /* EMEM_BANKWIDTH */
+	field(NV_PA_EMC_BASE + 0x10, 0, 2, 0), /* EMEM_COLWIDTH */
+	field(NV_PA_EMC_BASE + 0x10, 16, 19, 5), /* EMEM_DEVSIZE */
+	field(NV_PA_EMC_BASE + 0x10, 24, 25, 9), /* EMEM_NUMDEV */
+	field(NV_PA_EMC_BASE + 0xc, 24, 24, 21), /* AUTO_PRE_RD */
+	field(NV_PA_EMC_BASE + 0xc, 25, 25, 22), /* AUTO_PRE_WR */
+	field(NV_PA_EMC_BASE + 0xc, 16, 16, 20), /* CLEAR_AP_PREV_SPREQ */
+	field(NV_PA_EMC_BASE + 0xc, 29, 29, 23), /* DRAM_ACPD */
+	field(NV_PA_EMC_BASE + 0xc, 30, 30, 24), /* DRAM_CLKSTOP_PDSR_ONLY */
+	field(NV_PA_EMC_BASE + 0xc, 31, 31, 25), /* DRAM_CLKSTOP */
+	field(NV_PA_EMC_BASE + 0xc, 8, 15, 12), /* PRE_IDLE_CYCLES */
+	field(NV_PA_EMC_BASE + 0xc, 0, 0, 11), /* PRE_IDLE_EN */
+	field(NV_PA_EMC_BASE + 0x2bc, 28, 29, 28), /* CFG_DLL_LOCK_LIMIT */
+	field(NV_PA_EMC_BASE + 0x2bc, 6, 7, 30), /* CFG_DLL_MODE */
+	field(NV_PA_MC_BASE + 0x10c, 0, 0, 26), /* LL_CTRL */
+	field(NV_PA_MC_BASE + 0x10c, 1, 1, 27), /* LL_SEND_BOTH */
+};
+
+static const struct pmc_scratch_field emc_adr_cfg1[] = {
+	field(NV_PA_EMC_BASE + 0x14, 8, 9, 8), /* EMEM1_BANKWIDTH */
+	field(NV_PA_EMC_BASE + 0x14, 0, 2, 5), /* EMEM1_COLWIDTH */
+	field(NV_PA_EMC_BASE + 0x14, 16, 19, 10), /* EMEM1_DEVSIZE */
+	field(NV_PA_EMC_BASE + 0x2dc, 24, 28, 0), /* TERM_DRVUP */
+	field(NV_PA_APB_MISC_BASE + 0x8d4, 0, 3, 14), /* XM2COMP_VREF_SEL */
+	field(NV_PA_APB_MISC_BASE + 0x8d8, 16, 18, 21), /* XM2VTTGEN_CAL_DRVDN */
+	field(NV_PA_APB_MISC_BASE + 0x8d8, 24, 26, 18), /* XM2VTTGEN_CAL_DRVUP */
+	field(NV_PA_APB_MISC_BASE + 0x8d8, 1, 1, 30), /* XM2VTTGEN_SHORT_PWRGND */
+	field(NV_PA_APB_MISC_BASE + 0x8d8, 0, 0, 31), /* XM2VTTGEN_SHORT */
+	field(NV_PA_APB_MISC_BASE + 0x8d8, 12, 14, 24), /* XM2VTTGEN_VAUXP_LEVEL */
+	field(NV_PA_APB_MISC_BASE + 0x8d8, 8, 10, 27), /* XM2VTTGEN_VCLAMP_LEVEL */
+};
+
+static const struct pmc_scratch_field emc_digital_dll[] = {
+	field(NV_PA_EMC_BASE + 0x2bc, 1, 1, 23), /* DLI_TRIMMER_EN */
+	field(NV_PA_EMC_BASE + 0x2bc, 0, 0, 22), /* DLL_EN */
+	field(NV_PA_EMC_BASE + 0x2bc, 5, 5, 27), /* DLL_LOWSPEED */
+	field(NV_PA_EMC_BASE + 0x2bc, 2, 2, 24), /* DLL_OVERRIDE_EN */
+	field(NV_PA_EMC_BASE + 0x2bc, 8, 11, 28), /* DLL_UDSET */
+	field(NV_PA_EMC_BASE + 0x2bc, 4, 4, 26), /* PERBYTE_TRIMMER_OVERRIDE */
+	field(NV_PA_EMC_BASE + 0x2bc, 3, 3, 25), /* USE_SINGLE_DLL */
+	field(NV_PA_MC_BASE + 0xc, 0, 21, 0), /* EMEM_SIZE_KB */
+};
+
+static const struct pmc_scratch_field emc_dqs_clktrim[] = {
+	field(NV_PA_EMC_BASE + 0x2d4, 0, 29, 0), /* DQS0-3_CLKTRIM, MCLK */
+	field(NV_PA_APB_MISC_BASE + 0x8e4, 3, 3, 31), /* XM2CFGC_CTT_HIZ_EN */
+	field(NV_PA_APB_MISC_BASE + 0x8e4, 4, 4, 30), /* XM2CFGC_VREF_DQS_EN */
+};
+
+static const struct pmc_scratch_field emc_dq_clktrim[] = {
+	field(NV_PA_EMC_BASE + 0x2d8, 0, 29, 0), /* DQ0-3_CLKTRIM, MCLK */
+	field(NV_PA_APB_MISC_BASE + 0x8e4, 2, 2, 30), /* XM2CFGC_PREEMP_EN */
+	field(NV_PA_APB_MISC_BASE + 0x8e4, 0, 0, 31), /* XM2CFGC_RX_FT_REC_EN */
+};
+
+static const struct pmc_scratch_field emc_dll_xform_dqs[] = {
+	field(NV_PA_EMC_BASE + 0x2bc, 16, 25, 20), /* CFG_DLL_OVERRIDE_VAL */
+	field(NV_PA_EMC_BASE + 0x2c0, 0, 4, 0), /* DQS_MULT */
+	field(NV_PA_EMC_BASE + 0x2c0, 8, 22, 5), /* DQS_OFFS */
+	field(NV_PA_MC_BASE + 0x10c, 31, 31, 30), /* LL_DRAM_INTERLEAVE */
+};
+
+static const struct pmc_scratch_field emc_odt_rw[] = {
+	field(NV_PA_EMC_BASE + 0x2c4, 0, 4, 0), /* QUSE_MULT */
+	field(NV_PA_EMC_BASE + 0x2c4, 8, 22, 5), /* QUSE_OFF */
+	field(NV_PA_EMC_BASE + 0xb4, 31, 31, 29), /* DISABLE_ODT_DURING_READ */
+	field(NV_PA_EMC_BASE + 0xb4, 30, 30, 28), /* B4_READ */
+	field(NV_PA_EMC_BASE + 0xb4, 0, 2, 25), /* RD_DELAY */
+	field(NV_PA_EMC_BASE + 0xb0, 31, 31, 24), /* ENABLE_ODT_DURING_WRITE */
+	field(NV_PA_EMC_BASE + 0xb0, 30, 30, 23), /* B4_WRITE */
+	field(NV_PA_EMC_BASE + 0xb0, 0, 2, 20), /* WR_DELAY */
+};
+
+static const struct pmc_scratch_field arbitration_xbar[] = {
+	field(NV_PA_AHB_BASE + 0xe0, 0, 31, 0), /* AHB_ARBITRATION_XBAR_CTRL */
+};
+
+static const struct pmc_scratch_field emc_zcal[] = {
+	field(NV_PA_EMC_BASE + 0x2e0, 0, 23, 0), /* ZCAL_REF_INTERVAL */
+	field(NV_PA_EMC_BASE + 0x2e4, 0, 7, 24), /* ZCAL_WAIT_CNT */
+};
+
+static const struct pmc_scratch_field emc_ctt_term[] = {
+	field(NV_PA_EMC_BASE + 0x2dc, 15, 19, 26), /* TERM_DRVDN */
+	field(NV_PA_EMC_BASE + 0x2dc, 8, 12, 21), /* TERM_OFFSET */
+	field(NV_PA_EMC_BASE + 0x2dc, 31, 31, 31), /* TERM_OVERRIDE */
+	field(NV_PA_EMC_BASE + 0x2dc, 0, 2, 18), /* TERM_SLOPE */
+	field(NV_PA_EMC_BASE + 0x2e8, 16, 23, 8), /* ZQ_MRW_MA */
+	field(NV_PA_EMC_BASE + 0x2e8, 0, 7, 0), /* ZQ_MRW_OP */
+};
+
+static const struct pmc_scratch_field xm2_cfgd[] = {
+	field(NV_PA_APB_MISC_BASE + 0x8e8, 16, 18, 9), /* CFGD0_DLYIN_TRM */
+	field(NV_PA_APB_MISC_BASE + 0x8e8, 20, 22, 6), /* CFGD1_DLYIN_TRM */
+	field(NV_PA_APB_MISC_BASE + 0x8e8, 24, 26, 3), /* CFGD2_DLYIN_TRM */
+	field(NV_PA_APB_MISC_BASE + 0x8e8, 28, 30, 0), /* CFGD3_DLYIN_TRM */
+	field(NV_PA_APB_MISC_BASE + 0x8e8, 3, 3, 12), /* XM2CFGD_CTT_HIZ_EN */
+	field(NV_PA_APB_MISC_BASE + 0x8e8, 2, 2, 13), /* XM2CFGD_PREEMP_EN */
+	field(NV_PA_APB_MISC_BASE + 0x8e8, 0, 0, 14), /* CM2CFGD_RX_FT_REC_EN */
+};
+
+struct pmc_scratch_reg {
+	const struct pmc_scratch_field *fields;
+	u32 scratch_off;
+	u32 num_fields;
+};
+
+#define scratch(num, field_list)					\
+	{								\
+		.scratch_off = offsetof(struct pmc_ctlr, num),		\
+		.fields = field_list,					\
+		.num_fields = ARRAY_SIZE(field_list),			\
+	}
+
+static const struct pmc_scratch_reg scratch[] = {
+	scratch(pmc_scratch3, pllx),
+	scratch(pmc_scratch5, emc_0),
+	scratch(pmc_scratch6, emc_1),
+	scratch(pmc_scratch7, emc_2),
+	scratch(pmc_scratch8, emc_3),
+	scratch(pmc_scratch9, emc_4),
+	scratch(pmc_scratch10, emc_5),
+	scratch(pmc_scratch11, emc_6),
+	scratch(pmc_scratch12, emc_dqsib_dly),
+	scratch(pmc_scratch13, emc_quse_dly),
+	scratch(pmc_scratch14, emc_clktrim),
+	scratch(pmc_scratch15, emc_autocal_fbio),
+	scratch(pmc_scratch16, emc_autocal_interval),
+	scratch(pmc_scratch17, emc_cfgs),
+	scratch(pmc_scratch18, emc_adr_cfg1),
+	scratch(pmc_scratch19, emc_digital_dll),
+	scratch(pmc_scratch20, emc_dqs_clktrim),
+	scratch(pmc_scratch21, emc_dq_clktrim),
+	scratch(pmc_scratch22, emc_dll_xform_dqs),
+	scratch(pmc_scratch23, emc_odt_rw),
+	scratch(pmc_scratch25, arbitration_xbar),
+	scratch(pmc_scratch35, emc_zcal),
+	scratch(pmc_scratch36, emc_ctt_term),
+	scratch(pmc_scratch40, xm2_cfgd),
+};
+
+static void warmboot_save_scratch(struct pmc_ctlr *pmc)
+{
+	const struct pmc_scratch_field *f;
+	u32 i, j, value;
+
+	for (i = 0; i < ARRAY_SIZE(scratch); i++) {
+		value = 0;
+		for (j = 0; j < scratch[i].num_fields; j++) {
+			f = &scratch[i].fields[j];
+			value |= ((readl(f->addr) >> f->shift_src) & f->mask) <<
+				 f->shift_dst;
+		}
+		writel(value, (void *)pmc + scratch[i].scratch_off);
+	}
+}
+
 int warmboot_save_sdram_params(void)
 {
 	u32 ram_code;
@@ -180,6 +480,8 @@ int warmboot_save_sdram_params(void)
 	scratch24.warmboot_wait = sdram.warm_boot_wait;
 	writel(scratch24.word, &pmc->pmc_scratch24);
 
+	warmboot_save_scratch(pmc);
+
 	return 0;
 }
 

-- 
2.53.0


