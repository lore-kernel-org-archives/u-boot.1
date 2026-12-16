Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE56606A334
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G6rkFmm1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BQKxGtE/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87BE960EB3;
	Wed, 16 Dec 2026 12:31:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GYeZ3vR-MxiW; Wed, 16 Dec 2026 12:31:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CCAEE60EA0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797424280;
	b=b0FJzgkIeBIJXbUgnOLUa3ShHMBo7boddw8qzcGDZ/s25Upxp/Rs+vLLWQjY3IhyYmUL
	 itfB3OloH0dezrAvJMEnBC4h/q728qCJe8I0cy7RFW21v8Hda1Gma1GiuqljqCfvNaNSR
	 NmgSELH0mE7b3tT7vKlI3qk8JzowsxR9UwkB1HCNEfvC689gNWNhSrbzWm8IYZ4BG+cvQ
	 YBM5pbew9OfjeGquoBuW9Zgv32CtN/aNup1D+Ehg8HKnRHCJSMMVMxya/+RehauKa8cXf
	 FJyM0JwGBuLkCI2Qx7RgzErBsA16R6IwajYjBBSEbCrxV859QuXJ6tAlb+F5QJ4CZXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424280;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=SnE+EftWJvAAJDP2mf7xyHcEw4ZpItkf9DSr3Ky+P4o=;
	b=Sbg5aQqJaTl2aOzgS5nfcZl7qXOFXZ+TzENprLZt6uW4PTNSU2DBcWz0FZU/2wS4i4J9
	 MIQcVml9lLFEzBBxCcCbuyUBSi7z2oKgc3AZCyU89E7wUoXBt7A5/3ijIwYdLZv8lrY8S
	 cpQu6RCgFa88JXOIvp2p5jg3+8dl1DaeH/z2NyVjYOvz0ZtgQfDT1fHVYI4Knxw2ogi4V
	 RfZpJRL8gwPKsaDq32CwiQUanCHRrBTfZ7xjYP4mptu3V92441Wti+U9Enp/El4fhdXlL
	 91ZcJUMXfvyakD577c2U7ytzUSLM0vyNS32/WwknjIMoYgDHgFnZS444B1JbMUtRlkQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797424279;
	bh=SnE+EftWJvAAJDP2mf7xyHcEw4ZpItkf9DSr3Ky+P4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G6rkFmm1CTgJcvcV8vzmSgk9SF9BnSghnzA4cjMLxMI5PkqpEOb5sLUinD43FTetZ
	 JSEAuH207Sopigr7P2wofKVbEXqpTiy4Sig+/BxYyQUn73n1Oynft8rshv27S1kkIB
	 fFWi8nfnyqjv3jahMq8FZt8VP65f/G6y7HKiSVj90ZwL0sMMXEEc6dpZvNLk71S8SJ
	 MH2C++IIUjeLo+PIhy8Dh9CVTIMzWg6IcbdFyPSKLAW50s/vrAklK1X55udMgImYYv
	 PtMn6auoMSEEb8UiieUziGm3KQpA4xajG5IEeMXMTCgu46pOD5QtoL6w1t9jMlqxjE
	 M3j/YwTt7WFkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CCAEE60EA0;
	Wed, 16 Dec 2026 12:31:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B3832FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7E6838222B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4C_ibcvdHre6 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:31:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 95A7F82215
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=BQKxGtE/
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 95A7F82215
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:31:06 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso16670525e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 04:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797424264; x=1798029064;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SnE+EftWJvAAJDP2mf7xyHcEw4ZpItkf9DSr3Ky+P4o=;
 b=BQKxGtE/MuOlkBh/+SFqC9IsLuf3zFegXyNkT9MOuW6FnBg181jlho7AxljfTe6Gow
 wmGEEfgP3zFJh4mL1t7EEtFNJHIvhScmp2ZpDh4ZyeC7FT5BKpU2o5tyRw42ZYB3AbmK
 kknoJ+VpKfM7vkQtAOiTStmD7NoxNSTdQu3ItxZmuxVbUUF5CS2RD/TjkKf4vonqw+1v
 P5R1+QQro2dbInZAYQUc2cTUVo5icHlOs0rjMMxhVRYgxuxWOTzjPS07h60HeI0UbZwo
 jbh3p9IyS5ZuKA9UIgyFP9209E9SFpG+T5GfgYWX7HNSCagpZMHQAln6GH8pyO4hzdRP
 sTtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424264; x=1798029064;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SnE+EftWJvAAJDP2mf7xyHcEw4ZpItkf9DSr3Ky+P4o=;
 b=ddQt/wcsXLNl2grcV6x+kxQCWOzUgykp7vOTdIVAzoLIv0VT1VFGJBRVm4/Sv9HLEi
 xT/KpH2yCnP9zR4dnVSp7R+46WwuHaeICSkkKbMYPvHKeH1HDg0QrjKsJB3IvOVQcN5R
 PE2tczPhlykrOL1syrMmizG/OAjhPxvWfLesNzbu8Sw7Zr6nb4rrxb/Ho/8NVhp0in0D
 6XpK+tWop+5QzakZkTvGSF9VuV9zRqsfbJ+mDGNIwHlgds2141ziQSVeka1K4/lbhk5T
 QmYN/1zMEtI+WqoYSIafxvrO3gCxL1pAsDDO2Z0D55i539YwdzNwAR/490JfzMLbvSYI
 BuWg==
