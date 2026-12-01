Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C95606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 19:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=flXpdv1Q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guokrUWr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8520F81E76;
	Tue,  1 Dec 2026 19:18:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JjzhvL_Mc4dq; Tue,  1 Dec 2026 19:18:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9154D81E77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796152713;
	b=AnBKKhewEUGeCCBhNtKHG7eTjcy+i09/ClH2pbzHigzZu7BXNw21daKb2YJ0h7DDzhj4
	 hzyzbeo4x6UBwguLZHi064EzL+4cQpvShfXzqDzrdy5IfDq/teBZJ7Rkzuhjjk+uxkocX
	 AhCfRmrVmrBGhNdytzvf9RP++DpPEnMSfWDPLWqKeiE68VrXjqWbKRA1KLPzjEkfLSlX1
	 hfsjGx9anonQ6piY/WLsl8C/FTy+bulzmw7PrWpZXabFO2HaEcjZzxDSZWxiqzw/5YjTR
	 yRy3hBp7rorIxVVouSQrAnQVUebPi7TWQcJt9AmwFb0A15nCWv6yumUY0JJ0yNcE7Bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=I3jGXLHd7f8s7ZTCza2NlOOO5O2KO8DUr8lAF53L4dU=;
	b=TUpQJs22Hd8MZ7gdQRqVHW1/GC9u/uvNl7XMwJ6iBZtQKu6WuGgws5+RacW82WBs1UnQ
	 W+J9n0m1GCcuUcuZc4GdTi/zvcGE0ZVzc2Q4bnbhWKGBBI9DVR9G/LSjwzWUtc0uYXHbS
	 17XxdyV9WBu+Gr44Z5XIsj5Alq8et6o9wKNAxyRl6AZ7UXy3IL+iroAnwg8QpvLEOv6c+
	 0tlT4QIaqfEj8bPMCWG04FPuSm/G/jCKtTa2BPNzecsHqoBbKF732RzuQYSyftvnDa9fC
	 3SgSbKLhnGODWECRlHGBr8OtP1W3LBuJ4Re/Zo67PwI5KXOTdMQmG/MZzBesRy2olfg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796152712;
	bh=I3jGXLHd7f8s7ZTCza2NlOOO5O2KO8DUr8lAF53L4dU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=flXpdv1QNogiheOeRisSkJmDZZijMNVnRUh76ifG9IikTwXVsGtyHtGCl04jWNo2f
	 Ia5X1hqva+k2gTa89+MwgSm3xjtRHTAl7zHWid3zc0EirpG28bOo5bSQddQgdHQi0K
	 jv9sjm3NknBg9xYVvQmCxkGKtcDW4D27L6jz/JvX528mUArtkesTTeumMyeqnMptBL
	 kXnGMC0LgYQdy8YglY20qZs7gJjPu0OeRPvZHnY/wdZUlPYaSVWxIOWs0ttM9r30Du
	 L8CCdm92ngMipaI+dcvdmWXVuIXH5hOqERO3hPLEdJ7UFaF8btQwucvefX8GVNtD/d
	 E6U5mqUMMMOoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9154D81E77;
	Tue,  1 Dec 2026 19:18:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A88F6529
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B12D40395
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kjRFPmg5uDAV for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 19:18:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BD50B4038B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=massimo.pegorer+oss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=guokrUWr
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BD50B4038B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:26 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso94730915e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 11:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152704; x=1796757504;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=I3jGXLHd7f8s7ZTCza2NlOOO5O2KO8DUr8lAF53L4dU=;
 b=guokrUWr7IhJjjTjfiTBj1fBUscVjp5ogUV5oTtW6mU/fg/ro6LN35u3v3j6puy+FF
 liZGU8ur/byimeyBkYnwfvNxVOKifaebeIRLSyKpaoUmQ2d4ZsmjcQfljGUfKaoFrR5B
 mh+GmQlFyhhlx6JCoXpLRGBGDFPIpF0Q5ep24+p81PMLZ2gdluVW6kZ6PAM0va6YpQhH
 h1wk4InDhWkBLOwhw1/kF5PfsgxJEPdWqizm5e+YaQppRu2w650K+IY7HrXAnspxqLWa
 lXJJFJh8LBojcJBASnEM7rew0no9BScBX1tvSFA8sS4Tz1DD5WmySmMLmQbCSMYhDmy8
 s0aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152704; x=1796757504;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=I3jGXLHd7f8s7ZTCza2NlOOO5O2KO8DUr8lAF53L4dU=;
 b=rtJJ/sSvphXIjRooXlV3d+NthVsUfgUeavpfRmcbhpwc/k0o+U39HRS7b3oAqdH04f
 9LcK8zpnB+8+F926SJ3O/J2kL62ULO8PQXyqBruUMpE9vdMk2AIafp+hnkBx4sROIc+A
 +DguDdSGo58yEPryf042YkgIRQmcFkhJaiiX8joyu+F+KFNOb2LxbBt3hJPYNeq0tcju
 QgLFaIlqbAVzWEpVSp56g9i8Ze3VQ/6kcYiK6yM5J+bl6xOHxf0fq2XghZCaRqGTrOzK
 CA3Ld/NZZWf4vKIU7vkQWcUp8w/IliIEST/4w4ppRmtbE+VN7FubfZM3MwCTVQEf/+lT
 vI/w==
