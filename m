Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6853F606A685
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ceKtDr0V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoMJqDWq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C27E80E81;
	Tue, 29 Dec 2026 17:34:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tq9F6XNp4ssF; Tue, 29 Dec 2026 17:33:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4AB7A80E61
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565639;
	b=svZwKGOt5uYrec0DCrbThVkk6iqCbSvNRBHWQWmoB7TnJnWB/3hh2XrUnfWiPgWNktXN
	 ka1w4NgOJ4H1jOi/ylx1OmrdJdypMKvPTKcgc2XrErLLkVQxtgP4IpjnCiEuQPKrd9QT5
	 9EIVYtLzXjWOK7fBULyM0ICpOu5V4FS9kSQgcf0jarMRXJehHSqzkp5l7MchVfUbnl0WE
	 VONtyJJ5Wd0IUByPUzGWRhySPDivLg2SEkCqc5LyolwU9TaJ9rmJLxPLthYp+Cumqec6p
	 +1CSuuclNDC6LJEg+nIYCrfRpocK1b6BVkcWIxDZM2hG/APVLYOsO4b1IwAMrtFraog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565639;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CeXWiYrsR0vn4/7LqJWA8+l6i97KTYzPGHKleEbMaUo=;
	b=SOgU9D0qqPNiCM2QfzZMTP38j9MAvRzIHNG2Mj7AkRU1kWIO86SSpMl45NFXjMMzI7fi
	 xvQF1HtY24Ywwwg5ooGmxOd+1StVB3lHt3gkXnF4X33SWotJwVnVuMOilUkB3GP2wUZdu
	 jshbqGrmhxIdZXMAdc2O7gYfjviACSzTeu8YMIU5HpePg3G5UERihn04vSKbtazL2dKQM
	 FjQo6CEQO8LZCmnbLy27sUSD4yTaWMHYJvUCvidVLv9R6ij6uXqB4WN2NdnF5nB6YMwd3
	 q4nPeLgE4sfBF+sYibcCPTBuqElPUOjguJpsB7deWvAO2k7WPMiPJDO3O+6Qyz/G6Lg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MoMJqDWq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565639;
	bh=CeXWiYrsR0vn4/7LqJWA8+l6i97KTYzPGHKleEbMaUo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ceKtDr0Vp2Ru+Qsm2RbeC0ophHySx5kh5ZzCVC13N9EH/Fv7fl6agw6WTARmEeOa2
	 UKbGtVmMuT4Z0v5UY7mGLJM34uvLkzKwosR2td8/IX0YhphhN7/UMcvue6XGTnMVmh
	 RDeLHVIGaslNouoxDtWpQmd74897D6yXYBHY+QdfGKJ4LGgQV4ngIrMnpbLNvIe330
	 6azrjG2FHf/c0ew1lz0nG5Gs3cLwWXt0HNJ7Ks6Lvqv5xDfChXe+ixyU3Uv2Qae+xT
	 Hvq/p8QrHXk8BaAzxuX6gZU74WzqXDZk9P+ZOW9u/ra6DCu7wjqR/YbdFz0HWfs1L3
	 cO9w8+t9J+t/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4AB7A80E61;
	Tue, 29 Dec 2026 17:33:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B7A2B2A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A8F6480B1B
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IBVoABudE23A for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9BBBB80AE7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MoMJqDWq
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9BBBB80AE7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c5588e01920so995604766b.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798565232; x=1799170032;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CeXWiYrsR0vn4/7LqJWA8+l6i97KTYzPGHKleEbMaUo=;
 b=MoMJqDWqcb4WLTbmN64ld26FRtnrKYVre1rKsQM1FNl3B90lrNyI5SGHkVNQFoBPv6
 1z4pFgzyqmPkMf0gwcj5J2kk0+nouSZZVePyXfYKBCDCpTTOml3vp1as4RGnFepC+L3I
 BedOr/+HuuLLqAR6QqHPjd0GOlcKQNwPTckqZ4NFTBYSauIuAmDXv5rFbJoCXhyBXxTI
 Kz6qOn74YEnLSyAhxRMrlPQFRgf1cYdQXRAY5CI+4USPE6ecxHp1wwijLcSPWg/tTTB7
 5NeD8XMerr7Mm5Wc3hsIJ2kauES4XqSkM83XzOJeHFs+fRawqLEo7zo/sVEphvknTgmL
 QZtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565232; x=1799170032;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CeXWiYrsR0vn4/7LqJWA8+l6i97KTYzPGHKleEbMaUo=;
 b=x9OIjZmnEBv2bTmmcp7p16vc09B86UiwkCMQjtH5/uFgmzTsCqSzq4i/zUop8v+y3H
 pmGutkVMyNFs1Uc2DTX1RIOAZQBTgu4SEpaGV+vYEaIMzSPLdZrqoFljscAfpJSS4YvZ
 1p8CL3JN8bPswsYEl+uPBAUCzm1G+TYXWvxmW5crouPMr2tDmLo9bkpmWeVzGLNklN13
 nlj53uU+9VQFqVuzd0XYtiUUwTNakDVG2AguIjkdaJXZqIgNmdBl7x3/JyNRl0Dtbsoo
 INyEunEZDQOulv7ek5+IAxk5B4REWw5b9BS4UUQ8uUg0MEo41fqFpUwy/N2d30xbWvKf
 K3Cg==
