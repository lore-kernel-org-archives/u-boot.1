Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8BB606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S7HKC9YU;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lGVJvxiO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD406410B1;
	Thu, 17 Dec 2026 13:31:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wAVU-a4sJwAG; Thu, 17 Dec 2026 13:31:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BD9FD41115
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514298;
	b=FQzFwnzEpokeTbo0nMVYU1YJwZPYJ/vl35CZTVZsiXUrdM/0fQQ63FZhWxczKHnanHlU
	 ZGZEX2zl9adZ/S9r1ShL4Cvx53I56wdz1BKVqB6fyxIBbawVhxg3p8eEpQy2MPAJtt3RV
	 5lai2CeAAkh61BXl+IHLhMypXB9UTPkJD3eCLo2HawLnLqID3oOX8J6K1x6ErrsP9LWYr
	 2eSeX5jtN+i4qpOrS6HslZjpWV7JyFm2VmZw3goHi0SBA/GCBZtnjIlZ1sa3BjedU5SA0
	 f06ELnR12WueIlOWZtr2hEEI5K5xYwmvoL/dYf68KGx1kC2Gm51rOA7Y0JJttZHzRRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514298;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZP8TPdX64/PrN150mXL48vm8rqzzvJh8E9A7DgzUzaM=;
	b=L5H3ciJquMzLNjoUThlWDamXw5YBjzpzYXqjKeUSRgV3n60aC7vHd+HMpWa30RqY2UYv
	 BVwl7cDPJAi0hx/fjKnaRSo/2iXquvwOXXCmrgIjDALG3wpHCPGtKvkG/YWvx2nLUDGaZ
	 Toj1thFrUh360/3Z+LANI9ppVguFgHOfV15le3vu1UcyTUewsX3iCA/70hQY94c7fmVBR
	 Iwz5bCb8tKqe9uYDxDDHFGNJuKhdQeOWzbyUW2PfPeaXXXZ/3oCJbGQ3OY1spx8fr6/OT
	 hNUSg2y2GAYwBH7aACjDyMnFi2DClHT4hkqD8ERI+mEvlD3fvqzpaS3hFsy+bqqR2YA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514297;
	bh=ZP8TPdX64/PrN150mXL48vm8rqzzvJh8E9A7DgzUzaM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S7HKC9YUsH6HeBINxe2D5XE7pxpOA6vmE/NfpybzYsyjk36An01kPw9p/Mfu7R5uH
	 hDGmfi4QF9mYs5oO19yvX8o4lFoQ9WPuZ0F2bzAo7ae4/2ARbdJBzyDeKjXouypzWW
	 rO1QLyvKRlNt2vG4fq+m/ho0Ppg5gPmrHwEFT0Zc2piXfq8NZBvC2jksmQF00u1P7O
	 m5MpBDJCtIYswTAzFfx3yDK8LjSb15UjZvRPe80JrPy8h2ZTGB9gMLvcB3xpm0c5OQ
	 CNBbI+Lg8vMPcEKryG+vbIbF6M4sUQdIqewySewVw0s+KkGY6DG3+pI1SyaNbTn+Mz
	 gBdIdlPIVC5wA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD9FD41115;
	Thu, 17 Dec 2026 13:31:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1757E1836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 08A9D4071F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4uEVrsMozDfW for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E2F8D406F4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=lGVJvxiO
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E2F8D406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:23 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6c413d32a29so101687a12.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503842; x=1798108642;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZP8TPdX64/PrN150mXL48vm8rqzzvJh8E9A7DgzUzaM=;
 b=lGVJvxiO25B5ZhEA1AloFacfRV+YMgE7TiVhD10I4nv0IiESXSn4mhXqEsGtytAbLF
 Q1nss+mAKNz1o3K7xnu3KIOH0drTw0DWhMbrr9LlYUB1lPIu5T6/f8phs2WJhO6cjwyR
 5IZLekhUbWa/E+eZSGuO0TsHOH0quc0j3dPSHE19ytYplDMg3ugpJ55cqj3AUZWz4zbH
 qsTY3KI6zDH+Szg7vA0Uo7Nq/ehct0v7meGL7ZCBl6oDfSuNt3zoqnRJmDuKemxql4Yp
 4nCnGXPa54vamkkwG7irAw6MmGdrqShLPGP91Bb6C7BfgPs5MPUNGs5BL0l4lNaJ1a7G
 tr6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503842; x=1798108642;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZP8TPdX64/PrN150mXL48vm8rqzzvJh8E9A7DgzUzaM=;
 b=2uRfnhsd8hzsAMRcjmdFUZlIWgj+AhqQwe/qf2CkVKgSNNKTROKnQMkTvQCr/ZYNOj
 Zdfeil00wBs41TZbHWahwcVnvuG0hnudWF4D97uHHucEF7Qv1HeQzk6KIF30v1PbbkVQ
 oy+SOmhgJZbxQtKel7RyX8nRZnaNXfRWqwrilayEVt/CjarBwrBuNGHZHghF5esImJde
 yvGs/41aPzvdSyEEFDTjhAaukmelo8siw+iFaXc3jN5G4l5Di4cWKzmGTpPqwvtLo6OY
 n9ACUWIhgJNIZ4ou45jZLTYKcUfZ0/YrIcd2Mz3OAeQr2Psswo7DC+7mZKiAaPxyTdX8
 +eFg==
