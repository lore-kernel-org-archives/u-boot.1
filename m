Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CD3606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 23:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YNQ9kppM;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cFBQ0TWi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CDC1F4119D;
	Fri, 18 Dec 2026 23:52:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9sxWMBrnBi_U; Fri, 18 Dec 2026 23:52:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BCCB441107
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797637938;
	b=NGFS9usPsol50TQuXMCiHN7v8PVEbQv7ZTiCQCmJ9WvTrWoV5gv11CO3TX3et8GrClRJ
	 yTzuwKBCjYX2eEcXSAk4SJt545XDsz1DmwU9CuBaOKT6aeXkw/BuysFjsVU5ZXPbsIC01
	 AOFzXK7+gO2sTsX+0ocPMNVmSLg1SOOKRpOfuLYiD+/PnQO85ri0CdxjucG+PE/o8hOWx
	 MkYtfueg9qjuLwRkgKQS/1QXmXCzwJd4whmKxM5DjEQ5D03hMLtnIqIsHaZxic3f3eisn
	 LtPSPBHF2xRB10pmKO2Ql3yh2NaEMsBT7gqjnS9f4FeNAr20QXgCl0fnn2QOzist6uQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797637938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=VamstjCVnBelZOHB+JS7W0QrGN62zyohjd7RXF3coYY=;
	b=CCV1cehXSGE4ex1SElodhoBJ0M47AR5wYWlzS6cMlRRwH0UFCHoyWydiP0oagzVkYk0t
	 whDIXmUxGmupkAOuJMaNwl6wKMfgHU0Ehv/sRMDyaEXU76/pGAyee99h9CWyWLfQHPHOP
	 EWN86EaUfGsOflL32PJ+8GGKa8/Y9bSUEGh4wqFyPsyYDU0cJYKZXh1R4yyVKhRPrvIbw
	 cpLiWueBf7RkdLFqjne4Uy+FTNC7XMHbtlG731B+aNrcp8Mnb0JqjpIoSU5nPyce7QZa7
	 hj00hx4BqjnUEz3aFgIl5Rh4z/HyLd73cBxqDOvVox+o7KbysHvTMH3R2vWlVbPYaUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797637938;
	bh=VamstjCVnBelZOHB+JS7W0QrGN62zyohjd7RXF3coYY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YNQ9kppMhlCNVYYiDZUCm5tDEiOta5ZjoSksoefKKCUPmceWmRLSiO4AZ5gMohBql
	 a6mrznTS3qyIcC+yIS3lylh4ADJX/hILMlv6YCHbl/OPwxGQ2SzKVol/NAw60ug72e
	 CpvZsvUYzqzgZr59tOvGD+k/8ARByzv3iQAWAXgZUvf0BQtgcl4k/udM9j4ieLPyl6
	 1ztKiiPp5DGfxUb1dd9EoRrL8Y8k0dFwvbL+OdaWqNYYn6QrM0/SBZXoRAtwE3NzdY
	 pDzWVfT7OjoomfdYsx4uz2W8wG4V8OWKPDinwuFkiw16LPBx0Vk05CvZuxQHH//O+x
	 2EOzdnLySLYaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCCB441107;
	Fri, 18 Dec 2026 23:52:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA879199
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AC56E6100E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fFVGaFi-LrV9 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 23:52:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 11F9961003
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=cFBQ0TWi
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 11F9961003
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:12 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-71ad1db7e31so909944eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797637932; x=1798242732;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VamstjCVnBelZOHB+JS7W0QrGN62zyohjd7RXF3coYY=;
 b=cFBQ0TWi7ZeOvIZdAbGgtuuOhT2MxS3VLmPunNon74S3HqLUYhRZhQVANzZfO0q8z8
 /SAjha212gfOYaTxzffyJbZ9DhQ/o3wBVzYCv7y4mA++egCCqOltA5MoYohyK+KrF3sW
 pjvUjF5A5FntldRXWwAkQRiFSkWADvrFwCmcPGLJOl+f5avzAN8i++xVIO+jIS19m528
 vc0qzxxuVtg2VNiZhuoNigIhVZutLkAfdiOk9TNGDtEBWxCZqn+dk9kyiza1vKI4s+jx
 hZC1QtWtic5DyJIa3QsapeP9HYBSRvkTRxFzGizNmDJdMDq3ojILj2mm2joGU20geumt
 Q7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797637932; x=1798242732;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VamstjCVnBelZOHB+JS7W0QrGN62zyohjd7RXF3coYY=;
 b=KSO9N/HCV14EGZDe/RuAC9VCwNJvRDjWTyLCrON7vgdnkH7tsO2BpSqhRoAxl8Rp+d
 VnbwmXkuT3JcK6A5C2dcfLUXQub3gpCiO9Rf8fjcKJo0zw4QhLLIKmfaq/VTUmvRNoRR
 bKox3YZ4sakdUUiEqssqTdhFOoxmGh1kzfjzjMDl2R/bHYeegrWgK1IvhA0Pbe7n7DCa
 +IJIP0rGqXf4VAe/29De12xSp/lrdmlJZo9SyTuATb0bMX+m+5l5aXq2uKyQU70VXdti
 bosLnU5p0c4EonrHZj2hsm1/kCPLsLzhirgSizW+vBF66R/HUgfQ3wtsjTgL0/tjSdSg
 5WYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEnAYT/sKf8K4+NBpG3A0EAQWHG27ZE1kZId3yjkaV4/3IAwoYTakH6nknTb93mTjwNdWu82Rc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHZwtw5hd1ZxsLauQ4C9cFSjVozOF4cNXJ66Ox9aO5qNqNXPVMs
 XseZ7j0r4t36AcMb8REe5v8ly9dF1IF/2cPSpG4AX+z65yqn5pu0nzZmhioXeXQ85W4=
