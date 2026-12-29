Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F0A606A682
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iI6ellp5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjkhHY/e
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA8486089A;
	Tue, 29 Dec 2026 17:33:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GAov6FkLCt-p; Tue, 29 Dec 2026 17:33:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EAD9B6083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565630;
	b=J/9T+XvHHkP3+4PdHouFHiURn6rh0IxuzPSXCdPyifz41sKo44vjPBkmO+8yczOe+pyl
	 uC9j1YYvN0/Ettf//gI2FpJ6IBR9yBHWJsdE7aAH4c3QYkXkC2NcrhD99bn0zhyl917cU
	 cR0HyliotyUq2yfV0pPuGAsiLkYK8ymDiFhiaJg/pF4fRoKCgThHQRFrk624cAMy+MR86
	 pKyAG40lAMkkQZu42glL76XA/7eMk9Srn3WDs7HNB4JtR2KneY9A++o5HxK4fUBDxh+HT
	 6erVeBjGcJ9M6aVLEyGV2uVkHG7VXfMcRCFgm7nqy5FWX/v+MBzI6t/xXqjkpTjYy/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qb3qz4N2DrkH1V/0aUw49bkGIbMlumHQUAZDWAamaeM=;
	b=Nkuuh5l2Kau0Pg3kByVO5Y17gVWRttfSFFeFxW3Kbrt7ZVX6PY+M9bcNxUqUz9dTf+gZ
	 7V4Z7HpfcvDbbm52c0YnvVDTA22Y/2d89lzm8BaTspGMkijOOYi4dNo5v0jEgKmvAerN+
	 5hQWKZ3Gb87oSabxrglK/4FjG9A5NmJYtVTUI6O5Y/A/F3VXg/hm5vuqAuLlr7P6m9pdx
	 oNGsbSyV0L1AJTZp0YdqVFMIY+K+0PmFeILMpFKJvYnM/kfasAeHs8sS78jJ3lXstA5RB
	 L1Xc91C5CqNqdBUc4VNRRJEVTu9jppaEbyyJkdOcnfNs5+7QwlC2iOj+3OaRk1PvukQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565630;
	bh=qb3qz4N2DrkH1V/0aUw49bkGIbMlumHQUAZDWAamaeM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iI6ellp5Z8hM483o5+Tiv3TL1DPNtsp75AoQdwcnmlFO/7hr4xMAKLLQDZY/hN410
	 MJVbaSoUVGIwEUnQZLpd7KzdVS/cW+M4UbFzPKvLig09z/BgEwAbil2YGl12mhiISo
	 XFX8pVlftXo0jnUT2jzuPGp1rUa2KzvfvzkPpA0209lldzJ4UeuhejotZCRr2/tnLp
	 wdW9II6tiA7NCaHffW2ytl4N3/jFRK+KV3hVS4FzYiwCevfCNRhTDV6hOSfiaKP9hR
	 ORJpdthvprF5vhg9ERM9l/PPXlYHZ0VUydFhq7ETGpmV8Kb9yiCbtw0bn0plugiByZ
	 1sF5VY9lh2Xsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EAD9B6083B;
	Tue, 29 Dec 2026 17:33:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D1C9D1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C3C19400BC
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u_dqP0S7vUYw for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E3B30401A1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vjkhHY/e
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E3B30401A1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:11 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c521de65d01so865916266b.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798565230; x=1799170030;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qb3qz4N2DrkH1V/0aUw49bkGIbMlumHQUAZDWAamaeM=;
 b=vjkhHY/eW3tRGaQAGStje2TaLYKiU3z98Ty58s3E4/vK8u9ZZL+Vfds2zXv/FKgf64
 twink8xM/8cYVGnXPW38xRBle5gBV0B1sRjogTyXCiNcc67Pgzl11OSRsDu19+IwJJvO
 zAe/EPYjcy4FSc4Wjm8FMhBgYfkw1ZKUtIin+NTLtXG/wX+4XmV8As+5AuP+foxUsMSj
 XoDUG/bN8+mEcJ3r3/r9IWifPkWRqwyCRx2d2IROuM43vHt8h/ZV0E6rjUpItRYTSTwV
 aMlQBBrpeOVwAXAj1IFvKfi7fadbu/WUZsIRptr95kCygDtvN0VCdxBbz+X/60WlNc8Y
 c8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565230; x=1799170030;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qb3qz4N2DrkH1V/0aUw49bkGIbMlumHQUAZDWAamaeM=;
 b=VmN7pdrcT5xcNnkszr7ESuqZJxUUGsZ3/1a2EBrWvF9hlEbJ6/6CB7dMUAb+YfoIj5
 u/N2tkeV/fN2tF8CrcTCtyzIvo1TXp8wAd/alMv86KKCGuvtmHdxG2pUoyZ75DkHmdVw
 oHLPADKiLPAswT4Cixk+3zL5Blvc7Iv1sfLkpQlc0b1u8FC5ZibQ0T7ibgPPEADMmacf
 17J+r3ymyPGc3To9jAnEEGMITUlZGs5cHH7cLzcvCtGy/U9ZLCpcSapuIueHnxrFAxKI
 7ZC2lamooqkdGt8apZVTd6ZBxEI6Rk32Pna6Zw5GcR6TakoRi4Th+ntDkjdrXDad2YFx
 J5VA==
