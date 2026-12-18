Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B0B606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WDcppsYL;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ccktNB5d
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B41B982325;
	Fri, 18 Dec 2026 13:49:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lZJ2I6fQMIvt; Fri, 18 Dec 2026 13:49:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F074C8231A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797601756;
	b=YG90wYW5lelGuJZqcPyENKTURrV5i7IA3axOyrPxTNm1OhDhcOgfEWd/tRtTbE91iM2p
	 qQ0kUMtWE3hVoR08T9kwUPPnxy7IUk5elsr2rnhnG3QPQC78yDShD9YD7eBqgm3PEXiC0
	 VOo9Wsqz21tM/n5KqTxf0O+X4IJKY5qNO3mpk1MOjHBY1hybg/sdDdEZjNsHwkbIi7hjd
	 nqtSpZbhE9b6kBP9EKgWDst1IWGR8C5yaiJwOSE2EIPECxZZsGVAsT2ShJDsIwmmkkvJU
	 sSrxsieFWgxgNR/ntmsgs36aalFqxjQfe1rU6qyCuy7Y8NGo5l71J4E5x6pDvmU2stw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fo+bAZ9RyFZV9Xp8xGgl5s8voRkqvcC8x7rXk6uV+oE=;
	b=ckCijFs2SlH0GDL7tZ8t4XxKNqXv+gY10zhcN1Hu2uMpgqG87ZPlhRk5xCnJWyzNLK/j
	 J5gSCZXdPuz73LAL+TKa7Hkx4pzcuHAfXiav87mHA0hutxoT8GcgMPWa+AG1Dpwzv/Dmx
	 CA13Y7I36K+kd6FoDaH9jn1e4Uk7UvgwxtUVM+46jxNe3ip+wp7sgjamxMqT2tPzmzsRc
	 BLbIPHpy9zCRwiMA4Im1mdx/xS90dJxijNmTMeImyCqZGNA3thbBeG7yj/TINWBf2Nr1D
	 1NTfuOHu6iAn/Aamhq8V1AN1XmQuImV5ELetLgBnPRN1gCM39n9Gx+yDr/blUzYBYwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ccktNB5d;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797601756;
	bh=fo+bAZ9RyFZV9Xp8xGgl5s8voRkqvcC8x7rXk6uV+oE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WDcppsYLOHfNW3mHmz4ASPRK4lHaR2unyZktVW6VwLS1EnbB2q4bv3wNBzLaSIiR8
	 khVSbww+Ni20tONuGgqunsjfDHfzHNrQkId2lzFP/rel60hyFA3rc1qHaKrixeNXvj
	 prRnfmZVXFqc+7zP0WdTWpisJNVoMk0fp/ykg4So8ZZexhfbYJuxX7ukdzGLMglypd
	 1ozEKc0g/UzKmCNAUeYDnhMFoAnZGkMccD6l9C/us1089cnfLsDypye+Pnh8Weuydx
	 3KhkjB9LHm0a9PPLNZf5pBT7YQ38C/sPJOMoDHmbWSF5vQpaIz8rdYxt0rW+Rn+OXv
	 plEOdVWdRYJHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F074C8231A;
	Fri, 18 Dec 2026 13:49:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F300F1A6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D5D6B822D7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EdfnRDP5PVSh for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC9298222E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=ccktNB5d
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC9298222E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797601746;
 bh=1kSoscQHxsFB+a69qiuhGPX9vWlvewxDKQ7+IwhmfP0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=ccktNB5dxlJ9zcajFui3ZB3BkJgvOGkmA9bzDEkYXd7wOicIDav9/8Biu+NspbdjH
 K1Jdk0CPmcXeOc7rl8vYf/T+cw9+//uLNQb4/9EUmN0iMSsv8E5fc9iS3Q5FZf3eVi
 5bibdKgPBg7jIdcduGeW5bynUhN/Q2jzyTc+NiXXLRrMtFUwQp2wkaTy2isLE62FEF
 y03Ol2oGhbHxEkeCY9AaIy2v+tCPK3aIVcLJxv33AZZ1sOGLo7dkmnloMHqj2AM9us
 JlZM51HnCjxsPEuwQdDawbp/2eVABrOIQinWmId6F52T/RT0ILhYYLxW77HtK9LxUy
 n8Z64R86GLd7Q==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 5D98817E1591;
 Fri, 18 Dec 2026 14:49:06 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Fri, 18 Dec 2026 14:48:53 +0100
