Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B655606A327
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k2BeHHzP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDd3s+sy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EE3883D6F;
	Thu, 10 Dec 2026 02:06:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CZ0Q5YgejgjH; Thu, 10 Dec 2026 02:06:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BBA2983D69
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868372;
	b=iJhByFNAK/EvnMwoCwU8HF37deBtZEFWXuBdilhs2QZ+W042ntuhmGdp32RKXZZCZ6oL
	 iQ28SL7hK8XBs5AHK5wQTcF7gs9sPSwt3qwORugSa6tnaS0mm8upJelA7MJ/preLzeYm5
	 yVI3pwxDmyb2IqaHWzlaD3QkwMqzHOficvHfv+F7uybVmf90AgHpzlmGmuKAhI+5wn/T1
	 /vgqyp2gsA38lNi3v6w7emGhqSPb8FcwgBo4eQ3LmRGqxXKqbuH0TdI5Hc0OCShvBkLFo
	 mhbRwwtT/q+8Ebi1mOvXlG6ZLYv3xn28K2H8Am/RacsH6RkSLOPkENivj6Dhe8nwG8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=r4JZefnYtv25XvAQ8TR6sM45oymxmIhsSnzoONZnvPg=;
	b=Yv7swHOICsqwmTn1PIC8CJDLewaa1RyJchwmQ+31hjgOWGWBjaykMtmni3SDqpQCSWdz
	 6JNeCmR5uGp8bBr8w0tiMrkRafm2iHKGenlktrL730XPlY7d6Q5DBq7VdItoi3D96DG3s
	 KwbzRz22EFL5lWGZwrghtOTptPb2ZmDRS7N+I9wAmrMxKCdoXLxD8/iALMQFqm+ci+VSR
	 DnVhQ5c7Yfezvjgzik15eqGpRXE7bm98dU6xRZZrT3bvjum67QNOkb/MqoPnwFjHjH8gE
	 l9FWGaNkeyujk1zwTajziZ1nod9THbW9pscXCyylymK7GKw9SmYJL1rP0lxzgnghoZw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868372;
	bh=r4JZefnYtv25XvAQ8TR6sM45oymxmIhsSnzoONZnvPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k2BeHHzPMEo2tf2RSCvfRkxuxNASdevb8Gn1S4tCbp35JmEFOIqJHdG5HkmuoWghe
	 OzD8FMjQFX2+bC+UMiS2NFW4Jd1nt9qmxd870GQzJre6Vn0D+9veSU8GCRQjoRQnXS
	 SbWsz482psLS3dEYy2A/mgWsyZxb+CNqcB0X1smU5BdiQoDNIEEgXiyyAdx/kmg52W
	 nPbe6TgHRaa0KF9weguJRmydwehOfRvltiLr3C3/jdC72ycWE7F/Vz0WhW1SxHFAja
	 mA7Dw340h2RFJXNlEzpLv8tNWlWu+mu/Byf6axIwr0Chny93yP22Jyh3dcDfd9xGnM
	 t+QfmdzbOWIqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBA2983D69;
	Thu, 10 Dec 2026 02:06:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F2C8747A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D8F6C60F28
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AAGaINJXruFH for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 02:00:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0CDCC60C01
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=aDd3s+sy
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0CDCC60C01
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:00:28 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so81931f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 18:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796868027; x=1797472827;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r4JZefnYtv25XvAQ8TR6sM45oymxmIhsSnzoONZnvPg=;
 b=aDd3s+syRxAs+ntJhQ//9iCYRcVJST0GdufXlCe6P7wlyO/WVyqCirnNYBDYkBjIgU
 mepHgtNm72dMav4VwDHDd8+5AW0mfBWv8bAJKcH9kqBIRIRyWOCVLCX27PGtUy/rxtUj
 hjjB+TU/g7/vfAuVHl03LVlel4x3X5apHx+1L0G6l7gQnj00HINLjPGRTtYqypzy8E/z
 jxCAtRCq8GSQNLvENCixV1equ2WBW1e8mJcgsESJBW18JO9Z9qtSjNAmiE6qZfRcI6fN
 ey1SSyF2+p3bpl8GTZTuvezfHyyOfLpzPD99AaVwY8g9eHXiffYGmrE6cO777u1VIo4H
 92fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796868027; x=1797472827;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r4JZefnYtv25XvAQ8TR6sM45oymxmIhsSnzoONZnvPg=;
 b=0J2HoFy5c7iq4KiAnm3Nz5ln609oisce5N3+HcH3gLD9MSthfkYcN8wioCvOskuWHr
 /DDFYiWnLoUcc4MijJHvG+q7Lt7jaONkm6fa8tRCkq2fodlIukfME7WQGZuTFYRHKUX+
 +zDGBONMJDPurblTlTKo5Nn5cKFHRMpd6UVn+8bcBAweGpLt3cIHxAdSE++1YrDctDD7
 vvyuNfw6UZR+hfZwqR0JOsfc25RjpxH5Hz5txDnxmO7mN2XGfeTtLk029Upzdfid222r
 Gdk8o4tcX/ypABR4JlChcbDL2QrcCj4l5UvjWF8qm8QVXVlNm98kxDe2TH97yor6A8sU
 kjKg==
