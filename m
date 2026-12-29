Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2682606A682
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kDXvn7O2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HH+0KAT+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F79C608ED;
	Tue, 29 Dec 2026 17:33:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hnT1iqtFZJTy; Tue, 29 Dec 2026 17:33:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ADBF1608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565637;
	b=U0qDqES51nhNzJIsihLFcDhFAcYvuGK9XoFdggkoGUIp/BYFnrhgAhc11RbGKVFzA3dz
	 oAmnYTKPbsadlEB6Ytt1GlBNnjKDygbLlD6aMcN8J1ecBeHoby9Y6QE0m71zbzwevJNHa
	 h6n9QsKfmc4gJ8bwhFnWOM6KvG5xZ5wzgmKtpen0f8Y5rlBbgv+eyRiEy2hVr9TRWCeor
	 r2aX5CMtCFM6BzamZGEeX5+YOVqVRfn1uQYNez+qA1ngbZkCvEIplRfnPgH3OW86ZbSbv
	 RTT9i2zzZ+p7AiJgNEwF/OqNJLCvI7RTJoByG5ADwnwAgu6amP3flDDfuR070fo4H9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565637;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=s1w3RMIftb8Ob7GwW8qVAwxedqp/VsHFeQ3II8pSvHM=;
	b=BwvomvzAWgkCQS093aDgmSKbqaZD/vtcr7qGL0oPC72WFdbyaKKALRp33j/vmC/4Zgf2
	 FZmDbvaz3dgSq4dLQNzejK1u1ey9d2+b3MWhRaiibIIhkmTkG8mWn3N9nEH9+boSDRzKR
	 EEviq1bc6TPsdSjxRN1vZ7XsuW8NEsBgW4aufExpty9FEeOHFVIvMhTK2VSFvE4ozq900
	 1whO/44tl+cI/1buatKRq4HtBUIuUrLqq4d90ql+DJz1npypamZZgLg2t6AaKtocdsbQ3
	 TEJeWtUDu8SgQ0zbyutma9QM3TaBsv9CBL6u/UVywgwnl64e1SxNhCac/9FWkNyfozg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565637;
	bh=s1w3RMIftb8Ob7GwW8qVAwxedqp/VsHFeQ3II8pSvHM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kDXvn7O2dsIGiYw1HFGV2RZxZDNT6Z/Wnsc6vnR3QpEfj7XkEDIpKkBB0cGi/cS7f
	 UXR2YJM7Mb0YgqC0+JE2Aey4FlzL75mqh9T4ppw3dQDpyO9ceN5Nt65ai5N5t5vhFQ
	 WtuGsKx4NvFYukCFnCh2q911zPrHmG4voAhFNn46Vq0BLnK6hvIELGIYcGrcU8uzmT
	 cNyPMBZV2elqIuiK7h/Ex3hi024dwTnCkKQEOoqOBT8+b71Eg2E54pNuEJChE4REy6
	 pa8qD7NMkZFdefyqmVVbNdD1IQm2ELQOMIV+FAktDlBdgU3rohUTNa80B0TTfuJ7Ue
	 uD/P2rZXcXmhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADBF1608A8;
	Tue, 29 Dec 2026 17:33:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EABDB6A
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 10506404D0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4fk0Uqv_sDEZ for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 00F61404E7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=HH+0KAT+
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 00F61404E7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:13 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so742976566b.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798565232; x=1799170032;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s1w3RMIftb8Ob7GwW8qVAwxedqp/VsHFeQ3II8pSvHM=;
 b=HH+0KAT+cqZQPYAN0OgLWaR5wAYkV2qG3QZU/MSgmd5op9Q0VfubFohmcv4oo7pNZq
 nG3tCDuSY4duZVRThom9dHsiDLEYJyjSjwEwVWJAqmDwrPwC6Q66oPghfnUuotcsh72T
 90YXYqjPIxco8pi4+kVYZw4SxDOiNNQSzdVCZ/He+vLHRlni8yD7UHDNFNBegCPtG2S8
 NZFTflPb5zvYttkd80CKvCHzN5i8pcsX8bSBVcHZebFycxjmLOyOVS9cQQFmiTOjSLVY
 3YODWArLQ2a+CUtlzoj3vDL+v8F+wHKkZx9nT4pTG8teiSXmUCjBQljwcvbQcBkHrfTo
 Ecfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565232; x=1799170032;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s1w3RMIftb8Ob7GwW8qVAwxedqp/VsHFeQ3II8pSvHM=;
 b=mzvbZ11vCXk1c2BrVv4JdHWkGCYQM2Tx9XZhzsdGeub66SKL9A+2FpLwOxDtllLi4t
 ltWJDG6T39lDljiqODYD3TnguHnb6tfrFtDxgkxurK86V5b9VYyZzQrLF8KyBvSmIT4W
 tiWQfshLKN3yjVZMrzQzrj45hZ3HqeAsOdDTdzG+UIfa6C5aqz6QiA/r1Q6w2G9nknei
 J9rv9eqCG86VkCAeKM9h5HJyw/Ehb2xkxGAi/KDJgXKPWRi+mMrSWWc832NUnHU9iqeo
 946uTCCxbaeC0QXuZpGd0yI7Ms2OTh3W8jBFg8eYy8rI+xEpFw4YiWisFmkRbNGK96Hm
 hB0w==
