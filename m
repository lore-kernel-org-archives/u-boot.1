Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD46606A682
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 09:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=at3WUgKP;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=dwnQkR2t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C59326177B;
	Thu,  3 Dec 2026 09:57:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H_9YPXE8LgI6; Thu,  3 Dec 2026 09:57:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AD4F161745
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796291847;
	b=gHo+sNcGvjBVMYdrh2V5H9qLzwuEro/9upfCIoit9+yaNwKDjiAPSZ0rLEmKp9/J1jMJ
	 6EPMmvgN4d9+ivG2Q8CTIQoiuMlRWhHqxVifu9HVLGM4C4vEnHofLCIMjjcSlQZ8HdpUJ
	 BGkVe1jpaCQtDaqyhPSRM5vc1FYJhh5cFpiF3QJkqYIt39vyTvNqQaK9VME190oadpNVX
	 14DQqW69l1M72vDhmUUwrZAO2rhpxGHVYxPmj0eHClQABYZcMxSRokZ7dxXrCiLFvPDJh
	 b5XLia1ayR/CKybskHBR5+5oFI2lI20emE0WldDKSGSKwWDfHchpZOxpg/gY8rck8nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796291847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WJflOeORQRpmZWLguO1YdZM09Vv9FAxxYVsl6erP18I=;
	b=AEvctRWHHhe1zZxDAqlKnUvKQZT6qIgK6mSa+giVkP72o2NNcaSkNtDAEip1+2Z2s1Ik
	 tXuQrKujnRq3HHBxdKxXb9nJ9RGVTCKBezMGzD3+qzMD4vaD4+HigLft9Q+pPttSJpVgg
	 n6s6iJOvwRZrlIIkyEcjkvvvdYGhrHXuQN+pS0ybL5yV/SZGk4Bo6eL34iFJHUpRaW1Lk
	 W8Gy+4u2rjHTpTPhukoScyK05Kfzmc+nLH6wf0G3i0Aj1V28EOcH0cfJMy8x4xqqsHGih
	 ALO/kUTfL/i0yzdRNfWStPBMzlTyuQxA6PulJwFmXd5Xbqvxkx7pBQwIQIEFyrXYKtQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796291847;
	bh=WJflOeORQRpmZWLguO1YdZM09Vv9FAxxYVsl6erP18I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=at3WUgKPIQka/KwxyVQpDtMeGbxd2aMebqgtbY9EAJgQmlVSl+sSaWKh9p+af/sZF
	 bRDKest2LjIMOYGjLkjsG3H0t5FWyxbOsS8gZGdGg8ZfpUvH1M38po81hpy9eTz5cS
	 2ZDKVrnBJ5b9nOr31z6UNpgndcWN8aMUI5p9p5+BnlAFEOz1JktBx5hY68xKIdgHQO
	 mFtPlQbWSMb0rTAXb0DlRfBwb+lq3pfix7d/gij5tG39hRrjGHW+haLYSXl1r7jtKU
	 OicW7su3+mINOA1zR6UfqMVs23LMISmTaa9FZ0JXeCgpinjeDgSejS2uzX7qQDnEg7
	 UbZsrlmRgZACg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD4F161745;
	Thu,  3 Dec 2026 09:57:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EB2E396F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DC8F285E96
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m62cSWqsYBuo for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 09:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 795F185E91
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.125.25.11
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.25.11;
 helo=smtp-190b.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=dwnQkR2t
Received: from smtp-190b.mail.infomaniak.ch (smtp-190b.mail.infomaniak.ch
 [185.125.25.11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 795F185E91
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 09:57:18 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch
 [10.7.10.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jg95j1tn4ztFN;
 Thu,  3 Dec 2026 10:57:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796291832;
 bh=WJflOeORQRpmZWLguO1YdZM09Vv9FAxxYVsl6erP18I=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=dwnQkR2tABQI+mREQ6TrOz/tfck2M9Kt8Jy185mjj5ueAoqEaubKA0yLx2NYoMllF
 13afb6GzggnP5/u8H9Bc2TbZgnmcJTmGYRNpEuo752JXb9u6GBOsvkvolxGRNuguLP
 WSD6QCm00MWvYQPN8ULmEqHk0Xp5xBD1reOlm1mJFQJ4Xu5YmvJ8arbZFBRoDm0WUS
 xJUkqIqUhuIkLSmV47tvh4CG2AJ6lWI5RCTuyU9F623/gFlafDathBLPlfFg6KZPHk
 OYWQpTAUFXHDzzyr/9/fpfWuXK+FvZq4aYVi7SULI26n2dttyY2WOSjkV4KgiexO1u
 gwraC2wHV0X4g==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jg95g5VzDzTYj; Thu,  3 Dec 2026 10:57:11 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 03 Dec 2026 10:56:50 +0100
Subject: [PATCH 2/4] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-openssl-no-engine-v1-2-bf7928ad90ac@cherry.de>
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
In-Reply-To: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
 lib/rsa/rsa-sign.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/lib/rsa/rsa-sign.c b/lib/rsa/rsa-sign.c
index 0e38c9e802fd..82dd161155ee 100644
--- a/lib/rsa/rsa-sign.c
+++ b/lib/rsa/rsa-sign.c
@@ -19,7 +19,10 @@
 #include <openssl/err.h>
 #include <openssl/ssl.h>
 #include <openssl/evp.h>
-#include <openssl/engine.h>
+#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) && !defined(OPENSSL_NO_DEPRECATED_3_0)
+# define OSSL_ENGINE_SUPPORTED
+# include <openssl/engine.h>
+#endif
 
 static int rsa_err(const char *msg)
 {
@@ -101,6 +104,7 @@ err_cert:
 static int rsa_engine_get_pub_key(const char *keydir, const char *name,
 				  ENGINE *engine, EVP_PKEY **evpp)
 {
+#ifdef OSSL_ENGINE_SUPPORTED
 	const char *engine_id;
 	char key_id[1024];
 	EVP_PKEY *key = NULL;
@@ -156,6 +160,10 @@ static int rsa_engine_get_pub_key(const char *keydir, const char *name,
 	*evpp = key;
 
 	return 0;
+#else
+	fprintf(stderr, "rsa-sign compiled without engine support\n");
+	return -ENOTSUP;
+#endif
 }
 
 /**
@@ -230,6 +238,7 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
 				   const char *keyfile,
 				   ENGINE *engine, EVP_PKEY **evpp)
 {
+#ifdef OSSL_ENGINE_SUPPORTED
 	const char *engine_id;
 	char key_id[1024];
 	EVP_PKEY *key = NULL;
@@ -292,6 +301,10 @@ static int rsa_engine_get_priv_key(const char *keydir, const char *name,
 	*evpp = key;
 
 	return 0;
+#else
+	fprintf(stderr, "rsa-sign compiled without engine support\n");
+	return -ENOTSUP;
+#endif
 }
 
 /**
@@ -327,6 +340,7 @@ static int rsa_init(void)
 
 static int rsa_engine_init(const char *engine_id, ENGINE **pe)
 {
+#ifdef OSSL_ENGINE_SUPPORTED
 	const char *key_pass;
 	ENGINE *e;
 	int ret;
@@ -371,14 +385,22 @@ err_set_rsa:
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

