Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF6A606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NPPOktss;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgRrsE07
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB24382259;
	Thu, 17 Dec 2026 22:25:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3lAzDCQueMJa; Thu, 17 Dec 2026 22:25:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F53582250
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546355;
	b=WCMwYA06p4jZYgRDUWkKq5nGvLftfjTX/5fhnMnSb0g+ORe+FHBkNh5ODOpY6cjkGa5o
	 7RJgy1sbOIK8Z3bfdxMjNRMVokUdAZdNRHWcl2p0B1+zA4Ovqco//UvfetXVphjv5O8E8
	 nfJSo9wyuqZ4f8LCX1UzkzDJKkOGck76tanPfkx3sSmBgSdFQQ7TEzWyidkHqdalfMC5n
	 +N2h8w/74aY5PKo/1UHWlyP8rJE0GVh/ysMeUwCrCMsT8pXfKmr8MyDDU0STzjilLrgn7
	 nXkLahaA60PeBuSEEHRBitzE13kVu53EXYx4jwjnx70IXiuI+GYszXHS/ZjGIaR94hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jh6kzO3ds+rIE1b1rwycE/v+Nvd3iPe/YPp2oi60pvU=;
	b=MAF/Bu8Tt6n5Lefvbu5ho6kze74S26VwjEJpGdqdVa0ubpPoiMayqhJMy1dFnCjpkOWV
	 g3tck8YRK3XQ2mrFIzQ+yd6RAp35Vy+M9wFoOGSibgekMegNSp+oSri1r+LlqZpgW8uhS
	 3gXIEgWbKlT+y2xmc8dRwajx8vo5kzADJWoLLWoQ86klf4PpfOAFjbwFPRWBLMZ2xYoOv
	 ykaROJb1Jjl9t6f5gw64IBqpD6jJnemkPP4tyk031H1eVj/Rj42tezubKSsI1gFwcNt05
	 ELrn0r3RAi6i0sN1mIDO/hiTxJvRRXF2L0goubD6kSNuaR28q/eDUmn5jj/a0GSYbuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546355;
	bh=jh6kzO3ds+rIE1b1rwycE/v+Nvd3iPe/YPp2oi60pvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NPPOktssmsoqjpdxEbdgYLD94AyIHFPYoBGI3fJHtKti0A5XyRG5srbn3A8FU3h8w
	 6TalA2jAN5E3n/o4mggny4dX6DyukRahYa1tOX717r6XKOUxQm7H4o9SbqzdX1AQzu
	 9qE+rDhGk/JajAAKjzeqgkQHe3IkZNde0MOGDBBUHaYKslpiZc8nNOakohBOFimwA0
	 ukYiBUUqX6avZIZpKasc3Z2HdSBRrCvyBQhNrqsEAOK9C+J1fczbFh0UzAgu1B+YaW
	 EU1wekQSNllYnioQgHrvOqfO+xJ9CW63y5x24yKKQ3vJTSphGeOqeLkmSRBbxIXgiB
	 13GNzCaL4b9NQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F53582250;
	Thu, 17 Dec 2026 22:25:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D4C31BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2E1A402AE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bSplK_n3yzP2 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:25:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CA7F340286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72f; helo=mail-qk1-x72f.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tgRrsE07
