Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A4D606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oEWon5TO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bW8cZC3N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54AE582252;
	Thu, 17 Dec 2026 22:26:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3oxbmAIhI0lv; Thu, 17 Dec 2026 22:26:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 886738217E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546404;
	b=k8UwSAmzmawiW+2uWKVIkgYeulB/gJAZczQfqDqFFTsd7WZtB+Vi+RoF8KpE3vK9CbA7
	 mOsJmWW9hlS0eqFIf75jGE79DyST+W+/74fiLUPaL48yrVg9lfjNrOBE52ynUvGNHjBol
	 KM9XJfLHRkVVLEsJ0dIIli8JdYsBOXPYYIJv4/COHoFWeevQa8CW9ZI6OL+b8Xn9dLEvW
	 AaRGoaUUpoJus/mCcZyhZgOTgGLPSNzvIL+wx5/lpwtBS36wDKjRO6on4RCNNIcmkKSA0
	 B/cqv2G1MIwlB0p1I1dsBabtR1Nq2kl/LkKt/b/kziANi547fxYDUfftEqUQ+83Gk7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SQxTRq5QNfzbcWl8CUGsJYzet6b07RDZSeX97Qf2/jU=;
	b=aT0vbzNsJFQ3yZXoe0JgIzfoe8NalLPoj0HVL00/IyK6KwJN8Iy/A+aEyP8E3MPSNvXK
	 a7jyRBnMalljrB4bFHAsWFE1pgGHOuWwtzAKfJ9NbDAjlV9kM0g4EWM9G1vkgZuzGj0Sv
	 bnkeTSfoVVwPLwtiMmjhgpHcaxdmvcu7j+AILruK/ej3dK7Rb36PWWOLOtREhWw3L3idv
	 udEXQLHinavEBn/o/AX39U0wKTyq6B7tOQ+Vi1L1zpfm5LjXNUY6fS888PicEXUGEKlVD
	 qZae3lj9kjcnMyUxK+Baw61ugBBcYoym9ljv7hYoSKFmi11sRUzJMjda9XQ/26KWZMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bW8cZC3N;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546404;
	bh=SQxTRq5QNfzbcWl8CUGsJYzet6b07RDZSeX97Qf2/jU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oEWon5TOEJmJfcf2ADsU6VncDF3piitYnuAsN/hL9JZIns/03wygwMH4QoV74b+8r
	 YpRe/uJnaion3QZkYYCa8E1gEhVS2463QJKt+OCUKKKPoveanoGGVUj4dVnMvQigI/
	 J1F7VUy8dMuaqgU4xDgwNOv7YfhZ38yZjqbv5zpMEhbVy7XvO0Xlu6drqPwR+wxCBX
	 NmpriLlBysbRDcOvAMeHrk57ldNOlsu+OUH2PZjbpUwIX6yyndzsuSrBZ5rjJr6dIN
	 /zv9lIqoz6iZ2QyMjZyCmHZRYb17HmxKZBjzU95elFTPzsPxy++XU/Xl8QgXIYqSKQ
	 6ysqvqt/XOhOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 886738217E;
	Thu, 17 Dec 2026 22:26:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 601161BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5D8388225D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VQcPNs3m3RFJ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 86C6C82191
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bW8cZC3N
Received: from mail-qk1-x72a.google.com (mail-qk1-x72a.google.com
 [IPv6:2607:f8b0:4864:20::72a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 86C6C82191
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:42 +0000 (UTC)
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-93f2f2edb19so116114085a.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546401; x=1798151201;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SQxTRq5QNfzbcWl8CUGsJYzet6b07RDZSeX97Qf2/jU=;
 b=bW8cZC3NT62IVmDh8I9gAVpw0lSSw7F9U00X4q8D5IK3K8DF7NjAIUP8m4GtqAeB11
 l9lZOrYEX3qPY5F9YU63vmTMw5euKw3/Dc8L4rgkF9hhQFqPttuufc0vbb3coJ49uOq4
 1SzR+NBCUHxRxPlizhfZYAVES6ltVfR01msWiM9iDBIhDN7ZlR7wA61xjphwD4pcTY43
 y55mvaA+y/7RG9gZiO4o8LNvhk294Pirf82h2MTBsiHsgxJEQm1WgzHlpOTfM+MXLGa9
 9S2imBy61SjmcPJ/r65WFesD4naDwgiltNLzNpR5GtzMQI9yalTONgurSrotYXfjYTpH
 KUBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546401; x=1798151201;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SQxTRq5QNfzbcWl8CUGsJYzet6b07RDZSeX97Qf2/jU=;
 b=lxH2NQbmgoG7YUTFjOG2VZVMq//VJn0mFYWi/q2lq9/8tPcrPhivx/AiDyz8/gEokP
 gKgCYLVkFxjn18x58OX7+D9F/iNVGhAmUMz0e6p4VQDmT6HoNCU2fzRU7EocEG02ZZPQ
 hYb9DZzuKIvjVu8/l7i0BeAIB0bDV+ty99ZI25uzLHiYHhgCqCjPfdbDDutqiCxHHuuP
 QS8duKoG/4U5g0wzolz8ScqtiAWw++7Au2b6KqbsfnXLJm7zxeacBFI8kBC1GO+AiaJf
 c84cPUM5Bz4w7ZGS0WpD0RdV9AD5OX3QDqPpC33wyLD4Mq7JwTlSJHVR4U4cchW7Hd6T
 cK5w==
X-Gm-Message-State: AB4q+uFVwr7f14A18mK63y7+PG4Z0sQe0Y9L3QH89lxsngCZkzCqV1lX
 TLiH97cXx5fj3+9gRjO1oMmdpnT8fjkRgGvSRab2Xoy8kDpjdcrcjHHfVFzq2g==
X-Gm-Gg: AZFdTZdZf+7SeWYLk4YekqQdVscx7DV+hJ5QtiEOsWieQFwTphfDgQ4cNYyZMY/JSmd
 UA06Ig1OVzwBwK77uT1f68+Wbo32C8CEBWM0QQDbKMO0OO4Z1mnV7o45wqv1Agtj8lLJiz9cMAd
 NfWg66sCdlCvJu1nN02F8HA8ZUq1PeUqwVsAPcW0hw2ydpD1jOfeVneN4PuXys6yjoNJe8NfMST
 gABUt4dwPoUkdIndxVQuijfCKCt7j2lTu6387ZZyFFCKPkUaBF1dKDbSSh+pLr/Ik6I1g8vGxXN
 TGI2o0GveGT5h2EYH8FvjMwkIILS/TQGPQAP8v/Qa3tYL0DajbcNUBmPr0ew4S6FPRVJe9hYmDm
 3aMFhmuXNLCA4GxafKOnHFcKwHb3jwyTPPw4NvZv/jZ7P3GrnzFKPu343AJSG79x/i2RFUFBvQA
 LXoYcl95Hi5L+Ll/eD9UOvDrDB3W+wAeLKhaZMueHFjxi+JrNuzIFu075sKWPa2Gn1nmjRljfO8
 PsJp9MIm1ZgEz2mMPaJT9+QC0+Z2kaZJJyp/O3xbD2y5KN2T6P5RFAaXYqPfQ95M9e1XXPfaiLw
 2mRzOYlm27uq9u54ufiAuFkSlO2K3xJIFp2576I0ZvC7HYgaVusFHPgrIlbpbpKDn8MnYA==
X-Received: by 2002:a05:620a:a99a:10b0:94e:97c1:720 with SMTP id
 af79cd13be357-94f122e6a4bmr464158385a.33.1797546400952; 
 Thu, 17 Dec 2026 14:26:40 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:40 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 15/25] mbedtls/external: Decode multiple certificates in
 SignedData
Date: Thu, 17 Dec 2026 17:24:12 -0500
Message-Id: <20261217222424.834621-16-raymondmaoca@gmail.com>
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

Restore 6e7acd36de4 on top of the 4.1.2 parser. EFI signatures may
carry a chain of certificates. Parse each DER sequence within the
certificate set, append it to the X.509 chain and return the count.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 .../external/mbedtls/include/mbedtls/pkcs7.h  |  4 +-
 lib/mbedtls/external/mbedtls/library/pkcs7.c  | 75 ++++++++++++-------
 2 files changed, 48 insertions(+), 31 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index bec78909978..975d556c601 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -20,9 +20,7 @@
  *    DER only.
  *  - The RFC specifies that multiple digest algorithms can be specified
  *    in the Signed Data type. Only one digest algorithm is supported in Mbed TLS.
- *  - The RFC specifies the Signed Data type can contain multiple X.509 or PKCS #6 extended
- *    certificates. In Mbed TLS, this list can only contain 0 or 1 certificates
- *    and they must be in X.509 format.
+ *  - U-Boot supports multiple X.509 certificates.
  *  - The RFC specifies the Signed Data type can contain
  *    certificate-revocation lists (CRLs). This implementation has no support
  *    for CRLs so it is assumed to be an empty list.
diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index baeb36852d9..7e820303ffd 100644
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
-- 
2.25.1