X-Gm-Message-State: AB4q+uHggeEOrAKI44zPFkB037GrjzFWQRDO8dGcHQn05xU4OSODofb+
 AKfSApzFX2ZyNf9oh0RAGqfhqcf58FmEgMb0BVrsndL8UZCR+YK2UkgPFqzAM8j0l/g=
X-Gm-Gg: AZFdTZfPWiHZidURJu9vpStIrYDMxSVcQkzd+LznBp5f4bh118aYG2SW2whWioBvqif
 VQQOCCMMZkiffe5DIA2r+j+n2fxskjZDdUSBjk1GbOWRwcgAq6wmyq+2yxf4oxVgUxy9l5kSMGv
 kahox4sRo/Jp7dKVkaumoqveEkoRBeBhYHOO32oEaNUUduvMVTvZaBUcnzkduJ5qz+Num7jyh3B
 +4AsvAID2niuf8SMnc/dPjaq7ZftovdDnz6bdjUpFdSmNkVlwSR/MV8M6xGjT6Tl5NZNx7xfD4i
 Z7NhlK8pNcUjs6bUriwn/O7Cn/R6Cy0e79gkKifPlJCsdXkpWB+N1fiznqwqDh7h/IExvza8htS
 iIPmwRLxqKNqv4YYvEdJvBwpTB7MSJVZai9xLvbUxL0KV3PXtk9thgiYoDO3OQlc+8Ekgw6BWli
 aZRIAH19LGv+aE3a+Okk3vC0L+ug7RU2EOJwOLDXg93xTNlaFSsBU4f3DzvXgeFZjUGeVpPorSm
 zVIEKHsvbl8sdrAG43S6CXRvyzRVtRVviogcyjFUAnbrLmHaNaOo1MH4mbeMljMlK16YNXDdreT
 iVtyLHogZfeBWKX0YgEyXXLdVczwRg7VINykuBDODs+E1hTvx8nxTSKhBLkpRiA9KdKNMbom/Su
 7tQ==
X-Received: by 2002:a05:600c:8b4c:b0:4bd:97b3:51e6 with SMTP id
 5b1f17b1804b1-4bd97b35285mr8946555e9.35.1797424264543; 
 Wed, 16 Dec 2026 04:31:04 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd030cesm129549675e9.0.2026.12.16.04.31.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:31:04 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Wed, 16 Dec 2026 13:30:48 +0100
Subject: [PATCH v3 11/11] board: renesas: gen5-cm33: Do not set the PHYCNT
 HS bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-clegoffic-env-flash-erase-v3-11-50fb07d4d3f4@baylibre.com>
References: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
In-Reply-To: <20261216-clegoffic-env-flash-erase-v3-0-50fb07d4d3f4@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.17-dev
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

rpc_safe_setup() and rpc_boot_setup() set the PHYCNT HS bit, which the
hardware manual asks for with DMA transfers.
U-Boot reads the HyperFlash with the CPU only.

With HS set, some of these reads never complete and hang U-Boot.

The RPC driver clears HS from its first flash access, but env_get()
reads the saved environment straight from the HyperFlash before that,
for example for "baudrate" in board_init_f().

Clear HS in both setups.

Fixes: 9d47a5a4d560 ("arm: renesas: Add Renesas R-Car R8A78000 X5H Cortex-M33 RSIP port")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 board/renesas/common/gen5-cm33.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/board/renesas/common/gen5-cm33.c b/board/renesas/common/gen5-cm33.c
index f532daa16d5d..38ad2c745f2d 100644
--- a/board/renesas/common/gen5-cm33.c
+++ b/board/renesas/common/gen5-cm33.c
@@ -1014,7 +1014,7 @@ static void rpc_safe_setup(void)
 	writel(RPC_DRDMCR_DMCYC_15_CYCLE, RPC_DRDMCR);
 	writel(RPC_DRDRENR_HYPE_HYPERFLASH | RPC_DRDRENR_ADDRE | RPC_DRDRENR_DRDRE,
 	       RPC_DRDRENR);
-	writel(0x08078263, RPC_PHYCNT);
+	writel(0x08038263, RPC_PHYCNT);
 	writel(0x21511144, RPC_PHYOFFSET1);
 	writel(0x07070002, RPC_PHYINT);
 	writel(0x00000155, RPC_SEC_CONF);
@@ -1032,7 +1032,7 @@ static void rpc_boot_setup(void)
 			RPC_PHYCNT_STRTIM_BIT27BIT17_15_MASK | RPC_PHYCNT_HS |
 			RPC_PHYCNT_PHYMEM_MASK,
 			RPC_PHYCNT_STRTIM_BIT27BIT17_15_MASK |
-			RPC_PHYCNT_HS | RPC_PHYCNT_PHYMEM_HYPERFLASH);
+			RPC_PHYCNT_PHYMEM_HYPERFLASH);
 
 	clrsetbits_le32(RPC_CMNCR,
 			RPC_CMNCR_MD |

-- 
2.56.1

