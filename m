Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C688E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZDMo8hVJ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ugh2x5L5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9FC168220B;
	Thu, 17 Dec 2026 13:31:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RlCs9HUCsgKt; Thu, 17 Dec 2026 13:31:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DCD4282223
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514285;
	b=C5+12QSw0eAK3mFs8/R3wgJmUd7eMq4ikk7DLrgASicNd9+7koRmOVCpTj08nBk8CsS0
	 q5/vBs9HsDzKQFRxPpS50BlEfGVuHwpL5McR2ous89kL1k8pWDEwHO6AIadqgSDgX7ngX
	 CVmZoUzeg9RQEHsViPWDkhsS7UIxdf2Ywp5/Eiqk47KOui+Du+sXx1azzQ2WjSYhvDgii
	 fPkSIEAumYgUNDAMqdWCo40lrV35SwjIr9PNVKRBNe9YdXIh0i+QAKblCV4tkWQrNF4FW
	 9S1tx+fdtQ9Edd8MfxHzRQC6UU0ToZEVuos/jkbwnE5Wlln6msshbpHXQ8iZeZ0d50w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JkChq6EAc30csXon6hqL9sZjA6yKlrLoIzNgG6uo3iU=;
	b=EZjDQFQNWfsIPDzXJob7oAcicrW+4qi5Fj3gKLdFl/9Y8YnyCid6ZXmbIo60MS2mK55p
	 2ykSKyaXUj9U21agzNN0GjFrYbu66C0dQ8wtqEZsW7kS4bsY7k7TKIZnKIlgjrZi3EszH
	 pSIjbV/GK2L/n9OheB7dR+3khAC0Dhzp83ulA9G4+Fa1+2B9z7PXMurk4poLrQXBhgoUR
	 DlnKd2Qn+gSQ2RQa9upwxwyGCShrNNS9e4V00hLJIl5qsm8+V4yvOXR2W2Nofqg9xeSVv
	 H3+EC6hPl7jpj1ftM47lrJ4II078pqChXET1nZ7EgbApUUm0/lmVvYcGPbVtEtoCaYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514285;
	bh=JkChq6EAc30csXon6hqL9sZjA6yKlrLoIzNgG6uo3iU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZDMo8hVJFC870lMQHIdVcz8GHkE2xV85gwMZX68R5sWOh8bMtMLiImPmorJVtjLJN
	 lqkAwDGy5BdpVWxg++mioSDcrkJY642NMEyR4PWuSTfLneKw0t4iXZK4cRSY4tVZ3t
	 4p5f415BwmG9naBJMxMOOAP/vLH5Gs2ilmbhSAOUyfBhmUm/mMIDyUsKUErV2nu6CG
	 9YV7Qr2Vm8TpLihNh/gaECcBxFljDnEqtIwnI46yD+6CLJnJOi1h37H4H0KmTm2jVk
	 8lga2E9l4FRaMANrF3aP6kocDiikcAuFmhfxDPzRDg9k1UOhmKfvd1YP/0tTn+No1A
	 Vkz4Son/E7lyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCD4282223;
	Thu, 17 Dec 2026 13:31:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 26CBAE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 18D9660ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NkA-zQ2FL84S for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1971060F10
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Ugh2x5L5
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1971060F10
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:17 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c52b17b9a08so7617366b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503836; x=1798108636;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JkChq6EAc30csXon6hqL9sZjA6yKlrLoIzNgG6uo3iU=;
 b=Ugh2x5L55HJ4oFfNG3VEXnBAJLNVlr0hlYp/VsJxoRrRqfmfIAzkbaK68MK6lM0mBn
 A9m7sEfvX6Sp0wQI1CHNmBgGbU4sBHUg4TRx4DmKtXHuZZDrlonjzYDuhe+k8LngPL/A
 FM9B3ruydhbIZod9y9fiVY+AT4A2thFsWNSkse3j3NrKo3XVZmaqv6NHi+9tU5C4C5Nu
 exCf3U8WmzcvCR1AJb++MHHwIJveV1FoXR7tbtal9d5mU9wc37DJm7jcJ9ZJ/zerNgP+
 1k5ViNcyv5y4NEgMPZ6OgggmfSFMWviY9p5zOgAyiWfzhUQ/J0xHBM3+mTHbdBafHCil
 tX2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503836; x=1798108636;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JkChq6EAc30csXon6hqL9sZjA6yKlrLoIzNgG6uo3iU=;
 b=qmX5dRnJ5NDrh/h3QK98SY7nqIOE1SGJJZn5gYtELwEa/2LGCUatraUZtM39oSa/27
 vawHD1Av7x7i0kaUk0iFN2s6kKFOAsyy3/M37FYboug5mYvoW9irRfV8Ev0tamPwWozj
 VomMc088uMoXPhLfBv+MS4wvHWBofEjomtkXdjadGOacOYBFDO6MnfIDBupBnXb9rQWJ
 ExveTJlY9xB+1iMvo2FBOjj9+0jX6D1C8PdTezSEqZmGytxGD+pibOL8m4XEsPd997B1
 qsbEJ8l8PTnxR7yTEYqjJ7tBO5Uh0SAoPg4b03AmFef+Te5vEoVKYPVdoQX2o8dRv+dQ
 sRtA==
