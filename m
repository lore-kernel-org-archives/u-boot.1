Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBF7606A33C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B9+43Eu7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYjHrELW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 65A0E40753;
	Mon, 30 Nov 2026 22:02:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LlFvOOPKNAEE; Mon, 30 Nov 2026 22:02:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB1514074F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796076131;
	b=s7rOQzcvFGlWOFHaMFuaVgfCqB0MWvb83BJB81d9PUB00Cq6Hfm/VDBgg26C1jkyu+DS
	 PLhpaQKmrTCrFOc5r2ayNS8RIJQS/WZlRq0ohwc5XsJ0KwUU6jjEFoueECTa7DhxXZEoS
	 A5t79Lcsy+q5FAlDVBU+kqztXReSSdd9Hb0OSWemDj1KgzD3XHPmvJNJgVgU+E8Gy+6Wc
	 pLXvsqKigbA7CVFEtPPTFiiAh5JiuajhQuBR1ViVyFXfmEGIUaNZ7W4E80LbmwkFavyeh
	 yNKBeKuJOEW3pya2HQqhBGA8O0ErXzYX/4Kpq7vGIQpVWJqzdZs7CfQIeBbMaxfXSxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796076131;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=nUBgnz/EMp7Tu0oLymWWlXAAuWAzjnp5SVjrDH7i6ac=;
	b=cdiwMZkQU1/uYXTBnC1O1bMuqKnrmTHitmjej2w1okhDK+C/NofJIn+BsYF/7LOsguv4
	 CRTkWeBQopnkD6cfhOY65eGo8IIWz17Zk8cDg/WYPHi9rwh1nVzYwPMUMtbnH+/O2NYTy
	 PY1JT5RT1A+xotZCyTM2k6IsySzOW+ZFYNCjMyXTdTJ8cqlAWV2kkirEfahgVe5TSbOwJ
	 Wts9umw2UF1CPIQGhj77n87l3C/aMjJtQGJCY0H2t2VCPH5k4NMF2Ndy3l9wNdIidURVh
	 ytGa+TMbkVk8rYFnUW/KorpEdoHz6+z9eiC7OY1GZEg2IJMWETWFKRcE4ZZfHX664qQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYjHrELW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796076131;
	bh=nUBgnz/EMp7Tu0oLymWWlXAAuWAzjnp5SVjrDH7i6ac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=B9+43Eu7tRldwxNMDWVZTBbuv9r2TRTQ3vuUSNRX7HXPZNJi9PjfK3nSDFQnkMf0w
	 L0R1UEzLDiuyvq3lFE3CzlI1pi3uhfDu7ugt0id9YiKYng4XZ/EMoISnyk193eJzis
	 a/3Ck6wlPAqUmVylPA5Yaqpt7ak5LyLrTZDYPyfflTTBWy58Z8oCX1M253ftf/ZXGx
	 82iOO70qZCrru1Coy6OlDN8XcHVHI/WMFaX6W0LStJO7HC10hCse0BXD02++jyvXZ2
	 H7Cn8clXvG8aBpw5T/jU8b+j09VR7ztSrP7C8XnDSwwbqbH41YV3eMvg1Xs5LfBlz+
	 wdWN4Fj1xIlSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB1514074F;
	Mon, 30 Nov 2026 22:02:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 88F5C158
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7A6424074F
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9_y2bbgJmf1a for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:02:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC2674074E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=devnull+iav.iav.lv@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LYjHrELW
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AC2674074E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:02:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 034B34086F;
 Mon, 30 Nov 2026 22:02:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9DBC01F00899;
 Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796076126;
 bh=nUBgnz/EMp7Tu0oLymWWlXAAuWAzjnp5SVjrDH7i6ac=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LYjHrELWyfNrO4J9Ihx794eVUQYLNv7TusptYjkT9y6O01rTG5e0t/dc70YdT88tX
 qxGt4Zx8gCBdHwPPwmOdwSIS9W4hQOwpqA/fLd95AzcqwlW5K0LCGQKdbGVVeTo7qJ
 QjbFcSXjT1a0Yk2wbLAMD7roUq3r+iiSG5OFSiD0klcyoIntBDuHfWCx9wqyLCADFD
 a6tvpgrzBN5Dsp/wzxSjMDpHctEiex1NsIYvqJ85YGS04j6WhOaOfyTQSOBi9p6Qnn
 yt10Trb1EfCVosT16ebgbbqPj1CNalPsQk27wa/W4XfusRoZBiZCfLCQdNND9IqSyr
 GQ3YJAXAAAOHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 27E404EA4C;
 Mon, 30 Nov 2026 22:01:58 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 22:01:47 +0000
