Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F05606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e6YX2DPo;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=Y0Or93/k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CFE840D3F;
	Thu, 10 Dec 2026 22:00:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iHao9Jp4JSk4; Thu, 10 Dec 2026 22:00:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0117640D2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796940024;
	b=XbYh8bXTc+h8wQLVbvm4EvLc8z3Hcpx0iFwaO9ynmjVfsxIl+aDMYJJfvZmYgJuBcT/7
	 JfmKN3dAXtKNUYCESdSnRcuwuPm8RT9s/3mjQZpWxBuJt8ZFQ12GV7A4+HMdl21dt4ftc
	 l8yKZxKz9MOFndeXKc2q6XVTHkJeACFPQvd1ssiASfjQgaHWVpfCTuh0Zjo60/pKXblTY
	 VDac6E+S6xOfQTwy1d0hsryq22DWy4lpKcffEme73Y3BkyEAjc0TKakQA9I+9zalMVeOe
	 2DQUQ0Aj7KZJLMup8z1JOJSR/vgCxxrkoZdzA5N5xcWbkOM5YPHgP0B9eTksGEh1oFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796940024;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3vnw0uRcZ/ifAQAcfI1A02jWicwsoeYjBEumlTEi1DY=;
	b=ldu14QrTKaFr5zs20tRyAm4nZDy+hwre4VmonrdhaJ8t18DXkjjxGznHj25WaCfjtbmW
	 mFCFw7EitzRVWO6YIO34lHOSoqBZ272F6VVqOnVGYOZsEQwZ1WGKU8crZBteL1KrXEAr9
	 Q/LgvQ498NsjaQ++LVVIt9aOzcL43m/2IJuk1lwI+khKrWPZXX80rP4s32bsBPlZ1f+yd
	 Xht1AUZSsbZu6A7Lb8/mRM5UVYT6B50PVcIxh84yFvIREM1Affpa25MHWRv0gFrewcC0c
	 czKaCNvcvBss9L9U6VyZlaiLeEGhnZtrLpmZBpaOjYM4Vs7os7RcsG8okeP1GUYcwdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b="Y0Or93/k";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796940024;
	bh=3vnw0uRcZ/ifAQAcfI1A02jWicwsoeYjBEumlTEi1DY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e6YX2DPoyMdbFBH415A0PNpImFDZXXIxtzTpE61l9x2yGk6/tWCkjFOpJ+ZKsdm1B
	 rLtvngKgtcWp7vWpwDD7HRlh62lP8yJrHQC9nl6ogyJL8AeNcQapg+ZS49CvJsjb42
	 i31nZkAiszv5ew/6egOcwxq/10bNXwLnj8i5E0REcLtvVEPmXMd1P19guTrt11CXZt
	 ZxkLgxmlH8Bq5SmTmQua74MhnIdtSEZS22ZLnO3XvqJCZ96/5SYpBCvJp9UJR5E66C
	 YCwWWJVypXa1pb+FTs3FH2W7RqrVOoNei1mPeSwWTDm7jAKlzCT7TWBlvDnQdVNJMi
	 5YcFewBjal4/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0117640D2C;
	Thu, 10 Dec 2026 22:00:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 02AEF364
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:00:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DC2E640D2C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:00:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VbiAZho5NKIb for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 22:00:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4DF5240D27
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:7ff8::190e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:7ff8::190e; helo=smtp-190e.mail.infomaniak.ch;
 envelope-from=foss+uboot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net
 header.a=rsa-sha256 header.s=20231125 header.b=Y0Or93/k
Received: from smtp-190e.mail.infomaniak.ch (smtp-190e.mail.infomaniak.ch
 [IPv6:2001:1600:19:7ff8::190e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4DF5240D27
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:00:19 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:7:10::a6c])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlmh9099Cz1kK;
 Thu, 10 Dec 2026 22:54:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1796939672;
 bh=3vnw0uRcZ/ifAQAcfI1A02jWicwsoeYjBEumlTEi1DY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Y0Or93/kinFOnKhCEYOP+DcOKgsK5iHa59y0IUucLlcdpGr/lJkuZEMrY3Bsuit8D
 Jvb2YeL4omi+T8ksOEbaSlVbvmY0SivT5wiiL8+BrK8VJyqISng6tJ6fYqhInNBh57
 JVjQRU7XgaaNkJiLx2OBZF6Ug1Fq9//ldv+1w96VBmQy4/dWIJpSkCTf3kd/ryZC1h
 Q2lDK97sAq7dq6xsqvJL3j4e0ZPGQ4rELji3Gz1ANXE2xoCnpkG2SDATUxSvrOHpQ+
 ymSIctR9K2OQedoA0bOVO7buowaBxpCu/LZeicpEfqyN8CAGUVYssYYUWzqzTZN9lV
 s84mgxF9STSUw==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jlmh74bBKzf6F; Thu, 10 Dec 2026 22:54:31 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 10 Dec 2026 22:54:20 +0100
Subject: [PATCH v3 2/5] lib: rsa: drop support for engines when OpenSSL
 doesn't support them
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-openssl-no-engine-v3-2-8c7778864ed3@cherry.de>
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

OpenSSL 1.x-based and OpenSSL 3.x-based (without the trick from Fedora,
and without OPENSSL_NO_ENGINE set) distros should not change in behavior
(or at best, simply build again, without engine support).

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
Reported-by: Eddie Kovsky <ekovsky@redhat.com>
Reported-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 include/u-boot/openssl-engine.h | 11 +++++++++++
 lib/rsa/rsa-sign.c              | 21 ++++++++++++++++++++-
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/include/u-boot/openssl-engine.h b/include/u-boot/openssl-engine.h
new file mode 100644
index 000000000000..976ea5aa887c
--- /dev/null
+++ b/include/u-boot/openssl-engine.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+#ifndef __U_BOOT_OPENSSL_ENGINE_H__
+#define __U_BOOT_OPENSSL_ENGINE_H__
+
+#include <openssl/opensslconf.h>
+
+#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE)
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