Subject: [PATCH v2 3/4] clk: mediatek: add support for mux/gates with HW
 voter and FENC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mt8196-clk-v2-3-1b17d6d19586@collabora.com>
References: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
In-Reply-To: <20261218-mt8196-clk-v2-0-1b17d6d19586@collabora.com>
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 "irving.ch.lin" <irving-ch.lin@mediatek.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9897;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=1kSoscQHxsFB+a69qiuhGPX9vWlvewxDKQ7+IwhmfP0=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrJTnPVPUJzG4vFFRiNOu3Oj6eBR+e2l5/L2PqF
 rC/alNKRGqJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayU5zwAKCRDT67WWa7mR
 luZ7D/0ddl9H1zr1e1tL0NM3BKTS1TrIyhKqALW47yOG8tYs7km+swweXOpWTjMu98E+P9RIi5v
 EssLYeKiCPlEawKJl5jCVO3ZFHPyI5fLT3ykBHkknHhbFPY9pxXOyBsPxGzVjsBcGWywQsRm033
 KJTIyD5htMe4p9uvHz5VpMDpufz3B0sCZpaB0aG8sYC68LQUoeC5phco0FHGBOi9t1kAhmj6mh6
 HJW3XLcAHc0Bl8NjlyFdI5lGrRBuRc/cTWKQnvB+zdRHDHYvlqejeECVReNS1n/Frjx+V+oCfFN
 u6K4cRI8Bfi4RZWOiuX2gnqyhYxzdyhWmduz7SoBclt4lxWR01cocrxJEgkWd+KFegb9SAux8ix
 mBJw/4OhfxjwEy4aTPTbC9DpcSQWdAlPDuZ0cJldN095i4r1NDY/7GYYDEGd2jF/bkUiO0BAyrX
 gXEGs38Bc5fwonq0ieaRo0onqu2hQY1DvkT86ZqYbvSvOAn1yDwRuCZangzz1eGgqdomWqze+RW
 Xo54RUfY3H4vo/EqkPAzE5GfQEE+rxZHPW7x37nLD8LeofhLQ5hsC03m2HKB4KKaDCdqsyF/WRi
 3QlX49zFSnCymLBjjhgmI6vHM/zCFv5YvyKxk8V7BDK0xRKAeSx0jVAK60HXdUDuOywlEOk4dt1
 c85ds4OPvh6hESA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT8196 use a HW voter for mux gate enable/disable control, along with a
FENC status bit to check the status. Voting is performed using
set/clr/upd registers, with a status bit used to verify the vote state.

Add new flags indicating muxes and gates that rely on voting via
set/clr/upd regs, as well as the corresponding fields in `mtk_composite`
and `mtk_gate`. Finally, introduce a MUX_HWV_FENC_CLR_SET_UPD_FLAGS()
macro for defining such muxes.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/clk/mediatek/clk-mtk.c | 65 +++++++++++++++++++++++++++++++++++-------
 drivers/clk/mediatek/clk-mtk.h | 41 +++++++++++++++++++-------
 2 files changed, 86 insertions(+), 20 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 04186ae0d63..f25dd46477f 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -16,6 +16,7 @@
 #include <linux/err.h>
 #include <linux/iopoll.h>
 #include <linux/string.h>
+#include <syscon.h>
 
 #include "clk-mtk.h"
 
@@ -38,6 +39,7 @@
 #define SCP_AXICK_26M_SEL_EN		BIT(4)
 
 #define MTK_WAIT_FENC_DONE_US		30
+#define MTK_WAIT_HWV_DONE_US		30
 
 static bool mtk_clk_tree_type_is_provider(enum mtk_clk_tree_type type)
 {
@@ -194,9 +196,10 @@ static int mtk_clk_of_xlate(struct clk *clk, struct ofnode_phandle_args *args)
 	return 0;
 }
 