Received: from mail-qk1-x72f.google.com (mail-qk1-x72f.google.com
 [IPv6:2607:f8b0:4864:20::72f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CA7F340286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:52 +0000 (UTC)
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-94c71ef500aso95431785a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546351; x=1798151151;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jh6kzO3ds+rIE1b1rwycE/v+Nvd3iPe/YPp2oi60pvU=;
 b=tgRrsE07YiWbHNOICcFLo2V559XpwaVizP4weQyiqqLbuiupmq7aFTo4E4DKQpEaZ5
 J7xRjT2Ygs5DBhSDydDLJvBEix2a1nWV+sVwnxJ3vlxpgRhXEG5f/UTehxlHhq6+D0v7
 I+UxnAVJCIeVZmQnMmcRq9bg/pUDIbDzE23cS+D5ntIamqfIA0hQ1oFOhFzUA9SxU8CM
 Mg45A72910OpNKErDqvTw9Yvo8czpsuZEC6osQQ2JQ4ZMUx38qiAUd64Y3gvAhEcRZ1K
 dYEYFOeRCf0ERNrfjuh29ass1MnlcUb9FzwrV5j343Ytx+UiohEixkP1iWMec5TQibr+
 Umgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546351; x=1798151151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jh6kzO3ds+rIE1b1rwycE/v+Nvd3iPe/YPp2oi60pvU=;
 b=TGvcjRtmEtALEtVtwTX6n67kw8nTmMP48YLuKnNe0d6naStQJj4CLyDKEK4616Tx6T
 gZDj5DHCzaTQIswJ0MWusif4PICDBt4jEKI1JHNX833lwOI3XbUL3MAbCgfG+deRyd4X
 OwLl05lLWnh8Jce8n5ra6GEeSTJ9DiY/OVpvZiGN2KujmClVvWikV7N144WKaBqcazxn
 Di/mDX2oLq1ts3/QaCT81iqLGfGQtAs4XbqUHV2ii0b16TFO8F1F8CpgRalnxboKr2s0
 RaD3Hye1GVqDvF86M6LY6eGexH895G4vkl4CGd3DW/CZeDwzFqDtHp9d9fnKWu/Hbb/h
 S8WA==
X-Gm-Message-State: AB4q+uHj2iWhWJKtCMQmThLTY8/krEoffxvdxvUVaFw5oqd7EFLK7Q1E
 P4Ci6FgUN3rVrLHHwLeG/d6k8V6DUD9UCmqAkqqqxixAO1Ylq8zC4XtdgBnHiQ==
X-Gm-Gg: AZFdTZcu3d/9FdRjW0ogLYy1i4u5xSAsQDntgjokvXKbl11RFrwiXW6kAmvSDy0uT0Z
 SSRo4tD5T0JwFsRQ2Vou70ao/WRCRcicQlRb8QMoJVKk/k2EQYniR9/3tZAphTRj6OJNohw2mXX
 1QLBgslA8Y0DtfoCnSK8PsxxhWgsQROhtxQo5gegHuRHjH+ZU8RMzUbvtrBmIQOJuWKzglJTNA0
 f1zTt5CIVBhALVxdcZMAP58CUr7l+3T4yVD+A/m87TUN69J+wlOIgXzQ8qWkJlECIpjxb5C91Dl
 BtFfJIo1Xmx1Gr7Jl4Tw4KEvVgZNWIE1YFNNsziwGOJQ6Iyj1FrIDCrrD8FWexB/ZhpiDJGx7+/
 tK6M8RNxaF1fCnt5+SccPhC3a+XwICAPrdo6hL7Xfcj+6hDq0b93h0nwq5RivTpWt91TS9nai5u
 k+7c0Hc1KYyH/YWariDueLYpeFCFmvVrPV/psHSIQ45j5bVxBaqNxjilVbrqIlrTlgaJyhf9AKG
 GoLbmHxYXKm8nFvjFnH0A/kwylHvOrB7hEcbMCvAUTenFLFfDGhkeM4PD63nV63X9LWYu7N8C74
 diSxVJ7zZ5DSZxmvFTEWbOQSv8jFWV8BQU0F7RuqNguHH3j74IQnJ7puWM4L445oVjkRUxo=
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id
 af79cd13be357-94f11810f22mr625482585a.31.1797546351049; 
 Thu, 17 Dec 2026 14:25:51 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.25.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:25:50 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Philippe Reynes <philippe.reynes@softathome.com>
Subject: [PATCH 02/25] mbedtls: Split the TLS and TF-PSA-Crypto configurations
Date: Thu, 17 Dec 2026 17:23:59 -0500
Message-Id: <20261217222424.834621-3-raymondmaoca@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MbedTLS 4.1.2 delegates cryptographic operations to TF-PSA-Crypto
1.1.2. Select PSA algorithms and key types from the existing per-phase
options. Keep the protocol and certificate options in the MbedTLS
configuration and avoid enabling the upstream defaults.

Use ephemeral ECDH for certificate-based TLS 1.2 connections. Static
RSA and ECDH key exchange are no longer available. Keep the RSA key
pair option needed for the X.509 signature OID table.

The following patches update the build and callers. Apply the entire
series before building configurations that use MbedTLS.

Prerequisite
------------

Before applying this patch:

1. Update the MbedTLS subtree

Run the following command from the U-Boot source root.

    $ GIT_CONFIG_PARAMETERS="'merge.renormalize=true'" \
          tools/update-subtree.sh pull mbedtls mbedtls-4.1.2

Enable merge.renormalize to avoid conflicts caused by the CRLF
to LF conversion during the initial MbedTLS v3.6.0 import.

2. Import TF-PSA-Crypto and pre-generated files

Starting with MbedTLS v4.0, the cryptographic implementation
has been moved to TF-PSA-Crypto, which is maintained as a
separate Git submodule.

The official release tarball contains TF-PSA-Crypto and the
pre-generated files missing from the Git tag.

Download mbedtls-4.1.2.tar.bz2 to /tmp:
    $ wget -O /tmp/mbedtls-4.1.2.tar.bz2 \
          https://github.com/Mbed-TLS/mbedtls/releases/download/mbedtls-4.1.2/mbedtls-4.1.2.tar.bz2

Remove the Git submodule entries and extract TF-PSA-Crypto and the
required pre-generated files. Exclude the upstream test framework and
unnecessary generated test and example files.

    $ cd lib/mbedtls/external/mbedtls
    $ git rm --cached framework tf-psa-crypto

    $ tar -xjf /tmp/mbedtls-4.1.2.tar.bz2 --strip-components=1 \
          --exclude=mbedtls-4.1.2/tf-psa-crypto/framework \
          --exclude='*.generated.data' \
          --exclude=test_suite_config.psa_boolean.data \
          --exclude=test_suite_psa_crypto_storage_format.current.data \
          --exclude=test_suite_psa_crypto_storage_format.v0.data \
          --exclude=tests/include/test/test_keys.h \
          --exclude=psa_constant_names_generated.c \
          mbedtls-4.1.2/tf-psa-crypto \
          mbedtls-4.1.2/library/mbedtls_config_check_before.h \
          mbedtls-4.1.2/library/mbedtls_config_check_user.h \
          mbedtls-4.1.2/library/mbedtls_config_check_final.h \
          mbedtls-4.1.2/library/ssl_debug_helpers_generated.c

3. Complete the subtree update

    $ git add -f tf-psa-crypto library/mbedtls_config_check_*.h \
          library/ssl_debug_helpers_generated.c
    $ git commit --amend -s --no-edit
    $ cd ../../../..

Continue applying the remaining patches in this series.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/crypto_def_config.h  |  75 +++++++++++++++
 lib/mbedtls/mbedtls_def_config.h | 153 +------------------------------
 2 files changed, 78 insertions(+), 150 deletions(-)
 create mode 100644 lib/mbedtls/crypto_def_config.h

diff --git a/lib/mbedtls/crypto_def_config.h b/lib/mbedtls/crypto_def_config.h
new file mode 100644
index 00000000000..9f6bd1fe135
--- /dev/null
+++ b/lib/mbedtls/crypto_def_config.h
@@ -0,0 +1,75 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+#ifndef UBOOT_PSA_CONFIG_H
+#define UBOOT_PSA_CONFIG_H
+
+#define MBEDTLS_PSA_CRYPTO_C
+#define MBEDTLS_PSA_CRYPTO_EXTERNAL_RNG
+
+#if CONFIG_IS_ENABLED(MD5)
+#define PSA_WANT_ALG_MD5 1
+#endif
+#if CONFIG_IS_ENABLED(SHA1)
+#define PSA_WANT_ALG_SHA_1 1
+#endif
+#if CONFIG_IS_ENABLED(SHA256)
+#define PSA_WANT_ALG_SHA_256 1
+#define PSA_WANT_ALG_HMAC 1
+#define PSA_WANT_KEY_TYPE_HMAC 1
+#endif
+#if CONFIG_IS_ENABLED(SHA384)
+#define PSA_WANT_ALG_SHA_384 1
+#endif
+#if CONFIG_IS_ENABLED(SHA512)
+#define PSA_WANT_ALG_SHA_512 1
+#endif
+#if CONFIG_IS_ENABLED(SHA256_SMALLER)
+#define MBEDTLS_SHA256_SMALLER
+#endif
+#if CONFIG_IS_ENABLED(SHA512_SMALLER)
+#define MBEDTLS_SHA512_SMALLER
+#endif
+#if CONFIG_IS_ENABLED(HKDF_MBEDTLS)
+#define PSA_WANT_ALG_HKDF 1
+#define PSA_WANT_KEY_TYPE_DERIVE 1
+#endif
+#if CONFIG_IS_ENABLED(ASN1_DECODER_MBEDTLS)
+#define MBEDTLS_ASN1_PARSE_C
+#define MBEDTLS_ASN1_WRITE_C
+#define MBEDTLS_MD_C
+#endif
+#if CONFIG_IS_ENABLED(ASYMMETRIC_PUBLIC_KEY_MBEDTLS)
+#define MBEDTLS_PK_C
+#define MBEDTLS_PK_PARSE_C
+#define MBEDTLS_PK_WRITE_C
+#endif
+#if CONFIG_IS_ENABLED(RSA_PUBLIC_KEY_PARSER_MBEDTLS)
+#define PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY 1
+/* MbedTLS gates the X.509 RSA signature OID table on this option. */
+#define PSA_WANT_KEY_TYPE_RSA_KEY_PAIR_BASIC 1
+#define PSA_WANT_ALG_RSA_PKCS1V15_SIGN 1
+#endif
+#if CONFIG_IS_ENABLED(ECC_MBEDTLS)
+#define PSA_WANT_KEY_TYPE_ECC_PUBLIC_KEY 1
+#define PSA_WANT_ECC_SECP_R1_256 1
+#define PSA_WANT_ECC_SECP_R1_384 1
+#define PSA_WANT_ECC_SECP_R1_521 1
+#define PSA_WANT_ECC_SECP_K1_256 1
+#define PSA_WANT_ECC_BRAINPOOL_P_R1_256 1
+#define PSA_WANT_ECC_BRAINPOOL_P_R1_384 1
+#define PSA_WANT_ECC_BRAINPOOL_P_R1_512 1
+#endif
+#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
+#define PSA_WANT_ALG_ECDSA 1
+#endif
+#if CONFIG_IS_ENABLED(MBEDTLS_LIB_TLS)
+#define PSA_WANT_ALG_TLS12_PRF 1
+#define PSA_WANT_ALG_TLS12_PSK_TO_MS 1
+#define PSA_WANT_ALG_GCM 1
+#define PSA_WANT_KEY_TYPE_AES 1
+#define PSA_WANT_ALG_ECDH 1
+#define PSA_WANT_KEY_TYPE_ECC_KEY_PAIR_BASIC 1
+#define PSA_WANT_KEY_TYPE_ECC_KEY_PAIR_GENERATE 1
+#define PSA_WANT_KEY_TYPE_RAW_DATA 1
+#define PSA_WANT_KEY_TYPE_DERIVE 1
+#endif
+#endif
diff --git a/lib/mbedtls/mbedtls_def_config.h b/lib/mbedtls/mbedtls_def_config.h
index d55f31acfda..9ae53e823f2 100644
--- a/lib/mbedtls/mbedtls_def_config.h
+++ b/lib/mbedtls/mbedtls_def_config.h
@@ -1,167 +1,20 @@
 /* SPDX-License-Identifier: GPL-2.0+ */
-/*
- * MbedTLS config file
- *
- * Derived from the MbedTLS internal config file,
- * for more information about each build option,
- * please refer to:
- * external/mbedtls/include/mbedtls/mbedtls_config.h
- *
- * Copyright (c) 2024 Linaro Limited
- * Author: Raymond Mao <raymond.mao@linaro.org>
- */
-
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB)
-
-#if CONFIG_IS_ENABLED(MD5)
-#define MBEDTLS_MD_C
-#define MBEDTLS_MD5_C
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_HASHING_ALT)
-#define MBEDTLS_MD5_ALT
-#endif
-#endif
-
-#if CONFIG_IS_ENABLED(SHA1)
-#define MBEDTLS_MD_C
-#define MBEDTLS_SHA1_C
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_HASHING_ALT)
-#define MBEDTLS_SHA1_ALT
-#endif
-#endif
-
-#if CONFIG_IS_ENABLED(SHA256)
-#define MBEDTLS_MD_C
-#define MBEDTLS_SHA256_C
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_HASHING_ALT)
-#define MBEDTLS_SHA256_ALT
-#endif
-#if CONFIG_IS_ENABLED(SHA256_SMALLER)
-#define MBEDTLS_SHA256_SMALLER
-#endif
-#endif
-
-#if CONFIG_IS_ENABLED(SHA384)
-#define MBEDTLS_MD_C
-#define MBEDTLS_SHA384_C
-#endif
-
-#if CONFIG_IS_ENABLED(SHA512)
-#define MBEDTLS_MD_C
-#define MBEDTLS_SHA512_C
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_HASHING_ALT)
-#define MBEDTLS_SHA512_ALT
-#endif
-#if CONFIG_IS_ENABLED(SHA512_SMALLER)
-#define MBEDTLS_SHA512_SMALLER
-#endif
-#endif
-
-#if CONFIG_IS_ENABLED(HKDF_MBEDTLS)
-#define MBEDTLS_HKDF_C
-#endif
-
-#if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509)
-
-#if CONFIG_IS_ENABLED(BIGNUM_MBEDTLS)
-#define MBEDTLS_BIGNUM_C
-#endif
-
-#if CONFIG_IS_ENABLED(ECC_MBEDTLS)
-#define MBEDTLS_ECP_C
-#define MBEDTLS_ECP_DP_SECP192R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP224R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP256R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP384R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP521R1_ENABLED
-#define MBEDTLS_ECP_DP_SECP192K1_ENABLED
-#define MBEDTLS_ECP_DP_SECP224K1_ENABLED
-#define MBEDTLS_ECP_DP_SECP256K1_ENABLED
-#define MBEDTLS_ECP_DP_BP256R1_ENABLED
-#define MBEDTLS_ECP_DP_BP384R1_ENABLED
-#define MBEDTLS_ECP_DP_BP512R1_ENABLED
-#endif
-
-#if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER)
+#if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER_MBEDTLS)
 #define MBEDTLS_X509_USE_C
 #define MBEDTLS_X509_CRT_PARSE_C
 #define MBEDTLS_X509_CRL_PARSE_C
 #endif
