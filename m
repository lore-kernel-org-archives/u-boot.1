Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B023A606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UQOvGM8e;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icuQuOON
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 898B96101A;
	Thu, 17 Dec 2026 22:26:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BIGn_Exr7-Ej; Thu, 17 Dec 2026 22:26:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72FB360F29
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546402;
	b=nHSoDtm4ASqG/2YYV5VdVj5xAEgLcdq8PhpJLWRjPxvFkG5mbuLD2lSOYbDyWNXz8+EJ
	 tyaBM472vWqCya+64J3oxrXXh9297oysXUmfXBsXHvJmCSLGt6DFc/oWFBHi5Y7TULCE+
	 5/PpF3uAqpYTU8q1YQAO+j2HZDRjovn7PZeNb9Ufb0ke0QEFqlWs62lWz9hXnnlgb67QV
	 AR26T6pTH3IE/hZTdF7ooY0VutvUQzYgojTCsGo/u7DaIVvCL0QJL09UCThrlxYodLHKc
	 w5fqpWsRX92awKcThqgIKDt4g0VqddsDOaRlISOkwD/KE9Y7gsYnNBqL4c4fCd163mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546402;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XDcqjhLFOWPUEX4oerZyTqYFnFmfrYdb6u/SSy3QEE0=;
	b=mY7L37te8EPf2Kk7JhHmrKMbjnqXv7nAFAslu4ZjZ9eZILnEln5hNfBUy6P4bB/9gS35
	 2A+pno1SLlz3uph+zrBgf4G4WAk3IA4/i+//ARYMFJpyGvdb09UsugJZLCYn/MI2vALE6
	 YXHeZfrFx5Bai1zwLJex3FTfqNoT+/nnMmlDP7VV1jA4JfK5EEPV6RxFsXeavg823vdl+
	 vvyRxttJZxJ+1m0d3QSyUvr22r/Lj3+Ga1APHb6udoNuv5I3Zle3MONaBEZAakLx6P8U+
	 Ik1reWYRVns1uO2/AkkBPSUdo6yOTG/AmBFHfN9yUOndDOP+2p+EkXoQYJBlcAlwGxg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icuQuOON;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546402;
	bh=XDcqjhLFOWPUEX4oerZyTqYFnFmfrYdb6u/SSy3QEE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UQOvGM8endY6dFOed6Qo7ss8h7hn8rDrGcZlSq4YH585197vMNHwvy50KSDkZW2p/
	 CpPMEft1h8M+/rJs3Cql+EXe1gZqYVGvqkvSGeq4jLpQ7Fu63uMOa+FAR1DWShGpft
	 mPqt1Lc1FkBzX5sfAPSRS28OSW9K2lOfe3cL7dVC0RuEPiamkVYbZ2i9XNK29pWY+T
	 ImTdR98MipGAfl0hSjiPiEU1O0OwwIeUrNDcmrYLWRmRmQR6+FA2aum5TNzSs8uVYO
	 6vCUsqErxjGJ+trN9BN2hN5UwcrlRY9OJZFRwYpnIsoxZ97TAEsSu0e/VgJARNSwoa
	 OhVLg45BaEYHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72FB360F29;
	Thu, 17 Dec 2026 22:26:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E1FE1F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D372360F6E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1a6hP-g7c-x1 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0DBE60F86
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72c; helo=mail-qk1-x72c.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=icuQuOON
Received: from mail-qk1-x72c.google.com (mail-qk1-x72c.google.com
 [IPv6:2607:f8b0:4864:20::72c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0DBE60F86
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:39 +0000 (UTC)
Received: by mail-qk1-x72c.google.com with SMTP id
 af79cd13be357-93f2f2edb19so116112085a.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546398; x=1798151198;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XDcqjhLFOWPUEX4oerZyTqYFnFmfrYdb6u/SSy3QEE0=;
 b=icuQuOONe+ostH0ceJtR6pEDF8wjWkd8r+8eHp7/sMec+3JOUpEkkeUtaH7CVIE98X
 Tu+O4Ia+/X/ORhBNoba59X9Sj4ndXgIiN2Xigo7EbHfdMCBdX5u1f8FUzd5JcOxDTlVb
 QHh84fXoLPNvBY2bRj6j6/aExmD4K0zeQd5pAA5TrBi5BXwvjbWnirPFtizpyJjt+6a4
 keq5z54/4hoHyp9zqiGhJJv0ZQ5WL2vzJ0RODThTYJG6X0boskWW9kChiAq1aKqdiW9p
 vVEsdAVUHRBQEmF9JUlfdzullJn6vMXqWIGTfGeaQRkMqHdveWx3fVlgaQqHaWBHjikE
 XyKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546398; x=1798151198;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XDcqjhLFOWPUEX4oerZyTqYFnFmfrYdb6u/SSy3QEE0=;
 b=XI8g1iT0DoY/pqdH9yfN3R8aLB2mu4ruHJMZrIOZ5vvMchoSlUEn06UCTd+jY/QGfD
 YlLsE65+3Krm0nq4Rtw6FD+cuEFieC5gFY88mtE31mGRIfrxkBTpE7BOjmAsrMIJX9/7
 VIjOLqVS5SJO3nPUGsnBNi5ymsmj6pdqbATbOcqxgRPgyVQ74PW9sffHz8LPLAoxSs5Q
 eUcdNwMDugn9PeR8Pnv/eDNecIqYBCDu1KPQ9sdacPbv4COwAlrWaq/hmgUDA3hv+PcP
 HSLJWSO9s5rD6j9zLjFq8z+ZgbMgF8L91SDLOBNJaE2Mv/uXONqIGNA9hjRILe71ROIq
 FJ2g==
X-Gm-Message-State: AB4q+uEVvq3rfNnKJJ7jIg9KEzJUV/0uF1FDGuprSYDKFFnSBAE41/pU
 9W8JuS/L467ALlEOUowjsQaTnt5gr7D2cVAfhaluU0BK6KEjyrYnW4AeVcBncQ==
X-Gm-Gg: AZFdTZf8twq4mNngazVdB2WFbbEu8pLAr196v3wDiqMxhnwvF2NHpkHfF2MXDZsEzin
 h1srCuDIfsXDDR9HD9/dtMhLnvJPi3tXHmTEsarzgbtm6TiW7GsvS8eNxrd7C0tG8bCSxcfuDqL
 mTls/wMM2r3wS5T6PFrLzxdQ4dTYTQdzwAGy+f+M9tjICNXM5aR9feqn8PfLjfsYhbVkYb/4UUP
 PdhmvIivt2YjYxeJeVQGSbqmdZ566SIkwPsmNWfZVTGbohp8GL5QbjcrhjkmGoZn9XDa/Tx+CHO
 qDLf33+uwhMDTLSs1n6/KNJUcufpVWeQl7HCrCdVBi+f0k3C4WTLSb0GkIksHUUafY5/cI4q+Tz
 HSdn7Zsp+hQkc1bBBY4GEuXEutfGC4zDJTB/IzIfh5rM0Ls2fMkMVkn9gTAvIR7FM3hZCK0ovb8
 oEx3tZq+e/JMF9b5NoXZLAqThxyUfQa1SOCPkwZ7hnoVlhipe9LFrx9Md430BqmzfqFihEd0VWn
 3OLejbOAdeDSxDz6xnlLRgebnYxFA8eBVbaMwpc8YxOuuN9qg4ksl5MACVen0f7emvkj0Nah78L
 G34oQXdCE6QTnzSqYI6oK6TaaLTBVWZBNmEZUiKHDSlCLCFa+GbQUETnEKN6+wHd7Ww8DA==
X-Received: by 2002:a05:620a:8a8c:b0:94c:9152:66c1 with SMTP id
 af79cd13be357-94f1326dfebmr439562385a.59.1797546398264; 
 Thu, 17 Dec 2026 14:26:38 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:38 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 14/25] mbedtls/external: Retain PKCS#9 authenticated attributes
Date: Thu, 17 Dec 2026 17:24:11 -0500
Message-Id: <20261217222424.834621-15-raymondmaoca@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reapply the signer attribute support from 540bd26b828 to the new
parser. Keep the encoded attributes, including their ASN.1 header,
so the EFI verifier can reconstruct the signed input. Add the OIDs
used to identify the content type, digest and signing time.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 .../external/mbedtls/include/mbedtls/oid.h    |  5 ++++
 .../external/mbedtls/include/mbedtls/pkcs7.h  | 19 +++++++++++----
 lib/mbedtls/external/mbedtls/library/pkcs7.c  | 23 ++++++++++++++++---
 3 files changed, 39 insertions(+), 8 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
index c5833c7c765..2c1dcb7124b 100644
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
 /*
  * MicroSoft Authenticate Code OIDs
  */
diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index 8b93176fb0c..bec78909978 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -26,11 +26,9 @@
  *  - The RFC specifies the Signed Data type can contain
  *    certificate-revocation lists (CRLs). This implementation has no support
  *    for CRLs so it is assumed to be an empty list.
- *  - The RFC allows for SignerInfo structure to optionally contain
- *    unauthenticatedAttributes and authenticatedAttributes. In Mbed TLS it is
- *    assumed these fields are empty.
- *  - The RFC allows for the signed Data type to contain contentInfo. This
- *    implementation also retains Authenticode content for the EFI loader.
+ *  - U-Boot retains authenticated attributes and Authenticode content
+ *    for verification by the EFI loader. Unauthenticated attributes
+ *    are unsupported.
  *  - The RFC doesn't put any constrain on the hash algorithm to be used, but
  *    this implementation by default rejects weak hash algorithms (i.e. RIPEMD160,
  *    MD5, SHA-1, SHA-224, SHA3-224). In general accepted hash algorithms
@@ -108,6 +106,16 @@ typedef enum {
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
@@ -119,6 +127,7 @@ typedef struct mbedtls_pkcs7_signer_info {
     mbedtls_x509_buf MBEDTLS_PRIVATE(alg_identifier);
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig_alg_identifier);
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig);
+    mbedtls_pkcs7_authattrs authattrs;
     struct mbedtls_pkcs7_signer_info *MBEDTLS_PRIVATE(next);
 }
 mbedtls_pkcs7_signer_info;
diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index 411adda1b40..baeb36852d9 100644
--- a/lib/mbedtls/external/mbedtls/library/pkcs7.c
+++ b/lib/mbedtls/external/mbedtls/library/pkcs7.c
@@ -277,8 +277,8 @@ static void pkcs7_free_signer_info(mbedtls_pkcs7_signer_info *signer)
  *              [1] IMPLICIT Attributes OPTIONAL,
  * Returns 0 if the signerInfo is valid.
  * Return negative error code for failure.
- * Structure must not contain vales for authenticatedAttributes
- * and unauthenticatedAttributes.
+ * Authenticated attributes are retained for the caller.
+ * Unauthenticated attributes are unsupported.
  **/
 static int pkcs7_get_signer_info(unsigned char **p, unsigned char *end,
                                  mbedtls_pkcs7_signer_info *signer,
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
2.25.1

