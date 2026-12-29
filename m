Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C6D606A335
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PCwWBq2I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jc+jOprV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC3136088B;
	Tue, 29 Dec 2026 17:33:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wflq-B99koWi; Tue, 29 Dec 2026 17:33:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EAC9E608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565636;
	b=cseeYfWgA6dWIXXJvmQygG3Q8LGk2PiDT9SlfGewhNFsksoEConU7NE1+L01tEPh4FNW
	 pr51Ivx+RFb6TRBRrCtm5u5Dob1yv+bbLcqhY9YLsTZvjfCr//2hSxdLg7fbUbh7JftS8
	 zkwFT/2AdjXezkUQ3iHMvkKMIoyYgfeecsZvFZ/jC9w6Xfi58Jv4sRd2MY65RaoWVZY08
	 WakiXB0UIOFkZiIVzxRtTcLj1Gpl2JjzSO4Dyv2s92wWFqNWJ4n6dBPG+PzoXiFoYqfWi
	 +UjoZHsUZ0xZKTTqPGE/keKIHSGrTqCgEbcLlOzsEQR9MebROLaOm+7IVmW4H07btxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565636;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TIThuBgZDOWVFibPVcCQZXZppX2M/zrKpN+ODcHqvTs=;
	b=cEf4JaK0U65/S3WCHIFpt36FHprp71ZqiqK/gvKvK0VLhHcgmMb3W02uxzVitgHXt5ii
	 qGkZrnlFzGXgk7bud0gHwfo34T+gt6s5yYzUHCvkxxFrKiU0zHHinwbI+MetdwY3U+Fmx
	 xSBdmDXCz8Y15LCE+dDSsw7hknr7f+b63b3cGt5HmLRmzBKGrLHMuLjA1N1Y6rIDQ8P3f
	 2XoWkPiQiFtNURWf+oCFyUTDsddGjKFqvNkNkDS6QxMU8PHmjZHQ56ytzthDDzCnb2KDQ
	 8N3w35/eVyxvjnv1+53HnSPDHWPvGsEjcSU1lB1hjNoPG0HGbyzw55yJqgtG4nAIn5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565636;
	bh=TIThuBgZDOWVFibPVcCQZXZppX2M/zrKpN+ODcHqvTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PCwWBq2IjIRmu2XAm1SYKxWY+9an/0jwMuPfv1+hIPAAx3xUnOK+G5F86oAOBTqtg
	 43G1PJJMJzofBvjMFumBVUMcqX2Kb2s6aO03V7HTnyyDgV4fuHdGVJcs0J5AfQrqOo
	 ZyO1ldGBI6L28zeosjv2gC1cTUHXThH/C+kgrxI6WNVxKzdG9VY7pWnLbWR5VNand0
	 GoWRYgeBbGWEjdI35ds9uuPD80sjaGq/nVJc84BiUFdZOOM52KY+nwxRyFDz6pXYot
	 KLrEo99ErmKF3POkhOXjXYU2j5UVj2xorb+e0PYLHAJO/0XzCOihcRIKN8ewaRh/sM
	 b1HZ8PaMKn+WQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EAC9E608A8;
	Tue, 29 Dec 2026 17:33:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B5A6ADB4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9A9A8404FF
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IOb9GQuA68Bf for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8A727404D0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=jc+jOprV
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8A727404D0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:13 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c56bf0629c1so1069529466b.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798565231; x=1799170031;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TIThuBgZDOWVFibPVcCQZXZppX2M/zrKpN+ODcHqvTs=;
 b=jc+jOprVnMNYEwTSElhMeXhq34oFBbt06HdVtlj8i2oA3/XH/lgT0eeK1aZhPeEIr1
 GbVagDrOpb+Ap42cpmFe6wUwLgnPWNy/HGGQNkK5CUUyn6+SIPJqMWvUVhevoXHPBK1L
 xs08wuqXb+4xdaorWGnsOo5fH4wcRE+gXRNEoUNYZpnYjxdNrSKPkLVl3QplEeJBBAgy
 5I474KDjodZlOi7mWqVNvUuceyyXIdDi2sKWXSV1KbLsAMNtVHUzX/dE3olv6bhPcy1s
 VtiS8CToVLzLQWZSwcBpy5dH62+EbFKBVKnrN5hjA5SEXnnGykUJcPy7Dut28KpKxtkr
 ZZ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565231; x=1799170031;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TIThuBgZDOWVFibPVcCQZXZppX2M/zrKpN+ODcHqvTs=;
 b=o9I2vUjAzZSPUN0RBFsYEH71n40I9rKr7EqBPvYvSrLI/ufm+zWc6Qvlr/GFaAoXhA
 BDo8I2adB4j9p8g0ByqZaZzIgqOheJ5wGezqToT4tfvR0MR5Uiw413hvLGOKMiEJwe5u
 +XEn1hH2u7V/269ra6D/iNN+BpmiRbu8CVfgbwWNm2AS5G82UtfchfjSVYDh8Q+fLQ1H
 ZmTppiHRtJ1bzgMgDtGJWxD0LHjgXJyKMpNmcW9zernfOlSpBjfUexcl1O5TsGlPHa+n
 /yN+UmSA439xXSr7PmVFl0pwN5AASAhCBblGpcLdvQCFCELrErAxOmSquoWaDidBiJh8
 E4ug==