X-Gm-Message-State: AB4q+uFRQzbaA9t3nBXyBwYLOkKY6MH7fNX59UHp3l69HievIhFqIBh2
 TU+fYBGNVKnxoUFiTQF9vjFD4HTLhxazoaMjL9D1RmsOfKhcfU9zwF2r
X-Gm-Gg: AZFdTZdaSc19r91ldWKk30vCn0VMtQXOeAsslrRrGTGunwa/FN/62/grChpMT+tGcaA
 BwpMjiDRDcmj34Wuj/LVMLxWZSyYZtRo0++Qa3aopka7ysrqNy3pgoNHJEhU8TiOQT8YwbmDQHt
 9sJXMrx7FxM1h1ghXCLhywHEPZUnC675FlQxmiSc6euaJJtp3YaKGDHGn74pO5KVpJu9/deh1W+
 zCtjX6vdcU0/PYF32EPnvGsZCg7BEpXG6LUd9+bsxghfXfOevpgfSDJmR7ue4qt2wgDuPkU/ok0
 cobKnxe0A9aQS1/Ctnp7Qh1vt6NSzRQLdSxK/UpGqP/Yf/aZ6uiiqQEyvUch7hnu5foTeDkh5PW
 i4bJ3Z/FNFK92a89vHOdAq6HnWNr2aQjajxGmtLN8MitSxqzWTbtDBiYbXE3ZhEuPgLKamMfKvJ
 KN/8FRaDJaR/eYk6TD2JgfuMWjXyr/eB5dBLDR5CAeexKWkT7DHUoRXibnWpHaeJR2KU/cn4JWP
 OuOMfblN9PHkYRVzcrGztWBXBocmJP6EortI1qDjhvhGIL0/6enjBRqyMNBrXnxxcMKd5YpSnG4
 zR9Otn92qAP9yUtwEDHODu0bTYz3A/QmixAwisUFXXfg5GYOcFaenemmWMk=
X-Received: by 2002:a17:907:e14f:10b0:c59:e223:80af with SMTP id
 a640c23a62f3a-c59e2238ab9mr1159556866b.13.1798565232375; 
 Tue, 29 Dec 2026 09:27:12 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374fdsm879135866b.62.2026.12.29.09.27.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:12 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Tue, 29 Dec 2026 18:27:06 +0100
Subject: [PATCH v2 6/6] clk: rockchip: rv1108: wait for the PLL lock bit to
 be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-rk3128-clk-v2-6-77bba1e6501c@gmail.com>
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565228; l=1131;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=sOGfmxBbDxC76rdc3tZ0Iom2QwP2xbEnRpoDOdZl8mk=;
 b=upNhdgEU2YVz27Pr6QbWUbdOP/RGitOL3SRv5lohAxqVbXJxM3JmaXq91s+9FqCr58X+h7Kpb
 xCHtZBSTb24D2bPA93Fk8kMZmwqGDVzWqNFJVSZGeDVx0zaeo2YIOTb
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

rkclk_set_pll() loops while the lock bit, PLL_CON2[31], is set, but the
bit reads 1 once the PLL has locked. Loop until it is set, as the Linux
driver does.

Compile-tested only.

Fixes: 5d2cb15c7737 ("ARM: rockchip: rv1108: Sync clock with vendor tree")
Reported-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Closes: https://lore.kernel.org/u-boot/CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4JTFKJDpHZxM5XEvqzQ@mail.gmail.com/
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/clk/rockchip/clk_rv1108.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk_rv1108.c b/drivers/clk/rockchip/clk_rv1108.c
index e1b9ccf12..93be9927d 100644
--- a/drivers/clk/rockchip/clk_rv1108.c
+++ b/drivers/clk/rockchip/clk_rv1108.c
@@ -103,7 +103,7 @@ static int rkclk_set_pll(struct rv1108_cru *cru, enum rk_clk_id clk_id,
 	rk_clrreg(&pll->con3, 1 << GLOBAL_POWER_DOWN_SHIFT);
 
 	/* waiting for pll lock */
-	while (readl(&pll->con2) & (1 << LOCK_STA_SHIFT))
+	while (!(readl(&pll->con2) & (1 << LOCK_STA_SHIFT)))
 		udelay(1);
 
 	/*

-- 
2.55.0

