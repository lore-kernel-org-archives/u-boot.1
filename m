Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B4F606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ywRQPMc5;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DyWjV9wy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40F0480A9F;
	Wed,  9 Dec 2026 09:03:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uLl9VTEdCQ8q; Wed,  9 Dec 2026 09:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 818B480AD5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796806992;
	b=WwW4oNlniTJP2VLHQA7YtxeILuUGCpIgCTkLXL6Yh95yHbiiQ+uLoX9Mfkk4OI6Z/84M
	 kXmdwHEjbz0pXlk7fQFfqhHo1GgCbmt4zieD2rcyBh8CnuiUHVz+xjV6mEomN0GgihQsj
	 IU5CINy+SHvJj+tXmRsAwoSnDfAS9SJMJ5qHStr7g3OlZiSuNTWwgIhO3jtQkMuPUUsqL
	 bwZzWr+A0Lp9OwtIPEvGMkb3xrK0ZO7BSy7rn1oqzmLNXsKQexcbRtY/j/g3NrEvMHDT6
	 RQaOGDcrhdSRwSe3viz1DKOfdnjrzPr4M0SwqEXGRyCmuiyNKSuE8gHu64iGjXtfbJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5oKKg1ktEwajN39F/hKsL1sGGZiUikeQQfXdCq8dOsE=;
	b=R4lRNscpIt4/VStRXYgNSNSXrDB1rQ1zJ6kopWfiJ80JxdELfqL08g2rW8iZnPK6OC0w
	 Ib4sX5VUUqHjdLleO/crPzxs4weP5TvrCkI/QeJcgJOJbjkWgNkBPkrDMW2erpUjgkItf
	 3Egeo+PJSn15n1Oge5g6Lpq09vhaUi0BeEwgydHlxO7tOn8pbkZQd0/+chr5MMtOISPd7
	 acQBuqAQI/Y/c8lsZkFvVhurMenJe532vXlBxAi7v7L7JlMIds62sGBeqYypAZFPO1fGK
	 gYkg88GykuT34S3k54p4fYHBbeb8teTPktlx6MtIxNitqtCc6g12Lh8IqRqJPa1ACIQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796806992;
	bh=5oKKg1ktEwajN39F/hKsL1sGGZiUikeQQfXdCq8dOsE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ywRQPMc5gAZu3M0ilkw4MlmXRwztLcZRzPQrn6BsMrW/CbBLyrhNIlc52ubVtGogE
	 erkxtQ63iYmRVDv2gNEH3eAaZGFI9VVh8Sir+zQzZu4tuhEY7PaVhnrx9sTN/qJR6p
	 f56wdeRi628HeSMSKnPcz8UjMLRHskkWqpRR8RLi2dsInU05ZSg4EBUYpcK7qOvSPd
	 nXmmeDr0H7IMdXk1RCPjZqy6mYXNfm5eWuvcAQjjimymI+HaCUSLblySzMXXHKIkoK
	 FhSrBNokK/mY3CpuppPkXNp9ewqfWxH7T3NuOTDmX58JjYG2Y/M2vbkG2DeZR6C4GF
	 GvaX/QgkPe/gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 818B480AD5;
	Wed,  9 Dec 2026 09:03:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ECEA6A14
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D2DA86069B
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MbjrxPkhJoR6 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D92486065A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=DyWjV9wy
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D92486065A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:03:06 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-491846221ffso664679f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796806985; x=1797411785;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5oKKg1ktEwajN39F/hKsL1sGGZiUikeQQfXdCq8dOsE=;
 b=DyWjV9wymz1IAYOd8su37NhOEpa2DRQ42euRnye6Y8bBIhA9VSI3Q1AeZxuIUQRJFY
 gOmmzyDFxy4RMIicFStDwhTC8E3a64noLuVD/2MTCYEwSlO2Bhi/I5KFdv2iXSF3NOYG
 yQcIo8NcY29KMPkdMPTjN7VnI6NkLsdopK+VyaUDZl6qRdIPNMMgoKSWmCUtP7oomTNF
 7yFbBbW970zHbiBdLo5/M7UJPP+jf+aMwYFy2lfzN4FPwJQpUi6EwOiQF75r7HArVB6Y
 Sfx7nzp9XKlzHk2D5C09el8BJP2YBahCnFmyxQ3jIIyj8xcstUIroO4CltsvHeB/Y4Ie
 p5tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806985; x=1797411785;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5oKKg1ktEwajN39F/hKsL1sGGZiUikeQQfXdCq8dOsE=;
 b=qxH/HChxv9A4CJQQzfZzDmvRzLJoXXCOsDrIQ9ozw9K7Qcl3ylzGJHkNoZf6IrdLSB
 44EvS/6feK5PAZv4f27GjjHW2DWqveLystrqVajSNvjWky58TzCKWNNows0WS8x1xrsz
 T4CCL4k8wPkaHg6k6iawyehOrY9dJe78JGR7xIjkVGr0GJvaseJt1RJqQBmm5hlbQ0Cw
 8C80SMwhuUyoWMoOyU0VuOACEaBBL2ma1JaTCTN9LbUDa/Zod5TBu7EaSnDHJQvw5jb/
 5p0/JAnXAzKs9lO3dMdpnckRS2YoyuKALO0+DQA5yFjd0+CF0kV26AiNGVWDD5LC/50p
 OCHw==