X-Gm-Message-State: AB4q+uHbvM3vA3W8mKNpdH9nwwOoHg0RVU0g7GO7YhKON58zgAa2Cqpv
 e3RBYdrUHge0ZF4iIsNiIK0GStMbzphRAJzI5tRznXeEVfw9M733WWHR
X-Gm-Gg: AZFdTZdBewRJm1GM+xAENbmQF5My7LseMClA5NXDztH/kDL75KbqXTtkySR5d2eDC1h
 7zllIbCxUp0RYaD6vVh6MoZa2qNk6mzl26SaY7N85S6WkQVBzRODcZWtJ6BxWs+QKKlazrbQVkl
 /i9NHHrORb0p+yXnv7F9GpEy8iMs29VuX0Xa7n+PQo1ohrBRiwrSnCLuJ6Rzs3JFERcfMZoitbW
 8sy5wzTyoQ0zecamT+3g2R19MxaAOaTyUrotJ1UDCDgl2E8FJLcsb+LcAGVZne5ZSWhf9vfr1Rm
 V4GQN8kjUbvr1ICgWakFOXmvYsmftJg78fgjlz292oHliKhxrLzR6Yi96SXVtaKMQJWbkqlI+o/
 DHygQBwc447Vl9gyfYkD+8LFaqNZDGlEZgBisEoDQKEKnDRaYeMTvlxlLLBvwboaQHC0kfHlEpD
 kp3kDndOnSIW8Xw5NB8aDAZG1TisguzvEi0dtgoYsHdBevaspWJyLU36mVq+Ydhk7BsamZb13Tw
 PyBjWm28y4NeFHU7m1ICfZ+EwsQlawZSS8dSRDw1osccOP+KSfSYuseQ04AX71TF+VU44bTQMT8
 m89t2JZA/+9NTDRdqJKCWqq+bBUMR9ELCWs21leNgDPPuX2ESDbAG5cczfM=
X-Received: by 2002:a17:907:86a5:b0:c55:4ffb:cd96 with SMTP id
 a640c23a62f3a-c59ea8041b8mr1348348466b.10.1798565229465; 
 Tue, 29 Dec 2026 09:27:09 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374fdsm879135866b.62.2026.12.29.09.27.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:09 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Tue, 29 Dec 2026 18:27:01 +0100
Subject: [PATCH v2 1/6] clk: rockchip: rk3128: wait for the PLL lock bit to
 be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-rk3128-clk-v2-1-77bba1e6501c@gmail.com>
References: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
In-Reply-To: <20261229-rk3128-clk-v2-0-77bba1e6501c@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798565228; l=1086;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=vLGZs5j/LeWLWN9ilb3opiHxYlVI4Vzns8CTT3NZVW4=;
 b=BrfgXfOIiFcf4QYoPiqE8qxYnCFqQZoCSbpyBrxYLBpUS3mN2Hlnri27R4aLMatpmuST9Ap1A
 uuFFwh/+8IgCI84e5ph8dBGvqWOOrVaoQnjJLq0T3Unr0VQCmafikD9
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

PLL_CON1[10] (LOCK) reads 1 once the PLL has locked (RK312X TRM,
section 3.9.2), but rkclk_set_pll() loops while the bit is set. It
returns before the PLL has locked, or never if the PLL locks before the
first read.

Loop until the bit is set.

Tested on a Powkiddy A12 (RK3128) together with the next patch.

Fixes: 9246d9e54194 ("rockchip: rk3128: add clock driver")
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 drivers/clk/rockchip/clk_rk3128.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
index a07285593..ab40ff851 100644
--- a/drivers/clk/rockchip/clk_rk3128.c
+++ b/drivers/clk/rockchip/clk_rk3128.c
@@ -69,7 +69,7 @@ static int rkclk_set_pll(struct rk3128_cru *cru, enum rk_clk_id clk_id,
 	rk_clrreg(&pll->con1, 1 << PLL_PD_SHIFT);
 
 	/* waiting for pll lock */
-	while (readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT))
+	while (!(readl(&pll->con1) & (1 << PLL_LOCK_STATUS_SHIFT)))
 		udelay(1);
 
 	return 0;

-- 
2.55.0

