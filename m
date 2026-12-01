Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CC8606A32D
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 19:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kvrVeLAI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/Cw/H0U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58C0860AB0;
	Tue,  1 Dec 2026 19:18:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vvMXj9zU2YJS; Tue,  1 Dec 2026 19:18:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B22BA60D77
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796152708;
	b=mJSqA/LNby4A8XhPc2kZkmbuNM9GHfb1XCreZeEDaeV8gctHhpNc4x++p1OcNKk5DAI8
	 WI8sssxxzDfIpx/1sTJnn6i0zI0JPyHeWcL/Y9N0H3/2S3uxFl1j4dX3URf2YYS/uwAKD
	 wP00z8Uf0qAbxKA6i9L5SCAn1468uGysUTo2yYIiM11TJfQq9igW1O37/d6CKIkPC1yP5
	 6Y0YXRhBm2y9FK587BzbXbG6/PHin28pOZZXJYcPRT4laN5L8ZIuyIgXZ2aG4wPhS1fRh
	 n6WHrruRfBl7CidLVPaiMFm7V2zwpfKDUS/3vTG81U3M3s5CzjDcUV/+lHh9id3MUUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=b7vKz/YHI49/6xjTAleagRWIhRNkaRvSplCuf1A3TiI=;
	b=r9SIRA9uXJn7an5DmcL+07aT76mCKVIe08cQkJYu5FslG6Ur44qK34smuDxxAWD0FYiB
	 FF6HvAXpIesmn1xXVHmZGsFiH6Arx5ss/1r9EUlHCmfGspa/ScGrLEp3OFIkTX6kdP9hE
	 1kn6zukwAU8k0fIUbZESJUudOeyhKc97Y9hfZKODtdaSGYotHlxsogfZ4H8ayR1ey0ELl
	 Uq1MqTzd+iYfFm4AoE5HWpGgmfRlv9i2vVCa3uTkdAC1NKzqDViAXF+aa3WNRmhdMPqw9
	 5zq7jK7vbK6Wtm9VgcPwtaykwGE6op9SEjqz/SmYG/qAZ49IwGTHNLueNEsCGA7zwBg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796152708;
	bh=b7vKz/YHI49/6xjTAleagRWIhRNkaRvSplCuf1A3TiI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kvrVeLAIfDu59dSZuMBTdurTnzSfrAzWBfsSD9TYpWRULfCkuE7teOmK5NvfEPCUv
	 t7ELHS5G/Z65oF5XkHcxEH1OyS2vzUVvvcr4knhoUgDGqbEbzmLgvLWJqIgGrnhLEB
	 J1IYzh2MyYW2UIIf8pqxdsmkFWXk2DY5lfGzSKJiLNU20bSP3XJxkpC2TOt0yVuhBF
	 DFjkJ5hJAEFYRVPjCP7kjNQDxodaJyI/sYr233q8r74mNiZ228RWdWh4gi8CEK8twm
	 RoV807Hw06U8kVS9pVN9uTzMzLemCnw8hHq286Cueto2BHIR1Ak41MM4TBUCqUeU4n
	 TE4No/p8WOSIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B22BA60D77;
	Tue,  1 Dec 2026 19:18:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C40749E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0E13180E26
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X-QA7uka6Ga0 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 19:18:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 31B2080C97
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=massimo.pegorer+oss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=u/Cw/H0U
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 31B2080C97
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 19:18:24 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so14062595e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 11:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152703; x=1796757503;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=b7vKz/YHI49/6xjTAleagRWIhRNkaRvSplCuf1A3TiI=;
 b=u/Cw/H0UItbcb5s8eJ1G/ZKHRT1DMOk42mYxXeB0g+uqXAnc48q5VIy9eTi3X/57QQ
 1DOnprUPy7q86z8QwECZTA4si/3aXn5lw10WKEh8xATkCkYWPF8yLjCcHkUqk35hzFlS
 J4m+Lu0a/oZ/XYilowNQn4bx5BiF/X9ePVgjdMauEF0R9ZKFPUce9GJtOddOoLOaqe98
 HjxIVAjyh7pnI6d2rkwSXKsS4m1B3NWGLJaW+fn53aqwbrzr6JTpE53JbI7KE+FDHasw
 6bmWORjBca1FH5fN1HTu/OnPY0/UFec9s4AlHD31CoIzYh3b7BhUGuypryNGH0LR0RpR
 1KlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152703; x=1796757503;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b7vKz/YHI49/6xjTAleagRWIhRNkaRvSplCuf1A3TiI=;
 b=LeoICra9JUNm/XSEtpl9q0xc6DVq5PmREsFXCAjpdH+7UricI30LLooZiS4BjdZSrM
 rFCd3J+l+1mvv7SNWhNwf7/Xe8+l7cXclf7afp2DCdxmBhnh50ZLEf7GxfCi/3jt94eo
 2/G+CKH+t3Ynzilt0nNDDZuDrswvvWnBY5ym9Lhl5ZWC82vbeLUMIM1Dvc0PTitBaocK
 3WRFOFKvIXpgd/pLydSezlpiBwRk5Q5LbdaELtlK3g7ta0v8o8G9d8Xa6Yk0FOr1Wsp4
 IXk+jcYLRiDBRd1vJ78JAhPQHX6FFA2F9KjkdfuNERMLSxiipYqkwkp+XzC1o5aiZLjZ
 Od9g==
