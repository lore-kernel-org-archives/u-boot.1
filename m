Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC104606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AKy9QF8k;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZMxSGX2W
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1792608FB;
	Mon, 14 Dec 2026 16:35:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3RbT-uimpWpQ; Mon, 14 Dec 2026 16:35:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF8926085A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266129;
	b=Jsy7y2ljT3dL9+Jl1t4W041tz9vq2uOxMby/HEZ2ZBeNWcaOAyoSc5ir1h22Xq2I4kQH
	 PJYjPaUg0cnyGcZqlD/yqICqtIdJL8vnFZFugSV4wtXdB9xpn0cK+SxQp5LyBtIoPbH0r
	 Cq3RvwTqm3D5cJI9ARum8ldCyLT17K0mVz9iO95KPm16ZtH4o3V9JhdYtB3YsSn1zwqNI
	 o8S/chdFH41cYHFlCVIBvksIdAluTLCsG7P1LqZnA8mo21+RD32vHPZNFcYqEn44QElxm
	 yYltG4MNBVsbC5B2VdOzneC8GdkjTjJri8YjNi+CzzHy5pbarCMaPsTRlenjuvsjbeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266129;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jSUrDR5btDoWewloOaFfqa1g8av2QnXQSkKxlgEX9NQ=;
	b=dmxjql1erRcTGVyLyH44lef78+ZVPDZukEEbkaUHuG+NMAa/VdMdz15475hFpqM2cux6
	 932bX5X0kk9m5i99XBAAK4wGx5Kzzf+FUxBrEcA4Hrk/RWm2GCKJpTwEPAqwBlpRd4LRL
	 zkhpmFhyeYIIVUnO9MTWRF2eM2fG0nfFeehBGOksS1DtH5KU1M7gnXkSJyji0BvMapLiT
	 kG5Ixszs6Kzc0wjHtgE6gwrHX4jw09zKHxKI4BTYqfqB8W7ITn7R/XQ1/o/QkpcVmr1m6
	 pzQhnfRtplanIiKD1+tQRtZpmoCU7T1xhAC8MyAIzRTb7+Q4lrjEwRqMRZuiKjyZQtg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ZMxSGX2W;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797266129;
	bh=jSUrDR5btDoWewloOaFfqa1g8av2QnXQSkKxlgEX9NQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AKy9QF8kCk7I10JqEiUWXjN0ApF9hdJEKNC9YZw/cgK42KNJ5scrnxnIoUndx8GqZ
	 Z4QG+Ih2VlaOZAsvD/7UrgcuKiWzUU+PKYFjPpBVe3qtZeyUEaPta3YjAbjI1jnqtw
	 h7+u6Ojt81V95vW+Amjk7u9id6tDjPoZXgU6XqYxWhlXxL6vykA75LlTuhN8qP02ED
	 hANNb1YdYYzAdO3z65KFfNTcSkWVi9GPxvuKu8SLWOrxLuyTSsVAih+YI7TfHc7igR
	 BTt4oJe2wVTmRXkRxaRJRCPHsJfjOhG5o7wd2R8RPDo7fZl3VLtfDthvgP7Tk15B2m
	 1ioflfLy0ij0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF8926085A;
	Mon, 14 Dec 2026 16:35:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B0D40D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9585560850
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6r6fYfJW-d1U for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F3D260877
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=ZMxSGX2W
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3F3D260877
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797266123;
 bh=hX7LX0s+6LOos7E5L7I1sxDP6ehMgjqD7xWr7DcTaZk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=ZMxSGX2W+5gFN1E1OAWIMB8T91FAeQ8I/2x9E2C9vbRPIkKXszrNFv40TQM2rJaBt
 rGS61MHPErUZR2y04F3eYsKQOXl5lBmir9f8PLc7pV/6KMl9AgfDL0NdxmiuRtjzX+
 ZoHY9BUmgFLUUaFP521iTIpapsxtaLVKQx+cWHCkeVLBAa2IYgWJb67eEicHxl7XYy
 P/d8xqmYl+AvXbvy0u5qtWsXsSeCLc0c3TIz9gHnu+07oFsfhO3ILeb6vOgMmOG0a2
 AwWqs17ZBVitq7flfDSpexEygdX/YfAf4qiTI1fkK8b1d24MGmkFF8appF3/1Y0xIw
 hDRjsmdnqcMvQ==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id BB74F17E0183;
 Mon, 14 Dec 2026 17:35:22 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Mon, 14 Dec 2026 17:35:08 +0100