X-Gm-Message-State: APuU4Z+M/7bBDFW8i5RpdeKdIRrWYDTzdkT6Ti5Ck7Wpb3p3ZsJO8FBQ
 qf2uSLZoYKfxarnVSS2Hp+BpMUX9rFoS+s4r0812mx9XdSjXSTtoY6Pt
X-Gm-Gg: AZFdTZfTUPWBIaBD60Uq6xbqu0DhJ0oC2pwAxkv6rASLClmaYft+QHRZJoDl+SkUbbZ
 ZszeM/nRf/d0p7nteXAR9W/eahpV519Tjf/FH1zL0vgeLKmvYomGxAzjtFWYv2FmVzzR7x39ZNz
 pQOTbY6mD6b0Wtb+7EoZrOAd8LGzToMU2913+ezICPH6aSVFtd8GXCLMdjRGoMqdRJOIPshoBno
 b0B7bGi8ME/OwCdsHvQQ93u91xCotaCAYB1770kTTqAV4cx17npw2S3lVTCts3bP8srCUol0cw+
 zk/CnNI3e/t4hUv6PMjGVDRnr3wo8PSi5LAO0f6FN8tmpCa1fMej9zjua/YqBVK1GhfqKRpaPw6
 9FJhTgn4PQOt2lmpCOg3ykl59Izd60r7UJ22kcWhfpDB1Rm9nHq7EgGIG5XRyNZtrfIqCKJaVpH
 JULh2wZ3a3xvpQHypyDdKB7eMiGzRjut9ROJGqCrKGXBbrUAoB5mmLFd61/ZNCBTekNMkTz99gK
 nw1CDcJy46gca55X0WJ1Lyvorf5hFUbyOuqmSa1tC+a6eoO+76TnATnxXd/uOBnnZ3tGd1UIKhS
 oghBcNXlt/xwFyG/7UMpd26b/ecwR8B2UfossRHQ
X-Received: by 2002:a05:600c:4514:b0:4bb:6823:3d3c with SMTP id
 5b1f17b1804b1-4bb888169d0mr825453695e9.20.1796152704272; 
 Tue, 01 Dec 2026 11:18:24 -0800 (PST)
Received: from [127.0.1.1] ([151.71.134.126]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1400773815e9.11.2026.12.01.11.18.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:18:24 -0800 (PST)
Sender: Massimo Pegorer <massimo.pegorer@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Tue, 01 Dec 2026 20:18:20 +0100
Subject: [PATCH 3/7] mach-rockchip: px30: force TPL_ROCKCHIP_BACK_TO_BROM
 option selection
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-brom-v1-3-06f157a269fd@gmail.com>
References: <20261201-brom-v1-0-06f157a269fd@gmail.com>
In-Reply-To: <20261201-brom-v1-0-06f157a269fd@gmail.com>
To: u-boot@lists.u-boot-project.org, Quentin Schulz <u-boot@0leil.net>, 
 Jonas Karlman <jonas@kwiboo.se>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Deselecting TPL_ROCKCHIP_BACK_TO_BROM causes TPL compile-time failure
for any build related to PX30 SoC. Indeed, TPL config option is selected
by the ROCKCHIP_PX30 one, and back to BootROM code is mandatory for the
PX30-specific TPL implementation. Thus, force ROCKCHIP_PX30 to select
TPL_ROCKCHIP_BACK_TO_BROM as well, preventing this option from being
deselected.

Signed-off-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
 arch/arm/mach-rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index ca514f67cff..caa119e79c8 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -9,6 +9,7 @@ config ROCKCHIP_PX30
 	select SPL
 	select TPL
 	select TPL_HAVE_INIT_STACK if TPL
+	select TPL_ROCKCHIP_BACK_TO_BROM
 	imply SPL_SEPARATE_BSS
 	imply SPL_SERIAL
 	imply TPL_SERIAL

-- 
2.34.1