X-Gm-Message-State: AB4q+uFCFObGfthQGLNmsfyOaB3qvEuhRfNkJ/XGhXivxSWukx01sVjK
 5UZH6br14NsUw2nuXxx6Qds9fsGI+5f3nwfaat+K6xkPFPje1PYX9Mxy
X-Gm-Gg: AZFdTZfxrwXVtxlG7VBXcTbCGtQEfKipbXlob7BQIKPTGA+X4ZSCpXp2BwbqkXS2kKD
 SSUyfE5MTFY+tn9YvEifhXxDRB9i41hkVXAEIial4GNng5W7ejYwnB3LXTiw2pcQHvj2rN1+rOW
 DE31uAQTmu2plaJgboHOZ+8nUw81IGE9bE76xkCTIoMxZmxtyHhfdq4Rrwp8F7z9kWBVNbWFbPi
 J1UW8HS11RxtrmILcYyXhWuFbIIZdmh8yflID6Nm0NAo1nygIvhb9/01YPhWq0H2syUYZws9J3A
 AnJiGYL/fK1np3Lde/2Ixjqy16Cj03cDBKnXtmXASrC+mVQWUibLVyS1P0k8FGmRRqG4UYlhP/0
 Tgqg3kZsgKHCwtGur0dc4zgjijNRF7TJ1HMn5SSIrPnrzL1hdPOXjKV9AFMcW5txKQHZC20pMbY
 w8ZPeVZyVk42s1wIjZSrr0XsppPeDeJmwBOSdXl5DIvUsur//Rl9RvFZTRj++kavlmLAXvCuOLw
 eaglqvR2UJkN8zH7G58cmolOAbnkGnRnwSQi8ch54XC9K3ZlTQcHOrRnimQcqw72Fkoxi8gGcYh
 WNBqvHc3MXEDD/08w+hSs+fZ2dAxDAcLB08awp0kirP3ApAlR/spjJywdCk=
X-Received: by 2002:a17:907:3e1d:b0:c59:8999:e7b1 with SMTP id
 a640c23a62f3a-c59ea5fe8admr1421344766b.5.1798565231778; 
 Tue, 29 Dec 2026 09:27:11 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374fdsm879135866b.62.2026.12.29.09.27.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:11 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Tue, 29 Dec 2026 18:27:05 +0100
Subject: [PATCH v2 5/6] clk: rockchip: rk322x: wait for the PLL lock bit to
 be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-rk3128-clk-v2-5-77bba1e6501c@gmail.com>
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565228; l=1123;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=mHN/5/0t3nRYSWEnXfZRBnIOLtZTGc1IX8Ggo/H0ysg=;
 b=HHaqLPGUAJ83ryte8gKvbT/74KDJo5Ej6vZNBMaxftM1ndBOxuNLSOC/EQmwS2+Te2IbMNX2L
 /r61rBZmS0oB7Eqnm5G8YL7HFcQbjfO9WTJnsEpeE+Go+sv4faS+Ddm
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=
X-Mailman-Approved-At: Tue, 29 Dec 2026 17:33:45 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rkclk_set_pll() loops while the lock bit, PLL_CON1[10], is set, but the
bit reads 1 once the PLL has locked. Loop until it is set, as the Linux
driver does.

Compile-tested only.

Fixes: 045029cbd167 ("rockchip: rk322x: add clock driver")
Reported-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Closes: https://lore.kernel.org/u-boot/CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4JTFKJDpHZxM5XEvqzQ@mail.gmail.com/
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/clk/rockchip/clk_rk322x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk_rk322x.c b/drivers/clk/rockchip/clk_rk322x.c
index 9b71fd863..7d49e6fe4 100644
--- a/drivers/clk/rockchip/clk_rk322x.c
+++ b/drivers/clk/rockchip/clk_rk322x.c
@@ -74,7 +74,7 @@ static int rkclk_set_pll(struct rk322x_cru *cru, enum rk_clk_id clk_id,
 	rk_clrreg(&pll->con1, 1 << PLL_PD_SHIFT);
 
 	/* waiting for pll lock */
-	while (readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT))
+	while (!(readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT)))
 		udelay(1);
 
 	return 0;

-- 
2.55.0

