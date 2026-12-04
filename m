Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1D9606A332
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kfpQ9Tzx;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=YmlhHbkO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E73EC83A5D;
	Fri,  4 Dec 2026 18:53:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vDCySAiySHoY; Fri,  4 Dec 2026 18:53:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D26B834B6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796410408;
	b=W/9Q/k6R6pGktWKKKhcv+ROUyEXHDQ/ho3NUXc/1Mp8ou6eUFc9btH0BXT6MB2MT35w+
	 AGI50rN0MfMf5K9x0qQWxksipD89CA732nd6Jpv+WB9/y4VIV2lagNb6t0guokuw9i+AT
	 EP4B+vyAySbJeFQy8pMVuILJpjnPkJLn6bRdYgUCdzK125xIXidsL74sMasTyXeqEz+CB
	 nP4AqktWjep+u1CO41mAad+ZNV1XlPvkNUSMqG03ISiGQ805KH8r6xjD6tDW9rlCnPFdh
	 bkdi8BM2KEq4NnXFcvDEHUM8kncw7uS5olzhQws7OiG6kf4P/1uiebUanGkc5njMP0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796410408;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FIlFcEDALx9pLX59fsXGkrj9Lf6WrTXWW44Pa+6Yzsg=;
	b=h9ZCLjqubiGiBCv7iUSUvBtBAMpZiItKd7H/UDKEKG0SfpaffnXK1Z9bxdjLoiEf9RoQ
	 nxe8t+co2gfDr2lfTmUhKXVgMBKPwx0RsadGn/3ST+F1CfvXwtIApzsTT2kq2B8nAe4OQ
	 gpQqToG+IrMs4Wg8S96szni1nTAn685vI3pkGxZX5XBSlXrL4ElcaXR68J++4rmReZ5yR
	 EHXBBD0ZKeXLrNg1n5O9cIhEK4KiLdZ3625vD6HZS4WAsEMgB5MpApA0ymve9WwDWskzk
	 HSeQAwkZMBx6dD6NVnqutNiGNoil/p3f70nToHCl6m2B6+NeiuasRMB4A6sG2h2J5LA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=YmlhHbkO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796410408;
	bh=FIlFcEDALx9pLX59fsXGkrj9Lf6WrTXWW44Pa+6Yzsg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kfpQ9TzxRTd8gEn6cx/mfcBy2QQsBAE4z7wZUAhZBBLTo3T8w6Y+cfy0wjW8KjJcI
	 3pbX0k8ZV9PQwnUWH/cWraQVf/Ch4XNiw1edfm/T8yaMFBvbCeNuiMfMSjwvgNHKJY
	 BNBHmL9kFKGEOm+HxK82W8MLNFDajuxZELQLovGsqYx3eM0aBU3RNXQNdwgwY8Uiad
	 dNbzLaWD5Amcd34TBVE60MVK+dlfBIgcSUEh7BmsCABrGFBFgiIOU+O0EB+T+AiLFf
	 R/vGQJgPy5m+SbD1DbpGnKxDJFagxuw5cIq+fhjN2n/sDTf3DxeR02bSE0x/rJHRL5
	 ZORbXXT20A/fQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D26B834B6;
	Fri,  4 Dec 2026 18:53:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 394A52BD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 36F4981F5D
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id edpCDA8t7jfe for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 587F281F58
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=84.16.66.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=84.16.66.173;
 helo=smtp-42ad.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=YmlhHbkO
Received: from smtp-42ad.mail.infomaniak.ch (smtp-42ad.mail.infomaniak.ch
 [84.16.66.173])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 587F281F58
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:20 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh0xp54PRzSL7;
 Fri,  4 Dec 2026 19:53:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796410398;
 bh=FIlFcEDALx9pLX59fsXGkrj9Lf6WrTXWW44Pa+6Yzsg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=YmlhHbkOpPkL3v3a51Jgku+C5aG/0fXjfUEGXksYjyknhJ0KcZuh4/bYldQBnD8jz
 ng4vJ9T/9QX3b3KHDj7qIpIwl6ibq7WtyNVJu7/B69iLWB/nntnpoqQLuZAsuM3APR
 xiLzGY8rquqygk6EVMzUf9H3PoYQD/82SjqHjGtp5vrO6upLzKWIg3mHbF+uJRvt3M
 V1MePTRrk1VOE239Ue1OtfcaXSYrjq5RLgYI6CwqShdGvWhp0FyxPnTzZcRIi1GEB1
 uY5CfRobpZAu7EbdHJh4FcZdE7GRkjotb/7ZhliyD88ZrTW4Rw6SGWFunOkvEblXUj
 smTtLjkIIgqmg==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh0xn14cdzsCR; Fri,  4 Dec 2026 19:53:17 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 19:53:00 +0100
Subject: [PATCH v2 3/5] binman: test: dummy-rsa-engine: make a stub if
 engines aren't supported
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-openssl-no-engine-v2-3-b93d0d3f1986@cherry.de>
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

Engine support has been removed in OpenSSL 4.x, so this won't compile
anymore. Just guard the whole engine code and make it a stub for OpenSSL
versions without engine support.

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/test/fit/dummy-rsa-engine.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/binman/test/fit/dummy-rsa-engine.c b/tools/binman/test/fit/dummy-rsa-engine.c
index d163e917a8b3..083c5e7fa5ab 100644
--- a/tools/binman/test/fit/dummy-rsa-engine.c
+++ b/tools/binman/test/fit/dummy-rsa-engine.c
@@ -6,9 +6,10 @@
  * OpenSSL can call it with 'dummy-rsa'. The only supported key_id is "dev".
  */
 
-#define OPENSSL_API_COMPAT 0x10101000L
+#include "../../../../include/u-boot/openssl-engine.h"
 
-#include <openssl/engine.h>
+#ifdef OSSL_ENGINE_SUPPORTED
+#define OPENSSL_API_COMPAT 0x10101000L
 
 #define OPENSSL_SUPPRESS_DEPRECATED
 
@@ -147,3 +148,4 @@ static int bind_helper(ENGINE *e, const char *id)
 
 IMPLEMENT_DYNAMIC_CHECK_FN()
 IMPLEMENT_DYNAMIC_BIND_FN(bind_helper)
+#endif

-- 
2.56.1

