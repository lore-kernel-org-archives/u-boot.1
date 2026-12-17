Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC88606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EwwCTPY8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+RTwBmE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8ED4D6102C;
	Thu, 17 Dec 2026 22:26:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zkErJCFyZcP3; Thu, 17 Dec 2026 22:26:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A9B0E60F8B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546411;
	b=aMCEFy6xhnaaMntke0hfgtxceluoCy+TGw+X+V2K4PIsJ4+WbyGsQ8UBJtbQ04/2FBI9
	 82fpdYCqYm/8KX0cuUZ1f+Ncfl12gfvwVEiABMPKWW0FuKrOP4f2jZKx1Xl0BGj/C4PTP
	 VEiuHF0CkeT5H1tn73gBElSiVfxjxlbjvnnq7aSori3q1KQxkyu1nqZ2L4ymJgi5hmPSr
	 B1+rhROmhrG8dbxdqn3RR5wLy3spcRCsHaiWnBRRtz85rQVKQlOZCtpnVOlQCwb8hUPW0
	 IfBNgtoUCIDR/EwBVVr54NO8eAbNSjwUz+VpJE2PXa+FBaAscgP+2t4SW4V3aMXsTVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=noDue4aflkJPt7OcOkYy0Vz2/HuYfjCHUCKpryHIWfA=;
	b=YKUoc7o/q8FVg22kq+vtyplwqvFW9dfnMdy4Ee0vxNkZRBvb7IVq9UqlXVaViXUgpAjs
	 SgnVcbKswI27tEA3p80nS9nrzU7D8iIYQQjjcb6gYSoDNn05PeBCZSvftAy5IooeOQ8iv
	 sK/Kyuwi1c8rku/O8BAkIVMfqXxfNth2Z3jbDt/QucZnyvO1cQ5gQFnruICmIf3/MDwnx
	 kxwtOadVPmyLOzGQ9eYSo0WGK6ydH9biq1z/T+JpH1iio2FmgscqJqvi63wls/h2lyZuC
	 ek3UJJrJaeoMTp4oENd1Q+eA+QsaTLgzFcleie7NBjXiPOaeHACueSoQNqrXVfFuMpg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546411;
	bh=noDue4aflkJPt7OcOkYy0Vz2/HuYfjCHUCKpryHIWfA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EwwCTPY8e2gPJV6NsBj2SgnL0/6sBwZoPEKmFHjZ9Bimu8aETC0ivVxN7PwZ5fIqi
	 1mHqCt5SiOKx8SSrFdbqvIG0Ggzg3gNglh+cmYyqXyUY8SCDc5tLqw7M5PXJv6T4TX
	 AfNCbIbPk+c7FLe0GOCJMccT15L3v2hQK2zeHCcf3S2tdlAbr8AJm9ypBn82kcwCwp
	 b8c6FlsptM8MzJETGdzRPBH0V6Ym+EBU3nNK7lPBC1sxBrcZQWzFQh8jORGP9pEqan
	 Iplyk7io262lobH4Qgv82Go1YFZIsScc1J1bsHH1XDL7SBzYC9E4KHLXL1EhkgkT4D
	 XE3f70TklcKBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A9B0E60F8B;
	Thu, 17 Dec 2026 22:26:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id ECC351BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E700D8225A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wrrZfAhPUVLK for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 197EF822C0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::733"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::733; helo=mail-qk1-x733.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=U+RTwBmE
Received: from mail-qk1-x733.google.com (mail-qk1-x733.google.com
 [IPv6:2607:f8b0:4864:20::733])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 197EF822C0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:48 +0000 (UTC)
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-94c9138f7edso143003285a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546408; x=1798151208;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=noDue4aflkJPt7OcOkYy0Vz2/HuYfjCHUCKpryHIWfA=;
 b=U+RTwBmEJrjEYmTmq08asIg+CQ+8fKAaRL50zQwBquxMHcuMBKafXWoK2Y8s0WrN+Q
 TTv5jVzOGdkVN8Up+IlGY139tqDL4U/8fxV481cMoPaklXRMCI/ceEZqWF/ID9y8ownK
 v24T2GvVQYk5nZPUzjSSh0UxLCZKjP5ioI+d0TpJgJc/X/2r3VbOUkVAxJrjsEYlVzRH
 ysx2QHSi7gCA+FwzXqlJS9shaIAyOeNZGMwX2h1WTb/XLHKiKLZznjeW0nW4DenJisio
 cIDD4h/sFpri4simGqWQfknlYeTW2q59JbMO9QHVBh6Fw4DMrFoqS3EEPOBJ6IP+3F0a
 5/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546408; x=1798151208;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=noDue4aflkJPt7OcOkYy0Vz2/HuYfjCHUCKpryHIWfA=;
 b=rNDDIrSZcgr6OwYScKctfydFJwB6GTb+WuZXm2fLyHQBeRjuui7xUGd2EzDX9daRBi
 idiBkxaIEq5C8+ER9ryi+hG0hrcqobrDB0/T66DrEXgguf/WertT2rXaMW4iZ59/+PHZ
 REvLaGWxDn4yS+PHkLOI3hJ+AcHpEHqCGCG68FazMuNFz4RWkvftDjBbHHyJrLa9ZpL+
 iYloDxpIIOaz3sOFSlQyeNlYZKaTqCBlPKcjZ/0DHhjv7GZMRDUx4bU0xVsXvRcBM0S/
 eVb4KFLT/FiNDxvKy7ek5+QE3zzLJC6727/9Z5tugmb2xWxOhMu+0lfpG2wm93nevUbj
 e93Q==