X-Gm-Gg: AZFdTZdNQuPfRqNOJJ+6ul/BzZ8jWn2h78SVaE+xtVJ/AAuwvuHDmzZAhk1tZEvxBDI
 GmWOvaR6KuRlgdXfhZAR/cS/xERvg9HYtKWvgh6ANlInTdP5AqsTHx9T0cVW9Gdqi7jf3qQpowV
 XFi8K7hW8texypGgjBny9vAlvOsAFZYOszn+3LjM40NP4L4W9pYJZve8A+YM2Y9BCYAIj/CAmXo
 xhHE2AWTaGqR8c3dmoA/cFLsdnNLR6xZJ1T+Ag9QAXPbLrEo0ExG7pIWtoZ9xyxH92e7xC3qn5Y
 unZFgsNFcnydb7apgEvTBIK5IN76krJgNiGKawgEQ5QEpMhJULa7CDyCA6teCuPnmKSA1f8rmNt
 dA5f3HpH0EZE5O10fQvUj3gUxOWcGzdCaVE6XSPYjjfr2lnywkHX69fDhZnMDInjdat2QSrVkbL
 UlHYZ4clkXEwQn0tnHhRKpFiAdlRWZIy4F1hPYa54k2+e6c33HrOIUlfDG1QiLmvufEtoK8GQin
 Uc0UeGRZwtpPZrK21piMwkUDIyEVrrvUpkK40X7hMhHiTDVR1XvJLLsWmTr8MrXYwOQI6pGT4jT
 4uKLOws5JwSO+TwFGxjqwb7bTQ2KxIZJDPqWIVzTIIJCKG04u3yzxW/44o8vZzgD2VfLG3tPI0g
 s
X-Received: by 2002:a05:6820:1503:b0:72d:91c8:a8b9 with SMTP id
 006d021491bc7-72d91c8aa32mr700504eaf.38.1797637931879; 
 Fri, 18 Dec 2026 15:52:11 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e5827905fsm236235eaf.0.2026.12.18.15.52.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:52:11 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 18 Dec 2026 17:51:41 -0600
Subject: [PATCH 1/4] clk: mediatek: check the mux index against the number
 of parents
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mtk-clk-mux-index-check-v1-1-5923f0b60818@baylibre.com>
References: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
In-Reply-To: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
To: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>
Cc: Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 u-boot@lists.u-boot-project.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1032; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=pHEDGvJKH5q+bLlsONI9xAoBE3fcFOF09Xug7lk605c=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrJccVFUXSu/0imrBiqsoG8MAtd9/X+tt9U2Fd7
 DJXR/b942WJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayXHFRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A1FwH/3H64ZqfMykJ+tF920E68M7BvRBd6gpD24k7BAW
 7yHm6obawt1K4J731HrBtNqrlM++0qxHIl4AzEpQVzn6s2YNleQVR8OImsgx7e3hxO0JJmr8lca
 WkBWj+0FqFjHIi4ltxMxbnLbu75NvzXdxOy9N+3s9GRfaOilU2bJY9nkgPsp5fIle9UUoTAeaab
 3EgkzCAkVgD7pPVTPrGfuYI423Qx0RVek53Uw6oBBsw017J84TLht7W5aV85daQYsI4rAaYrlty
 DIIDvgwTeTLGYXmyqEt2S55Jyk1lWe6rEDBY5tXNCA3i6AuXpSBytYe/tsCBxs4FvCORKCC7hfU
 J5Mc=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

Return -EINVAL from mtk_clk_mux_get_rate() when the mux register selects
an input that is not in the parent array, instead of reading past the end
of the array. This can happen when a parent array is missing entries that
the hardware has.

Fixes: 0bd7dc74d2ff ("clk: MediaTek: add clock driver for MT7629 SoC.")
Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/clk/mediatek/clk-mtk.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 93a3cdfe02c..b5c2a499a5f 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -307,6 +307,9 @@ static ulong mtk_clk_mux_get_rate(struct clk *clk, u32 off)
 	index = readl(priv->base + mux->mux_reg);
 	index &= mux->mux_mask << mux->mux_shift;
 	index = index >> mux->mux_shift;
+	if (index >= mux->num_parents)
+		return -EINVAL;
+
 	parent = &mux->parent[index];
 
 	return mtk_find_parent_rate(priv, clk, parent->id, parent->flags);

-- 
2.53.0

