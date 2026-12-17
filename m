Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFC4606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U9UOGzxE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4Y8Gfok
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F16C782280;
	Thu, 17 Dec 2026 22:27:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V7A7OeFt-Jjg; Thu, 17 Dec 2026 22:27:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3137B820A0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546423;
	b=PodY3RZaHXV9SwfEG/Uw9kbAEWyqEXvSpt/d8tA/rdbnfZ5M/Gg8ZthSMLvQP7frPWfI
	 WhFBg8DQFZTBV78LSccn+w7Msm+6HLIGoQThtCjc07bCCfugWiUK9ZQsXWoGoVA5CbN9D
	 6ZmI1xS1uzNMTV2ZMDJ0rMTSQEev3J+12+jlxdP4weQ+5xJXhxanHQEvIVos+r0UFPSin
	 +1STYckr8YbbyjHjxMhAYZpCt25wJsshq9v9LQJO7ScIXuwucnUqmTTc7lnu8+PmBhqp8
	 /uCXTqqIIsWr8nzeW76CC38+JSDTUloNfnA1mMEOC1mZ2oWZrn9kb45pqbWngs71OQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546423;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rXLmDUKq1LMrp7xkbAq6FTREFi9mTgWdMjT4vVJlZfY=;
	b=YNdOnSJAC7F96EOUmc7e8t/RaBD9mSo33Ybk0nGuvf+wHKRSsB7j3IBOkMq4z1uLrlKQ
	 jQz9dGMafom0XH8JbiluVetkb1V8bslTRp78FlKveniJBCeu0Cau2CYYyHDH+n1uGQ2Af
	 5+ahzn3ag/XDvuBV7rYJ+GFjZYJuxJviMWoIKKXhRHjBtov5KIgRSLi46zVMgB+6COOCk
	 NC4VsRoJMMlNYzpelVZkVZHIE0nYnvOrLM+QrvNciv892O9aBb/wygXjTPIe/5Wm6kyAj
	 o0+2LrvDVCOXe4PlXU/hqXIxw5rmoAFg49a9OGyadlQstvLJH289pHZTcuehZ8gSYew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546423;
	bh=rXLmDUKq1LMrp7xkbAq6FTREFi9mTgWdMjT4vVJlZfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=U9UOGzxEA5fHZQNfEqVjPGChBJw9I70t3zekdWmIiFe76C30VR4RWZg+6EZjh6F6P
	 pCYqETZexnxldQvLBv1aZ68Uqlrq8J38N6a2XhoUsI7grhuo9OpOaqjlFp95nbc0qK
	 Yh9Bqt5E88iUcjvla/TRHaCS9dvQRNkCRAnPWd774Wms8TUwzgUSwZng38Klsgvesg
	 D95oecvdd5M+D8IojP/fXF+sufj7mbm+XrMvQwa0eTrTXpmYNyL0rkPxPsuf83w/HM
	 goHs1VblwH8zlvLOg4PH61yR0mtlQzbzaln9MwSMzEC/M/wFLq+/ijYeRkc78RIe67
	 RYEYrNOoUURHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3137B820A0;
	Thu, 17 Dec 2026 22:27:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E95E2B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2BC42402AE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wbMPDUa6lERH for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:27:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5EBE540286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::734"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::734; helo=mail-qk1-x734.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=D4Y8Gfok
