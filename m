Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED81C606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 22:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y6qt81PR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlNRe8no
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3F2E81EF8;
	Tue,  1 Dec 2026 22:34:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LsQKpR257KKd; Tue,  1 Dec 2026 22:34:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0FC4F81F17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164449;
	b=rwc6B+F8oDFgC+ZfzdtqmQnzh8g4HG3mvNZhnh1B1uqU5Q3Lhm3+dE7adXrCL6mN5u2C
	 7Rpy7789C8SUoDtWZIgShDFRUvHdKbsPj0CTNoJfKO5iPStei2kCou7dh9kC4V/pr8gn6
	 8ZkqIWqzM5fWWweKk4m/JEPXL/esOwe5DGrsP0jPKVPTvxjAUM93TZgcMpv0zERDPLI4U
	 ducqQLlLtMYsuLlq0d5X1iYnLb3QXqDzJj1vuVlQJKq6LW44VySPyfoecUiuH2iqcvNFG
	 CeDh85iUwk/cE+L1DPbTmWG8B2p8LKyswKyVBAczveDYAktOT5aiZ9XBaoKgV/ZnAgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BG3BwOhvuxFH5bgKmVqrDbZ/1yG73DklAERX/wmNcTw=;
	b=FHtYfTR3cNQ5EYtQKyQicIz4crOj3JiFrGdn2/3kt3UM2qRlW0oUg3m7X2UCm+UG8/VE
	 iPc0ayzo/b6k9iahCW6DRYFcVQVTK//xr/mAerqnlZkl8lZQ6umHyu1JXwRZQlSlkRL63
	 4jiyKHtcvWOexcpRnoSciOX2EwEk80fxyVU10aUjjQ7tiE4leCr2tjFTvlbuk24YIqF8b
	 RaZjFi3s0iUz2l3j6jPF16GVW/fQkFvx4K01x1l8qWP8I2zUv4XnIDMTPio+1hYnD0sKX
	 NtJyjlL8nu2Nm1ZrKFj0k00586KMhZtP5ezcDljtyMvayjtqORuCncWcdecGffGCBWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796164449;
	bh=BG3BwOhvuxFH5bgKmVqrDbZ/1yG73DklAERX/wmNcTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y6qt81PR8aOrbA3ftCmdNejFe3vHNxdBpQC39QHuwR+V3vda+6W3kNVj3N42ZWxy4
	 YqwF68OPZ8l3I90xWff18MVdSEv+nIwm4VElhljgKTvNifGuZ74NgvNc2sNNwbdd/e
	 /zwxN1DNAdkdRqdxaPkBkfjJBl85TG8gJo4xscEZIcL/4OV3w5ePsNsejZXLl4dlOi
	 Wq8qn8c0+m7VNqvsmFnsPoonLObSaPZLehUfGoakcxuSQSorkDoMERFFhAQTXED5qN
	 8LUTzHqhI9y++tp1aoW6zTBQmnDvspaSAB6UWNwM+5Lujj7BtpDCIdaYo8ZdmqwgwD
	 g023ZaLc5Yc7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0FC4F81F17;
	Tue,  1 Dec 2026 22:34:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A65164C2
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9EA54406BB
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lw6x8nzFG8q1 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 22:34:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B2A92408BE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::133"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::133; helo=mail-lf1-x133.google.com;
 envelope-from=indrek.kruusa@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FlNRe8no
Received: from mail-lf1-x133.google.com (mail-lf1-x133.google.com
 [IPv6:2a00:1450:4864:20::133])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B2A92408BE
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 22:34:06 +0000 (UTC)
Received: by mail-lf1-x133.google.com with SMTP id
 2adb3069b0e04-5be3d5927ceso1913075e87.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 14:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796164444; x=1796769244;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BG3BwOhvuxFH5bgKmVqrDbZ/1yG73DklAERX/wmNcTw=;
 b=FlNRe8noiHoOfZQzLntP5FelwmBMsgvP2OAU9mtrgvTarQtuOqHBJwXLEWBTWvXM1w
 0oXnSpe0z4VHvjjNTF9a+dUi+WG3rek66qvUUrcAo3K1DZXE83ytWh+BcbdbwT9NgoTH
 ES04bfwiA9I+ntsH4JjsXhMrjvEkhudKpisRMwnlk00MKYKMs2AMNdi7hWqCYt9FvPEY
 OCvk10tzZRZ77HPHpGf7bB2/pSbiECn//6Fz6YCmXKSqO08DyXIWb+d/dYvXCtnVeISo
 Vdaadc9ilNMic1MTqqolvn3zEeZTPSziO1DbxpOJJEkaLM2Er8cGSPWc1EISJsajSRvf
 uoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164444; x=1796769244;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BG3BwOhvuxFH5bgKmVqrDbZ/1yG73DklAERX/wmNcTw=;
 b=JUmLboNB0aFVgCQUPhq/Ga2akJ2UmoZ3tWk18uysGAedgoesNqrdPu768ZH97AGIgd
 3g8WUhmuiPXLulI4nJcBCwIcHdJgiSxSwMPxRq5NrCOVhCkVaEtGIx+MFC2GtP7WZwAN
 QxzHp1JkR27E21McDn/7V4i+VVEWoJ1s7rRS/pZqfx7GlGMEQFrYdbKTxC1SQhkk+kuO
 5ja8WYGQS2vTAj+6QIpFWVVliKwIPWtTMQi6EKSNL2poEGLM/HyITrT0vUPbpi42WDNt
 zFRzuGh8TXPLaNDyzK5XZkF9JSHXvz9+t6/MA9ommwWkDs9PRWokpmIWBlsaRFHYUb0f
 xsgw==