X-Gm-Message-State: AB4q+uFsAa/Sckf5VrPoloktYLS6B4zc3f8zYa/10Yfj3BFKTlFQd/yq
 VhOibK0Y5qXZJx/i2fTWXXytesOzRaPHxLuhRI5Jco7bC+YkoL1uiQYni7qKd4B8WTOaGFW9SVH
 gaHEU
X-Gm-Gg: AZFdTZeVFFKRgj62sa1hHFhW3V/zJb1pKkH1KbfEYlwKiyqYVoEVcnOtnfcC5nkwTgc
 YzEwEa5pBT5+GGfDBw7UMXxuiMFr5pSTekIUhdyASRR4GSQxwg2nvPQVtqGj5mvgB3RICUmagRD
 fQz2Vgd9dyvgnlf/mXMRThUXKWuK0Kk9w7s/JYqQY7todqZr9Bukszb7HwVcf2gfROo3QwtPeYf
 WJee/xtwWZTNYDuaB84OxM8rWJYgr2/h5a4HBuib1aIROqYB4OxQFt1o1KBSTGlZjYiVNTFGcR0
 hLcvqljnsDGap7081pFJgPc1sHFy7VsUrvQ0HfTBM729N5UseRrdVwz0utnmtiVIkhbf89EHqbz
 xe9f6NfggmdGzwA5Mfb3E8XlKiVIuFZ1RMeuEeV6H0qOCdPnSp5UmYZn4YzeZYTFJ3tkBAcdW6V
 gpGtHblCmJEX3tcO/U3x9OqtnAd2oc9CzGW/S4zjUXirrimdNycTxatM1qgNQDDfpuqWj7RGsca
 KE225iV6fwQDUVu5kxsAOPSS+vi+40YqUKtIVr75AB6N6pa+jAferRBbrFiZbt19MkDhR4CWecp
 6HTkI6BZoTjir0zqA5tUiyWlTHHgdOc0u2HCHQlcxf9Efd3jawXKwv/uZm1a7/LDetI+dLrefUB
 V6+7ZW6F32Q==
X-Received: by 2002:a05:6402:a25a:10b0:6b5:4b1f:d8ab with SMTP id
 4fb4d7f45d1cf-6cb349b4686mr932652a12.3.1797503841717; 
 Thu, 17 Dec 2026 02:37:21 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8fe53b4e6sm2007211a12.22.2026.12.17.02.37.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:21 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 13/16] pkcs7: add accessors for the content and the
 authenticated attributes
Date: Thu, 17 Dec 2026 11:36:50 +0100
Message-ID: <20261217103653.2814395-14-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:31:11 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

content_data in struct mbedtls_pkcs7 and authattrs in struct
mbedtls_pkcs7_signer_info are public fields. In #11019 Gilles wrote
that private fields are not API, and asked which accessors people need.
So add accessors.

Make both fields private, and add mbedtls_pkcs7_get_content_type(),
mbedtls_pkcs7_get_content() and mbedtls_pkcs7_signer_info_get_authattrs().

The new test only covers a message without content and attributes,
because the framework has no test data with Authenticode content yet.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 .../external/mbedtls/include/mbedtls/pkcs7.h  | 57 ++++++++++++++++---
 lib/mbedtls/external/mbedtls/library/pkcs7.c  | 24 ++++++++
 .../tests/suites/test_suite_pkcs7.data        |  8 +++
 .../tests/suites/test_suite_pkcs7.function    | 38 +++++++++++++
 4 files changed, 119 insertions(+), 8 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index 1a49ad6109dd..7eb995fe1377 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -121,8 +121,8 @@ mbedtls_pkcs7_content_type;
  * Secure Boot
  */
 typedef struct mbedtls_pkcs7_authattrs {
-    size_t data_len;
-    void *data;
+    size_t MBEDTLS_PRIVATE(data_len);
+    unsigned char *MBEDTLS_PRIVATE(data);
 }
 mbedtls_pkcs7_authattrs;
 
