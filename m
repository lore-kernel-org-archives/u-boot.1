Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C790F606A334
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JiCXZ4CF;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=fOqSP8ha
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9EFA780F49;
	Mon,  7 Dec 2026 16:54:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nDe-sNh_Aelt; Mon,  7 Dec 2026 16:54:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0036C80EC6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662450;
	b=F7bovZs7XhOjeMzjErTWaS0GULk/sVg6/tDsWjU6qQNYx4g40cXcpmLuciangN+KJjW2
	 XUJyNh1UbZ+HqtWdR5trAcezUAGgFD2YtTvyvpPQhbe1k88SYcYfgJ9cHkARIJtgk0wAg
	 O2Tlib2Gux0oYvJONMWupInb8XE7GLoYs5lEa9llkLBXwXFCReJowZ5UKRQhdb21+HApK
	 LMaT9MMXT+RVaqKVOVC+M31wKEkQPXrhm16r04YzlRIx56stEImURmX8SWbvb88Y7jFMF
	 PKDX1Z/s4IiqWLkHaL64zSfA9vnblbmQ/2zDarRkN3cVsoZlfFOUVupaVNN9JUyU/uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gJ5MAKpuSX+3MkjiCxHk15hWj1hD2Qw/7D0/uetafrQ=;
	b=cZjNBDRf7txs0ppBU3r+9chvov3SSD7Ji3Ci7c1qnLq6gkpIuatZ8iBtMFA4q+uDjgTy
	 xF1tsaZ3XJhrJ9i7pLinJvhNyNM9wUaTYtIjzqBLskDlcYDnWczURj0jI2NicKkg8aLWK
	 KG2DF7RfUEUEa5GNsSCFTl3ePitgOY02N08LfYmSolVMxBwqKlE+YMyIQ5SnZAKz4T26S
	 7DWjpEsV+uC95DuJ0VFOi75p6R1XeOYonA6yKbBkawXKmGheyUFkD87A8c3ZrkROElQVB
	 lhMNafYoVeX5HnvYBGiBC6ABo3QcB7VZ3fhUsr+dfbdHkxXG6nFWso5XS+seofvXvLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662450;
	bh=gJ5MAKpuSX+3MkjiCxHk15hWj1hD2Qw/7D0/uetafrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JiCXZ4CFvYWTzsZre8oquo0wGpDDKkrjaKYRv/oWzPyCTowQsgVQk66M6Lj8EGwhg
	 mOz804lc9J0EAvk59RCu4lElFyqLrquCmNDd9jt2cHurYB7T76pntEAMUHVQ4XjSFV
	 NS/DiTt4FAzHvumhpAIVeSeD4xwP+JTSQMDObmiBOr3EnnBARlN192kg9/XjmeQ8+V
	 4igVK6Pg1M69R4X9Wuifqi4xXE+HE5/v5o1jXoIvqD1Wf874FjFJ2K0hYzNxN0ydiZ
	 8qSqlsEsYX6n53Tcv4vMZx0liGB9IvEtdskpxU+7QIz1Nc4weQThEt6OKXC4IoLrhv
	 uOSOvBQYTrHdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0036C80EC6;
	Mon,  7 Dec 2026 16:54:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D181B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F2CA760735
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mcx_szhffP18 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:54:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 215DB6072F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=fOqSP8ha
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 215DB6072F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:54:03 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-48e47347279so2613340f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662442; x=1797267242;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gJ5MAKpuSX+3MkjiCxHk15hWj1hD2Qw/7D0/uetafrQ=;
 b=fOqSP8ha1uylxhBQqY+62jALvdJAK7ONPWLS+xltfZnkP3N1373XfqUW/iZjE+YfUV
 1h0A1aPr7OLAxtLnf6UUPVkNjWwznMwCK1ApSsymNMzWiQfqS5aFc5JbqT511qyLeQvX
 YaNCjOepyGxHFQFE6gFPmtLADOPCeBAwQLBkM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662442; x=1797267242;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gJ5MAKpuSX+3MkjiCxHk15hWj1hD2Qw/7D0/uetafrQ=;
 b=dXr7UKaeh+dNW/iLyQ9MzgBHcKUUpz47dGp1SeOFXcGL4Zv9VEqMI9f2itIo3FOB9x
 8tDhF4AfpumUfdVuokLD8CcN8oTLEaVPAiy0J98knoWbo+d0IasdqjuNRWdvG1l5Ni57
 ZjDkvbRzCyC7Pe+n6rzzLHf4uOswV+x4ebai/bOqw5krnyBJTmW1mjmG2FR+5tRmZ1Fm
 i++Ni9BHQH5AInHEx5j+nhlbFDekZYoaKRQRLF4Er3znKpBF161V1HFRp+MjKNkfVOg4
 vXfJ4Yn95yQPY/UtklRdr4+2gf9Ixh24l8qMCa04BF+g5brpTr38JigSbPDVAAZLJh4c
 AJng==