Received: from mail-qk1-x734.google.com (mail-qk1-x734.google.com
 [IPv6:2607:f8b0:4864:20::734])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5EBE540286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:00 +0000 (UTC)
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-93f2049ea7aso94432785a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546419; x=1798151219;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rXLmDUKq1LMrp7xkbAq6FTREFi9mTgWdMjT4vVJlZfY=;
 b=D4Y8GfokmN0aWhVdaGh1KB4r+EG5Se31MirjvgJv3ICgTNDEeLObE7ErkPR4Y9C75f
 uBTV+KIN5lMfNcvMRQJqW0cyc9J6Ye1vTnWHlguHEGULP2u63l1W1Mgjr5ZrkwzTxyyA
 mfxoioenTLN55dQveQmqYnEY11NwXMSi3pkQYLpeNzaaGMFl65MEVOFqlxpTNHX1AXb6
 GZofBER/viiX7jtK7L0qebAt9Z6fJMLjuxEeUFSWc1wv0AcHIJl6P6xtHxKqLkciipTu
 0BQg/FOUxHaKnCre5TmTjLzrdj15M/V8Fn8taKLu9sy97qtE7/MQi/s1vKzrkiBi1rmE
 myDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546419; x=1798151219;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rXLmDUKq1LMrp7xkbAq6FTREFi9mTgWdMjT4vVJlZfY=;
 b=lz77fFnwpnzchNfDu5eRe5TIn6/8JhHEU2G6upjNugtraDj3lfV8IaMPF+w6dKa+mS
 frEx509TODX4TSwQCoqeynFIHblSN8ATm6DZMC8uwGhnt31B0P758gaG2GTu1E7JxsjX
 nd0fCQVRYQGiFhTGHhIGP9gsDyh/FRi/gta+T7jco4kh7Kq1Un0ot4RFZQnsVljgK3Ou
 hZfeWRFNOIoXPHRl8IJcRjs3F44l6XrciTN/WHNOVLGipeOOmgY3DhUqAcOI4HTr2H2I
 VrcUvZHQkvlbE5qrqKhnFQBzkHAJr7C1+uL17csTK36tTulGqBhW4Fcvg84U/NHu5k4u
 0XPg==
X-Gm-Message-State: AB4q+uFWvq5VqE7e6v+UoJfNDm4P5QNXjofjrH1mbUSOhoroxv9PO6Lx
 2hfyryW583KSMWzd6ofPouIySSEtr2KjUS4xF0tUGGbLumBW3a+UAK2gW57MsA==
X-Gm-Gg: AZFdTZc2UA1jGl5Kc+gUeAwuKvm3q60f0SRAmewt9UL8yP28NRF63olQdECMBWzSgo2
 rkdScNruGuGAJckPL6U6k5NxMOXMqzk+KiOreiEmIFbpcjsfwwWCc8nPofMX5eV59u7KwN7TnAY
 yBY2ooOvF5FNi2KLkmDDAV27veOTaKbQRl3fkiuqlGtcV6A3VZ2+XOX4JqgTzN2SbM3+2voHdIy
 XzXD0iBDOLRACw8w1Q70VdaxSqKLFQZmGWXxDW5WOH4KKg3p99By7PDzU2TO/AO1bsQGFwJGvcF
 vep8FFwZo4BQNeybZruUzfURX+Q5fTDSn+6a3zzZ04MGd3ThZAdsL3sjeuU1Nu8uZhDv+IE0sU/
 9MZV9TLAVBGnwF82fyXXBD3FXsHJtoBkOX/YoRSQ+HTUsvBroqQFT6unGbmTqWgBq3VW94QsvoR
 c/3IoK6NsJqxN8tN3wqUg4Xps35RdoNg9ZzMpS18dxt5WpQhq8r4UJ7zNc/rBBDnonMlL5pKMhr
 /+cjRMURBWt/j67JJ45XaG3osuwQVlxBcRfHK49yBz9BSgN1kyoSU0aoOjPrDp1alq15bxkiAag
 Xm129DEe1nk4CaY9ZrNZ2sT2IKJ5rkq7h+vRgb797lIZOM8LtWpyC/03JeD76I1Tg5cZIA==
X-Received: by 2002:a05:620a:6f09:b0:94e:4830:40a5 with SMTP id
 af79cd13be357-94f13843dd6mr590351185a.65.1797546418813; 
 Thu, 17 Dec 2026 14:26:58 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:58 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 21/25] mbedtls: Adapt PKCS#7 parsing and drop private access
Date: Thu, 17 Dec 2026 17:24:18 -0500
Message-Id: <20261217222424.834621-22-raymondmaoca@gmail.com>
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

Use the X.509 OID lookup and initialize PSA before parsing signed
data. Map parse failures to valid error pointers so EFI callers do
not dereference an out-of-range MbedTLS error.

The PKCS#7 and Microsoft content adapters now use public declarations.
Remove the last includes of the private-access override and drop it.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 include/crypto/mscode.h            |  1 -
 include/crypto/pkcs7_parser.h      |  2 --
 lib/mbedtls/pkcs7_parser.c         |  8 ++++++--
 lib/mbedtls/port/mbedtls_options.h | 23 -----------------------
 4 files changed, 6 insertions(+), 28 deletions(-)
 delete mode 100644 lib/mbedtls/port/mbedtls_options.h

