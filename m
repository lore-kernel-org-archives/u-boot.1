Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0009F606A336
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NPClQRYb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sq4b7238
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7C2860FD3;
	Thu, 17 Dec 2026 22:26:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pfMNGo3FkWtp; Thu, 17 Dec 2026 22:26:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 96DF960F8B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546383;
	b=SoQ3bHUj51I0QknkiX7UUdJpDUjZS1CP0dwu0CSgRbi7DrM0sGgKhhxRSZewfG6GCT6w
	 Gkxu05OWKsPKQX/3OLvJzCPNw5ajzcg/+FpIpzh4brhUVjiJVTTixZBSLKx+7Nlxs55W2
	 BVVXYJ+jArK5dt+r0ue18wVVo5cdseNSILC8tYCkX3HICVNgwaFRDcq45OuD/hkDNdsym
	 6W5b7Lez7O7PJtty/4YrbIka1fh5lSF8PuJS8xJsz3AhlukJ/sNgOyTufB96rt83gIIWU
	 uGjeYKDRwAlmKGHuRgAUXHYpfONjtd1cTBxx8ilsAPVDg5jwffGag7DNW4ekzXtz8eQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546383;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XLdV6Q9QeMShCBWsAazLAPnGDLtxY7wr6+c3v2ZveXE=;
	b=FgdOC31ucyb5CFFPgKbwwcz+qrFSc0L2IabAG0X0kFvekK2J1Q8IlyMhXV3awbJQS+Xq
	 +FTv0R+J5/AZp5p+G1HEt+GOgmOG9n+hnGzI5JwzC9L+arIcEZJQS+RH6sWtxFKS4vJhR
	 dodrL0/3tgWxI8/ajXTlri9VbiiXHp3TcUdqpWl1HepxP75o37StZf0IW4DlG7kYFcRty
	 3qxpAp5lFxi+5NDpB4yz4Rm6a/9I87dFZfKncnqItfctOdpqNvs2SPJJq8FzFyYOnoq4K
	 6Kv1vLpgwRvgLqeFoIwGtM6m9Fhi+tZrEI660n3jOVyYM10yyF+gA52WYrIH4YPHUNw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sq4b7238;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546383;
	bh=XLdV6Q9QeMShCBWsAazLAPnGDLtxY7wr6+c3v2ZveXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NPClQRYbYA0Qsvw14aOHpBPqov3S+QE24NPYdf4VohiPcu42PnttGuh0mw4sO1rGt
	 hM5LFpLqQbxvkz1uA6ApLzPhYBi+d/+NoBZKxyzGxvKkKylOY0u3yNMMlT76NwfLh4
	 JulVWfm4As11xnfvFTlJykgY/FqcaW3egm9KTrNFF4ddd1tndmbThITgGOGhBWOMaQ
	 g5ygcDgHLYRW2MOtNx9v7S7omc6E3JLI5h7kWwBKhgps7uN1/sAie8v/60BTHathi1
	 cf5WLjRj5KQEefPG7on6FCVrZXYIxfMajwK/2/4DYsLI8TViPpym4KiQDiKR3CrLnM
	 BBRUtnmEhbX+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96DF960F8B;
	Thu, 17 Dec 2026 22:26:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BFEE3D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A5E0760FA6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aFtXvDwhq85m for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9067060F8B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72e; helo=mail-qk1-x72e.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sq4b7238
