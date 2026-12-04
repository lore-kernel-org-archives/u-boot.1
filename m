Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0B8606A330
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z1dyuPPO;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=bOAlFP9a
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA01440E8B;
	Fri,  4 Dec 2026 18:53:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YMcx5imyybLR; Fri,  4 Dec 2026 18:53:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99B5340E2E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796410406;
	b=bDor6v9UyaCZ+BnYVqAakCS9y6UHgn8G1uE563KPuIPUGvvtr/BVhVK3BeD1cQ1hgyAn
	 FCvnV4T35szftetwOcmXEeCY80mCns744/SY+qyYT1LYSv6iHjn5BQEw1YIc8bJBtTLdU
	 hx+rUV0jTv++8MgQ2NK8ygXlywSsj5GmAe2LdQO1DkHHc6Aj+NCAvK9IBigt1BLIV1oSD
	 AJ7gjksiXhYypoO0hZxPioPYAnaFLjwAiXAWvavpXTS66iZazmJ9U1Qi9ZZ9eU2pvRp51
	 TrW7aQe7hP3SVvrti/5M/+nAGtseDJPUzdnSyVeHBqLeRkbBVwuQoFJK6zGcpOIihRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796410406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KPtbO81vWqrI1shwt0G3HEWZV8benLXVL1mNn3a/zcU=;
	b=QX5QIK30JtpOWAFRWvMfRCcRRtm/NQbniQFrO7nGp4rdhw09iZRgE8g+1XE4/iXt6nr3
	 2J5oHuJrO9cQB6BDwB8OedZRtCIEWTU9sZziO1mtfORXrhd++QFOiSxC35Mq2/u0xTGJ3
	 JBn3i1vgOTBcUPYXFmgtiFrohzmc8rc+M7II7aj2F1huYMyuCFaaoCQp0rhocOO3Knykj
	 3GOM++Ve6BZ/eECzBkWNAA6EKu9d9wLWCefCiyFA8DKxkA0gWO6d75wVUVcGJ0D2jhtyl
	 LwCPyJgflNDZAdoiMbN2kmxL+1OfMt5xeMXGsniJ6BR1M3tiHfiAYAOiIhqcng+NIPg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796410406;
	bh=KPtbO81vWqrI1shwt0G3HEWZV8benLXVL1mNn3a/zcU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z1dyuPPOpOx6W6ZXz38ppn/d6XOFD56CxPNa9dxHOl2z6UGdDlXXlhk90PmP11fO0
	 //lqtI1wiSQx4ZKZKu/P1ife1C4U73MuCrJEeghurP7nIn1xiPcfZhT8jjL3hk0C3r
	 1FVQMVS7TfY9z7mDnIEP9/kEsQ1rtzcd1xMtR6OAzJW2ksPtcHT9tTnLAsB69+Q4SR
	 xRCzColq7InxL9Kwh3FU1ynuz51PfKsxSf0VVVwgDCB+vdSuBbWwkp6GvBRPhD+Rxl
	 +b6S1ZWCKqE6TznCwKYSpROKa6MJG40VmZ1jMN1tJG3wW8SSOkDIBW/MwNGy7VXIEz
	 +prQ3LRbJx4ng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99B5340E2E;
	Fri,  4 Dec 2026 18:53:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6446F158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4A625400AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1tecVg-XZNYx for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:53:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AF62B40068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=83.166.143.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.166.143.173;
 helo=smtp-8fad.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=bOAlFP9a
Received: from smtp-8fad.mail.infomaniak.ch (smtp-8fad.mail.infomaniak.ch
 [83.166.143.173])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AF62B40068
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:53:19 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jh0xn1dxZzT86;
 Fri,  4 Dec 2026 19:53:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796410396;
 bh=KPtbO81vWqrI1shwt0G3HEWZV8benLXVL1mNn3a/zcU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=bOAlFP9aXB6QRUjFdC5gizsWk57YNWw4noUwwNf8T0eKB3/cA6m3K0AQtBmGzBig4
 zjKvHzumcGdgGfvCrTP0wPgzk+k7zf0Hiex7yAVvk5LTkPseXAXTQ1sD7vknnu6UZB
 91a1d4bg9FJ2Cr2qr3t5KHvaSrG9grOivBOYAEYryZdVInT4ZD+fj3Q45j5iAEXvRd
 By2EycnaP3W+OnbPRN6/S1Ud6ADI7/844lJJLRbSIOphTCJoC3V3m//nKPFi1bKHcb
 WzTazRblVf9rHwWz7CP+CFEA75/Ku0rrMBHdWZEku2DlvoGRsF3aOQo4DsNr3w//tF
 jU0MZ6ThDIyrQ==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jh0xl5r0TzrpC; Fri,  4 Dec 2026 19:53:15 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Fri, 04 Dec 2026 19:52:59 +0100
Subject: [PATCH v2 2/5] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-openssl-no-engine-v2-2-b93d0d3f1986@cherry.de>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

OpenSSL 4.x has dropped support for OpenSSL engines in favour of
providers.