X-Gm-Message-State: AB4q+uF5H6GqBXWU8NbCxBCCDaupLsMjqDN7+ygx9+9j2ck6KHmxjj9l
 O8eKTtzlCfiPLt/aTOYZy7vBi4Rt/+eZQiEvyI/pl1T8aHXfQxoBVmQcQIUrCg==
X-Gm-Gg: AZFdTZf+PAXfwxu/pkMhQntS+YWbEkXDdtsMOSqLfdx8Vjtu8rWeeXG7bUdHKAeZxn9
 j0byx4G2ePPttsRD2qjvqzIhcUsp1FIeVCqpMxraOLjeZu/nsEUvXU/wYoudlfXE6K8NTWrMP9e
 pEpu6usRice+YZCNSJc0/ueMerEqlsTo01IQo5c5Z0s9M0OLMYzvSoTQqt+pBRIU4vjKqiY5Q6z
 8ZjgWio58HIbMjP06HM5JVjbGvc8IRkOyYBBli/1M1Preh0EapUEASb8eoJzh+j66f148yLGg6R
 elaqu+7Yt5iKwsAr+9w8JK+kcHUFTl+PFN0oNWx/uorHZk37dSAxOqYzMJk15ztY5dFU3dKnKqh
 kkeLSjM7XR/82+cJSawyBwa6B64BedLTAhVg6ukGS+X55Gu0hwQIKhEx+8++fs3lKvopnRD/8ho
 4xbTXanOgEz/CNi+K/BE57p0+ebvl5gSKOlKjCyuVY210dmfdFslkbtsAoe+020719hn7ReSmMZ
 Q8hqj1swpGHvTm1jxmCtmwncTrQMEWCob7HddvOOKBsaxGoKtL2++czZXp3pBxUToHYLUthalgS
 26XTxjOyGHJiuZTSouYrZduDXilB0W5NbF4i1TnJo3SaOc9vGl/EDNz6S4HI93XIur4Whw==
X-Received: by 2002:a05:620a:40ce:b0:939:5cd5:e243 with SMTP id
 af79cd13be357-94f0e979150mr652840985a.6.1797546407616; 
 Thu, 17 Dec 2026 14:26:47 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:47 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 17/25] mbedtls/external: Expose the certificate fields used by
 EFI
Date: Thu, 17 Dec 2026 17:24:14 -0500
Message-Id: <20261217222424.834621-18-raymondmaoca@gmail.com>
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

U-Boot inspects certificate signatures, issuer and serial data,
signer lists and the embedded certificate chain. Expose those
members in the local declarations without enabling private access
throughout U-Boot.

Move the declaration of the signing time parser to the public X.509
header so the PKCS#7 adapter can drop its internal header include.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 .../external/mbedtls/include/mbedtls/pkcs7.h  | 20 +++++++++----------
 .../external/mbedtls/include/mbedtls/x509.h   |  3 +++
 .../mbedtls/include/mbedtls/x509_crt.h        |  6 +++---
 .../external/mbedtls/library/x509_internal.h  |  2 --
 4 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index 975d556c601..ba05cb7931c 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -119,14 +119,14 @@ mbedtls_pkcs7_authattrs;
  */
 typedef struct mbedtls_pkcs7_signer_info {
     int MBEDTLS_PRIVATE(version);
-    mbedtls_x509_buf MBEDTLS_PRIVATE(serial);
+    mbedtls_x509_buf serial;
     mbedtls_x509_name MBEDTLS_PRIVATE(issuer);
-    mbedtls_x509_buf MBEDTLS_PRIVATE(issuer_raw);
-    mbedtls_x509_buf MBEDTLS_PRIVATE(alg_identifier);
+    mbedtls_x509_buf issuer_raw;
+    mbedtls_x509_buf alg_identifier;
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig_alg_identifier);
-    mbedtls_x509_buf MBEDTLS_PRIVATE(sig);
+    mbedtls_x509_buf sig;
     mbedtls_pkcs7_authattrs authattrs;
-    struct mbedtls_pkcs7_signer_info *MBEDTLS_PRIVATE(next);
+    struct mbedtls_pkcs7_signer_info *next;
 }
 mbedtls_pkcs7_signer_info;
 
