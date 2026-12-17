Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCE7606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kZjkhPXp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9/foHyx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 100D660FB6;
	Thu, 17 Dec 2026 22:26:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5CU8kxtpz3dJ; Thu, 17 Dec 2026 22:26:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4501660FA4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546376;
	b=qgMwDI2hztMREYKN+Z40M09XRENVUuxQvIwJI7jbxrWlLVQNAi+S4Jqnkzv7/NKMRrWF
	 zXIsJsNJoGn9m4lu0lm/C12eym+cuhGo4k4Nf+q9o0rdJplticf4l9r43mOi2yjMEtXYz
	 ITq+7Xqtg8jTSYZNa/8VQxP9Sh00QfM+L8beBbW+22WwvZeeFXPhgOMKE7/mUYgkerXHB
	 own3isc32i6Emjebwr2SP51xMG1XlSRQwcdW7nIa2E/VmOtQ1r/1M8S9kLh2Ama5qGkhg
	 H2S5TTSUMWpcs8QROCOG4BfxsukTIXra9bgB1HkTK7PmZev0+lc2p7WYLGpYNTTYlYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=G4GnXA5vV7KfzpkO2GD5YwnsRRUHgYWHYNccWCrOCkM=;
	b=H28RoKX5vDOIjh3C2K2vmuYpbLdBmNq7ds5WO6aHP/gfBnHxhSCR7LHOYhNZfAdDUBvf
	 BFa5JI2wmam4AIwd7W/oRNBAKm0RPqhUIwVVhlPl44wPnvIUuVY0RLFpmqOY8dv305LR9
	 Xv+NgOCV/beECaC90cOHDnI1HfjRyWJpNN2xWa1zlUPMVhQ/3pXt7SREuH6yzHUnRIVuG
	 srZG1PRgydJt1f/tG+9P6IvjHUe16VFHKXaSC+Ft86auq5CSyLb1zo6gzq44DDcp9SaGq
	 daoavIh+TgfsbGcJ96SRXdkze2vFau+dhSwQXxFsZPYhoLHnagQNzzIhRQlORIZbaDQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546376;
	bh=G4GnXA5vV7KfzpkO2GD5YwnsRRUHgYWHYNccWCrOCkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kZjkhPXpXn7h4NXP4ggZJcpsihybzDM87jJtOLm63XR5Dra6PYqHNW4XLXKA9P8zJ
	 YJoFoFtvznqMYwd8LdSaj3LNlugphqGQQw1Dx3/kvahJcUggSVhFNtdddokhbRZ+pQ
	 rPoMan1UCCMVTwHg5/u8OIMKzkItO0k8B5pQLRoYMT9jaEZST9a2gzSmW5kQhH/lx/
	 qBWhLIi9vKc45imsxCz/viveGaHqIfdx8MPr5s4n0j7uRWSK4XR2QNM0F3M+j6ryeb
	 PlQnhk/7xslVJ2fuZf15QJEn/0K4CTn/sWADOXN9cYYs33D+oGbhv6u7kx/TezOfZS
	 Xjq9FpN2OcFMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4501660FA4;
	Thu, 17 Dec 2026 22:26:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C1942F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B37D4402CB
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YplNlg9wNSEg for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 17C3040286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::732"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::732; helo=mail-qk1-x732.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=W9/foHyx
Received: from mail-qk1-x732.google.com (mail-qk1-x732.google.com
 [IPv6:2607:f8b0:4864:20::732])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 17C3040286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:11 +0000 (UTC)
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-94f7bb4890dso99892985a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546370; x=1798151170;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G4GnXA5vV7KfzpkO2GD5YwnsRRUHgYWHYNccWCrOCkM=;
 b=W9/foHyxAdxrqKcZ1k1j5sflt/l9okitQMV3YyCGX35BxhnGwcXayG2AbRJ3zwelyn
 m/vilgqAyc56qZgMmd2RP5VDfyNRH37gJ3Z/A9YcPtk2JBYxUav0vsLpjSxHKMzvpo+r
 YX+Mc3zvr/eziNTAbp/xpCMdjfsPZ6LFaFlLNSLxSdjDf3A56MsOnjKzUeLjFUACqtcz
 AXpwJG/ealoR7p9lycRmG+vwp8GQ6PM+VsU3tIwqIqMKzaVh8CxFg2WY3I66J39wBVuV
 +xFfsCQM3QV+RpKPpQjP1/d8ZizPmqMRKgL8Pe4E8XTbCTYqQbLFAxBazsTLqBp0d7QX
 dwSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546370; x=1798151170;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=G4GnXA5vV7KfzpkO2GD5YwnsRRUHgYWHYNccWCrOCkM=;
 b=DzH5jTuTF25di7l39FgRx67ote720G0s3ELKB5DINZJN3Rim521C7/nOKHhTgYNdv7
 /cZ/ADGtRNg1BhqslK/hRMiR84mdxwOFTx4MZ6rdUdNePauEdx1Rw5ZFIokoDJJ52Zd1
 SUWZVztvzHIVCBQHz+n86V78GBsZJRepqwamSTOm+rES9wNtNkBBd/Y4g4ql7+EvyuQ0
 VailrBP64qxCdsFwhQPOynH+JfZgtKilPvXwkzGxvleSF1vqJ387W8qoDdgVFtieugop
 TrmwnzDnE6P+ZE8Ep2dokec2HuL5LjI37gBCzRcN513NzJjV8a8/Wya4VonceEeNQnQg
 3/OA==