X-Forwarded-Encrypted: i=1;
 AL+hErFEu4u3krQDuKEAf2PJktM31ec6w3esVHJEeqontsFkTpfD5LzrsaDekMYPSr5jUnbWClD5X9s=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE+JXVSdjSApvlwJRnwbLj7ii68HfeXlMnS1jmE/kV7zKzJKtrP
 CpXqGdolbveIjB76N1Vgqc3SWgJT9jA6cab8eUw4A/Nq/o7PnMbXw6hP
X-Gm-Gg: AZFdTZcjSR8WvSaSEbo83PyhmqEId/JDX+YQ7PYPiaxfmlcElRFnO+UKa3sKCQMerVR
 yo0fHerqOs6v35bOhvVovDmrpD7Ceg8LKp49hNDMYI6ttV1LDamp7j+eCh3NF40WA4HIA9D4ito
 A72FmhHnap6iUxnls7z+EJSeCdS2v+Nr/pI9/BAxRFCniYVnJi/RWyfQjXu6/gX980EMv6XSFks
 CU3fE6jwwlYttMrxbRbsDbDUBrHp1WKn2OVPkh3yQ/aneRqo1CWHGf1w7RydzDz/w7YuxKs0Upy
 NcXWzPgYrK1YuicP1/OUvvgIfkJXHeKQfaguYPZbR5IkYk3sAKLVnbxApeVzWkAFzi8acWjFSMD
 t4zT3f9SL5ueTpt/s1zpIcQHQVK4ofKFdn8seYjFfF9+pT+UlWYFTZZ+XpIu0LYOr9pjOSwR2C+
 14Olky44upQgYbjyFSrflPchexjjYQW2/vxd0/g083YW6Zqq0lkKPPo6nH5Nug1vpc8L5+4YAK8
 MmOLu+W6eAFNzt5QL78TxQAMU1yUIxSBG0x+IRXHXC1kNd87u6bmPqfGfucuTm+lITa/j+KeHZg
 9FSAPykPBdGEuXrqGq3KYkCQqN0kOGOcwD3v2SRgXnw4/g/ar4x6ZaNiGA4tSzJU2VP/C8Ejzvs
 =
X-Received: by 2002:a05:6000:4b1b:b0:492:ac00:b3b7 with SMTP id
 ffacd0b85a97d-4e048983f07mr8351159f8f.27.1796868026606; 
 Wed, 09 Dec 2026 18:00:26 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e167be0598sm3994172f8f.3.2026.12.09.18.00.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:00:26 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Lukasz Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: [PATCH 1/3] clk: rockchip: rk3128: Handle the MMC card clocks
Date: Thu, 10 Dec 2026 02:00:07 +0000
Message-ID: <20261210020009.323501-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210020009.323501-1-pmazzini@gmail.com>
References: <20261210020009.323501-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:55 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MMC controllers set the rate of their card clock, SCLK_EMMC or
SCLK_SDMMC, but rk3128_clk_set_rate() only handles HCLK_EMMC and returns
-ENOENT for both, so the controllers cannot set their bus clock.

Handle SCLK_EMMC and SCLK_SDMMC in rk3128_clk_set_rate().

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 drivers/clk/rockchip/clk_rk3128.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/rockchip/clk_rk3128.c b/drivers/clk/rockchip/clk_rk3128.c
index a07285593b5..0e0b0312c29 100644
--- a/drivers/clk/rockchip/clk_rk3128.c
+++ b/drivers/clk/rockchip/clk_rk3128.c
@@ -326,6 +326,7 @@ static ulong rockchip_mmc_set_clk(struct rk3128_cru *cru, uint clk_general_rate,
 
 	switch (periph) {
 	case HCLK_EMMC:
+	case SCLK_EMMC:
 		rk_clrsetreg(&cru->cru_clksel_con[12],
 			     EMMC_PLL_MASK | EMMC_DIV_MASK,
 			     mux << EMMC_PLL_SHIFT |
@@ -520,6 +521,8 @@ static ulong rk3128_clk_set_rate(struct clk *clk, ulong rate)
 					      clk->id, rate);
 		break;
 	case HCLK_EMMC:
+	case SCLK_EMMC:
+	case SCLK_SDMMC:
 		new_rate = rockchip_mmc_set_clk(priv->cru, gclk_rate,
 						clk->id, rate);
 		break;
-- 
2.53.1