Subject: [PATCH 1/2] clk: mediatek: add support for set/clear PLL enable
 registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-mt8196-clk-v1-1-19feddab4129@collabora.com>
References: <20261214-mt8196-clk-v1-0-19feddab4129@collabora.com>
In-Reply-To: <20261214-mt8196-clk-v1-0-19feddab4129@collabora.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2164;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=hX7LX0s+6LOos7E5L7I1sxDP6ehMgjqD7xWr7DcTaZk=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrIBrJqYpSrxFNtI8FzGo386EJ64Zm/ufILDvd0
 tN0ySAgUa6JAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayAayQAKCRDT67WWa7mR
 lqGZEACfD80nuYfglvWmKKjxvPaUBy/AS8unPzCDWHZMVCZGbKk5ZsDsECOr0eNKygOMPJMxzbd
 +D0Z+EVdFz2bb/U3Fdy4UL8Wu3XKzD6xDXMaHcHL5gRUjQRHbVWiLfjYMS5sdLSzDfBa3AUy/TF
 qBxRKMRhKOGQ9aixQq5DNG2a+dgQHViVzOkQDdQdJ7qjx9wHOEfJzPIH7KlbWdU5UTZtM6yMAtJ
 6L0hWsLMCmOSOX160U10ighu4MCPwfufOT8DY1eak6KRHjQaY2kwHRPLlkHgx9CreX1/X9RTh5Z
 sLu1cGLPqFyBt+PjYGp03hZ9dXKr5TDV3UotTzRnqQTqMra5S0vM8QOquFX4ORm6ZllXzVBfa8g
 Rsqbt5xjY4pX4EoUqoDfJ/kh+j89oAduB9YEoMpg86/r6V3MUHvzfTcT8ig0rgpRKKkKILeGl87
 VO9aAtCVM8tluliJFw59Yiqgg2sKWm5NDUCKh3r62ka0YtdpRirM/dfs9rPR5Ip1nn2oRHaR23z
 4gxbk0v2IeSzxNFSzus3b55ki28vgkYAXQgkFOPRVSe5RR+TuRuc//WR9oj3nRlNhflGWeg7nps
 pvxGHMdsZYx+MgwXv4wZgjRcQYeUbR7zDUCXDl03SHoQbJdxMqnxX2GAzlOYFPIfCmj8MRVBs06
 G7fWLQ7H971RQGA==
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
 drivers/clk/mediatek/clk-mtk.h |  4 ++++
 2 files changed, 18 insertions(+)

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
index 0ad65357826..36a1c810849 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -15,6 +15,7 @@
 /* flags in struct mtk_clk_tree */
 
 #define CLK_PLL_HAVE_RST_BAR		BIT(0)
+#define CLK_PLL_SETCLR				BIT(1)
 
 #define CLK_MUX_DOMAIN_SCPSYS		BIT(0)
 #define CLK_MUX_SETCLR_UPD		BIT(1)
@@ -49,6 +50,9 @@ struct mtk_pll_data {
 	u32 reg;
 	u32 pwr_reg;
 	u32 en_mask;
+	u32 en_reg;
+	u32 en_set_reg;
+	u32 en_clr_reg;
 	u32 pd_reg;
 	int pd_shift;
 	u32 flags;

-- 
2.53.0