@@ -136,12 +136,12 @@ mbedtls_pkcs7_signer_info;
 typedef struct mbedtls_pkcs7_signed_data {
     int MBEDTLS_PRIVATE(version);
     mbedtls_pkcs7_buf MBEDTLS_PRIVATE(digest_alg_identifiers);
-    int MBEDTLS_PRIVATE(no_of_certs);
-    mbedtls_x509_crt MBEDTLS_PRIVATE(certs);
+    int no_of_certs;
+    mbedtls_x509_crt certs;
     int MBEDTLS_PRIVATE(no_of_crls);
     mbedtls_x509_crl MBEDTLS_PRIVATE(crl);
-    int MBEDTLS_PRIVATE(no_of_signers);
-    mbedtls_pkcs7_signer_info MBEDTLS_PRIVATE(signers);
+    int no_of_signers;
+    mbedtls_pkcs7_signer_info signers;
 }
 mbedtls_pkcs7_signed_data;
 
@@ -159,7 +159,7 @@ mbedtls_pkcs7_conten_data;
  */
 typedef struct mbedtls_pkcs7 {
     mbedtls_pkcs7_buf MBEDTLS_PRIVATE(raw);
-    mbedtls_pkcs7_signed_data MBEDTLS_PRIVATE(signed_data);
+    mbedtls_pkcs7_signed_data signed_data;
     mbedtls_pkcs7_conten_data content_data;
 }
 mbedtls_pkcs7;
diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/x509.h b/lib/mbedtls/external/mbedtls/include/mbedtls/x509.h
index b408d5e0dda..d6183cceba9 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/x509.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/x509.h
@@ -515,6 +515,9 @@ size_t mbedtls_x509_crt_parse_cn_inet_pton(const char *cn, void *dst);
  * \return         0 if successful, or MBEDTLS_ERR_X509_UNKNOWN_OID
  */
 int mbedtls_x509_oid_get_md_alg(const mbedtls_asn1_buf *oid, mbedtls_md_type_t *md_alg);
+/* Parse a signing time in PKCS #9 authenticated attributes. */
+int mbedtls_x509_get_time(unsigned char **p, const unsigned char *end,
+                          mbedtls_x509_time *t);
 
 /**
  * \brief              Translate a signature algorithm OID and parameters into PK sigalg
diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/x509_crt.h b/lib/mbedtls/external/mbedtls/include/mbedtls/x509_crt.h
index 037c322a75f..1a444a6de36 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/x509_crt.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/x509_crt.h
@@ -78,9 +78,9 @@ typedef struct mbedtls_x509_crt {
 
     unsigned char MBEDTLS_PRIVATE(ns_cert_type); /**< Optional Netscape certificate type extension value: See the values in x509.h */
 
-    mbedtls_x509_buf MBEDTLS_PRIVATE(sig);               /**< Signature: hash of the tbs part signed with the private key. */
-    mbedtls_md_type_t MBEDTLS_PRIVATE(sig_md);           /**< Internal representation of the MD algorithm of the signature algorithm, e.g. MBEDTLS_MD_SHA256 */
-    mbedtls_pk_sigalg_t MBEDTLS_PRIVATE(sig_pk);           /**< Internal representation of the Public Key algorithm of the signature algorithm, e.g. MBEDTLS_PK_RSA */
+    mbedtls_x509_buf sig;               /**< Signature: hash of the tbs part signed with the private key. */
+    mbedtls_md_type_t sig_md;           /**< Internal representation of the MD algorithm of the signature algorithm, e.g. MBEDTLS_MD_SHA256 */
+    mbedtls_pk_sigalg_t sig_pk;           /**< Internal representation of the Public Key algorithm of the signature algorithm, e.g. MBEDTLS_PK_RSA */
 
     /* Unused field reserved for future use */
     union {
diff --git a/lib/mbedtls/external/mbedtls/library/x509_internal.h b/lib/mbedtls/external/mbedtls/library/x509_internal.h
index 7b65331736c..52632df2432 100644
--- a/lib/mbedtls/external/mbedtls/library/x509_internal.h
+++ b/lib/mbedtls/external/mbedtls/library/x509_internal.h
@@ -32,8 +32,6 @@ int mbedtls_x509_get_rsassa_pss_params(const mbedtls_x509_buf *params,
                                        int *salt_len);
 #endif
 int mbedtls_x509_get_sig(unsigned char **p, const unsigned char *end, mbedtls_x509_buf *sig);
-int mbedtls_x509_get_time(unsigned char **p, const unsigned char *end,
-                          mbedtls_x509_time *t);
 int mbedtls_x509_get_serial(unsigned char **p, const unsigned char *end,
                             mbedtls_x509_buf *serial);
 int mbedtls_x509_get_ext(unsigned char **p, const unsigned char *end,
-- 
2.25.1

