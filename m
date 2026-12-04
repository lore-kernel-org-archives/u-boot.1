Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2530C606A32F
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kl0kU3v+;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Da6VVJG6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF3F0838FB;
	Fri,  4 Dec 2026 18:13:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VRK_CgJqOJfg; Fri,  4 Dec 2026 18:13:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 47088838FE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408030;
	b=rDeVWGzqusalX4rXaCs1kouHcCK7/PlN0NiENYab8nKNCAlsJz+EFgRRJIDzBcWUzHB5
	 g43u0PUFRBkBohJPK+NMwJQ4tdAV62akuIeGmlriBIQGfaRaR8IEbkLLL+i1vUmTWyso1
	 eMb7BSNFJhrjmEe6IofOdLxtYiHYkDKRKzlYwSyFt/1NBcZIE9xMRhOfFA/rYDW+BkrGp
	 goyRAfcqE8eMQJByW0QxmMqvis8m5HkPYES9qOAdC7MVdx1bieyAL0NNKXyGUGQQdOwaf
	 Jbiq31yILGIO9yitgmHLRnSte4NXwww2DKvNxYawyAUUiZSRb2kNoQ37hrg5rN9tFng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=pnuIdh7ld/4cWhFw0fwe1nCnXPcS0LNdHs62BoCskEc=;
	b=NATg93q32T9A45bS8NSDYXChVX6bTISnziut4Eme/CtM6pHgUvTKqkZYSr020U8mk1q0
	 7LacL5kuOB9RuwnQuOrfHMlznFqSy3v4BNgonHKahvXapdxKSM83xk8hygblcD+Umit+i
	 pIcCPLFmPpiVui8bNvWFdF6bgBQcfzH7QDOKHr3tIS5rE/g8+qZdtjQqvPwYBqP0zIcuN
	 zBHr5bM/PNFhbM3lcJQ7dy8eKJMl0hhe8Robqy660qvSyz5Pvc2SJAx9567ljqsMYl3fn
	 B3EDJRURvLqETgDj3FiYZUxEePlSBmjVN/JEMgTfxQ4aWE/iBDYlYy4GzfQlvK9oGVw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408030;
	bh=pnuIdh7ld/4cWhFw0fwe1nCnXPcS0LNdHs62BoCskEc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kl0kU3v+ocvmFq5PoLZI6tnbP5bEKNDx0HDeUQoGqZd8pO7pEClmxZ15GOnFCIwxY
	 nRglJPX8EFfb5R28P2DZRvUwagPIT7VsIe5teeHOEcfXohrsRhSaq68EAicfSnOxvb
	 DqKbd5SLbvsrbAHmCKKhZaFGSLbaxDQrC32L+fngz0dFDh8TsDpDktqgfRLb92yFoZ
	 0AMtQulwncDqNofgRGJwssfB8q+ddicJXao55TutDXc/N7EgV6u8OEcSEyIKKIXuIP
	 RodjBesd/+9ocg1wrDjKMtYk64GID4UQtxPIYkeLaj4xuZKurNLP/3U+muriePnjt1
	 3gBUBqmn14zyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 47088838FE;
	Fri,  4 Dec 2026 18:13:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B5293177B
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A7F0240D03
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IoehAmLkckNS for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:13:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A444F40DE9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Da6VVJG6
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A444F40DE9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:46 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so994187f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796408024; x=1797012824;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pnuIdh7ld/4cWhFw0fwe1nCnXPcS0LNdHs62BoCskEc=;
 b=Da6VVJG6jiULEVtwoCe6QvYEl2VgdL5bLXLQp5iEn3aiOKW5RvwAGobsfNlxm+MI+e
 ujhjRiCco2Ycn0TXbbCVR1Epw4alFLEGrmzsvaRaTDUYBsjQPnS7+SvtbvU0+TzBSk7r
 i3pkmjA7veMWk/ruXwYn/RcWS8yxv08iLyTk/8lp+srRElIfYuvNHOjCXErFLBufhTRD
 RC4Lbgz6TUnmWbJA7xq4Cqe7XJo9uMFJVhkkFU1AK/r8voL02Cq9JjEswOqH4rODSWm/
 GJk+BFkzHEz8nXA2B3IJZfMhqBOzAsHZL2PJPByFnYX48x55Ck2qkLPn3ktmTha+msbs
 1XyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408024; x=1797012824;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pnuIdh7ld/4cWhFw0fwe1nCnXPcS0LNdHs62BoCskEc=;
 b=2v50UrklIyrmplsqg+p9fT5Jpr33sZAF9up2jkEYLapJrYTka7w/PRak4wxYC1Aiif
 m29nQPFoIhVq0zi7QFq/9MUAUTaXOXNIDbXwfe8A6SLL8xcvJ2c4kNMAR/vTV3s1Wt//
 Tjeha5uJIl+/s25eKxcNF5G8vsArXpKb9JNqrbaUy56RlUNA/bgkpmUCNb5VBuqW4YNo
 nYmczDUs0LbeWW6Ke/zuEYPSVDYW75XQDTHGtdtKpMzAKVBTUccXW5IH4+EmEEnRFgXB
 LXAx/k+utLiGFx1cvoGTSn3MaImSOS9CtcJMdLUR6Af0MtwbrX8pWg8buXmAnGJ5TFmE
 2iNw==
