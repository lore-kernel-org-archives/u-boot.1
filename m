Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB89606A31A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YL4u9R4M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gztUxuHS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B583780EA3;
	Mon, 30 Nov 2026 22:02:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YEdxa5o52qUb; Mon, 30 Nov 2026 22:02:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D940B80F62
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796076137;
	b=KhIhGrhUruCrxTBm3pIijMA0DYM46BKZYXkWNQSy9++2+Dnr9F8+V8OfOfTvhr/q4bFU
	 r2MmcpbOPvjDbAsNpxCF/J7yzE3rDV37uZskoJWQg+Us///wrvemO3V/xiW59ah2B2TUV
	 QIEwHxWlHnof27+JQt1sMfn/m0x+AOqCyaYIrXXjG+xqvLPSjD9on5jlepLSoAljWniis
	 vYSl+hLA8XedVS0gW8xBMZ3XqHVq+WpzIz8MBWGHtcWuDbR9PuPPggbVQJeCWEJh7e2d0
	 Xahzr2LTrff/kRrxZqEjznPuL9OgqP0Y8N9SK2qr9T6wyjMeR3VtG2oxTUwy82YJ+oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076137;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=uK37ajim6ceaBhsKKt3DVS5LEbIRJv2hbPdjFEm2DCM=;
	b=qm9PKh0jnJhUr0O79uDnZnNboyIKgDIOPmVmWrhL2vo+38yZyiYfD4S/7WkExTa0NojN
	 g1xbFBCJ3D/h9i0ci4U8hYPob0eR5cYlOSZHwTzlvpPSul+yr6mYtgz6hkBsHd5vNfc2y
	 kF1GLje8TeW4EpKHnveHTpfm+EPJ96adL06PRZFqcew7ZM1MlAcQrlZ7m/PJ/1DXGqDAo
	 xLYnfQiOcevW1ACJWxOuDsXKDSUv5LyINOL65QlXnvLqdPLNmUQCVIccOmc2XTtNrJZwI
	 UAPI7NcvkAeNSdto6XuYLyyrE2rIA3jpqd8BDUjNlLF+tosWEGC6u6087MwXqfNl5+Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796076137;
	bh=uK37ajim6ceaBhsKKt3DVS5LEbIRJv2hbPdjFEm2DCM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=YL4u9R4MNXnUfjsK1m42LZ9t/eTkG8Uf81qR7KDUonm+qiP87YzSPUkikdlvCNVbp
	 8rO/OjUBk0v9xUEZe3MCNM4CwoEyGYVlcd8yrjTDpHD3GlQqrUUQ/Zk7OMxAvz5Dr/
	 /OhdqTugVEZisALt4yE7oKwJk3g1G00DwYEFYjATXTXjTfpRjIuThPGW3ce5pY69UL
	 FIHILjO70OkkMxLlj1XsMKIPUp44Ai7ShNu1pUmJj19yfSmO0iQ7VRUB3dIeIRZyCs
	 8B7g4gE0NgyMDKw9GhGE/CHf2jyrAs5iV3v7k457Cen3PtlbdeCgyl6rDJ2WrAbJfy
	 rGiGOp7vHciLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D940B80F62;
	Mon, 30 Nov 2026 22:02:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FF45325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5617E4074F
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PO0cgZGa4oAw for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:02:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 555204074E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=gztUxuHS
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 555204074E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E7BA361272;
 Mon, 30 Nov 2026 22:02:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C01691F0089A;
 Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796076130;
 bh=uK37ajim6ceaBhsKKt3DVS5LEbIRJv2hbPdjFEm2DCM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=gztUxuHSsOMCs8I2r9HTV9F8bDYD78I+XBcKz/IzlpUM0QNW682ilGYxG95Fhbm8O
 XLyWlv91CJrv+ZpAcfg64ei66U2exPv+6/2VMOWFWsWxBUCilftBJbyvYAMdRxGv6s
 nxDsiAJpAlfrsSFVeaQt0rxzhDu0QYaUNypRDZJZC2p/d0A+L16tUEUBs25HQC4zox
 pluflSGdpvRhidqvyIBpHjwMdMRZKaNUmaoVAH7Ks8NqXmAD28fNDuKskHSLkX7vPi
 oNlozk4ldYs6k7WkOY5ZeDJxU4scp5+A1rsLwg1DLrcK4Y1TeLSauNI9M6RjDJ0Bea
 HQHbPJs8Xh7Lg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4A4A94EA50;
 Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 22:01:48 +0000