X-Gm-Message-State: APuU4Z9XrI3cAofslLBNu4H4HkcvhJyleY1OMmC6+U3NS4OIdwmI81Ja
 7qIxooWsvm+K1db5CKls7p+TA+QBjnEqSZLYYd29BbnwsX38WVBcqsx/+5muA9Obv74=
X-Gm-Gg: AZFdTZdSWVS3SzgzGVqtiyGYOHUX8726Tu6+j9p2LZyDB4hsIlj8Am0hUwmAfjIYsiH
 yB1o0rpr26DgOc0XmlLF4ZDQNBWyF5d2SdlbuvZURLCbQr9EuGpokBzC2QDk1he19KZ6Ryd3pUZ
 oAveHlUgKH56lawh0oyqMZDmRdcXoBiv6MmN9elfuSl0OrrzD8K7zhtI0GJN2ssinNCTayM/fX0
 quF9S+LFf2tcBRC1ml7bvG3d0iiYLk0JaSPAtkkJ58ThMuPDlCOGwq5TEUtmIXm0cTdjP4Eya6N
 Dl8i1M6P4NOWJc9pNkOjit5zXyVmZRHIn/A0c6nqRknVb+5XZTlIqJRCf0V3dR4oIDx4ZGrDZ5y
 lN8aEVaeKtWTBcXHqSJaKGHt9zgX27ZFVuB5KlSkTFICnYWIc7L/AGQlJu8cfEr/j4TGfnOkQC4
 FoV6UXt/Mh0vfdgOi2qk08GLKWQxkORlauDybjWGiQlcOiNx82/YuSPS7wSASE5S+yiY0hH9Ro7
 P0o8+9KSes3NgGsayVG0dXguYmF986wM7Yc5QeUELdx8XRmfMBBFtugLPgEtXsNMFeKBVLqgG9G
 OvcAHengLVUKg9ay8CzI1erTBaZYwOPEKX/J15ldsnZPq6MmkZmEKyP6noYnhBpk8wbYeqMRBbI
 PpOGOnu6YlEf8ToNwZiBFeNJNTv4oQFzp/2xMWCMjLAdgIv2gxg3MID8d9AopkiEFCqVzIXNwRk
 KQ94U9JQf4iA==
X-Received: by 2002:a05:600c:4e4e:b0:4b5:d95c:2378 with SMTP id
 5b1f17b1804b1-4bc0ed402bdmr38301815e9.34.1796806984532; 
 Wed, 09 Dec 2026 01:03:04 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net.
 [2a02:8434:7c41:c701:f269:609e:a542:3b36])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11d90bb9sm16011565e9.5.2026.12.09.01.03.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:03:04 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 09 Dec 2026 10:03:31 +0100
Subject: [PATCH v2 1/6] clk: spacemit: k3: add UFS reference clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-k3-pico-itx-add-ufs-support-v2-1-e56f07aec547@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>
X-Mailer: b4 0.16.0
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

Based on upstream Linux:
  8abba78dc0ee ("clk: spacemit: k3: Add UFS refclk clock")

CLK_APMU_UFS_REFCLK is defined in the K3 clock binding but not
implemented, so any consumer referencing it fails to get the clock.

Add it as a fixed /2 factor of pll1_d64_38p4, giving the 19.2 MHz UFS
reference clock.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 drivers/clk/spacemit/clk-k3.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/spacemit/clk-k3.c b/drivers/clk/spacemit/clk-k3.c
index f4f1bb7bf04..e5ff23ee687 100644
--- a/drivers/clk/spacemit/clk-k3.c
+++ b/drivers/clk/spacemit/clk-k3.c
@@ -1121,6 +1121,8 @@ CCU_MUX_DIV_GATE_FC_DEFINE(CLK_APMU_UFS_ACLK, ufs_aclk, ufs_aclk, ufs_aclk_paren
 			   APMU_UFS_CLK_RES_CTRL, 5, 3, BIT(8),
 			   2, 3, BIT(1), 0);
 
+CCU_FACTOR_DEFINE(CLK_APMU_UFS_REFCLK, ufs_refclk, ufs_refclk, "pll1_d64_38p4", 2, 1);
+
 static const char * const edp0_pclk_parents[] = {
 	"lcd_pxclk", "external_clk",
 };
@@ -1601,6 +1603,7 @@ static struct clk *k3_ccu_apmu_clks[] = {
 	&dsi4ln2_dpu_aclk.common.clk,
 	&dpu_aclk.common.clk,
 	&ufs_aclk.common.clk,
+	&ufs_refclk.common.clk,
 	&edp0_pxclk.common.clk,
 	&edp1_pxclk.common.clk,
 	&pciea_mstr_clk.common.clk,

-- 
2.56.1

