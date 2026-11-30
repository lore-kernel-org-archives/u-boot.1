Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3156B606A32D
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 22:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OSfPaBYP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbxgAiOO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09707607EC;
	Mon, 30 Nov 2026 22:28:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id asSMxxljOtQR; Mon, 30 Nov 2026 22:28:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3908F607E6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796077705;
	b=MdTJlE70q6RbR07l5UJgHecgQGlgDSHL0DGHvYiS1euzfYJBnBkAJjVP3KfYOM0kfLwp
	 BQBnlLnx4tie0JQTn6Gf/l/hR2zLvKWR8fOofuzTMwXIeL0bS0Tg/RjWLS3QBPkK3/pJD
	 N+9c3a+ESYrNERtgzrgRq1uLzEgfBTLrdCSZx2nxbE6YZfm9mwlabuQrU6ncF56rSOw9S
	 AvVYw7RqFnYJPIgYvFBfR2T2UqQpHvBJvQiyaA8eOj47NzkXF8k/38i6mdyIJlro0lhiq
	 lIwvXtes3fbV4PFQw/kVxdm9MNbIxB0BK9KAx/Ev7Q7O14gWGBfvH6YQKm7zqa2H5kg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796077705;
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
	b=eFquGtBcgigk8BXEm1J+QpAwKb0C6xNACdu4p7B+rjqjiAf4CHCk/Ue6btzLvRgK2zyB
	 OZPCm4mAqjnTwLTt4JGpJfIbb63Mx+5R/V5M5ExNSlz9v/keOHdx8szjLGKZRagC+ZI+C
	 nTkklYKEtTsK30s8HAqpfK9xX7zIe92imPi41YJM4myi/cCtRsN6jAE5JFJcNbDwkjxHz
	 +Ljd54EqTRRRE9XbW+DewnxzKJZt0w2rNNAPORSc3rxXMybRjE+wFjxwsQrknrIWSrKMp
	 AXU2IqAuPP4dBZWl5a41V2r0N0PaxjTL6cjZj43cp9Ql/K5SeKhXxYDWXa7FgWro6lQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796077705;
	bh=rp4IelFC+tUDtagJevqC8srXoMCVtM93s/lM6LaMqCY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=OSfPaBYPwPXkK37Eu0/1CWKlecbnSs3wPLQxHLBZipeO7Tjb4I0GI2ejrVklx3zNx
	 7xrOw4j1XXY7CynQecFFrAlew4zxzEZFC/eJnVppvAjZV3mXj64Us78hILf9v8gHMW
	 hkeMyCOw3iXJOJu/ySFfMmCByOc0bAWAmBLNy4ggv1SbkPEAg+Hk15Nm6jTYgmmjd9
	 9Za4I2mdk+A+nohPgWknnPvbQji3Kxb5lpi/GPsGM3r80zeEwbRiICJa4s5EkfNJnT
	 POZbw9Ow6COsSsD0DxcG79KQ3HYkjOfOXuqEKF/dKGq/9+tasjoHejESaMm/6/Y5Gf
	 7ojjGGwjmFDhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3908F607E6;
	Mon, 30 Nov 2026 22:28:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D86A5325
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:28:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BDF2740755
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:28:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UJwShuNqeWdC for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 22:28:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F37F640704
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=MbxgAiOO
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F37F640704
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 22:28:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 419C66201F;
 Mon, 30 Nov 2026 22:28:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1C2C51F00897;
 Mon, 30 Nov 2026 22:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796077700;
 bh=rp4IelFC+tUDtagJevqC8srXoMCVtM93s/lM6LaMqCY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=MbxgAiOOmKXXrtx+fg3C1bmHuenqHmQ0RBq/Ood33yEI8LndIxNrIGwvU2JVqG4gG
 +bVZd0W5AHSLmmzqkvZkwSXpWDTyc0aSNryT6hZ6ugiboM1PiAO0LoJzupMm5Oet8L
 R48eveco3lbp8yyBq1QuZoGDF0RzYrsjwhrZT1kEo3xc7kJFEjOctHwFf//yKBbWHz
 4UxVDNllU6PCB33BNCHG3HuD1IsgGlE/+4XYVHvxaFkeRXXbbajGQl0QBfp/JDMvVi
 Z01axsLJLineqFN0h18MIvnvaEjsnL3nHi2HZ2XJewLgjzlcBsjXrOX9inWYyzDE3P
 HTuqNHaUAu/Pw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A60B24EA99;
 Mon, 30 Nov 2026 22:28:14 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 22:28:12 +0000
Subject: [PATCH v2 1/2] clk: rockchip: rk3568: Select an SD/SDIO parent for
 any rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-rk3568-sdmmc-clk-v2-1-a87194e3bf0c@iav.lv>
References: <20261130-rk3568-sdmmc-clk-v2-0-a87194e3bf0c@iav.lv>
In-Reply-To: <20261130-rk3568-sdmmc-clk-v2-0-a87194e3bf0c@iav.lv>
To: Quentin Schulz <u-boot@0leil.net>, Jonas Karlman <jonas@kwiboo.se>
Cc: Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Elaine Zhang <zhangqing@rock-chips.com>, u-boot@lists.u-boot-project.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1725; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=J6rP/N9dlHJV/Uzz958Qh1OsiGdERMZhBpxspBatbAE=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8P2rWf8x9mReyfEOtiOcySad27zdLl2Z+/5tT/jb/n
 8y+A6evd5SyMIhxMciKKbJMOKRxK2PJ1b/+HuYPYOawMoEMYeDiFICJFPMz/PefL8C0f6fST9db
 a0+ns1m92WZpPPmXVOSShXa51XNml/Ux/Pf8I7M+dp7R+WoRxnL1Xa9ma28x+T2/ZRJ7S4mRcdX
 FMF4A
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