@@ -137,7 +137,7 @@ typedef struct mbedtls_pkcs7_signer_info {
     mbedtls_x509_buf MBEDTLS_PRIVATE(alg_identifier);
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig_alg_identifier);
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig);
-    mbedtls_pkcs7_authattrs authattrs;
+    mbedtls_pkcs7_authattrs MBEDTLS_PRIVATE(authattrs);
     struct mbedtls_pkcs7_signer_info *MBEDTLS_PRIVATE(next);
 }
 mbedtls_pkcs7_signer_info;
@@ -159,10 +159,10 @@ mbedtls_pkcs7_signed_data;
 
 /* Content Data for MicroSoft Authentication Code using in U-Boot Secure Boot */
 typedef struct mbedtls_pkcs7_content_data {
-    mbedtls_pkcs7_content_type data_type;  /* Type of Data */
-    size_t data_len;    /* Length of Data */
-    size_t data_hdrlen; /* Length of Data ASN.1 header */
-    void *data;     /* Content Data */
+    mbedtls_pkcs7_content_type MBEDTLS_PRIVATE(data_type);  /* Type of Data */
+    size_t MBEDTLS_PRIVATE(data_len);    /* Length of Data */
+    size_t MBEDTLS_PRIVATE(data_hdrlen); /* Length of Data ASN.1 header */
+    unsigned char *MBEDTLS_PRIVATE(data);     /* Content Data */
 }
 mbedtls_pkcs7_content_data;
 
@@ -172,7 +172,7 @@ mbedtls_pkcs7_content_data;
 typedef struct mbedtls_pkcs7 {
     mbedtls_pkcs7_buf MBEDTLS_PRIVATE(raw);
     mbedtls_pkcs7_signed_data MBEDTLS_PRIVATE(signed_data);
-    mbedtls_pkcs7_content_data content_data;
+    mbedtls_pkcs7_content_data MBEDTLS_PRIVATE(content_data);
 }
 mbedtls_pkcs7;
 
@@ -202,6 +202,47 @@ void mbedtls_pkcs7_init(mbedtls_pkcs7 *pkcs7);
 int mbedtls_pkcs7_parse_der(mbedtls_pkcs7 *pkcs7, const unsigned char *buf,
                             const size_t buflen);
 
+/**
+ * \brief          Get the content type of a parsed PKCS #7 signed data
+ *                 message.
+ *
+ * \param pkcs7    The PKCS #7 structure, parsed with
+ *                 mbedtls_pkcs7_parse_der().
+ *
+ * \return         The content type, or #MBEDTLS_PKCS7_CONTENT_NONE if no
+ *                 message was parsed.
+ */
+mbedtls_pkcs7_content_type mbedtls_pkcs7_get_content_type(const mbedtls_pkcs7 *pkcs7);
+
+/**
+ * \brief          Get the content of a parsed PKCS #7 signed data message.
+ *
+ * \param pkcs7    The PKCS #7 structure, parsed with
+ *                 mbedtls_pkcs7_parse_der().
+ * \param len      On return, the length of the content.
+ * \param header_len On return, the length of the [0] tag and length in
+ *                 front of the content. This can be \c NULL.
+ *
+ * \return         A pointer into the buffer that was parsed, or \c NULL if
+ *                 the message has no content. The pointer is valid as long
+ *                 as that buffer is.
+ */
+const unsigned char *mbedtls_pkcs7_get_content(const mbedtls_pkcs7 *pkcs7,
+                                               size_t *len, size_t *header_len);
+
+/**
+ * \brief          Get the authenticated attributes of a signer.
+ *
+ * \param signer   The signer info.
+ * \param len      On return, the length of the attributes, including the
+ *                 [0] tag and length.
+ *
+ * \return         A pointer into the buffer that was parsed, or \c NULL if
+ *                 the signer has no authenticated attributes.
+ */
+const unsigned char *mbedtls_pkcs7_signer_info_get_authattrs(
+    const mbedtls_pkcs7_signer_info *signer, size_t *len);
+
 /**
  * \brief          Verification of PKCS #7 signature against a caller-supplied
  *                 certificate.
diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index 96b09b396a41..5192db22a12a 100644
--- a/lib/mbedtls/external/mbedtls/library/pkcs7.c
+++ b/lib/mbedtls/external/mbedtls/library/pkcs7.c
@@ -828,6 +828,30 @@ int mbedtls_pkcs7_signed_hash_verify(mbedtls_pkcs7 *pkcs7,
     return mbedtls_pkcs7_data_or_hash_verify(pkcs7, cert, hash, hashlen, 1);
 }
 
+mbedtls_pkcs7_content_type mbedtls_pkcs7_get_content_type(const mbedtls_pkcs7 *pkcs7)
+{
+    return pkcs7->content_data.data_type;
+}
+
+const unsigned char *mbedtls_pkcs7_get_content(const mbedtls_pkcs7 *pkcs7,
+                                               size_t *len, size_t *header_len)
+{
+    *len = pkcs7->content_data.data_len;
+    if (header_len != NULL) {
+        *header_len = pkcs7->content_data.data_hdrlen;
+    }
+
+    return pkcs7->content_data.data;
+}
+
+const unsigned char *mbedtls_pkcs7_signer_info_get_authattrs(
+    const mbedtls_pkcs7_signer_info *signer, size_t *len)
+{
+    *len = signer->authattrs.data_len;
+
+    return signer->authattrs.data;
+}
+
 /*
  * Unallocate all pkcs7 data
  */
