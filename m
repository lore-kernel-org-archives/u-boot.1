Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720D9606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M2NIVuxh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQtDR0mJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BA2840668;
	Sun, 27 Dec 2026 00:18:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bsqM2VDjCbNk; Sun, 27 Dec 2026 00:18:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 847BE405B5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330697;
	b=XXdl9UtGrHh57QhQ3SZm7BxQnwbjODJCqXBBhbfzMDcSPgf6tF9HM5Qu+V69yid1ce4l
	 vuoD+vLdhwbMmFTLzxxkCZONh+FUc1bmKxS0ny9kDKYY/PWJWfMoD9pC0XKAoR5VS9/i8
	 Otegipz/I+LCwxg0PB2UtiLHEduG2GUcoI8rn9pII3nl42H1AEZ/3+toNHfazkZ+4T8ZJ
	 YCJtbTaIu/FuMjyat25d/sRbgIHy2tPnlyNQEXbphzmEosFn6ctAwzJHAnWhwTpyswvB7
	 7G2ahDZ0FESzzn5+UaFMYxBrh8tmIn4m1NoZQHGwkA7wyywOAfrslo/bGp+PBWCHudA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330697;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zdTtZFP+lJ6OKTu/s4s02usXOHTMRBGnbCDmKrQbGGo=;
	b=aYgSlMFVb/4lnvSoYWrK+nXqDSwvekAtw2DHqFKupRX/S6ucBKCI7LxBoPDl0FP+wBHg
	 4shbjifZUTTmiTBYYmshRJczpRXfA3iWQr0HZfTKkhyi+UEiiSacAzNKyun2FeJm7jboU
	 RU/HUp/mYb0H3X4FAJD7AoObsVZ97LaFkCDujyJ+tjrmKOBwQWDDJW6E9Vm2/EkbFtYXR
	 /tPUqnPcCnROqmedLkAQy1/rZBQSxa6WjTvKcC7qf71nqW3elf5Pri/r2QBkEnEgrOWdO
	 K3FjBcH2kzaWEU9SAZBR8j+BdnPE3zE93XSI0Z3BD66rNXyYPyYxXRzBd0uTLdDuyWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330697;
	bh=zdTtZFP+lJ6OKTu/s4s02usXOHTMRBGnbCDmKrQbGGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M2NIVuxhl6JuxzpvG6P4NFfgX9oQUT3F+sTnymj2iqtBCyjrPatUSKlM84cQwqegV
	 ikJ429B/yZtqyHZKNjBBVZsF6yWh8WuriaN+8ciyFiRd7v17dhG9gap2RzouvqH1kh
	 /h71P2KGZvSngdLFCBPJQJAs6TOUX6qRiMNHXGftwJs9M+8yuJANr4biJ+kJ8bAFrj
	 D39Kn1e00QWmB04bx3gH0uRfkaqaEsABWrpCVI39eF3fqLq34xpciMnZyYAYpChb7G
	 7zKLdLBaG6JaK1kIm0zZWje4g3jCQY9g9+6QRWaDV2nZytdk2ntTviwpWihQL3sCVc
	 AUnE2Jxk5eS0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 847BE405B5;
	Sun, 27 Dec 2026 00:18:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3807F712
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2A088605EF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xkcx0PaaOA4k for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:18:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 624BF60635
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uQtDR0mJ
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 624BF60635
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:05 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-865d82bfaecso2727254a34.1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330684; x=1798935484;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zdTtZFP+lJ6OKTu/s4s02usXOHTMRBGnbCDmKrQbGGo=;
 b=uQtDR0mJK1GdLirm/h8IgHmriKBZ+atIhn8ekR3bbCGnLIf98hWyrct+p1f5JYC2zE
 nPHxvYMOKhelJgsHRjLBMBcUUOSaSTJEqtIUST9Ap848sJSQ1KzMh7MDjUP7C9dsWV9c
 poGPzkvGj0Xef8hF5j+0oIquJBGAD/sedL3vN3OAboOeCSDuOmj8lMsERJ86+55Ownuw
 7dmQo8w0Ga33gecDhFcNilPrOYKFK+WZV0NzfijBa5UAHsQe4encu0xV81oncXWdgvXV
 xtYo176zDTkCQMmp2RGdwa4g2xi86ZMh/dSGhWoeH3fOFLZv0ZHjRn3QLTs41zPRFab9
 596w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330684; x=1798935484;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zdTtZFP+lJ6OKTu/s4s02usXOHTMRBGnbCDmKrQbGGo=;
 b=NaSI2i4wB4c0fk0j9tzzBNKg9ieJt//maPeHSNyv3oT6ifDyXvCU2twPKdHD4lmvZm
 KfjEj+NJOa8Z70nv5YRgkd9/FBX1FDKG2zJR1qiVX+g/Af2CJ+ebPsakdVIK3q8nQ2Xr
 e+V3q/ZCuJGymLCgcndvIun0SZEQ+PLF0Tm2Dv8OpY54DxMgID1nhWgfuopB0FYrcZse
 wgsrU4RsnaODNiBK8sDVZWok0SBP6i4YWQqEPMkPCsOTqZ/mUHoeYMIoyV62QVRA64K7
 JzbyJ8dNmja1FIS2xMLBWeaq6eqYkZV6wU+Bus5t2RYcPqRjs0IT0AvZdnhjKOEe0MBl
 nblQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH0/IkEUap6bhsPP0RGJdMWnMsuWxv9ASNwDdtzISbUBqp9OOXy1GHE+7E4mkzQpx59U4hAoi8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHWZV+O1W9EKSGp46ExlP9I0t8kOzASd3XkHY854lbLnkwrkzx5
 neZFQqhetJaQEHn8tqB2Lyp2kkYpGkcpWEYQOcaB18f6fsfmEINU/7Z0
