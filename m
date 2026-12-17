Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E97C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YMvAy+ZQ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ok2fP9xP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 568C740FDF;
	Thu, 17 Dec 2026 13:31:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t7HVQTNjoBvx; Thu, 17 Dec 2026 13:31:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 62529410B9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514286;
	b=gg7QE4oepd68MVWeVTZ3tNyN9wHeN2NqPQlEUQMdy8RphH1hW1VIy7K1xKp0ipzsrxnv
	 ShcBLXT2/LGuyrccFUCpJ2eyTxjLTr7ZTsL9YqWWT/De+QiYDUMZwySWRp04GJy/a90fI
	 G8RyENj318s6qP5qcUOEdVWsp36qytePfsg8vf5Cxsj6t2EZC1NRVD5fSMMo74tAXn6vA
	 0FYTh/rxpED0oyu2ztvlrDqqOeKJ74fHbQuzgbshW2ZUzvmWv63L0nA6yYtDndcBBB5e5
	 feOSMI9fhho29UTQwB0KUsn7+NPfLwuWrODu0an+F4g2qXzRJzVYy5zGpLqS89Yy3bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514286;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tPc6KzXbcz67qBMaM2r0wHEGNFgF4z26PjqQGjdQSk0=;
	b=jtxHBO8RPDvqa3Ecp0cbw34Phf6RB/8TydEurTMlHYjrEmqtVUDtPYLkCrO1G2Pg2FAx
	 bcHP2enmtlPFtE3K9q6cYZG9m2dsVHil8UlIoHB6fifKMehRKL2kaZPeXLc++mHfQHuaV
	 MV3VYVpJyFRkrpef66Cc4y4MSM6wELFJbLOAjg0yQRsAS4tLvfHQ7VvEkzhso59wh0kPr
	 qJ41IM+daXFTuqZ8KUcFHwq3XIzaAaC+S9GlzNmsRdJejiSmLm4/NbG8/99xqqRkoj7UR
	 rLmEES6HOY8hVMmrbxDhX7DFnE/lNpZ4Q9Ng+3DrzHGddA+ra8suDl+SQPbeUNFWJ2A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ok2fP9xP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514286;
	bh=tPc6KzXbcz67qBMaM2r0wHEGNFgF4z26PjqQGjdQSk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YMvAy+ZQ/p3VF+4T0AMb5I8QA3of4lG+j3n1rwWLgbFcg7ckrzeim4uf+M3xgLIKb
	 uLPFGIAiwHw/d5hN73LNveQPAZbBTxD3x20xPh6eEjcDQ+GfLBIHFtQxtijwbAtZQE
	 z7hv5PNlT70j1lMF/89tqabKFtLbwr9aUqEUMuoX52CQJEyvBRIjdvbOT/fDnddTo6
	 TUSIIe968zJ0JCoLdYDAmI28mBkidJItmaYU52QoQ0iBcVKkJ9+SbYVKKBz9mkJ7Xq
	 yIjUnpWJoFuxDcKK6T8cvUrE3sDXhIdsA3g4+swBoKD+5DxbgQAJMkIIQ89KOYOtKW
	 XX/stpoA/ue9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 62529410B9;
	Thu, 17 Dec 2026 13:31:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 323FE111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 18AD140F8A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O-OFgwTHIf8p for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E970540F89
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=ok2fP9xP
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E970540F89
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:18 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c52b17b9a08so7617666b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503836; x=1798108636;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tPc6KzXbcz67qBMaM2r0wHEGNFgF4z26PjqQGjdQSk0=;
 b=ok2fP9xPHq2XbMbLqJUib55z5M6qQSs97ojYFvI1ZrZBsmDmtr20DIFMhUYs0OgxoP
 keNkUbVcnqbqQN5ZSPiUIpje/uJM9mj3EAEAFJAet6R5UFJAgq/EHX/cT1W1J6nNpkf8
 kZ7widExWQaxSgQYvngR8BAK2ulOxSLnGgdkCIjceOApbAxoL58Wrwi7eZ28GnKfGpOW
 Rdpx4IMlOb1hlnp7hRux9nGYMKto3l3+wuiaX1sNSsr2ihIjAnMNeyUDeP8p3DdU+b4A
 o+0hDKloxL8+B5XohNeuLbWYqEWm4Bp+Y9jfdDpYfQag9g18D/0ngLsJuHfPSsU2u6nk
 sglw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503836; x=1798108636;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tPc6KzXbcz67qBMaM2r0wHEGNFgF4z26PjqQGjdQSk0=;
 b=L+f6ZRceMO2CFkzKgHd8+Z2RCxNU7rpaipulelUfmejQWHGdZ21PnznXbOx+li/jMK
 Oq76YmXakJIs759R0fMXBU3KBobVMR4YHs048CFDYm88HB5nCxBFzG92Duee/lA6opQF
 gfyERy5vJRdKZ5wU8z7SVq6UsT+hMuvzG8f93MdT4b1JBuoMjwiv9SarbVjRJkXfYXtv
 ED3Pj780jnHQVb2LhV/YJrdgKs6DwqW5zKypI3dICB6Aen5c7RukWisOkrjNkBHfItve
 Bcv/9cSy8sBhIffJT+KbmqZR8tAqrDX1CI8DiRhXY1H2srqRHmDousYbyJwG6jm4P1l3
 qFUQ==