Subject: [PATCH 4/5] mmc: meson_gx_mmc: support DDR52 on boards that ask for it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-4-95dbefeda608@iav.lv>
References: <20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>
In-Reply-To: <20261130-n2-emmc-adj-ddr52-v1-0-95dbefeda608@iav.lv>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Sean Anderson <sanderson@brivo.com>, u-boot-amlogic@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Nick Xie <nick@khadas.com>, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4399; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=1uN3+J6fL5vjLHJOOiJRcuPuG1Y1El5YPcWfjAwKX5A=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n0K+fvC6mnql/N2G2p8rZv5cpWsrVhXBI1V/XSav5
 1OHC4dwRykLgxgXg6yYIsuEQxq3MpZc/evvYf4AZg4rE8gQBi5OAZjI88sMf6WeOcvI7qjZ3bLU
 Sz7e9qEer2vQ/oO73s82PZv+Q/J+biUjw7dTd7eeNzK6zp6ncPSjjqT0IfPGpEh/448rFka9t3H
 jZwIA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

mmc_of_parse() turns "mmc-ddr-1_8v" into the MMC_DDR_52 host capability
and the MMC core tries DDR52 before high speed 52 MHz mode. The driver
never set CFG_DDR, so these attempts always failed; on ODROID-N2 the core
ends up in high speed mode.

When the core selects a DDR mode, set CFG_DDR while the clock is stopped
and double the module clock, as the Linux driver does.

Without the U-Boot-only "u-boot,mmc-ddr52" property on the controller
node, drop MMC_DDR_52 from the host capabilities, so the core does not
try DDR52 on boards that did not ask for it. Boards without the property
lose only the failed DDR52 attempts. DDR52 is tested only on ODROID-N2
and N2+. SPL does not use DDR52 either way.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 .../mmc/amlogic,meson-gx-mmc.txt                   |  6 ++++++
 drivers/mmc/meson_gx_mmc.c                         | 24 +++++++++++++++++-----
 drivers/mmc/meson_gx_mmc.h                         |  1 +
 3 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/doc/device-tree-bindings/mmc/amlogic,meson-gx-mmc.txt b/doc/device-tree-bindings/mmc/amlogic,meson-gx-mmc.txt
index 7f7ca5e2b97..25ada6f2a95 100644
--- a/doc/device-tree-bindings/mmc/amlogic,meson-gx-mmc.txt
+++ b/doc/device-tree-bindings/mmc/amlogic,meson-gx-mmc.txt
@@ -13,8 +13,14 @@ Optional properties:
   module clock) at the rates in use. Without this property the driver does
   not write the ADJUST register.
 
+* u-boot,mmc-ddr52: boolean, let the driver use the DDR52 mode that
+  "mmc-ddr-1_8v" or "mmc-ddr-1_2v" declares. In DDR modes the module clock
+  is twice the card clock. Without this property the driver does not use
+  DDR52.
+
 Example:
 
 &sd_emmc_c {
 	amlogic,adj-delay = <4>;
+	u-boot,mmc-ddr52;
 };