X-Gm-Gg: AZFdTZd1fkfDwduMrm6clZKQas3gjgPCu7WAtKglUoo0VG+xQjd8VaafzIUSR1Vd4sq
 9mdml7bAeMe7s2xdWyo+DhPKEsuiasfWb4t/18J7WULwg/Gk5NCPh7tq9bHTnIhq5kDYnOd0OvW
 Rf8MqDhPyzjFiW7Z+gqRdnAhjzqu7o7Ynw9/IMYKV7amtEooCM83RpNcG4LMmWRXc27/rYvpo+w
 mUH6lhN6MFcI3ENGylwPoJClx253NV+lA5wFauEYylTGTWlrO46/64CLAf8aRphng9Acd1V/Km2
 u6UeUg6ZDNMDy7HDsl1r4eW4AB1uHlcaSy703i/bM2tQIMNRLeyXxQc8GU5y9LFTzsckkwhN/sN
 i0CRT5Rp4a3O855VpWEatKBzf5DJL5YXrPaFj75PMF02XtnekV3FJ5OZo5geUJ80cGxMn95Jj4C
 Jse9GwpnPs8jodLXBp4TKh3ukuXVPwrVW7ngGsvB6oXRpxwK3kWYW42YPedBFZfXXfdeFfj7x1G
 CfG8Hc4LEqCwycXVMEZEczEUfC3hdiWBbNZmEB6A6c/pw5cbqCSG3xSSe9aVd4flYvECEd2sK3T
 LyaBDOoujIkgjF14GwWn2PX8q/5DKoaB/u8iofk6zeliGR3L4HbdGlPnGrsStR0eA+fHsj8Dt+B
 oswXBi8F9TLrhNgIkjqFdz4NgdttGHrX/E2oivZb0NV6YVWVUwt44Wu3QYqq2AvSMXjlj6RCNQ/
 cfqcR/oOr27ycjHgjbPrnenxFg9AULHflgxqqkIWHcWtDKhMtgIWaWDlDUhCDOTFDNVnnc5es3x
 Eo=
