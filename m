Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1850F606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 21:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HOcLA0tJ;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=bTQVHl1V
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0FE640D46;
	Thu, 10 Dec 2026 21:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aGvFcc6jdCfX; Thu, 10 Dec 2026 21:54:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CBC140D41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796939682;
	b=r+oMfjRNJJwo5drpqSWZ3jz7rjjiet47roqWHjhpIG5i1nCC1qYPmA1YhLjtlbRACcZf
	 a0wFjkDwKQeewpTyHsWlu+AYOVgPw0vrVNEfrUapNTr0F3/6zwu6ZjEnjVunxmb8v7k85
	 j/WnhdRuZL/YIbiCujqqZQ5dAFviA+Jw1UQKqw4+vD2j/1L3lMvryQVjhdkghm+TRSbe3
	 PpQzkyIEi/hvNu1+edYrunp/GcxcS6Gu7wrdYXZNv13G6j46793sFlRjXNkxnQg/W5VIG
	 dV8WQFRrNpMqm7rZPLudfFSH+BWRTnKwhOrGG7ZNhlhkwTHS39ykhvH98xh13hJayog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796939682;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XCFvSlOJHmTxwX43fcVYQ87oWzm6+oHB9ZSz5McUlQw=;
	b=nJ+aUvHuqht99zR/zho+NNH5flhpDLNFQl/Wrn1+Pi0rs6mNdc7dH/M4y/fnhbu0b/9e
	 PsRhUiOx6P3qeuMWlYuDTHhVC3BmSJ3bqhpw/KJs5Y+ZnTzopNyCBVg57MW3DMsbRoFB6
	 KWBjLgfEfxExXd4lPFyqRP7YnUKiWPCsse8fEXzv8oVF/HV3EJNDtNNLagF84MFPPeIRU
	 CUvICRmdecHMx2AFZnELuiITImMokVx4UfrrBwCwffYwSAn7agrWGl4c18QMZ4m8Ry6P4
	 NIv/4k65ISUTlyH95GkRqJuX1jmXDEae3qUQMu3i/Eivs1n+4TPxAjeJbFOQa+SUzDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796939682;
	bh=XCFvSlOJHmTxwX43fcVYQ87oWzm6+oHB9ZSz5McUlQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HOcLA0tJrfPRf9Olb9E88p0jJr7ZdsPzpAq/TrQEvvT8V+0E0+wl/9zXni/NBMbD2
	 vG2r5gXx4Zcfs+2epZb2dZsRzHxUXE2QLmgTtvCG63tbZpSF1petl4kz3f4cYeyrT/
	 leWFLhGVjXdrS3DoV8KCbbxwf5bQI6Gqpitx6RbINdPSh+qKCvrPOTsjfY0K52XnxJ
	 K1es7B0vvI+CpYmXsoBXPo1ZNeFiOE4VcHmTh5pJp3USARIbKMi+lizdQPrTW7b5bX
	 N6JSKS3eOwJ4XENeFLMldlyfiLeAMlAe7HFA6CmF030XKMHaFk4z75aJnNs+EfIRpm
	 bOSO49dqZX/Mg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CBC140D41;
	Thu, 10 Dec 2026 21:54:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 580432FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3DD4240658
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i26PUt879FQH for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 21:54:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BB7F740602
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.125.25.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.15;
 helo=smtp-190f.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=bTQVHl1V
Received: from smtp-190f.mail.infomaniak.ch (smtp-190f.mail.infomaniak.ch
 [185.125.25.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BB7F740602
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 21:54:36 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlmhB1F2SzgXT;
 Thu, 10 Dec 2026 22:54:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796939673;
 bh=XCFvSlOJHmTxwX43fcVYQ87oWzm6+oHB9ZSz5McUlQw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=bTQVHl1VHWxWWzop1afVwYzlWTtc4cOExILXw97YLhuzxj+pvPUpFaGa28EzKt/7u
 C+RkOm/yaJED8T2VLEK30WsRUyM/tq4vwEKEf55/W1PsU/SxyxoWJ0BaKJvzi//WnS
 S2KacEwW6/jADcv8+zdMRjebeG/f9IYY+wSEvzMxfCfyB7UlrYey3OOzLDd6jEcX6P
 qpHwayQcn5f52/c0ez9UjGaEY5HOxvQIYPZX2yAG3RGrIqhZIXHfElfTY+lJNhDYEN
 XGagtqzKEtsiW0J9uZXwaH4047xpRzqM5PqGICtTBzmbKYeEMrssGTCRoSbHiS/gAU
 pglbp5y/jLboQ==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlmh86BBrzYGC; Thu, 10 Dec 2026 22:54:32 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 10 Dec 2026 22:54:21 +0100
Subject: [PATCH v3 3/5] binman: test: dummy-rsa-engine: make a stub if
 engines aren't supported
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-openssl-no-engine-v3-3-8c7778864ed3@cherry.de>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index d163e917a8b3..d24401b16e22 100644
--- a/tools/binman/test/fit/dummy-rsa-engine.c
+++ b/tools/binman/test/fit/dummy-rsa-engine.c
@@ -8,10 +8,11 @@
 
 #define OPENSSL_API_COMPAT 0x10101000L
 
-#include <openssl/engine.h>
-
 #define OPENSSL_SUPPRESS_DEPRECATED
 
+#include "../../../../include/u-boot/openssl-engine.h"
+
+#ifdef OSSL_ENGINE_SUPPORTED
 static const char *engine_dummy_rsa_id = "dummy-rsa-engine";
 static const char *engine_dummy_rsa_name = "Dummy RSA engine";
 
@@ -147,3 +148,4 @@ static int bind_helper(ENGINE *e, const char *id)
 
 IMPLEMENT_DYNAMIC_CHECK_FN()
 IMPLEMENT_DYNAMIC_BIND_FN(bind_helper)
+#endif

-- 
2.56.1