X-Gm-Message-State: APuU4Z/YCQo/T+K9pnAaILXMzYWZO4wFdi44jvp07hgw4ZEH7Ic6FhH7
 CuRT0Gox09SjQWYMBLkyniCzQiq9LsNnunxOKNxvLUrDdJ3qy5Ox1uyJ
X-Gm-Gg: AZFdTZcYzUi3m+bhAUygSLs3hM6KtcE6pb1yD7u5XPIQx/AKt5qgSfNk9tzB06UOah2
 fR260ZFaLKB6Ff3PhVRT3Slj76wIoBpqKnEb2C6UkUa4ezlrRVs1w9SVK2Ch85foLqPhJx9hSbM
 KP0834gLhZ1m+wbStkPcsVfGEU/FqXdw3pDpwm3RhSDaMu2xZcBScR8E4202ekGvfugWRr4TRrh
 8yvSH7g4xadiCRS5mVlcYEAcCDgqo6LdzTVptHTiwhQ2oVYo4HN35OIuv57/ZjwBaQi3dH6RBXb
 N31xZon4lyc/cHj28M94P/CZCI5zAfOTX3hp0h6Ecbtpek7xlAgs9Dj7xDQ5Y0pZx//sI94OfW7
 ttbT/tYI2vCqCe49YJe90D8qrgMtSHRODcpHWuaTGAUNb3CCVtxxCvdrDgBt41bjian+8upsxbW
 NSP6QPVvAkFLLq/8DR5c+L+6CzDeQE5SZdB6ORsaoake9QMLWANNmu1mG3M/VhCGZEUhtYpKWck
 hP32PywLlm+KWVloVMd8o6ZoXzWll/Im3PKOYFOaI8wN8adm33tYEcwzWMhtqxiyAHM1GcUQSav
 TMHCrI9gucytRaqmeOp7byxmTqRaBHcvPulKH0qzAWCaNOCp9mkPhwGMBqWsP74=
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id
 5b1f17b1804b1-4bb8880b88fmr752547305e9.10.1796152703063; 
 Tue, 01 Dec 2026 11:18:23 -0800 (PST)
Received: from [127.0.1.1] ([151.71.134.126]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884ab091sm1400773815e9.11.2026.12.01.11.18.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:18:22 -0800 (PST)
Sender: Massimo Pegorer <massimo.pegorer@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Tue, 01 Dec 2026 20:18:18 +0100
Subject: [PATCH 1/7] mach-rockchip: px30: TPL_ROCKCHIP_COMMON_BOARD is not
 an option
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-brom-v1-1-06f157a269fd@gmail.com>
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

PX30 has its own TPL specific code: due to maximum size constraints,
it is not possible to build TPL using the TPL_ROCKCHIP_COMMON_BOARD
infrastructure. Moreover, selecting TPL_ROCKCHIP_COMMON_BOARD causes
multiple definition errors to arise at build time. Make this option
unavailable when the Rockchip SoC is PX30.

Signed-off-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
 arch/arm/mach-rockchip/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index c1dbcce1e27..a27fd2b9bc0 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -638,7 +638,7 @@ config SPL_ROCKCHIP_COMMON_BOARD
 
 config TPL_ROCKCHIP_COMMON_BOARD
 	bool "Rockchip TPL common board file"
-	depends on TPL
+	depends on TPL && !ROCKCHIP_PX30
 	help
 	  Rockchip SoCs have similar boot process, prefer to use TPL for DRAM
 	  init and back to bootrom, and SPL as Trust ATF/U-Boot loader. TPL

-- 
2.34.1