Received: from mail-qk1-x72e.google.com (mail-qk1-x72e.google.com
 [IPv6:2607:f8b0:4864:20::72e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9067060F8B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:20 +0000 (UTC)
Received: by mail-qk1-x72e.google.com with SMTP id
 af79cd13be357-94cae523e11so128909485a.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546379; x=1798151179;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XLdV6Q9QeMShCBWsAazLAPnGDLtxY7wr6+c3v2ZveXE=;
 b=sq4b7238naVm+WhuVpH6sXBzcFqCmJSHkJlcm9K+4kT1D1neOBMYenxIPXQZM9bCjk
 iP6wwVrroHJNYb1WIlsBgLJAj//Zu00DsOH0KUxndUMl28kbdu4j+Zm6VHDzSizmVAqG
 Hy6jnO/OG2awoxu4ZIo/nb04R9nG/bmWrvCrnBuzirNZ+EdrGvCH93NRJXD5+4gTkasC
 oRHEBSV4NaUXKJNv7UNDfyjbw2UwOqCzWaNynri42ICpfjhNYFTXEBYAbhOLmlaXpoUu
 FTg/woe3jhQhPdqSFaoajni9mxqhvpkJTBD4Wnwi/hl6BHiAaJiqcdgAdCLy/vJV3pSa
 qnqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546379; x=1798151179;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XLdV6Q9QeMShCBWsAazLAPnGDLtxY7wr6+c3v2ZveXE=;
 b=WefL1/bZUetm6A3nk6KaMS6MuHUsYNbIy40an1hZORXG8feC9L3amaHuRza+Tp/Lnu
 m8cKFesQTmH0PFKct2ppicwcsXbra4cYzV6KimQUZeMsOLDTBrg7PMRjgGQM/i7+w1LL
 SV8X87Xzm7x2jD6hjLNnfWEB6qFrxNGxKhmYaKZp3+1aOYX7mEpV0LsPNr7YEQQme4ae
 NQVOJDeAWHBDvkv7k+6eppGOxGDVxb6tOeCdBsgjH//nQsk6/miMSy9AENdxovlBNHxk
 6a5Ddds1CMv4SAXk40jUwR1+wB0SihR9DblTUeyv5jnSy6FlBU2UymXGkuLMrkiHN6SW
 o6Wg==
X-Gm-Message-State: AB4q+uHTOJBrmg3Y0wILvmzO9voa64Qh1dq9X5sdLuqXBXqaxcaE9Bcj
 9S3LgTiroz6WugvC98/vHq5hJFxPwqWq7NlS4yBFjdy2vYOQCoC37UJuISma2Q==
X-Gm-Gg: AZFdTZfOKlaZ3JSABb/xYL6SHWgtZ4uF8LG8IbJ0pQexrrLEEh91+xvCX6n5kYwIAnZ
 WhOpFQqQQgJ7nqsamRMmpJwBHrHy+hvrEcRAcE52uO9feIY6dCgpFKUSVUmTsB4r7N93Y0X79Tv
 Nypq9paYXE8ixZIAN+fv5JQXRTtKqzlVTKFOfPFyss+OqIqWljK4XtrS7heBrw/qmjLID9jmQUQ
 qeZWsT5hiy/L3OO+wWaPRyeHWde7RaJCm9X98LNWYKiIHk2xUYI4UFZM+UoNVpkG20454358x0v
 4urfFAgiJLafT83SrreLVsHdWA5jRMVvJzbRm/mGSRVEqscyDZftb2k9/uOAv9oe8onQum4YeqO
 fGiZcwe0T2q6xq101ng0NGQxu+dEoS/NT/Mhsi+VPZSYFwys6voJQWP5//ulVuLlDY0OKXOhP3t
 Bw4xa349ghtieUg3KJCoVzsQna8rKDhuTzLGE1E+6Td5zs8oYAUYZ2P+tJmGu0LDRKgoQYBOgbo
 MdPmhIFcyV8tML2QmlHWK+31D8Mo0iHvj/rjYsYdyh/iY37KPuutON29SWFNMocMsD7bKOrH6mt
 SRldpSnJ1tsHz5T4ww2VP69nvBWgcjdzTiPEUXa4UDLSkYH+hJgXDYHNQoN/zjbwyi3FjA==
X-Received: by 2002:a05:620a:414f:b0:94b:93a8:6acc with SMTP id
 af79cd13be357-94f122e5eeemr640637785a.46.1797546379157; 
 Thu, 17 Dec 2026 14:26:19 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:18 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Subject: [PATCH 09/25] mbedtls: Use multipart PSA operations for the digest
 shims
Date: Thu, 17 Dec 2026 17:24:06 -0500
Message-Id: <20261217222424.834621-10-raymondmaoca@gmail.com>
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

Replace the old MD5 and SHA contexts with psa_hash_operation_t and
share initialization, finish and error handling. Keep the existing
watchdog-aware chunking and the native contexts for other backends.

The void hash entry points cannot propagate an error. Abort a failed
operation and stop boot to prevent use of an invalid digest.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 include/u-boot/md5.h    |  4 ++--
 include/u-boot/sha1.h   |  5 ++---
 include/u-boot/sha256.h |  5 ++---
 include/u-boot/sha512.h |  6 +++---
 lib/mbedtls/hash.h      | 32 ++++++++++++++++++++++++++++++++
 lib/mbedtls/md5.c       |  9 ++++-----
 lib/mbedtls/sha1.c      |  9 ++++-----
 lib/mbedtls/sha256.c    |  9 ++++-----
 lib/mbedtls/sha512.c    | 23 ++++++++++++-----------
 9 files changed, 65 insertions(+), 37 deletions(-)
 create mode 100644 lib/mbedtls/hash.h

diff --git a/include/u-boot/md5.h b/include/u-boot/md5.h
index 2a52e169051..b554be11b36 100644
--- a/include/u-boot/md5.h
+++ b/include/u-boot/md5.h
@@ -9,7 +9,7 @@
 #include <linux/kconfig.h>
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-#include <mbedtls/md5.h>
+#include <psa/crypto.h>
 #endif
 #include "compiler.h"
 
@@ -17,7 +17,7 @@
 #define MD5_DEF_CHUNK_SZ 0x10000
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-typedef mbedtls_md5_context MD5Context;
+typedef psa_hash_operation_t MD5Context;
 #else
 typedef struct MD5Context {
 	__u32 buf[4];
diff --git a/include/u-boot/sha1.h b/include/u-boot/sha1.h
index c2d62e9cf0f..8f082e4009a 100644
--- a/include/u-boot/sha1.h
+++ b/include/u-boot/sha1.h
@@ -18,8 +18,7 @@
 #include <linux/types.h>
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-#include "mbedtls_options.h"
-#include <mbedtls/sha1.h>
+#include <psa/crypto.h>
 #endif
 
 #ifdef __cplusplus
@@ -39,7 +38,7 @@ extern "C" {
 extern const uint8_t sha1_der_prefix[];
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-typedef mbedtls_sha1_context sha1_context;
+typedef psa_hash_operation_t sha1_context;
 #else
 /**
  * \brief	   SHA-1 context structure
diff --git a/include/u-boot/sha256.h b/include/u-boot/sha256.h
index 2d86508332e..dcdc79a728e 100644
--- a/include/u-boot/sha256.h
+++ b/include/u-boot/sha256.h
@@ -7,8 +7,7 @@
 #include <linux/types.h>
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-#include "mbedtls_options.h"
-#include <mbedtls/sha256.h>
+#include <psa/crypto.h>
 #endif
 
 #define SHA224_SUM_LEN	28
@@ -21,7 +20,7 @@ extern const uint8_t sha256_der_prefix[];
 #define CHUNKSZ_SHA256	(64 * 1024)
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-typedef mbedtls_sha256_context sha256_context;
+typedef psa_hash_operation_t sha256_context;
 #else
 typedef struct {
 	uint32_t total[2];
diff --git a/include/u-boot/sha512.h b/include/u-boot/sha512.h
index f5757bce544..46bbdbc0cb1 100644
--- a/include/u-boot/sha512.h
+++ b/include/u-boot/sha512.h
@@ -5,7 +5,7 @@
 #include <linux/types.h>
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-#include <mbedtls/sha512.h>
+#include <psa/crypto.h>
 #endif
 
 #define SHA384_SUM_LEN          48
@@ -18,8 +18,8 @@
 #define CHUNKSZ_SHA512	(16 * 1024)
 
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_CRYPTO)
-typedef mbedtls_sha512_context sha384_context;
-typedef mbedtls_sha512_context sha512_context;
+typedef psa_hash_operation_t sha384_context;
+typedef psa_hash_operation_t sha512_context;
 #else
 typedef struct {
 	uint64_t state[SHA512_SUM_LEN / 8];
diff --git a/lib/mbedtls/hash.h b/lib/mbedtls/hash.h
new file mode 100644
index 00000000000..7b7cea0ad4b
--- /dev/null
+++ b/lib/mbedtls/hash.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+#ifndef UBOOT_PSA_HASH_H
+#define UBOOT_PSA_HASH_H
+
+#include <vsprintf.h>
+#include <psa/crypto.h>
+
+/* The legacy void entry points must never return an invalid digest. */
+static inline void hash_check(psa_hash_operation_t *op, psa_status_t status)
+{
+	if (status != PSA_SUCCESS) {
+		psa_hash_abort(op);
+		panic("PSA hash failed (%d)", (int)status);
+	}
+}
+
+static inline void hash_start(psa_hash_operation_t *op, psa_algorithm_t alg)
+{
+	*op = psa_hash_operation_init();
+	hash_check(op, psa_crypto_init());
+	hash_check(op, psa_hash_setup(op, alg));
+}
+
+static inline void hash_finish(psa_hash_operation_t *op, u8 *out, size_t size)
+{
+	size_t len;
+
+	hash_check(op, psa_hash_finish(op, out, size, &len));
+	if (len != size)
+		panic("Incorrect PSA digest length");
+}
+#endif
diff --git a/lib/mbedtls/md5.c b/lib/mbedtls/md5.c
index 04388fce249..a9ee512e8a0 100644
--- a/lib/mbedtls/md5.c
+++ b/lib/mbedtls/md5.c
@@ -11,22 +11,21 @@
 #include <watchdog.h>
 #endif /* USE_HOSTCC */
 #include <u-boot/md5.h>
+#include "hash.h"
 
 void MD5Init(MD5Context *ctx)
 {
-	mbedtls_md5_init(ctx);
-	mbedtls_md5_starts(ctx);
+	hash_start(ctx, PSA_ALG_MD5);
 }
 
 void MD5Update(MD5Context *ctx, unsigned char const *buf, unsigned int len)
 {
-	mbedtls_md5_update(ctx, buf, len);
+	hash_check(ctx, psa_hash_update(ctx, buf, len));
 }
 
 void MD5Final(unsigned char digest[16], MD5Context *ctx)
 {
-	mbedtls_md5_finish(ctx, digest);
-	mbedtls_md5_free(ctx);
+	hash_finish(ctx, digest, 16);
 }
 
 void md5_wd(const unsigned char *input, unsigned int len,
diff --git a/lib/mbedtls/sha1.c b/lib/mbedtls/sha1.c
index 2aee5037795..e53897ac4a7 100644
--- a/lib/mbedtls/sha1.c
+++ b/lib/mbedtls/sha1.c
@@ -10,6 +10,7 @@
 #endif /* USE_HOSTCC */
 #include <string.h>
 #include <u-boot/sha1.h>
+#include "hash.h"
 
 const u8 sha1_der_prefix[SHA1_DER_LEN] = {
 	0x30, 0x21, 0x30, 0x09, 0x06, 0x05, 0x2b, 0x0e,
@@ -18,20 +19,18 @@ const u8 sha1_der_prefix[SHA1_DER_LEN] = {
 
 void sha1_starts(sha1_context *ctx)
 {
-	mbedtls_sha1_init(ctx);
-	mbedtls_sha1_starts(ctx);
+	hash_start(ctx, PSA_ALG_SHA_1);
 }
 
 void sha1_update(sha1_context *ctx, const unsigned char *input,
 		 unsigned int length)
 {
-	mbedtls_sha1_update(ctx, input, length);
+	hash_check(ctx, psa_hash_update(ctx, input, length));
 }
 
 void sha1_finish(sha1_context *ctx, unsigned char output[SHA1_SUM_LEN])
 {
-	mbedtls_sha1_finish(ctx, output);
-	mbedtls_sha1_free(ctx);
+	hash_finish(ctx, output, SHA1_SUM_LEN);
 }
 
 void sha1_csum_wd(const unsigned char *input, unsigned int ilen,
diff --git a/lib/mbedtls/sha256.c b/lib/mbedtls/sha256.c
index 59edcb517df..9826e52977a 100644
--- a/lib/mbedtls/sha256.c
+++ b/lib/mbedtls/sha256.c
@@ -9,6 +9,7 @@
 #include <cyclic.h>
 #endif /* USE_HOSTCC */
 #include <u-boot/sha256.h>
+#include "hash.h"
 
 #include <mbedtls/md.h>
 
@@ -24,20 +25,18 @@ const u8 sha256_der_prefix[SHA256_DER_LEN] = {
 
 void sha256_starts(sha256_context *ctx)
 {
-	mbedtls_sha256_init(ctx);
-	mbedtls_sha256_starts(ctx, 0);
+	hash_start(ctx, PSA_ALG_SHA_256);
 }
 
 void
 sha256_update(sha256_context *ctx, const uint8_t *input, uint32_t length)
 {
-	mbedtls_sha256_update(ctx, input, length);
+	hash_check(ctx, psa_hash_update(ctx, input, length));
 }
 
 void sha256_finish(sha256_context *ctx, uint8_t digest[SHA256_SUM_LEN])
 {
-	mbedtls_sha256_finish(ctx, digest);
-	mbedtls_sha256_free(ctx);
+	hash_finish(ctx, digest, SHA256_SUM_LEN);
 }
 
 int sha256_hmac(const unsigned char *key, int keylen,
diff --git a/lib/mbedtls/sha512.c b/lib/mbedtls/sha512.c
index 5615248cb91..3df8dc331db 100644
--- a/lib/mbedtls/sha512.c
+++ b/lib/mbedtls/sha512.c
@@ -10,6 +10,7 @@
 #endif /* USE_HOSTCC */
 #include <compiler.h>
 #include <u-boot/sha512.h>
+#include "hash.h"
 
 const u8 sha384_der_prefix[SHA384_DER_LEN] = {
 	0x30, 0x41, 0x30, 0x0d, 0x06, 0x09, 0x60, 0x86,
@@ -25,44 +26,44 @@ const u8 sha512_der_prefix[SHA512_DER_LEN] = {
 
 void sha384_starts(sha512_context *ctx)
 {
-	mbedtls_sha512_init(ctx);
-	mbedtls_sha512_starts(ctx, 1);
+	hash_start(ctx, PSA_ALG_SHA_384);
 }
 
 void
 sha384_update(sha512_context *ctx, const uint8_t *input, uint32_t length)
 {
-	mbedtls_sha512_update(ctx, input, length);
+	hash_check(ctx, psa_hash_update(ctx, input, length));
 }
 
 void sha384_finish(sha512_context *ctx, uint8_t digest[SHA384_SUM_LEN])
 {
-	mbedtls_sha512_finish(ctx, digest);
-	mbedtls_sha512_free(ctx);
+	hash_finish(ctx, digest, SHA384_SUM_LEN);
 }
 
 void sha384_csum_wd(const unsigned char *input, unsigned int length,
 		    unsigned char *output, unsigned int chunk_sz)
 {
-	mbedtls_sha512(input, length, output, 1);
+	sha512_context ctx;
+
+	sha384_starts(&ctx);
+	sha384_update(&ctx, input, length);
+	sha384_finish(&ctx, output);
 }
 
 void sha512_starts(sha512_context *ctx)
 {
-	mbedtls_sha512_init(ctx);
-	mbedtls_sha512_starts(ctx, 0);
+	hash_start(ctx, PSA_ALG_SHA_512);
 }
 
 void
 sha512_update(sha512_context *ctx, const uint8_t *input, uint32_t length)
 {
-	mbedtls_sha512_update(ctx, input, length);
+	hash_check(ctx, psa_hash_update(ctx, input, length));
 }
 
 void sha512_finish(sha512_context *ctx, uint8_t digest[SHA512_SUM_LEN])
 {
-	mbedtls_sha512_finish(ctx, digest);
-	mbedtls_sha512_free(ctx);
+	hash_finish(ctx, digest, SHA512_SUM_LEN);
 }
 
 void sha512_csum_wd(const unsigned char *input, unsigned int ilen,
-- 
2.25.1