-static int mtk_gate_enable(void __iomem *base, const struct mtk_gate *gate)
+static int mtk_gate_enable(void __iomem *base, struct regmap *hwv,
+			   const struct mtk_gate *gate)
 {
-	u32 bit = BIT(gate->shift);
+	u32 val, bit = BIT(gate->shift);
 
 	switch (gate->flags & CLK_GATE_MASK) {
 	case CLK_GATE_SETCLR:
@@ -211,6 +214,12 @@ static int mtk_gate_enable(void __iomem *base, const struct mtk_gate *gate)
 	case CLK_GATE_NO_SETCLR_INV:
 		clrsetbits_le32(base + gate->regs->sta_ofs, bit, bit);
 		break;
+	case CLK_GATE_HWV:
+		regmap_write(hwv, gate->hwv_regs->set_ofs, bit);
+
+		return regmap_read_poll_timeout(hwv, gate->hwv_regs->sta_ofs,
+						val, val & bit,
+						1, MTK_WAIT_HWV_DONE_US);
 
 	default:
 		return -EINVAL;
@@ -219,9 +228,10 @@ static int mtk_gate_enable(void __iomem *base, const struct mtk_gate *gate)
 	return 0;
 }
 
-static int mtk_gate_disable(void __iomem *base, const struct mtk_gate *gate)
+static int mtk_gate_disable(void __iomem *base, struct regmap *hwv,
+			    const struct mtk_gate *gate)
 {
-	u32 bit = BIT(gate->shift);
+	u32 val, bit = BIT(gate->shift);
 
 	switch (gate->flags & CLK_GATE_MASK) {
 	case CLK_GATE_SETCLR:
@@ -236,6 +246,12 @@ static int mtk_gate_disable(void __iomem *base, const struct mtk_gate *gate)
 	case CLK_GATE_NO_SETCLR_INV:
 		clrsetbits_le32(base + gate->regs->sta_ofs, bit, 0);
 		break;
+	case CLK_GATE_HWV:
+		regmap_write(hwv, gate->hwv_regs->clr_ofs, bit);
+
+		return regmap_read_poll_timeout(hwv, gate->hwv_regs->sta_ofs,
+						val, val & bit,
+						1, MTK_WAIT_HWV_DONE_US);
 
 	default:
 		return -EINVAL;
@@ -875,10 +891,11 @@ static ulong mtk_clk_set_rate(struct clk *clk, ulong rate)
 	return mtk_clk_rate_request(clk, rate, true);
 }
 
-static int mtk_clk_mux_enable(void __iomem *base,
+static int mtk_clk_mux_enable(void __iomem *base, struct regmap *hwv,
 			      const struct mtk_composite *mux)
 {
 	u32 val;
+	int ret;
 
 	if (mux->gate_shift < 0)
 		return 0;
@@ -887,6 +904,17 @@ static int mtk_clk_mux_enable(void __iomem *base,
 	if (mux->flags & CLK_MUX_SETCLR_UPD) {
 		val = BIT(mux->gate_shift);
 		writel(val, base + mux->mux_clr_reg);
+	} else if (mux->flags & CLK_MUX_HWV) {
+		if (!hwv)
+			return -ENODEV;
+
+		regmap_write(hwv, mux->hwv_set_ofs, BIT(mux->gate_shift));
+
+		ret = regmap_read_poll_timeout(hwv, mux->hwv_sta_ofs,
+					       val, val & BIT(mux->gate_shift),
+					       1, MTK_WAIT_HWV_DONE_US);
+		if (ret)
+			return ret;
 	} else {
 		val = readl(base + mux->gate_reg);
 		val &= ~BIT(mux->gate_shift);
@@ -909,10 +937,11 @@ static int mtk_clk_mux_enable(void __iomem *base,
 	return 0;
 }
 
-static int mtk_clk_mux_disable(void __iomem *base,
+static int mtk_clk_mux_disable(void __iomem *base, struct regmap *hwv,
 			       const struct mtk_composite *mux)
 {
 	u32 val;
+	int ret;
 
 	if (mux->gate_shift < 0)
 		return 0;
@@ -921,6 +950,17 @@ static int mtk_clk_mux_disable(void __iomem *base,
 	if (mux->flags & CLK_MUX_SETCLR_UPD) {
 		val = BIT(mux->gate_shift);
 		writel(val, base + mux->mux_set_reg);
+	} else if (mux->flags & CLK_MUX_HWV) {
+		if (!hwv)
+			return -ENODEV;
+
+		regmap_write(hwv, mux->hwv_clr_ofs, BIT(mux->gate_shift));
+
+		ret = regmap_read_poll_timeout(hwv, mux->hwv_sta_ofs,
+					       val, val & BIT(mux->gate_shift),
+					       1, MTK_WAIT_HWV_DONE_US);
+		if (ret)
+			return ret;
 	} else {
 		val = readl(base + mux->gate_reg);
 		val |= BIT(mux->gate_shift);
@@ -939,11 +979,11 @@ static int mtk_clk_enable(struct clk *clk)
 		return mtk_pll_enable(priv->base, &tree->plls[clk->id]);
 
 	if (mtk_clk_id_is_mux(tree, clk->id))
-		return mtk_clk_mux_enable(priv->base,
+		return mtk_clk_mux_enable(priv->base, priv->hwv,
 					  &tree->muxes[clk->id - tree->muxes_offs]);
 
 	if (mtk_clk_id_is_gate(tree, clk->id))
-		return mtk_gate_enable(priv->base,
+		return mtk_gate_enable(priv->base, priv->hwv,
 				       &tree->gates[clk->id - tree->gates_offs]);
 
 	return 0;
@@ -958,11 +998,11 @@ static int mtk_clk_disable(struct clk *clk)
 		return mtk_pll_disable(priv->base, &tree->plls[clk->id]);
 
 	if (mtk_clk_id_is_mux(tree, clk->id))
-		return mtk_clk_mux_disable(priv->base,
+		return mtk_clk_mux_disable(priv->base, priv->hwv,
 					   &tree->muxes[clk->id - tree->muxes_offs]);
 
 	if (mtk_clk_id_is_gate(tree, clk->id))
-		return mtk_gate_disable(priv->base,
+		return mtk_gate_disable(priv->base, priv->hwv,
 					&tree->gates[clk->id - tree->gates_offs]);
 
 	return 0;
@@ -1070,6 +1110,11 @@ int mtk_clk_probe(struct udevice *dev)
 	if (!priv->base)
 		return -ENOENT;
 
+	/* Get optional Hardware Voter address, present only on a few SoCs */
+	priv->hwv = syscon_regmap_lookup_by_phandle(dev, "mediatek,hardware-voter");
+	if (IS_ERR(priv->hwv))
+		priv->hwv = NULL;
+
 	priv->tree = tree;
 
 	return 0;
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 2a4333ca6a8..f514e5a0511 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -9,6 +9,7 @@
 
 #include <linux/bitops.h>
 #include <linux/kernel.h>
+#include <regmap.h>
 
 #define MHZ				(1000 * 1000)
 
@@ -20,18 +21,20 @@
 #define CLK_MUX_DOMAIN_SCPSYS		BIT(0)
 #define CLK_MUX_SETCLR_UPD		BIT(1)
 #define CLK_MUX_FENC			BIT(2)
+#define CLK_MUX_HWV			BIT(3)
 
 #define CLK_GATE_SETCLR			BIT(0)
 #define CLK_GATE_SETCLR_INV		BIT(1)
 #define CLK_GATE_NO_SETCLR		BIT(2)
 #define CLK_GATE_NO_SETCLR_INV		BIT(3)
-#define CLK_GATE_MASK			GENMASK(3, 0)
+#define CLK_GATE_HWV			BIT(4)
+#define CLK_GATE_MASK			GENMASK(4, 0)
 
-#define CLK_PARENT_APMIXED		BIT(4)
-#define CLK_PARENT_TOPCKGEN		BIT(5)
-#define CLK_PARENT_INFRASYS		BIT(6)
-#define CLK_PARENT_EXT			BIT(7)
-#define CLK_PARENT_MASK			GENMASK(7, 4)
+#define CLK_PARENT_APMIXED		BIT(5)
+#define CLK_PARENT_TOPCKGEN		BIT(6)
+#define CLK_PARENT_INFRASYS		BIT(7)
+#define CLK_PARENT_EXT			BIT(8)
+#define CLK_PARENT_MASK			GENMASK(8, 5)
 
 #define ETHSYS_HIFSYS_RST_CTRL_OFS	0x34
 
@@ -156,6 +159,9 @@ struct mtk_composite {
 	u32 mux_set_reg;
 	u32 mux_clr_reg;
 	u32 upd_reg;
+	u32 hwv_set_ofs;
+	u32 hwv_clr_ofs;
+	u32 hwv_sta_ofs;
 	u32 fenc_sta_mon_ofs;
 	u32 gate_reg;
 	u32 mux_mask;
@@ -196,27 +202,40 @@ struct mtk_composite {
 #define MUX(_id, _parents, _reg, _shift, _width)			\
 	MUX_FLAGS(_id, _parents, _reg, _shift, _width, 0)
 
-#define MUX_FENC_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,\
-			_mux_clr_ofs, _shift, _width, _gate,		\
-			_upd_ofs, _upd, _fenc_sta_mon_ofs, _fenc_shift,	\
+#define MUX_HWV_FENC_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs,		\
+			_mux_set_ofs, _mux_clr_ofs, _hwv_sta_ofs,	\
+			_hwv_set_ofs, _hwv_clr_ofs, _shift, _width,	\
+			_gate, _upd_ofs, _upd, _fenc_ofs, _fenc_shift,	\
 			_flags) {					\
 		.id = _id,						\
 		.mux_reg = _mux_ofs,					\
 		.mux_set_reg = _mux_set_ofs,				\
 		.mux_clr_reg = _mux_clr_ofs,				\
+		.hwv_sta_ofs = _hwv_sta_ofs,				\
+		.hwv_set_ofs = _hwv_set_ofs,				\
+		.hwv_clr_ofs = _hwv_clr_ofs,				\
 		.upd_reg = _upd_ofs,					\
 		.upd_shift = _upd,					\
 		.mux_shift = _shift,					\
 		.mux_mask = BIT(_width) - 1,				\
 		.gate_reg = _mux_ofs,					\
 		.gate_shift = _gate,					\
-		.fenc_sta_mon_ofs = _fenc_sta_mon_ofs,			\
+		.fenc_sta_mon_ofs = _fenc_ofs,				\
 		.fenc_shift = _fenc_shift,				\
 		.parent = _parents,					\
 		.num_parents = ARRAY_SIZE(_parents),			\
 		.flags = _flags,					\
 	}
 
+#define MUX_FENC_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs,		\
+			_mux_set_ofs, _mux_clr_ofs, _shift, _width,	\
+			_gate, _upd_ofs, _upd, _fenc_ofs, _fenc_shift,	\
+			_flags)						\
+	MUX_HWV_FENC_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs,		\
+			_mux_set_ofs, _mux_clr_ofs, 0, 0, 0, _shift,	\
+			_width, _gate, _upd_ofs, _upd,			\
+			_fenc_ofs, _fenc_shift, _flags)
+
 #define MUX_CLR_SET_UPD_FLAGS(_id, _parents, _mux_ofs, _mux_set_ofs,	\
 			_mux_clr_ofs, _shift, _width, _gate,		\
 			_upd_ofs, _upd, _flags)				\
@@ -243,6 +262,7 @@ struct mtk_gate {
 	const int id;
 	const int parent;
 	const struct mtk_gate_regs *regs;
+	const struct mtk_gate_regs *hwv_regs;
 	int shift;
 	u32 flags;
 };
@@ -319,6 +339,7 @@ struct mtk_clk_tree {
 
 struct mtk_clk_priv {
 	void __iomem *base;
+	struct regmap *hwv;
 	const struct mtk_clk_tree *tree;
 };
 

-- 
2.53.0