X-Forwarded-Encrypted: i=1;
 AL+hErFTD8Y+fzJerxTp+hxfomIuFretd8nA5Ge3MYJCEeKa7mLyHbaLgBkAZZ/K1xV3tfcsc3jx0w0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+OKQj0jmgxNsKYP4DqpqA6X60ywyFXPHt/U59BtJm+FnjULoOi
 ETLDALDsOuI30DF1nOcMuhRfp8NuYraLATc783+UMeSr4xxLt1RIUCza
X-Gm-Gg: AZFdTZfnEKUyoGOpCiM0dWBGLS1B9M0GKnMqBFYPSG6DC+be8Kmcrn/XAMtVdGx/pHi
 Dliue4RFJ05pBB9v4edDwxcRxdD9r8iHlgWY8Ne1bGbHGcYo0VmNPvL5uyJhDG7DxgF3vYRhRdl
 NbWAm1ABeioyMI1mkE07i0J+0+M1GzH8n7Z4MaIYZzHgsEkriI5EJkkjOi4uxbysoMuFoFTQ50U
 9QIXZsW7oa9YEyDArnyAY7NUNC/8baOV+BrE23gGkKeWNxpjXESKrKVz++2WL/yRj2PjHJ2zSzI
 ceG7XcgKbGRW6k3k9Fn1FcCxmARn63c+N1eQZ6hOLe1tWcXGPhA2fy750Nyeoamc1L6DpOY7iCX
 8BfA7D1BE0mpG/FzIVtuX0DBCX2wjyXLGwmgDk53HxZLgYaULfdkaiLtaEMk9iOn+D3Z9pov/CF
 sfyvEQ5LLJoLkbLGGDg7RcDcDhIkHtN93h9IxAvjJcvEFpYRpGRsQvp6oFErz8PxW9H59yN7Kan
 3EfUaUTpX1VyiTCUOPXTQ/XPQi+ZA0Zbs+lKTbnoxzJ+e6ozJYV1xakidJmb7nQVH1B5pxk825u
 Zsx8REmxyZpNyq9R5YOLmPTGTOK1grGuMowAta6Zf4Nq7NgqqcaGarXiucY3hfaA9tE=
X-Received: by 2002:a05:6512:318e:b0:5c1:5a83:4285 with SMTP id
 2adb3069b0e04-5c1bc89ad5emr13172142e87.60.1796164444246; 
 Tue, 01 Dec 2026 14:34:04 -0800 (PST)
Received: from ik5070.localdomain (82-131-69-225.ip.elisa.ee. [82.131.69.225])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c344217ceasm3234563e87.44.2026.12.01.14.34.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:34:03 -0800 (PST)
From: Indrek Kruusa <indrek.kruusa@gmail.com>
To: Tim Ouyang <tim609@andestech.com>,
	Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Han Gao <gaohan@iscas.ac.cn>, Kongyang Liu <seashell11234455@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Samuel Holland <samuel@sholland.org>,
 Andre Przywara <andre.przywara@arm.com>,
 Hiago De Franco <hfranco@baylibre.com>, E Shattow <e@freeshell.de>,
 Yixun Lan <dlan@kernel.org>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>,
 Charles Perry <charles.perry@microchip.com>,
 u-boot@lists.u-boot-project.org, Indrek Kruusa <indrek.kruusa@gmail.com>
Subject: [PATCH v2 3/4] riscv: lib: add a weak default for
 invalidate_dcache_all()
Date: Wed,  2 Dec 2026 00:33:44 +0200
Message-ID: <20261201223345.475507-4-indrek.kruusa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201223345.475507-1-indrek.kruusa@gmail.com>
References: <20261201223345.475507-1-indrek.kruusa@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a weak default next to the flush one, so that dcache_enable(),
which must work on T-Head C9xx cores with or without XTheadCMO,
can call it.

Signed-off-by: Indrek Kruusa <indrek.kruusa@gmail.com>
---
 arch/riscv/lib/cache.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/riscv/lib/cache.c b/arch/riscv/lib/cache.c
index ac5136fa6be..780f6e1ddbf 100644
--- a/arch/riscv/lib/cache.c
+++ b/arch/riscv/lib/cache.c
@@ -89,6 +89,10 @@ __weak void flush_dcache_all(void)
 {
 }
 
+__weak void invalidate_dcache_all(void)
+{
+}
+
 __weak void flush_dcache_range(unsigned long start, unsigned long end)
 {
 	cbo_flush(start, end);
-- 
2.43.0