X-Gm-Message-State: AB4q+uEY/9QMNV7gEM+DQbXTiCPaklJRE1yJjoyyS/1V+wXPRCAggthv
 1zF7QzfEPaB4Ws41adiG1XlWu0sBPmBSOwfChskIvHfW9Z0zuhMQOZIZOp3ORXCOVq+sSt01UlU
 7aJtk
X-Gm-Gg: AZFdTZfNtHXOOd2s1BIcdYhclwc1lli5mmjDbEtKWBaskgg311Z3WUn9UrBjtQwrUYg
 HRGO50AXapevXaxp05hBwNBqDFgHFDXS1Uw4IxKelr5jm3FDSrML4TTMGbRIutsa3Z4YKNMQklE
 DucZvHHmiNTYx8eXixIQss+C4GOW2nuuUPHK0YHvGRW8Gb5YdjaZ0gyQPxJSmbuN0E33hUksgJq
 KYq1PpL+9XXP9FwjZQ+QguVElN7Q+19PmzsBrtc9ME6RXW9J1b8mdjbcN8DyRUgOkYd7xa2nNNX
 uP5EDMqlVm2L0+e34ShNjougbb8rxUmqb9Cr3m0mPAO4XqfWwYNtSoPOYVQUiHn6BPKT4uk866Y
 U9CYWMGMUOJeLDkQ4BDr+S7+/VPa6fQ+It6f0GaMkR45enpkaNztK+5sFfkLeXDbq3sa4sD85bg
 TQ1JeJhjOPtoA8WJQHplKF4qDAFvCX6JPPXXTAzw+X0FRxVAvZy+2mdphm2OU1Hi3yJlOjluIBW
 toPMq9n3IA7w3Ye/uFsf3ANYyzbbxvwYFHVEB7rCIwDO0fmQANTMDySa2oJs7iq6dHzOBYN5k50
 Gn20AhZDG9m55uldUDGNjF2VyfdRf25iNd2sli9oyKI4wtaZuWdWozmF1eRrnGnBLK2xJJFMjw5
 IF+IJaxKrDg==
X-Received: by 2002:a17:906:c7d7:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c56a327c65bmr102607266b.1.1797503835668; 
 Thu, 17 Dec 2026 02:37:15 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1bd9sm163897166b.42.2026.12.17.02.37.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:15 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Raymond Mao <raymond.mao@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 06/16] pkcs7: support PKCS9 Authenticate Attributes
Date: Thu, 17 Dec 2026 11:36:43 +0100
Message-ID: <20261217103653.2814395-7-anders.roxell@linaro.org>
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

Populate PKCS9 Authenticate Attributes from signer info if it exists
in a PKCS7 message.
Add OIDs for describing objects using for Authenticate Attributes.

Signed-off-by: Raymond Mao <raymond.mao@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 .../external/mbedtls/include/mbedtls/oid.h    |  5 +++++
 .../external/mbedtls/include/mbedtls/pkcs7.h  | 11 +++++++++++
 lib/mbedtls/external/mbedtls/library/pkcs7.c  | 19 ++++++++++++++++++-
 3 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
index 4c141ab6bd06..a5c0e0ff2a28 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
@@ -194,6 +194,11 @@
 #define MBEDTLS_OID_RSA_SHA_OBS         "\x2B\x0E\x03\x02\x1D"
 
 #define MBEDTLS_OID_PKCS9_EMAIL         MBEDTLS_OID_PKCS9 "\x01" /**< emailAddress AttributeType ::= { pkcs-9 1 } */