X-Gm-Message-State: APuU4Z9jKSUYeZsLDaTw7IPnfCItsfpqSgsARMWWXiEybEPhm/EXPm1T
 jsXWltDWYIxZYem+4BGLmw2tl3AJ75ZStS7NeAiF+sqITwjCapOyVxINnT9TuVBl3kPV4QZFzax
 venMl
X-Gm-Gg: AZFdTZcYXof97fmMrzRqXG4VxqCXFRY+IeGvJf047hV6YcgbvtmQItx8ck848nJUM4t
 PXfmKGDz8rlKbUM7CToARPnLbal4NMe8puH4bARsLDaCYo9QQcqUKBTpsVkgrfXnSl8byW6zO6r
 gU0PY7qwI+mOENHNKCmvslIIrWPcm5GrAJlYxAxGSKlMqYmWt6KWxattR/RFKGK5ViUe+Au2JW8
 4gV3ZTsv8yZQ3K8kivNejbB5Hxru8WvfApb/pMF51VCaM+E09Kfij2WRDcR2uIqY3Msl7Vifn3X
 fy4U1Uwat93SLA3kaLdnlSBQlCLjhbVpAT7qrJH+6QO7MUA1qcNq6X6CuzugIlebgj1vJipLkVQ
 nR8TNNYkfRat+INn4WHGrLj5Cifc5kDwyqM2s4v/lvtKZq6kqNfvXl5t9Yzs4JyovhjQZxPuYLq
 bE864yfQ2H4w9PyyQ47v1DeH8H2X7w4YZyPGyUvXf9nG9ciABW9Chkitmvw5sIh4tTNMOD7Smvb
 V+p2qKR8ywEhv8i5KL2M9U+kC+XLxP9I/b/PplX6TONqFVvdb6k6BszUc8783lc7aeIm2Qa7IZQ
 ULCv33i6/dFZOM9CYjoiqt/uh3AxkgIpCPcdcDgi2O/J/QBfmFNOawp8m3L6mT4CVUwA3KyZSiI
 AdbFRcIdjKVU3tV0JFlOryRdBLl6jxnRHxnNZw5+QqXH5KT9hnbPoxhXvJkfLBSw8w4mS/avxJA
 MXj21QC5sjaOAXVJ95PK/kUhb8B+N75gzwzDAejnfABI22WYc=
X-Received: by 2002:a05:600c:4595:b0:4bb:6c71:b268 with SMTP id
 5b1f17b1804b1-4bbeb8ce499mr222952165e9.6.1796662441998; 
 Mon, 07 Dec 2026 08:54:01 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d22sm27042232f8f.39.2026.12.07.08.54.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:54:01 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Fabio Estevam <festevam@gmail.com>,
 michael@amarulasolutions.com, simon.holesch@bshg.com,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 6/6] clk: imx: pll14xx: add 63.861 MHz entry for PLL1443x
Date: Mon,  7 Dec 2026 17:53:42 +0100
Message-ID: <20261207165350.1402014-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the rate needed by the pixel clock of the Sharp LS068B3SX02
panel, used on the BSH SMM S2/PRO boards.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v3)

Changes in v3:
- New patch

 drivers/clk/imx/clk-pll14xx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/clk-pll14xx.c b/drivers/clk/imx/clk-pll14xx.c
index f9fcec18f9f8..7ed7faa4e9cd 100644
--- a/drivers/clk/imx/clk-pll14xx.c
+++ b/drivers/clk/imx/clk-pll14xx.c
@@ -89,6 +89,7 @@ const struct imx_pll14xx_rate_table imx_pll1443x_tbl[] = {
 	PLL_1443X_RATE(519750000U, 173, 2, 2, 16384),
 	PLL_1443X_RATE(393216000U, 262, 2, 3, 9437),
 	PLL_1443X_RATE(361267200U, 361, 3, 3, 17511),
+	PLL_1443X_RATE(63861000U, 255, 3, 5, 29098),
 };
 
 struct imx_pll14xx_clk imx_1443x_pll __initdata = {
-- 
2.43.0