X-Gm-Message-State: AB4q+uFk0uUxzWohppF0JGgunyXBccSqQX+GySdMyss4KajYi0V81ydc
 puzSZZPgj0Qh+Nh1YxfquXHbErrJQE3BIB4uLtS251f+y/jTNw8BAnI8McXK7+u2T6iF9qvBZxF
 NrD32
X-Gm-Gg: AZFdTZfOxoud8sqep7nVE/i0qkcyxQoHzhvQzDAgV1xpjQ+2kpt07lFqPHApKQrZVYy
 udiN3Hm/7JELpjkkFELu5fBPcy6FR9yAPutRDIMhMxLkwtTs2FvkRkIRw0X/OhlUZrNSLL/Te66
 sC/kc2bEpKi71zkEaP/2fxYVWihjGzUoq4tBDOH7Y3PkWUpS+d0pPR8ATezjZyGnC+QBxBd3kyP
 Lnf7Wr9b+mnnp7NuftcfSNRCErfwHrqx2tyF3WeBHavD0EMrXdyZS+BMiNPOkH4NUTINeRTit4a
 Sig+Y3M+/Oqot4aZIDg3DSv14YhlTPxqszPfDNV7Qizc6AdnZ4uWEdvc5QFK8A/K1f4Po0nmhFX
 jEAueeARN87PA/IiTyR9sA1Tq6AOiNHSkjhNNtKuUnuObu3NPSbql83tW+k8iANthVOtkNRqCMl
 trRVFAv/7n1pj+WHjCfItcsulpCWmJD7SjQxElJvMOr7k7ApzKso4r//+jtA01sCeWFAhfWLxDJ
 lo1Mq68yrWXRrEn3m4Uy4dST3FKHBYCyfJpnsKgYw2ELDQIFJ+sn8lU/2GFnSN320eiLwLDnyhk
 DiYM7m56RarfCboKt9GqprQ66Gsv+ErOEWfXStLEEOOGgZJP77fu+GuQspSbv3aO6kzogBVAfjq
 E6kIhF0ZlhQ==
X-Received: by 2002:a17:906:f6cd:b0:c55:8aca:1aff with SMTP id
 a640c23a62f3a-c56a3081ea5mr87916466b.0.1797503836473; 
 Thu, 17 Dec 2026 02:37:16 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670cada4esm165472566b.4.2026.12.17.02.37.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:16 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Raymond Mao <raymond.mao@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 07/16] pkcs7: support decoding multiple signer's cert
Date: Thu, 17 Dec 2026 11:36:44 +0100
Message-ID: <20261217103653.2814395-8-anders.roxell@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Raymond Mao <raymond.mao@linaro.org>

Support decoding multiple signer's cert in the signed data within
a PKCS7 message.
Update the PKCS7 test suites for multiple certs.

Signed-off-by: Raymond Mao <raymond.mao@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 lib/mbedtls/external/mbedtls/library/pkcs7.c  | 75 ++++++++++++-------
 .../tests/suites/test_suite_pkcs7.data        |  4 +-
 2 files changed, 49 insertions(+), 30 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index cd75019f6526..99656891d9b2 100644
--- a/lib/mbedtls/external/mbedtls/library/pkcs7.c
+++ b/lib/mbedtls/external/mbedtls/library/pkcs7.c
@@ -60,6 +60,36 @@ static int pkcs7_get_next_content_len(unsigned char **p, unsigned char *end,
     return ret;
 }
 