+#define MBEDTLS_OID_PKCS9_CONTENTTYPE   MBEDTLS_OID_PKCS9 "\x03" /**< contentType AttributeType ::= { pkcs-9 3 } */
+#define MBEDTLS_OID_PKCS9_MESSAGEDIGEST MBEDTLS_OID_PKCS9 "\x04" /**< messageDigest AttributeType ::= { pkcs-9 4 } */
+#define MBEDTLS_OID_PKCS9_SIGNINGTIME   MBEDTLS_OID_PKCS9 "\x05" /**< signingTime AttributeType ::= { pkcs-9 5 } */
+#define MBEDTLS_OID_PKCS9_SMIMECAP      MBEDTLS_OID_PKCS9 "\x0f" /**< smimeCapabilites AttributeType ::= { pkcs-9 15 } */
+#define MBEDTLS_OID_PKCS9_SMIMEAA       MBEDTLS_OID_PKCS9 "\x10\x02\x0b" /**< smimeCapabilites AttributeType ::= { pkcs-9 16 2 11} */
 
 /* RFC 4055 */
 #define MBEDTLS_OID_RSASSA_PSS          MBEDTLS_OID_PKCS1 "\x0a" /**< id-RSASSA-PSS ::= { pkcs-1 10 } */
diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index cfc013a759ca..1bd9481d7a95 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -106,6 +106,16 @@ typedef enum {
 }
 mbedtls_pkcs7_type;
 
+/*
+ * Authenticate Attributes for MicroSoft Authentication Code using in U-Boot
+ * Secure Boot
+ */
+typedef struct mbedtls_pkcs7_authattrs {
+    size_t data_len;
+    void *data;
+}
+mbedtls_pkcs7_authattrs;
+
 /**
  * Structure holding PKCS #7 signer info
  */
@@ -117,6 +127,7 @@ typedef struct mbedtls_pkcs7_signer_info {
     mbedtls_x509_buf MBEDTLS_PRIVATE(alg_identifier);
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig_alg_identifier);
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig);
+    mbedtls_pkcs7_authattrs authattrs;
     struct mbedtls_pkcs7_signer_info *MBEDTLS_PRIVATE(next);
 }
 mbedtls_pkcs7_signer_info;
diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index 060a7595a6ed..cd75019f6526 100644
--- a/lib/mbedtls/external/mbedtls/library/pkcs7.c
+++ b/lib/mbedtls/external/mbedtls/library/pkcs7.c
@@ -287,6 +287,7 @@ static int pkcs7_get_signer_info(unsigned char **p, unsigned char *end,
     unsigned char *end_signer, *end_issuer_and_sn;
     int asn1_ret = 0, ret = MBEDTLS_ERR_ERROR_CORRUPTION_DETECTED;
     size_t len = 0;
+    unsigned char *tmp_p;
 
     asn1_ret = mbedtls_asn1_get_tag(p, end, &len, MBEDTLS_ASN1_CONSTRUCTED
                                     | MBEDTLS_ASN1_SEQUENCE);
@@ -348,7 +349,23 @@ static int pkcs7_get_signer_info(unsigned char **p, unsigned char *end,
         goto out;
     }
 
-    /* Assume authenticatedAttributes is nonexistent */
+    /* Save authenticatedAttributes if present */
+    if (*p < end_signer &&
+        **p == (MBEDTLS_ASN1_CONTEXT_SPECIFIC | MBEDTLS_ASN1_CONSTRUCTED | 0)) {
+        tmp_p = *p;
+
+        ret = mbedtls_asn1_get_tag(p, end_signer, &len,
+                                   MBEDTLS_ASN1_CONTEXT_SPECIFIC |
+                                   MBEDTLS_ASN1_CONSTRUCTED | 0);
+        if (ret != 0) {
+            goto out;
+        }
+
+        signer->authattrs.data = tmp_p;
+        signer->authattrs.data_len = len + *p - tmp_p;
+        *p += len;
+    }
+
     ret = pkcs7_get_digest_algorithm(p, end_signer, &signer->sig_alg_identifier);
     if (ret != 0) {
         goto out;
-- 
2.53.0