X-Gm-Message-State: AB4q+uHpJ+hfB93zRoHYntTlomISZAab8CeTFwxSL+Unbym1tg/S6a+9
 91TZGS1f0t8jgzAc6aUBJJWvEYsWF480chKliRacQKBNfOOKtZgklUtskJEUv0br5sY=
X-Gm-Gg: AZFdTZd62e14bDstzfJukUVqyYZYf/y3MfGQNILiF5/OeQpqwSeRwh9IsXHY8uQgvcX
 D4ayE0zoSq82YueCbgtCAo4eglVaEPcTGx07ZonEpCJ+VfczicxedzWu6Pt5hFdE/gSBgAc7dO1
 IjFYws1SodMdtILc2Qrri7yW25nMPSrvOJ9MDlAlkMHnSZvhjsFaOjnljTvM1UTe0TntT2390+o
 lNtTfD4V7mOGWjfyfbHUqJ5/BvgzNhDp0X+EkO44E3RXKSthdzy/BHmrBaCEMuZZ+Ib6TC9pjBZ
 OxE5nQzKipW/79MizRExQYzuUYsODyINcR5JqhFcuMIM7p8wI3t2MK51Nczvxr4Jdikn0f1Alyk
 LuYGWxZ1E3ErQtlb2/h4XZRv8QPLIUsc/092NLLQtXmnAF1SFDsVIj1bddBJHkyLEXafqjb8Fm5
 LE0IUSFTxo8wBYGuUtRnrb2z76V2A2YNEMcm9OcWlqLysF3t66NuLBRgNHyxr4A4pUFO1me03e+
 FICTput7j1oRoGL+3bXT+xECBhLFJODjAL3Bz6LMrDvqSOBZQX7z94MmNlttbeUBpgbBQIQKP/F
 mGikJlHITf/ESg2YIfiRQRApxK8ZrVJQwI7bSHMn4YdOudwU
X-Received: by 2002:a05:6000:4517:b0:4ac:f59:60de with SMTP id
 ffacd0b85a97d-4d1e909a659mr4235711f8f.18.1796408024195; 
 Fri, 04 Dec 2026 10:13:44 -0800 (PST)
Received: from artemis3.elfringham ([2a0a:ef40:ee3:3401:7071:3a81:cc99:9c2c])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm6915361f8f.53.2026.12.04.10.13.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:13:43 -0800 (PST)
From: Andrew Goodbody <andrew.goodbody@linaro.org>
Date: Fri, 04 Dec 2026 18:13:36 +0000
Subject: [PATCH v4 01/14] binman: btool: lz4: Update version regex
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-qcheck_fix-v4-1-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
In-Reply-To: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
To: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the update to lz4 v1.10.x the version string has changed format.
Previously the string looked like
"*** LZ4 command line interface 64-bits v1.9.2, by Yann Collet ***"
and now it is
"*** lz4 v1.10.0 64-bit multithread, by Yann Collet ***"
The ',' following the version number is no longer present so remove it
from the regex used to match the version number. The regex will now
match the version number in both of the forms so will continue to work
with older versions of lz4 as well as newer ones.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
---
 tools/binman/btool/lz4.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/binman/btool/lz4.py b/tools/binman/btool/lz4.py
index fd520d13a56..fcc0d91553e 100644
--- a/tools/binman/btool/lz4.py
+++ b/tools/binman/btool/lz4.py
@@ -76,7 +76,7 @@ class Bintoollz4(bintool.Bintool):
         man lz4
     """
     def __init__(self, name):
-        super().__init__(name, 'lz4 compression', r'.* (v[0-9.]*),.*')
+        super().__init__(name, 'lz4 compression', r'.* (v[0-9.]*).*')
 
     def compress(self, indata):
         """Compress data with lz4

-- 
2.47.3