diff --git a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
index 5eecbf40261e..f425a0611d9f 100644
--- a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
+++ b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
@@ -10,6 +10,14 @@ PKCS7 Signed Data Parse Pass Without CERT #3
 depends_on:PSA_WANT_ALG_SHA_256
 pkcs7_parse:"../framework/data_files/pkcs7_data_without_cert_signed.der":MBEDTLS_PKCS7_SIGNED_DATA
 
+PKCS7 Get Content Without Content And Authenticated Attributes
+depends_on:PSA_WANT_ALG_SHA_256:PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY
+pkcs7_get_content:"../framework/data_files/pkcs7_data_cert_signed_sha256.der":MBEDTLS_PKCS7_CONTENT_DATA:0:0
+
+PKCS7 Get Content With Multiple Signers Without Content
+depends_on:PSA_WANT_ALG_SHA_256:PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY
+pkcs7_get_content:"../framework/data_files/pkcs7_data_multiple_signed.der":MBEDTLS_PKCS7_CONTENT_DATA:0:0
+
 PKCS7 Signed Data Parse with zero signers
 depends_on:PSA_WANT_ALG_SHA_256
 pkcs7_parse:"../framework/data_files/pkcs7_data_no_signers.der":MBEDTLS_PKCS7_SIGNED_DATA
diff --git a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.function b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.function
index 270f70738c3d..125453ce8c24 100644
--- a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.function
+++ b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.function
@@ -73,6 +73,44 @@ exit:
 }
 /* END_CASE */
 
+/* BEGIN_CASE depends_on:MBEDTLS_FS_IO */
+void pkcs7_get_content(char *pkcs7_file, int type_expect,
+                       int content_len_expect, int authattrs_len_expect)
+{
+    unsigned char *pkcs7_buf = NULL;
+    size_t buflen;
+    const unsigned char *content;
+    const unsigned char *authattrs;
+    size_t content_len = 1;
+    size_t authattrs_len = 1;
+    mbedtls_pkcs7 pkcs7;
+
+    mbedtls_pkcs7_init(&pkcs7);
+    USE_PSA_INIT();
+
+    TEST_EQUAL(mbedtls_pk_load_file(pkcs7_file, &pkcs7_buf, &buflen), 0);
+    TEST_EQUAL(mbedtls_pkcs7_parse_der(&pkcs7, pkcs7_buf, buflen),
+               MBEDTLS_PKCS7_SIGNED_DATA);
+
+    TEST_EQUAL(mbedtls_pkcs7_get_content_type(&pkcs7), type_expect);
+
+    content = mbedtls_pkcs7_get_content(&pkcs7, &content_len, NULL);
+    TEST_EQUAL(content_len, content_len_expect);
+    TEST_EQUAL(content == NULL, content_len_expect == 0);
+
+    authattrs = mbedtls_pkcs7_signer_info_get_authattrs(
+        &pkcs7.MBEDTLS_PRIVATE(signed_data).MBEDTLS_PRIVATE(signers),
+        &authattrs_len);
+    TEST_EQUAL(authattrs_len, authattrs_len_expect);
+    TEST_EQUAL(authattrs == NULL, authattrs_len_expect == 0);
+
+exit:
+    mbedtls_pkcs7_free(&pkcs7);
+    mbedtls_free(pkcs7_buf);
+    USE_PSA_DONE();
+}
+/* END_CASE */
+
 /* BEGIN_CASE depends_on:MBEDTLS_FS_IO */
 void pkcs7_parse_reuse(char *first_pkcs7_file, char *second_pkcs7_file,
                        int res_expect)
-- 
2.53.0