X-Received: by 2002:a05:6830:25d1:b0:81c:4784:a5e2 with SMTP id
 46e09a7af769-86683ff3a1fmr14151610a34.6.1798330684169; 
 Sat, 26 Dec 2026 16:18:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.18.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:18:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:32 -0700
Subject: [PATCH v10 13/17] clk: sunxi: add H6/H616 CE gates and reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-13-923fb363742a@gmail.com>
References: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
In-Reply-To: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Ion Agorria <ion@agorria.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 u-boot@lists.u-boot-project.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Thierry Reding <treding@nvidia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 James Hilliard <james.hilliard1@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The H6 and H616 devicetrees describe the Crypto Engine with module, bus
and MBUS clocks plus a bus reset. Add the corresponding gate and reset
entries so drivers can enable the CE through the normal clock and reset
uclasses in U-Boot proper.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/sunxi/clk_h6.c   | 5 +++++
 drivers/clk/sunxi/clk_h616.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/clk/sunxi/clk_h6.c b/drivers/clk/sunxi/clk_h6.c
index 81deb5728e5..27ed5705a14 100644
--- a/drivers/clk/sunxi/clk_h6.c
+++ b/drivers/clk/sunxi/clk_h6.c
@@ -20,6 +20,10 @@ static struct ccu_clk_gate h6_gates[] = {
 	[CLK_DE]		= GATE(0x600, BIT(31)),
 	[CLK_BUS_DE]		= GATE(0x60c, BIT(0)),
 
+	[CLK_CE]		= GATE(0x680, BIT(31)),
+	[CLK_BUS_CE]		= GATE(0x68c, BIT(0)),
+
+	[CLK_MBUS_CE]		= GATE(0x804, BIT(2)),
 	[CLK_MBUS_NAND]		= GATE(0x804, BIT(5)),
 
 	[CLK_NAND0]		= GATE(0x810, BIT(31)),
@@ -77,6 +81,7 @@ static struct ccu_clk_gate h6_gates[] = {
 
 static struct ccu_reset h6_resets[] = {
 	[RST_BUS_DE]		= RESET(0x60c, BIT(16)),
+	[RST_BUS_CE]		= RESET(0x68c, BIT(16)),
 	[RST_BUS_NAND]		= RESET(0x82c, BIT(16)),
 
 	[RST_BUS_MMC0]		= RESET(0x84c, BIT(16)),
diff --git a/drivers/clk/sunxi/clk_h616.c b/drivers/clk/sunxi/clk_h616.c
index 3e7eea25bfe..d5b659d0bb2 100644
--- a/drivers/clk/sunxi/clk_h616.c
+++ b/drivers/clk/sunxi/clk_h616.c
@@ -19,6 +19,10 @@ static struct ccu_clk_gate h616_gates[] = {
 	[CLK_DE]		= GATE(0x600, BIT(31)),
 	[CLK_BUS_DE]		= GATE(0x60c, BIT(0)),
 
+	[CLK_CE]		= GATE(0x680, BIT(31)),
+	[CLK_BUS_CE]		= GATE(0x68c, BIT(0)),
+
+	[CLK_MBUS_CE]		= GATE(0x804, BIT(2)),
 	[CLK_MBUS_NAND]		= GATE(0x804, BIT(5)),
 
 	[CLK_NAND0]		= GATE(0x810, BIT(31)),
@@ -86,6 +90,7 @@ static struct ccu_clk_gate h616_gates[] = {
 
 static struct ccu_reset h616_resets[] = {
 	[RST_BUS_DE]		= RESET(0x60c, BIT(16)),
+	[RST_BUS_CE]		= RESET(0x68c, BIT(16)),
 	[RST_BUS_NAND]		= RESET(0x82c, BIT(16)),
 
 	[RST_BUS_MMC0]		= RESET(0x84c, BIT(16)),

-- 
2.53.0