Fedora 41 through 44, still on OpenSSL 3.x, have "broken" OpenSSL engine
support on purpose[1], by removing /usr/include/openssl/engine.h
entirely from the openssl-devel package and moving it into a separate
package openssl-devel-engine[2]. The trick though is that OpenSSL
libcrypto.so is still built with engine support. So the breakage is only
intended for users in the default configuration, when they want to
compile an application that uses an engine, or an engine itself. Such is
the case of U-Boot (an application (the host signing part) using
engines).
However, OpenSSL engine packages, such as openssl-pkcs11[3], can still
be built on the Fedora infra and made available in the package feed,
even when openssl-devel-engine is not installed on the user machine (it
is only a build dependency after all). This adds to the confusion when
we talk about "OpenSSL without engine support" in general.
When the openssl-devel package is installed (but not
openssl-devel-engine), /usr/include/openssl/configuration-<arch>.h
defines OPENSSL_NO_ENGINE[4] so checking for that constant should be
enough on Fedora 41 through 44 to cover the default case, removing
support for building anything related to OpenSSL engines. Once
openssl-devel-engine is installed, the condition[5] on the absence of
the openssl/engine.h header file is unmet, thus OPENSSL_NO_ENGINE is not
set by OpenSSL itself and thus it becomes possible to build code with
engines on Fedora again (unless you define the constant in your code of
course).

Now, the user may still want to disable building against deprecated API,
which they can do by defining OPENSSL_NO_DEPRECATED_3_0 constant which
removes all ENGINE API from the header[6] so we need to handle that case
as well.

OpenSSL 1.x-based and OpenSSL 3.x-based (without the trick from Fedora,
and without OPENSSL_NO_DEPRECATED_3_0/OPENSSL_NO_ENGINE set) distros
should not change in behavior (or at best, simply build again, without
engine support).

When rsa-sign.c is compiled without engine support, requesting an engine
from its API will hard fail. This is to avoid silently signing with a
local key if one somehow matches the internal name used in the engine
(via -k). Using -N when no engine is supported is expected to fail in
all cases.

[1] https://fedoraproject.org/wiki/Changes/OpensslDeprecateEngine
[2] https://src.fedoraproject.org/rpms/openssl/c/e67e9d9c40cd2cb9547e539c658e2b63f2736762
[3] https://src.fedoraproject.org/rpms/openssl-pkcs11/blob/f41/f/openssl-pkcs11.spec#_28
[4] https://src.fedoraproject.org/rpms/openssl/blob/f41/f/openssl.spec#_456 lines 456 through 469
[5] https://src.fedoraproject.org/rpms/openssl/blob/f41/f/openssl.spec#_458
[6] https://github.com/openssl/openssl/commit/d43788bd207dd7e9ff0feb9dc981496b217809bb
Reported-by: Eddie Kovsky <ekovsky@redhat.com>
Reported-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 include/u-boot/openssl-engine.h | 12 ++++++++++++
 lib/rsa/rsa-sign.c              | 21 ++++++++++++++++++++-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/include/u-boot/openssl-engine.h b/include/u-boot/openssl-engine.h
new file mode 100644
index 000000000000..ea9a5171d980
--- /dev/null
+++ b/include/u-boot/openssl-engine.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+#ifndef __U_BOOT_OPENSSL_ENGINE_H__
+#define __U_BOOT_OPENSSL_ENGINE_H__
+
+#include <openssl/opensslconf.h>
+
+#if OPENSSL_VERSION_NUMBER < 0x40000000L && \
+	!defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
+# define OSSL_ENGINE_SUPPORTED
+# include <openssl/engine.h>
+#endif
+#endif
diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
index 0e38c9e802fd..6d689509484f 100644
--- a/lib/rsa/rsa-sign.c
+++ b/lib/rsa/rsa-sign.c
@@ -19,7 +19,7 @@
 #include <openssl/err.h>
 #include <openssl/ssl.h>
 #include <openssl/evp.h>
-#include <openssl/engine.h>
+#include <u-boot/openssl-engine.h>
 
 static int rsa_err(const char *msg)
 {
@@ -101,6 +101,7 @@ err_cert:
 static int rsa_engine_get_pub_key(const char *keydir, const char *name,
 				  ENGINE *engine, EVP_PKEY **evpp)
 {
+#ifdef OSSL_ENGINE_SUPPORTED
 	const char *engine_id;
 	char key_id[1024];
 	EVP_PKEY *key = NULL;
@@ -156,6 +157,10 @@ static int rsa_engine_get_pub_key(const char *keydir, const char *name,
 	*evpp = key;
 
 	return 0;
+#else
+	fprintf(stderr, "rsa-sign compiled without engine support\n");
+	return -ENOTSUP;
+#endif
 }
 
 /**
@@ -230,6 +235,7 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
 				   const char *keyfile,
 				   ENGINE *engine, EVP_PKEY **evpp)
 {
+#ifdef OSSL_ENGINE_SUPPORTED
 	const char *engine_id;
 	char key_id[1024];
 	EVP_PKEY *key = NULL;
@@ -292,6 +298,10 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
 	*evpp = key;
 
 	return 0;
+#else
+	fprintf(stderr, "rsa-sign compiled without engine support\n");
+	return -ENOTSUP;
+#endif
 }
 
 /**
@@ -327,6 +337,7 @@ static int rsa_init(void)
 
 static int rsa_engine_init(const char *engine_id, ENGINE **pe)
 {
+#ifdef OSSL_ENGINE_SUPPORTED
 	const char *key_pass;
 	ENGINE *e;
 	int ret;
@@ -371,14 +382,22 @@ err_set_rsa:
 err_engine_init:
 	ENGINE_free(e);
 	return ret;
+#else
+	fprintf(stderr, "rsa-sign compiled without engine support\n");
+	return -ENOTSUP;
+#endif
 }
 
 static void rsa_engine_remove(ENGINE *e)
 {
+#ifdef OSSL_ENGINE_SUPPORTED
 	if (e) {
 		ENGINE_finish(e);
 		ENGINE_free(e);
 	}
+#else
+	fprintf(stderr, "rsa-sign compiled without engine support\n");
+#endif
 }
 
 static int rsa_sign_with_key(EVP_PKEY *pkey, struct padding_algo *padding_algo,

-- 
2.56.1

