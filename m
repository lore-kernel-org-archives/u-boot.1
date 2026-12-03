Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756EA606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 22:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VBpzkKLJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwF2KA7g
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 457BF86170;
	Thu,  3 Dec 2026 22:59:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rS9o2E9cMTE6; Thu,  3 Dec 2026 22:59:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 961A186257
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796338769;
	b=eWZST3TN+zKhqLTl/jc8g8Lv6AKxDMkpVv99UkvDu8sfVMt2IBSWyAks3qaXP+xiWq2y
	 sQTNCz57K4MD9mAqDyllvaR+8d78/2+L53UVrFOreL8lNmsljnpJyNKiuR7EOKt1s2c03
	 b/jNmu0u4tqIAW+j2g14HPLTkfcaHmh/yNB5Oz0z2b2rIWcxW94gaIjsXVPre8og2d3Oq
	 Fs13UkZpmvc2OsNfeH6reLXbP+30rvUbnbkJlwAXcftdBlxXrsH6CuoLjrtV5iN7pCZ0e
	 woRbX6/8/2QZZcq1yZLnaNpzaNvUaqg3tQB6yN8dpm1Xwxaslgcqax8fdPFShqIox6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796338769;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=rp4IelFC+tUDtagJevqC8srXoMCVtM93s/lM6LaMqCY=;
	b=IrLZIxLhx0a0QVC1oNjnX0cAzyM+ZJw3zCk7y5KLMxyjKns3s5QhzlZ0EjTB+v4Po7Jp
	 V6pnu6PRubAE+SrS5rgW0lHXsjDp40DlG2YWWpus69CJjlTGkXPdioAT74hykXEGetrp4
	 DNdkYPY8Ew2dHi4FP299cEl4JKyhUvNBO0CUuNJQ/rdXMLdvbyeJ5Wqr0ttjJE/ErTP0L
	 YHu4MIMoh4PGHVpjqUwj8jlMwnTowfjRcvAnFAzVuCPiGBHWrq4P9+TVTIAFEOHUmoozR
	 r+P3n1O3sDosP9gIg7eyI7WgQw4oDRLMeET0Cn710XQDa3qyys9j7I7Ccle8LEY73IQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwF2KA7g;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796338769;
	bh=rp4IelFC+tUDtagJevqC8srXoMCVtM93s/lM6LaMqCY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=VBpzkKLJyUxTsUTDWOshCT+fN2BVRiBAe9AUqLz6S1fIy7C0hbuJMJkIned7RgKWO
	 3oS13ieCl0w81u8gtEpXZ+9z4Is1ADNqE/Ql7UDNf9/c5MwMAf9hQ0VGbWhCXg+CuN
	 1zMwH7uChy7mKY7StTmiu3M7b555bs5EBGc39CJ+KNgxwoNSDsZTwUe0si5k/j7XXN
	 N0vbpNfSEiTw66IjHmWpK8nuGYl+4KYKkme5AggcAL1d28wjKHxdz0msDbPX+GWXTZ
	 6zNpHOJb2HdhjT93wif7H+Ccs9eC9DYVAcp0wxNMIy/QuWCJ22KSxjHcqq2P61zLWl
	 2Nu34IfHO4pCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 961A186257;
	Thu,  3 Dec 2026 22:59:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 013FB2FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DAEE386257
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:59:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xl9KmzVSxSAW for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 22:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0B9D186170
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fwF2KA7g
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0B9D186170
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:59:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 900FB60E23;
 Thu,  3 Dec 2026 22:59:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 886881F0092B;
 Thu,  3 Dec 2026 22:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796338765;
 bh=rp4IelFC+tUDtagJevqC8srXoMCVtM93s/lM6LaMqCY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fwF2KA7gEIZ/ZwG6uq7ca9Vnkft+VM5VCnTzeCfAwoxjVmqsw4o3haCSahL7zvA3x
 KHdeTQ4M60S0ISjWAh/e04bKqg1gxp1eG0d8h+F2szumFeUv5hGTR0YLJIHr63DlNW
 SkmDTvwFFMHXPeMKaFsDq5dpzn/2VxHrrFIzmXwmnw8R/mKafBbBGJNe7GkrSKgsAq
 R6Rh1bTuwObG6DL7zAY1u1UJTIAqyuu3s+/qPXDHRh5I+GL8xV+drGMlFBF2L0XDU5
 hfD488iRuoV01XLaPr+JO6tqqRP+tz2pVyNSZprkvXxj48PKEFCN12q0GUSmL40+cG
 awGyRyAZASADw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1AA324FB4F;
 Thu,  3 Dec 2026 22:59:24 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Thu, 03 Dec 2026 22:59:21 +0000