diff --git a/include/crypto/mscode.h b/include/crypto/mscode.h
index 55501c22acb..678e69001b9 100644
--- a/include/crypto/mscode.h
+++ b/include/crypto/mscode.h
@@ -10,7 +10,6 @@
 #include <crypto/hash_info.h>
 #endif
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509)
-#include "mbedtls_options.h"
 #include <mbedtls/asn1.h>
 #include <mbedtls/oid.h>
 #endif
diff --git a/include/crypto/pkcs7_parser.h b/include/crypto/pkcs7_parser.h
index fd1e48da09e..97bd2959204 100644
--- a/include/crypto/pkcs7_parser.h
+++ b/include/crypto/pkcs7_parser.h
@@ -12,9 +12,7 @@
 #include <crypto/pkcs7.h>
 #include <crypto/x509_parser.h>
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509)
-#include "mbedtls_options.h"
 #include <mbedtls/pkcs7.h>
-#include <library/x509_internal.h>
 #include <mbedtls/asn1.h>
 #include <mbedtls/oid.h>
 #endif
diff --git a/lib/mbedtls/pkcs7_parser.c b/lib/mbedtls/pkcs7_parser.c
index bf8ee17b5b8..5d262305509 100644
--- a/lib/mbedtls/pkcs7_parser.c
+++ b/lib/mbedtls/pkcs7_parser.c
@@ -286,7 +286,7 @@ static int x509_populate_sinfo(struct pkcs7_message *msg,
 	 * No information related to public key algorithm under MbedTLS signer
 	 * info. Assume that we are using RSA.
 	 */
-	ret = mbedtls_oid_get_md_alg(&mb_sinfo->alg_identifier, &md_alg);
+	ret = mbedtls_x509_oid_get_md_alg(&mb_sinfo->alg_identifier, &md_alg);
 	if (ret)
 		goto out_err_sinfo;
 	s->pkey_algo = "rsa";
@@ -441,6 +441,9 @@ struct pkcs7_message *pkcs7_parse_message(const void *data, size_t datalen)
 	struct x509_certificate **cert;
 	struct pkcs7_signed_info **sinfos;
 
+	if (psa_crypto_init())
+		return ERR_PTR(-EIO);
+
 	msg = kzalloc(sizeof(*msg), GFP_KERNEL);
 	if (!msg) {
 		ret = -ENOMEM;
@@ -496,6 +499,7 @@ parse_fail:
 	mbedtls_pkcs7_free(&pkcs7_ctx);
 	pkcs7_free_message(msg);
 out_no_msg:
-	msg = ERR_PTR(ret);
+	/* Library error codes can be outside the ERR_PTR range. */
+	msg = ERR_PTR(ret == -ENOMEM ? -ENOMEM : -EBADMSG);
 	return msg;
 }
diff --git a/lib/mbedtls/port/mbedtls_options.h b/lib/mbedtls/port/mbedtls_options.h
deleted file mode 100644
index 885ed6990b6..00000000000
--- a/lib/mbedtls/port/mbedtls_options.h
+++ /dev/null
@@ -1,23 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0+ */
-/*
- * Internal build options for MbedTLS
- *
- * Copyright (c) 2025 Linaro Limited
- * Author: Raymond Mao <raymond.mao@linaro.org>
- */
-
-#ifndef _MBEDTLS_OPT_H
-#define _MBEDTLS_OPT_H
-
-/*
- * FIXME:
- * U-Boot/MbedTLS port requires to access a few of members which are defined
- * as private in MbedTLS context.
- * E.g: x509_internal.h, mbedtls_sha256_context and mbedtls_sha1_context.
- * MBEDTLS_ALLOW_PRIVATE_ACCESS needs to be enabled to allow the external
- * access, but directly including <external/mbedtls/library/common.h> is not
- * allowed, since this will include <malloc.h> and break the sandbox test.
- */
-#define MBEDTLS_ALLOW_PRIVATE_ACCESS
-
-#endif /* _MBEDTLS_OPT_H */
-- 
2.25.1

