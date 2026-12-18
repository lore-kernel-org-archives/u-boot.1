Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4397606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uGaznndU;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fZp4H1el
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC4D4822C9;
	Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9z5B6Pwit4sS; Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 029218226B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797601750;
	b=hXF6NVW1Kdgbf29tYPd56blyPmS+Pqw4VFBQeLAEpB2s9suY08/ne07x7HCm1KzV96NU
	 1nlENVzZkrFjBFcaLYgtV3wq3lF/5LBjfJtVy5MGG8rIriTOOmbIIQxSnOGUYEDqi6UlW
	 P7hX+/gx3D942aVekIG7ocpG30ZsZQhWjFVXk6kJvzi7ZqKNVVSu1DJnAo10qkEtazmCF
	 EX68zqmCILg99S1VdGY77w/OzHAxiql7BxkJFWh1GRDxWr/MmnmnhY/5lF/ZgblJWfXlS
	 gX2dzbJG+/8uOvyQJMeilE5TeBm3fvypqQSVYWTPgid0xeHfiEZHWhqyO9gmTIrwgDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797601750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CuwXuO8R6I1ZhpOu6HU+2LXaMHK8M/2xy50cOH5i1IY=;
	b=YKu6vtkDqdxszaILCV8iliVglJKldO+0XZ/BdP3pP2o9Ytp8+LX66TFUUE9dF+38xxDb
	 nGHBJhjdtC5zb3vhIabfUATwyo3/L2/3aRnlACfttFScWgjvdd+3z8VkvHIjPX0PQvP9+
	 aQVaj61K+8P2WqrglINO6Fpn4ZRJkKWZiGr5ZB6xb2C7Df5zbOCfvwNjpwPcB3m07eOHA
	 mh9gZaj1DQaaukrU6014WCenMsRRMJuIYkJK5N2E4TqypfUCl0DEXzw6+5+vxeU2snDMI
	 3gWtb2YB2+UFvCTEQZADNFOGvVYP4OKp9H29QPn85tingt54dFrP8N6kMBfQlUOMTKQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797601750;
	bh=CuwXuO8R6I1ZhpOu6HU+2LXaMHK8M/2xy50cOH5i1IY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uGaznndUisaNJiha16YKIr3FOKR1arbG73TPSn2uV37as8LekZP3EBqg1AOLzBm2D
	 079H1qYfmYnBWMiZFn+b8EA0MSNB1mLLLnCBT5x0wmsulqNLYXGDNOIK8p09DUDMg9
	 8UsKWVerFmUDAgJrB6f9EhWZZpwY1EUexReAc4tphYTu3+Pi1gmELOYjLgT8mjLcrQ
	 fFCoSf6Q7B+BuVwPdURRyVbDlQ4fHqlmDdCjjr7khGKNerexsKdosL0a3Rcs+/w73V
	 hdc2EyZnrYO1XEZOPplU/jPBck1Ct6j8AojlR/EjaoWJZRRwiwFzftUgDf/goXWR0j
	 T+t2efRrNgKVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 029218226B;
	Fri, 18 Dec 2026 13:49:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C22AEF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A809E402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OXPLEZujqt-h for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 13:49:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 96F67406B3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=148.251.105.195
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.251.105.195;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=fZp4H1el
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 96F67406B3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797601745;
 bh=B87TkZxuT8K2AhsHAhUe7p5Aqg/fhXkBErJ6yEHooU4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=fZp4H1ell7MYo3qAF1vuO/u7X+hDJYHJhJlON5InO2f8+NoT9fpab29rshjImGt3O
 SleZGm/OsLL+E6DFsmovxnGrIr0d5cHFKQHjCO4IQsndI1573x2BG4V6x9+2I26EQ5
 jMBzQgvIzPdvGNp4Uo++Xg9JsS6b9MHXa0o/iuK8dMhxoduYwxpTmuSXe77jxwl9lm
 TCujdbzeQZknK5FVHsOqjvXD/U5gPeHGH8ipOAv2LTGpHP8VQopD+6LlPWcun0MqZa
 SMIY/dcAsvGmXMse2NMaleZtoGbh+MsDTDlCNYdncqIV8lHCQ1Ar1s56i3lM+HoJIG
 hZntzfkxXfMMg==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id DE9F717E0778;
 Fri, 18 Dec 2026 14:49:04 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Fri, 18 Dec 2026 14:48:51 +0100