+/**
+ * Get and decode one cert from a sequence.
+ * Return 0 for success,
+ * Return negative error code for failure.
+ **/
+static int pkcs7_get_one_cert(unsigned char **p, unsigned char *end,
+                              mbedtls_x509_crt *certs)
+{
+    int ret = MBEDTLS_ERR_ERROR_CORRUPTION_DETECTED;
+    size_t len = 0;
+    unsigned char *start = *p;
+    unsigned char *end_cert;
+
+    ret = mbedtls_asn1_get_tag(p, end, &len, MBEDTLS_ASN1_CONSTRUCTED
+                               | MBEDTLS_ASN1_SEQUENCE);
+    if (ret != 0) {
+        return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CERT, ret);
+    }
+
+    end_cert = *p + len;
+
+    if ((ret = mbedtls_x509_crt_parse_der(certs, start, end_cert - start)) < 0) {
+        return MBEDTLS_ERR_PKCS7_INVALID_CERT;
+    }
+
+    *p = end_cert;
+
+    return 0;
+}
+
 /**
  * version Version
  * Version ::= INTEGER
@@ -177,11 +207,12 @@ static int pkcs7_get_certificates(unsigned char **p, unsigned char *end,
                                   mbedtls_x509_crt *certs)
 {
     int ret = MBEDTLS_ERR_ERROR_CORRUPTION_DETECTED;
-    size_t len1 = 0;
-    size_t len2 = 0;
-    unsigned char *end_set, *end_cert, *start;
+    size_t len = 0;
+    unsigned char *end_set;
+    int num_of_certs = 0;
 
-    ret = mbedtls_asn1_get_tag(p, end, &len1, MBEDTLS_ASN1_CONSTRUCTED
+    /* Get the set of certs */
+    ret = mbedtls_asn1_get_tag(p, end, &len, MBEDTLS_ASN1_CONSTRUCTED
                                | MBEDTLS_ASN1_CONTEXT_SPECIFIC);
     if (ret == MBEDTLS_ERR_ASN1_UNEXPECTED_TAG) {
         return 0;
@@ -189,38 +220,26 @@ static int pkcs7_get_certificates(unsigned char **p, unsigned char *end,
     if (ret != 0) {
         return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_FORMAT, ret);
     }
-    start = *p;
-    end_set = *p + len1;
+    end_set = *p + len;
 
-    ret = mbedtls_asn1_get_tag(p, end_set, &len2, MBEDTLS_ASN1_CONSTRUCTED
-                               | MBEDTLS_ASN1_SEQUENCE);
+    ret = pkcs7_get_one_cert(p, end_set, certs);
     if (ret != 0) {
-        return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CERT, ret);
+        return ret;
     }
 
-    end_cert = *p + len2;
+    num_of_certs++;
 
-    /*
-     * This is to verify that there is only one signer certificate. It seems it is
-     * not easy to differentiate between the chain vs different signer's certificate.
-     * So, we support only the root certificate and the single signer.
-     * The behaviour would be improved with addition of multiple signer support.
-     */
-    if (end_cert != end_set) {
-        return MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE;
-    }
-
-    if ((ret = mbedtls_x509_crt_parse_der(certs, start, len1)) < 0) {
-        return MBEDTLS_ERR_PKCS7_INVALID_CERT;
+    while (*p != end_set) {
+        ret = pkcs7_get_one_cert(p, end_set, certs);
+        if (ret != 0) {
+            return ret;
+        }
+        num_of_certs++;
     }
 
-    *p = end_cert;
+    *p = end_set;
 
-    /*
-     * Since in this version we strictly support single certificate, and reaching
-     * here implies we have parsed successfully, we return 1.
-     */
-    return 1;
+    return num_of_certs;
 }
 
 /**
diff --git a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
index 6a226cbe61a7..5eecbf40261e 100644
--- a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
+++ b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
@@ -22,9 +22,9 @@ PKCS7 Signed Data Parse reused object from multiple signers to one signer
 depends_on:PSA_WANT_ALG_SHA_256:PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY
 pkcs7_parse_reuse:"../framework/data_files/pkcs7_data_multiple_signed.der":"../framework/data_files/pkcs7_data_cert_signed_sha256.der":MBEDTLS_PKCS7_SIGNED_DATA
 
-PKCS7 Signed Data Parse Fail with multiple certs #4
+PKCS7 Signed Data Parse Pass with multiple certs #4
 depends_on:PSA_WANT_ALG_SHA_256:PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY
-pkcs7_parse:"../framework/data_files/pkcs7_data_multiple_certs_signed.der":MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE
+pkcs7_parse:"../framework/data_files/pkcs7_data_multiple_certs_signed.der":MBEDTLS_PKCS7_SIGNED_DATA
 
 PKCS7 Signed Data Parse Fail with corrupted cert #5.0
 depends_on:PSA_WANT_ALG_SHA_256:PSA_WANT_KEY_TYPE_RSA_PUBLIC_KEY
-- 
2.53.0