X-Gm-Message-State: AB4q+uGLwNy8bLFGpn/Ra5Z5n3SjMnNYXDaQQqvcrKBN+XFexzeRKTld
 7MxqcGsN42AUHP4e2Sx8JVCGUI8wDV2/e2YqtCH5MY3dozh7U+TDnuOTxBOQcw==
X-Gm-Gg: AZFdTZcVAhnDq3uecjmUUxJx5yDZE8Vhyjv97EqX2K+adpm4D3LoD8l+jMveO/8L7NP
 WkZST9KiY+detVnrJ30WoZWepRLiRJb8q6IDmP0ruEMQClQsleSPzUlYJeXzMXoWZrYM5naPV3p
 FvoMk6iP8IqzNW2/Xi1D0zV7yxGUt6D+1ZeDOMHq3H7yK84ROA2zn8sov2y5AqsGsibPB2vwYdg
 zVql/ScsXpFVfd6JLAxR01ezfWgdRRaedFeGwJUaeeiDjZWVCYh8S05ylHXz+ckkUfHUNgrtsd9
 j7bojDfV7/zTh4EqmO7pvxr61NGks8fGgWY4EX3kuidzrMML0TVBF4nI4h42XJtZu02RzwjSulj
 axbHFB0kgPxp5sGhcKofRlLinRAB4jJIDgbsOiD3xO18vP2gO4zyIHU8ikKxZ0389YLTALRaoYe
 NW9/gdxlqv58U8+9EGHwb4JdqNULg/iQkEg1ZNJ8Ody3IN9KNTBre/i7ZvCfZIngTkgGrHSt6Uq
 rRAmmrdGJmVft9B0kcp9h/Y0Pll1bAOWYOtmvaY+X3G96Le+wxKnoILxab0e/TrSXLqY/N5fzG8
 vWe5KqUNImQLFNsrk+As3n3lNJtC061MXME5ACcNvgfC7HgXODIi6o8VZO3m6/pG29P+1w==
X-Received: by 2002:a05:620a:561b:b0:94a:ce14:df79 with SMTP id
 af79cd13be357-94f0f328183mr524163285a.5.1797546370521; 
 Thu, 17 Dec 2026 14:26:10 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:10 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 07/25] mbedtls/external: Avoid libgcc byte swaps on RISC-V
 without Zbb
Date: Thu, 17 Dec 2026 17:24:04 -0500
Message-Id: <20261217222424.834621-8-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217222424.834621-1-raymondmaoca@gmail.com>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GCC can lower the byte-swap builtins to libgcc calls on RISC-V
without Zbb. These helpers are unavailable when linking U-Boot.
Use the existing portable implementation on such targets and retain
the builtins when Zbb is available.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/external/mbedtls/tf-psa-crypto/core/alignment.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/mbedtls/external/mbedtls/tf-psa-crypto/core/alignment.h b/lib/mbedtls/external/mbedtls/tf-psa-crypto/core/alignment.h
index 8bb30527f3e..2eb757fb200 100644
--- a/lib/mbedtls/external/mbedtls/tf-psa-crypto/core/alignment.h
+++ b/lib/mbedtls/external/mbedtls/tf-psa-crypto/core/alignment.h
@@ -292,8 +292,9 @@ static inline void mbedtls_put_unaligned_uint64(void *p, uint64_t x)
 
 /*
  * Detect GCC built-in byteswap routines
+ * Without Zbb, RISC-V GCC can emit a libgcc call unavailable in U-Boot.
  */
-#if defined(MBEDTLS_COMPILER_IS_GCC)
+#if defined(MBEDTLS_COMPILER_IS_GCC) && (!defined(__riscv) || defined(__riscv_zbb))
 #if MBEDTLS_GCC_VERSION >= 40800
 #define MBEDTLS_BSWAP16 __builtin_bswap16
 #endif
-- 
2.25.1