diff --git a/drivers/mmc/meson_gx_mmc.c b/drivers/mmc/meson_gx_mmc.c
index 9139f88c2dc..8ca56e041fb 100644
--- a/drivers/mmc/meson_gx_mmc.c
+++ b/drivers/mmc/meson_gx_mmc.c
@@ -49,23 +49,26 @@ static void meson_mmc_config_clock(struct mmc *mmc)
 {
 	struct meson_mmc_plat *pdata = mmc->priv;
 	uint32_t meson_mmc_clk = 0;
-	unsigned int clk, clk_src, clk_div;
+	unsigned int clk, clk_src, clk_div, rate;
 	u32 cfg;
 
 	if (!mmc->clock)
 		return;
 
+	/* DDR modes need a module clock of twice the card clock */
+	rate = mmc->ddr_mode ? mmc->clock * 2 : mmc->clock;
+
 	/* TOFIX This should use the proper clock taken from DT */
 
 	/* 1GHz / CLK_MAX_DIV = 15,9 MHz */
-	if (mmc->clock > 16000000) {
+	if (rate > 16000000) {
 		clk = SD_EMMC_CLKSRC_DIV2;
 		clk_src = CLK_SRC_DIV2;
 	} else {
 		clk = SD_EMMC_CLKSRC_24M;
 		clk_src = CLK_SRC_24M;
 	}
-	clk_div = DIV_ROUND_UP(clk, mmc->clock);
+	clk_div = DIV_ROUND_UP(clk, rate);
 
 	/*
 	 * SM1 SoCs doesn't work fine over 50MHz with CLK_CO_PHASE_180
@@ -89,10 +92,16 @@ static void meson_mmc_config_clock(struct mmc *mmc)
 	meson_mmc_clk |= clk_src;
 	meson_mmc_clk |= clk_div;
 
-	/* As in Linux: stop the clock while the rate changes */
+	/* As in Linux: stop the clock, then set the DDR mode and the rate */
 	cfg = meson_read(mmc, MESON_SD_EMMC_CFG) | CFG_STOP_CLOCK;
 	meson_write(mmc, cfg, MESON_SD_EMMC_CFG);
 
+	if (mmc->ddr_mode)
+		cfg |= CFG_DDR;
+	else
+		cfg &= ~CFG_DDR;
+	meson_write(mmc, cfg, MESON_SD_EMMC_CFG);
+
 	if (pdata->adjust)
 		meson_write(mmc, pdata->adjust, pdata->adjust_reg);
 
@@ -384,8 +393,13 @@ static int meson_mmc_probe(struct udevice *dev)
 	if (ret)
 		return ret;
 
+	/* Use DDR52 only on the boards that ask for it */
+	if (!dev_read_bool(dev, "u-boot,mmc-ddr52"))
+		cfg->host_caps &= ~MMC_MODE_DDR_52MHz;
+
 	if (IS_ENABLED(CONFIG_SPL_BUILD)) {
-		cfg->host_caps &= ~(MMC_MODE_HS_52MHz | MMC_MODE_HS);
+		cfg->host_caps &= ~(MMC_MODE_HS_52MHz | MMC_MODE_HS |
+				    MMC_MODE_DDR_52MHz);
 		cfg->f_max = 6000000; /* 6 MHz */
 		cfg->b_max = 127; /* max 128 - 1 block */
 	}
diff --git a/drivers/mmc/meson_gx_mmc.h b/drivers/mmc/meson_gx_mmc.h
index 54d7381a0ad..9ed9a75bb19 100644
--- a/drivers/mmc/meson_gx_mmc.h
+++ b/drivers/mmc/meson_gx_mmc.h
@@ -46,6 +46,7 @@ enum meson_gx_mmc_compatible {
 #define   CFG_BUS_WIDTH_1		0
 #define   CFG_BUS_WIDTH_4		1
 #define   CFG_BUS_WIDTH_8		2
+#define   CFG_DDR			BIT(2)
 #define   CFG_BL_LEN_MASK		GENMASK(7, 4)
 #define   CFG_BL_LEN_SHIFT		4
 #define   CFG_BL_LEN_512		(9 << 4)

-- 
2.43.0