Subject: [PATCH v2 1/4] clk: mediatek: add support for set/clear PLL enable
 registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mt8196-clk-v2-1-1b17d6d19586@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2147;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=B87TkZxuT8K2AhsHAhUe7p5Aqg/fhXkBErJ6yEHooU4=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrJTnPn4kxfKMwvjbT41bS2Oz1T6oXSDwOfzhYK
 2wq8Mw+pHCJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayU5zwAKCRDT67WWa7mR
 lj+GEACvsPt9pzjZoKx10unxEGBG/5br7KrglImHVJrSwRtBPpxymgkPBxVp86qeNdM8fdjpST7
 KyGpeW2nKBKNR1KbOYD7MLTDg9hy+2+hLkpJ9sUyj/2AT+PhvU1qFT/hOljr4yVIUe+5fWlyTiH
 44fVemKZH5oZ9kdnn+jeSUF6JllD9npmi1njtn9YaAWSVcS73LW2dsQgTFHk7vLlqqX2o3kIpDC
 M+NcNwq7Hi/SL2jHx1NYogmUNRYmOGM92/jD1/RErveDo2JAGk/jvTpJ3ZXSKvr98Kxt+6e+ccF
 B55xZrZ2o6Xcv5nyem6DGsM60rhNiexd4YxY+8xPO5Lr2rWDIzUjskNGmM+dFDWczgeGbhgfRnV
 IkxMeKNajEmmnJb8IOIoap+LJcdGgjJkjNGquQNcKFOWd/NWJH1s+GcGM9ZB8UEJb23au/IB+hn
 d8guJzMDE69PwxlLHKjum9TUbQUFTWlIs106ahROeCCWeqqD6bNZ/5E98no1mihmp51bXD1hCcA
 Haxm+eVfNd/Q/7HM8r7tZON4msaYrcm9DZF0/QDn25lKnp5fkLDts18Fu4wnRsajqY8LOhA6v2R
 xcMiLcbALUf5ZGI7v2aQzuwgYa9VRkKuHVETJlk7IWF6zZREau4XiFbjrPSok6mYF+fQXiE8Tdl
 NaAqcCvEqcXlctA==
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

Newest MediaTek SoC's such as MT8196 changed the way they enable/disable
PLL's: instead of using per-PLL registers, there are now global
status/set/clear registers where each PLL is represented by a single
bit.

Introduce a new `CLK_PLL_SETCLR` flag representing this, add the
corresponding fields to the `mtk_pll_data` structure and enable (or
disable) PLL's using those registers when the flag is set.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 drivers/clk/mediatek/clk-mtk.c | 14 ++++++++++++++
 drivers/clk/mediatek/clk-mtk.h |  3 +++
 2 files changed, 17 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 93a3cdfe02c..06eeadea460 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -626,6 +626,15 @@ static int mtk_pll_enable(void __iomem *base, const struct mtk_pll_data *pll)
 {
 	u32 r;
 
+	if (pll->flags & CLK_PLL_SETCLR) {
+		writel(pll->en_mask, base + pll->en_set_reg);
+
+		/* Wait 20us after enable for the PLL to stabilize */
+		udelay(20);
+
+		return 0;
+	}
+
 	r = readl(base + pll->pwr_reg) | CON0_PWR_ON;
 	writel(r, base + pll->pwr_reg);
 	udelay(1);
@@ -653,6 +662,11 @@ static int mtk_pll_disable(void __iomem *base, const struct mtk_pll_data *pll)
 {
 	u32 r;
 
+	if (pll->flags & CLK_PLL_SETCLR) {
+		writel(pll->en_mask, base + pll->en_clr_reg);
+		return 0;
+	}
+
 	if (pll->flags & CLK_PLL_HAVE_RST_BAR) {
 		r = readl(base + pll->reg + REG_CON0);
 		r &= ~pll->rst_bar_mask;
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 0ad65357826..2053b7a2245 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -15,6 +15,7 @@
 /* flags in struct mtk_clk_tree */
 
 #define CLK_PLL_HAVE_RST_BAR		BIT(0)
+#define CLK_PLL_SETCLR			BIT(1)
 
 #define CLK_MUX_DOMAIN_SCPSYS		BIT(0)
 #define CLK_MUX_SETCLR_UPD		BIT(1)
@@ -49,6 +50,8 @@ struct mtk_pll_data {
 	u32 reg;
 	u32 pwr_reg;
 	u32 en_mask;
+	u32 en_set_reg;
+	u32 en_clr_reg;
 	u32 pd_reg;
 	int pd_shift;
 	u32 flags;

-- 
2.53.0

