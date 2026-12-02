Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A39A606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q3A3eZP+;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=R68dMtSE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19399607D3;
	Wed,  2 Dec 2026 10:27:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 70wgigc5rGzD; Wed,  2 Dec 2026 10:27:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6AF576077B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207262;
	b=Bv8HC4W5VUzcIc3QzFTddHS6n2kdvEN2znwRYcp3eg6J3oxpq0VGGeEUc04Qlzt+hjUC
	 YlLhf8NUR0lzA15gNgcxmvOsrMbOiXwGXtVhig5nKjpIjgjZpcGlncPXQAWyc7lD49BiX
	 b0l2FADfCijRi1Qoq+rgeaBhvtNMWveq/lcEZx/1RBs+1HYl3Vk4SvkzRE6Zs9ZdqS8VP
	 vLNk1ejJPPmSHSoocOxiIT+Y5lLmMUmsvTAdmcd5i5DZ3+lY3Ws2Z3TbrU+8O16SaeFLq
	 n2MysuVaiIOpBBp6zun8YnTWJvAKwpSieLznKepX3nLvpQ0KgbxwPm/R/cnJqXFV8NA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207262;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=U1sEHmVtT2Ef0Lro5/msf/CHliPXp9BToPjbh3jtX2E=;
	b=NiIGZ/Caj8zp/zK9Kf5+z8pzuHgg7zmjeBAOzNTiFJvBLzJQIaCeO9GjeRyLAQRYouPG
	 T0efGIBHfQk1WBYtXYLSrOPxeQLjd0Eh2qELSAQouLCYJAE4Y6A0uvEG/dz5G3U2Ypjmm
	 pf82L0wl3xthU2sV1OepjNLFYSebGgQmn5NEeV16oBwZCZ6PgH+YMuGkJ4ETJMFi/hbM4
	 Vc1Up19L8Dhk8wrUICtiEVt9K1fKQ7wK+Nh8zp7TS0L1vetZMHB/68lifZ9mUpGrzMiI1
	 wgWS6P1rfT6COG9rfUx1W5PkGHFY5+F98gPLN++1CXN40XcVzZoViUckvJb3Gv+xjNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=R68dMtSE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207262;
	bh=U1sEHmVtT2Ef0Lro5/msf/CHliPXp9BToPjbh3jtX2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q3A3eZP+c3XKLZXF7QqNBhdVWLrlBVyypJZh0bj0tdAxPJ6RLtEdhqxQ165N30Vk4
	 s6YcNtem+n/A0Ggh8Y6Hv3yGt6cnuvXcbXb/NooFXZ5Ulu3zvmNKzv1lmWBQzNYUnw
	 ar7crHdRjlh9sX3Ic7aEPm3aXxm7Kcj6Iz7cbZP8brMzUxOmuLz8a4aBxmeYXGseeG
	 CFmiKxuuAPCN0QoOdG/uv5eL6JNog00HJDjB2s3/0Pm+e5z++wBsqyYHljQL7jXhck
	 Eu3VHou1vH6avjNXXEweCAYX41kCfdlyjluypGDAJHlQsWQEtX71oFYhfzSl3DEy/Q
	 SKvx0s9cmFJXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6AF576077B;
	Wed,  2 Dec 2026 10:27:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 23743765
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1476E607ED
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RdKf_Al-Uh22 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:27:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C4078607D5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=R68dMtSE
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C4078607D5
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:36 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso12065025e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207254; x=1796812054;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U1sEHmVtT2Ef0Lro5/msf/CHliPXp9BToPjbh3jtX2E=;
 b=R68dMtSEhjIOty4rzXABKU3iP97a6UbJsaJFzoJ9O+R/o/+zABBXfpEC/q2gc+Zjuy
 dJPeOJm+M6WctxRWwTY9A0F+uO8mmfCzxkJ5SHy5c2qWncLkDhHCAojplgS5xMcedqi5
 EmlkCRiWuUC5yxL689QDPLXSQXVx+5XxPE9rM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207254; x=1796812054;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U1sEHmVtT2Ef0Lro5/msf/CHliPXp9BToPjbh3jtX2E=;
 b=rpSZDd9+rV+t9uMjdsDA2pBfyfu83SkvI6ZX8vqhV3cAAeGR/eccW3Nq5kuViEzQ6e
 VSrlRDeKt7y5Tnkuzf/YsdbzdJyr8RhJvmeHnsMbbQUtOQRqh1z7hstzASoh0JaD//rM
 KD1SZ9ZCVEaiEHQvaFuAoJIpC9jEZxzrk6hthYV+mM7aq6zU4YARqeW9SmRT9WWKFP7m
 0W/5oiF55bgfWWHgo87Spj+6T5/CAyWedneMs4lMB79z88C48wiXx5CBT0TjmM25GCem
 jCujODPjOHSfK7GLsQDtvtbnxALQehuLmd6iVLiEDQUykuhm2+Aodpjs4Fg/q8o9hfO4
 LeNw==
X-Gm-Message-State: APuU4Z/REd/Z2N8GYiZdYttbXGwWZwlw/S+k0YyGrnkX8iMGEcn+LNdW
 Xue61q4+DVHqDVE+xuUkcyECxE+CQn6hf3lwLUFteGg+5CAevve3i3U7Yk12P+5Dw0IYZ8lE7Ut
 en8bK
X-Gm-Gg: AZFdTZdcPQIcH0gJlOyyh4XZVfFI1P/9urz57iGN/K0ZFETA/2focT4kFrKKKYAacv7
 xB4vNDu+cpgoJkZRNwDfDbQP77Rys+usNZuKUinBdWLvJVN4z6huO51h3Au9gbSuAGP9zI4Y5Sw
 hZ3xruwovCPOK5ZX1Bajlpg4IGa7rxpNfuwcyALUXMHj5dvFL5Ule1yYZUAOtBGHJbVxZNgr+YO
 1tJE4RKJaNDOLIb6ZoTjDuCH4ksL2TMuAVt5FuvMKUeVXpSFu4XwEEMAkfwWgtMjxhTP4pNBiIX
 vePrkcnStlzpvUbR2Gkjk6dYFvtrR+0rWJ58V5IXGS2JMRIwqriY0NQPTlAYtKb9UgrX6rdjF4D
 9pKd4i11NT5Ko6bC3kAdDoG7oJ5N7tpr+Lk/ATDRCtzyMTe9GF0GF2s5sAAr9RPafzlcLewsxhy
 flcY3sI+zQuVb5GK0un+eHBrUgUeRedStd9aiyvmgCv2U+pHXifgnYNyL4nk6Ra8dyyl1wB27Gc
 MqgzW/yHJ0lqk6h10RYSpLA+vcxBrdRbpbmwEC+YobVoD+ezMNqE6CUNPhFxe+kr7tJIqvmDKOL
 SiLYbZFZWAGw2EoHkvVVOhejk8Ws6XF9Dw5/47GYCk1TOe/i+u6TJScMwTaHybjRL1haW0c3njs
 wHSpXxKwAN2OABA8W9i2h
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id
 5b1f17b1804b1-4bba5f20897mr425447615e9.26.1796207254525; 
 Wed, 02 Dec 2026 02:27:34 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:34 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabio Estevam <festevam@gmail.com>, Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 06/26] clk: imx: pll14xx: add 63.861 MHz entry for PLL1443x
Date: Wed,  2 Dec 2026 11:26:17 +0100
Message-ID: <20261202102716.572884-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the rate needed by the pixel clock of the Sharp LS068B3SX02
panel, used on the BSH SMM S2/PRO boards.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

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