Subject: [PATCH 3/5] mmc: meson_gx_mmc: stop the clock while changing the rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-n2-emmc-adj-ddr52-v1-3-95dbefeda608@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2007; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=3gneFZ0WOPcLBd3/iI0kaalnGMnWvHtPZ5CkxaVKrzs=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8n4KP6fUb72sx3OxyuUu2J3hm8iX9M190k0W7mKojY
 kr+75jaUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACbC78nIcHLP+oVHK/f12Nrw
 S3YqOb07bZ5ZybGj9GWibXcxD2OIJSPDleU3TU8/LZzx/Kukxdrfao35pX/cnpZO93A/qlYU6Mf
 PDQA=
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

meson_mmc_config_clock() writes the CLOCK register, and ADJUST on boards
with "amlogic,adj-delay", without stopping the clock.

Set CFG_STOP_CLOCK before these writes and clear it after them.
meson_mmc_clk_set() in Linux stops the clock in the same way during the
rate change. Linux does not write ADJUST there; this driver writes it
with the clock stopped as well.

This applies to all boards and cards.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/mmc/meson_gx_mmc.c | 7 +++++++
 drivers/mmc/meson_gx_mmc.h | 1 +
 2 files changed, 8 insertions(+)

diff --git a/drivers/mmc/meson_gx_mmc.c b/drivers/mmc/meson_gx_mmc.c
index 49d16244829..9139f88c2dc 100644
--- a/drivers/mmc/meson_gx_mmc.c
+++ b/drivers/mmc/meson_gx_mmc.c
@@ -50,6 +50,7 @@ static void meson_mmc_config_clock(struct mmc *mmc)
 	struct meson_mmc_plat *pdata = mmc->priv;
 	uint32_t meson_mmc_clk = 0;
 	unsigned int clk, clk_src, clk_div;
+	u32 cfg;
 
 	if (!mmc->clock)
 		return;
@@ -88,10 +89,16 @@ static void meson_mmc_config_clock(struct mmc *mmc)
 	meson_mmc_clk |= clk_src;
 	meson_mmc_clk |= clk_div;
 
+	/* As in Linux: stop the clock while the rate changes */
+	cfg = meson_read(mmc, MESON_SD_EMMC_CFG) | CFG_STOP_CLOCK;
+	meson_write(mmc, cfg, MESON_SD_EMMC_CFG);
+
 	if (pdata->adjust)
 		meson_write(mmc, pdata->adjust, pdata->adjust_reg);
 
 	meson_write(mmc, meson_mmc_clk, MESON_SD_EMMC_CLOCK);
+
+	meson_write(mmc, cfg & ~CFG_STOP_CLOCK, MESON_SD_EMMC_CFG);
 }
 
 #if CONFIG_IS_ENABLED(DM_MMC)
diff --git a/drivers/mmc/meson_gx_mmc.h b/drivers/mmc/meson_gx_mmc.h
index 67babac123d..54d7381a0ad 100644
--- a/drivers/mmc/meson_gx_mmc.h
+++ b/drivers/mmc/meson_gx_mmc.h
@@ -54,6 +54,7 @@ enum meson_gx_mmc_compatible {
 #define   CFG_RC_CC_MASK		GENMASK(15, 12)
 #define   CFG_RC_CC_16			(4 << 12)
 #define   CFG_SDCLK_ALWAYS_ON		BIT(18)
+#define   CFG_STOP_CLOCK		BIT(22)
 #define   CFG_AUTO_CLK			BIT(23)
 
 #define MESON_SD_EMMC_STATUS		0x48

-- 
2.43.0


