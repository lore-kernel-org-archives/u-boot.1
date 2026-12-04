Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E12606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SzRDuPKm;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=O3Gq75D4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3ED2381F58;
	Fri,  4 Dec 2026 18:53:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fk-poxGLE9CX; Fri,  4 Dec 2026 18:53:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 804A081F5D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796410402;
	b=oEEnVsYUk2xHpC8QNQeXlW87otahwMkEg0MMWcsFh9Cc6i79hI9U5AdqLx74994bnZmD
	 NsQrbDbpI3Nlwhq+1iuAasmHyqti+XOoLt9vASFqxywkho3jlQn1UH8NeT8rxI82+0Q4Y
	 sjfwlZXL0gFit2yEO9vKMx/B8mNND2a9RcuAD/VMn+R6pRtWrUU3bsq3mB8bNeZnUgCO6
	 P6LANStd3aN9Q+WbRmqGZecJfLoe6ngE/iFlseMHGP8FB3NAOK6MAHNcZCEp79Z40pOqu
	 U3RvavHQJHl3Q9ZlEqOrOCfoFdfCJHWpqSdX2YuA9Zt+rWlrdMihKftQzvCIIUl8uvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796410402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
	b=nJCAQqN5fdPa7n11mNnJThMst89EJSrKkraMi6i3s20Shnmsi6rEaTh3uPzi7pibczIa
	 Xa00qUxpaFN+mbtymwlQbBqYBMuaG26of7aJ//ieW2MZJO5mf70HCNoKla/Orw8e8Dzff
	 V8a47Gx77cHN/TJOqvrVHbkAILeo2N3EBMOjDnR8MR3//lDll2jBJiKHmeuZjfPtMWJsO
	 8NhQ6jVEetrI7OfT+cUMUOoUzYMUVJ+7w3HKgownFodRBFoRGkzu+b134zpyWDX5eB1tZ
	 afWEuJZgy0GPtL55Ar7w81Nz0sQHsS5BJ+HZ2Q5mRVumIYPXNBiat+gqN2VRdhufz7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=O3Gq75D4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796410402;
	bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SzRDuPKm7bPo7vCio93LWEObOxqFWRp6vkUxvKl7gM1dHvQ+fKX3lLHZGSDOflJL0
	 GG7PMDSVPYs4IQ8ty9bpjNvjYoZ4Wa2oT0kjL+IM344eBnMd1+4OPXNTfMfOWfmg1l
	 dTTU6N5Smp5rI2U27j9P0EuiKjpyMN1hm34r0jLJ4LnYG9LvVR11Bg5aOQsLyJntDP
	 MhUEDaegkNA+ZHNGo3al6i8O3/cC/gtEINo3U+L97HqJiOJpmHaW9ra4+Gg5dzyB9l
	 g4H97rBnC9q/++4beZiewx+Rxot29qtE0KZQy8drm+hT/p6XU1IV9JoW8VOm2f4Ckj
	 ipMNQ7p/sJyIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 804A081F5D;
	Fri,  4 Dec 2026 18:53:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DD26784
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6EF2A81F5E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yvboSURtgOXB for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:53:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 41F8081F5D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:b8b8::8fab"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:b8b8::8fab; helo=smtp-8fab.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=O3Gq75D4
Received: from smtp-8fab.mail.infomaniak.ch (smtp-8fab.mail.infomaniak.ch
 [IPv6:2001:1600:19:b8b8::8fab])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 41F8081F5D
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:18 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh0xl6k4vzQlq;
 Fri,  4 Dec 2026 19:53:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796410395;
 bh=cI2iRyzo+d90QCpJU3U52MislJ8d10A6KVaA1/RWE48=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=O3Gq75D4QmxKsf2cmiHdFlySAPRjOpMmhOsVN8CnghuN6AAIY5OTanByYAElv7OCf
 gsh+sSPJGf9M9t3QaiAuSwAj8hA+aobWsE/mgsVxU8it4NZGTKN1GSmH+kLHzRqqeo
 XP8T40caAcXLR6OHZyEx1QXVRxz0f2CZC8ARpl/Eydya1LvwAuaKrbaTeMkQ+Kv9YV
 RXXMgKif1xqjmp6a0URS4kSH17t0lG9mEYdeN1tdTlixsNpFkBWInFKgNbq70LF3CT
 WcA2pevuSNuEzCxjlhkDt/Td6S789/+qP0CQP8sEksD0vZI5g3DOMpvtqYvOGG6/5e
 JKLOvV5x/HDUA==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh0xk2m5Rzrrj; Fri,  4 Dec 2026 19:53:14 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 19:52:58 +0100
Subject: [PATCH v2 1/5] lib: aes: remove unneeded OpenSSL engine header
 file include
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-openssl-no-engine-v2-1-b93d0d3f1986@cherry.de>
References: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
In-Reply-To: <20261204-openssl-no-engine-v2-0-b93d0d3f1986@cherry.de>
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