-
-#if CONFIG_IS_ENABLED(ASYMMETRIC_PUBLIC_KEY_SUBTYPE)
-#define MBEDTLS_PK_C
-#define MBEDTLS_PK_PARSE_C
-#endif
-
-#if CONFIG_IS_ENABLED(RSA_PUBLIC_KEY_PARSER)
-#define MBEDTLS_RSA_C
-#define MBEDTLS_PKCS1_V15
-#endif
-
-#if CONFIG_IS_ENABLED(PKCS7_MESSAGE_PARSER)
+#if CONFIG_IS_ENABLED(PKCS7_MESSAGE_PARSER_MBEDTLS)
 #define MBEDTLS_PKCS7_C
 #endif
-
-#if CONFIG_IS_ENABLED(ASN1_DECODER)
-#define MBEDTLS_OID_C
-#define MBEDTLS_ASN1_PARSE_C
-#define MBEDTLS_ASN1_WRITE_C
-#endif
-
-#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
-#define MBEDTLS_ECDSA_C
-#endif
-
-#endif /* #if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509) */
-
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_TLS)
-#include "rtc.h"
-
-/* Generic options */
-#define MBEDTLS_ENTROPY_HARDWARE_ALT
-#define MBEDTLS_PLATFORM_C
 #define MBEDTLS_SSL_CLI_C
 #define MBEDTLS_SSL_TLS_C
