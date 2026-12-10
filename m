Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04CF606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 21:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=czq1iQVv;
	dkim=pass (2048-bit key, unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=O1qVCbEh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E7FE40A95;
	Thu, 10 Dec 2026 21:54:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lCmjl1YDMkWd; Thu, 10 Dec 2026 21:54:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A96C140CD1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796939677;
	b=JcKRFoV/0jw7HmHzgI0gbdtyLHGX1C1hMcsnB0WGVl/U9LdLLqgU54/pqvhhYiZHOBqe
	 /HIgIH4IHVcvrOC7AC5keULepSGPg65P0jZsgj0vRJ+RzzagZeGyoZqT/V5U0a6qG7WeR
	 U4OJMgA6kSXPtKGpQ8eZbutTxtvzl/10m737sBIvtM5LUw5bG6Zt1GhAzHTR77RO7gQoV
	 b5J8d+JBYoFJlt0vTGNcs+DTKrstC2oyYk6nP2183aPPcnG7VUQMBOoSNadKIU/eTh2R5
	 juhYxoHD+ykiPnWQvor36ZERzdmpqwdRWP10G57qvzYkZvBSYYS97xcGqQwNNt56kpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796939677;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
	b=kHJMQvcVS3KbXzG/K1i00wEEClZTwuXSGx0NLXMKwdV3oQYAkdnobwkafgk3smIcjs/P
	 H9Vnwuff4UdT8G92GUlOZPU4lJM4hyc953RXvCV8XvNFnsL1hWaiulVCpILX0shJBWH50
	 h8hxZYbCHiEn1GCZGiiPhdE9Jr+278ZQETgKwqTRwhkQsdPwcIlgM8zLKdVpiaw5DdoYF
	 tWI0wL9OhXWsODho/ul1ElVWAV9zt9Fj0kjXU0RT7SXRdJOop1MXC4XqPZsulBivtU/a0
	 Vv7zbnm0a8jFwJl2kVZ6Q9pXyLhN6yZeTiKS9tnGrv8WG2XBEqau1E/wwQnAtFiCOBA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796939677;
	bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=czq1iQVvaitrkMcNfycCXMvyfr+4s5o0VtS1M9FQmMS7YnVXeNdZ28j0/A8EvjXfD
	 Kn9uuaQ4aeJCcXEqd9OLJJtBjFCnCKv684trV1miy9qm78ge/LlB87+NqOWKVc820K
	 iAS4mSPMJXV76ViQzqUuGOfb/K2X6Trx7EHWYodHDTG0q2fgrmCmBOwTSnbRqo2YHQ
	 b3mLFPp0OXylXC4nnEKscLW6BXA5Lf8jvBhbrPtPtaIkxLJvWGqT8BcQZrKx29ZLpb
	 8S8+77FQBhkvi3BoouXS1R08tnGFfFYDY7+EUcJhonAIJIXqIOLcFJm6h2unb7fBOE
	 iamdtfgSruScg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A96C140CD1;
	Thu, 10 Dec 2026 21:54:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EEA0F2FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E009D40658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o0ro_EzM4F4a for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 21:54:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 709A440602
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:8e30::8fa9"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:8e30::8fa9; helo=smtp-8fa9.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=O1qVCbEh
Received: from smtp-8fa9.mail.infomaniak.ch (smtp-8fa9.mail.infomaniak.ch
 [IPv6:2001:1600:19:8e30::8fa9])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 709A440602
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:34 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlmh752Jpzh8f;
 Thu, 10 Dec 2026 22:54:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796939671;
 bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=O1qVCbEh3+tz+onsCdIRKbzSSE5OwJUkw8UDHmVDUbuMmdCx1ogDTvWnQu+JY66CR
 LgA84Yn3ib+k3M3jPeJbPWuZyc6incSE8XM7Bpu0CkjJAp/ibg3cernaeV8yR+LBxF
 Tr9ld+sbzFN2iMnNl3JJAbVdgOOQPGMWJudh/9WdkxiHeLyuXfxEne5NCsuLcBv8wy
 KPM0w2CzL1z2d3U2qZNnyCpE2yk9+WCeU/GnOPXOnNM3eihdIGNEWT0oU1YQ7ltxcY
 rrU9sCAsJRRLM9bnVPa0Yj+Yje3qjd1uBHCI8D2AZRmkSgg8XUsvUcMKkhnnGal5Ml
 Fmbe7riObRdoA==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlmh63Mh6zf6D; Thu, 10 Dec 2026 22:54:30 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 10 Dec 2026 22:54:19 +0100
Subject: [PATCH v3 1/5] lib: aes: remove unneeded OpenSSL engine header
 file include
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-openssl-no-engine-v3-1-8c7778864ed3@cherry.de>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
In-Reply-To: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
To: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org
Cc: Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

Nothing in this file makes use of OpenSSL engines, so this header is
unnecessary and confusing.

I'm assuming at some point, OpenSSL will remove this header file
(OpenSSL 4.x doesn't support engines anymore but still has a stub header
file), so anticipate potential breakage by removing this line.

No intended change in behavior.

Fixes: 7298e422504e ("mkimage: fit: add support to encrypt image with aes")
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 lib/aes/aes-encrypt.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/aes/aes-encrypt.c b/lib/aes/aes-encrypt.c
index def33a3b3248..1d3a74fd16d2 100644
--- a/lib/aes/aes-encrypt.c
+++ b/lib/aes/aes-encrypt.c
@@ -16,7 +16,6 @@
 #include <openssl/err.h>
 #include <openssl/ssl.h>
 #include <openssl/evp.h>
-#include <openssl/engine.h>
 #include <uboot_aes.h>
 
 #if OPENSSL_VERSION_NUMBER >= 0x10000000L

-- 
2.56.1