Subject: [PATCH v3 1/2] clk: rockchip: rk3568: Select an SD/SDIO parent for
 any rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-rk3568-sdmmc-clk-v3-1-8dc993f6078f@iav.lv>
References: <20261203-rk3568-sdmmc-clk-v3-0-8dc993f6078f@iav.lv>
In-Reply-To: <20261203-rk3568-sdmmc-clk-v3-0-8dc993f6078f@iav.lv>
To: Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>
Cc: Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Elaine Zhang <zhangqing@rock-chips.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 u-boot@lists.u-boot-project.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1725; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=J6rP/N9dlHJV/Uzz958Qh1OsiGdERMZhBpxspBatbAE=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNmCX7zecjS51j6/Usn3ba0Ob6oG/w2nmOeHmqMtp5ROl
 uaXZv3aUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACZytp+RYcLC+gdH2XVLIjJ2
 89ldPZVu9trW5amzpqH+ydluDSvzuxj+KexsctSYvnvxqeq8Vgf3o4yH1mmd7LdkdzmT8ef8du9
 UFgA=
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

rk3568_sdmmc_set_clk() accepts the rates of its six parents and four
rates near them, and fails for any other. The next patch makes
rockchip_dw_mmc request twice the card clock, which is 800 kHz for the
400 kHz identification clock.

Select the fastest parent not above the requested rate, or the slowest
one. The rates accepted so far get the same parent as before.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/clk/rockchip/clk_rk3568.c | 29 ++++++++---------------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/drivers/clk/rockchip/clk_rk3568.c b/drivers/clk/rockchip/clk_rk3568.c
index 181917cf92a..6578b38ec08 100644
--- a/drivers/clk/rockchip/clk_rk3568.c
+++ b/drivers/clk/rockchip/clk_rk3568.c
@@ -1450,32 +1450,19 @@ static ulong rk3568_sdmmc_set_clk(struct rk3568_clk_priv *priv,
 	struct rk3568_cru *cru = priv->cru;
 	int src_clk;
 
-	switch (rate) {
-	case OSC_HZ:
-	case 26 * MHz:
-	case 25 * MHz:
-		src_clk = CLK_SDMMC_SEL_24M;
-		break;
-	case 400 * MHz:
+	/* Fastest parent not above the requested rate, or the slowest one */
+	if (rate >= 400 * MHz)
 		src_clk = CLK_SDMMC_SEL_400M;
-		break;
-	case 300 * MHz:
+	else if (rate >= 300 * MHz)
 		src_clk = CLK_SDMMC_SEL_300M;
-		break;
-	case 100 * MHz:
+	else if (rate >= 100 * MHz)
 		src_clk = CLK_SDMMC_SEL_100M;
-		break;
-	case 52 * MHz:
-	case 50 * MHz:
+	else if (rate >= 50 * MHz)
 		src_clk = CLK_SDMMC_SEL_50M;
-		break;
-	case 750 * KHz:
-	case 400 * KHz:
+	else if (rate >= OSC_HZ)
+		src_clk = CLK_SDMMC_SEL_24M;
+	else
 		src_clk = CLK_SDMMC_SEL_750K;
-		break;
-	default:
-		return -ENOENT;
-	}
 
 	switch (clk_id) {
 	case HCLK_SDMMC0:

-- 
2.43.0