-#define MBEDTLS_CIPHER_C
-#define MBEDTLS_MD_C
-#define MBEDTLS_CTR_DRBG_C
-#define MBEDTLS_AES_C
-#define MBEDTLS_ENTROPY_C
-#define MBEDTLS_NO_PLATFORM_ENTROPY
 #define MBEDTLS_SSL_PROTO_TLS1_2
-#if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER)
 #define MBEDTLS_SSL_SERVER_NAME_INDICATION
-#endif
 #define MBEDTLS_KEY_EXCHANGE_PSK_ENABLED
-
-/* RSA */
-#if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER) && \
-	CONFIG_IS_ENABLED(RSA_PUBLIC_KEY_PARSER)
-#define MBEDTLS_KEY_EXCHANGE_RSA_ENABLED
 #define MBEDTLS_KEY_EXCHANGE_ECDHE_RSA_ENABLED
-#define MBEDTLS_KEY_EXCHANGE_ECDH_RSA_ENABLED
-#endif
-#define MBEDTLS_GCM_C
-
-/* ECDSA */
-#if CONFIG_IS_ENABLED(ASN1_DECODER)
 #if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
-#define MBEDTLS_ECDSA_C
-#endif /* #if CONFIG_IS_ENABLED(ECDSA_MBEDTLS) */
-#define MBEDTLS_ECP_C
-#define MBEDTLS_ECDH_C
-#endif
-#define MBEDTLS_ECDSA_DETERMINISTIC
-#define MBEDTLS_HMAC_DRBG_C
-
-#define MBEDTLS_CAN_ECDH
-#if CONFIG_IS_ENABLED(ECDSA_MBEDTLS)
-#define MBEDTLS_PK_CAN_ECDSA_SIGN
-#if CONFIG_IS_ENABLED(X509_CERTIFICATE_PARSER)
-#define MBEDTLS_KEY_EXCHANGE_ECDH_ECDSA_ENABLED
 #define MBEDTLS_KEY_EXCHANGE_ECDHE_ECDSA_ENABLED
 #endif
-#endif /* #if CONFIG_IS_ENABLED(ECDSA_MBEDTLS) */
-
-#endif /* #if CONFIG_IS_ENABLED(MBEDTLS_LIB_TLS) */
-
-#endif /* #if CONFIG_IS_ENABLED(MBEDTLS_LIB) */
+#endif
-- 
2.25.1