X-Gm-Message-State: AB4q+uGN1k20YLG8Jv6yyMH1Li9wfWb176qwRhi+pwX2aPXw/cfHmF9t
 EeuRnrpJJ4Dnj8PbK+WO92l2PAMs/OMhaYwIfn8JKpPziMEy0WRrO1G+
X-Gm-Gg: AZFdTZeCL/H6xecCHA4EelS56Wz7x/LQreuYn+TnD/XITSuEkIecHMgeAH4DrFOTxWa
 HaFx9YfEOi6MVBH7bdg1d2dS4cOtr7cHtx4R3nqWljke6fiAsxz8rxlwHAMoTa9N+XMRijYde7+
 ZmOmmzpNapy1w5jjNiu5RIn98Gl4StSbUzNQfDkeTqS6ugTCemsWcA5myC0A5SJDy6g95RP4OdH
 CXLiDfwNyItDNmGIeD6zXcMGn7RgX9fNnWXw6hZu8IAHIp6YexABjzBNYA4ypWxv5lIf2LPiWSE
 Nz1syiEh31F0vcPbyYPt4qrguQV9oStAIWk0TplhGnBvYA2MVAiWb+R5m6A8B0O5KvaSLewYVJ2
 jEROko5/WHGmJ0RdEQbd93RJp4WUfEFQ2W8Gmn07Vay7X4xDBvOU2nsKh5L167KsxHz4Mknuqfp
 kOljYY8Fge38aEf2W9IROs3aDcCIg6UQJz+FAJW3kQt7e7T+QtzB7RGKyBjJ1WpmBLDye9fPcUP
 8lcQ29Q7noNhGqO7eej03OQ50uFeUPJNmv+UvSUlH/GV4rZK94l/PiuHNRNidz5Q1gxXQQhL9Pw
 oKtrLBzZhLxNy3yQnYu7VJaC5Ztx/50T60EBY0GgEnymerZLeFsSU8B3yko=
X-Received: by 2002:a17:907:86ab:b0:c54:e227:3f69 with SMTP id
 a640c23a62f3a-c59e1367d37mr1398929466b.23.1798565231222; 
 Tue, 29 Dec 2026 09:27:11 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374fdsm879135866b.62.2026.12.29.09.27.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:11 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Tue, 29 Dec 2026 18:27:04 +0100
Subject: [PATCH v2 4/6] clk: rockchip: rk3036: wait for the PLL lock bit to
 be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-rk3128-clk-v2-4-77bba1e6501c@gmail.com>
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565228; l=1122;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=iSNi/0FO+uq2LFUpO3O3pmWwl/dFklU8VN8VDKLIls0=;
 b=2xotPHn9NXKnh06ca+Me1ho1mZyh/mpw/ko6FNtCU991CBSJNJes0CSvI5berKFiub9XueFcK
 8JRaAB/XMtiA1qEQPXrCZ9hv4XgqUpaeVmA5MAbPNzvStKXn8qWiYln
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rkclk_set_pll() loops while the lock bit, PLL_CON1[10], is set, but the
bit reads 1 once the PLL has locked. Loop until it is set, as the Linux
driver does.

Compile-tested only.

Fixes: 3f2ef1392496 ("rockchip: rk3036: Add clock driver")
Reported-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Closes: https://lore.kernel.org/u-boot/CAC928HZ4p4WfUBWBgRggdsN2RYQZjnv4JTFKJDpHZxM5XEvqzQ@mail.gmail.com/
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/clk/rockchip/clk_rk3036.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk_rk3036.c b/drivers/clk/rockchip/clk_rk3036.c
index 274428f2b..ab6522501 100644
--- a/drivers/clk/rockchip/clk_rk3036.c
+++ b/drivers/clk/rockchip/clk_rk3036.c
@@ -72,7 +72,7 @@ static int rkclk_set_pll(struct rk3036_cru *cru, enum rk_clk_id clk_id,
 		     div->refdiv << PLL_REFDIV_SHIFT));
 
 	/* waiting for pll lock */
-	while (readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT))
+	while (!(readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT)))
 		udelay(1);
 
 	return 0;

-- 
2.55.0

