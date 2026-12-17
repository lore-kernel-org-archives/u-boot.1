Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463F0606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KNpuKsD0;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=luzJVylY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F054041080;
	Thu, 17 Dec 2026 13:31:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id llZDco6DLORv; Thu, 17 Dec 2026 13:31:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B217D410C5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514282;
	b=syPEgFJUbJvFiZwcA9uyt80L7zqwjrPSNKkGbewUhq02gE81RDwGQha4uLTMtDyCyOZO
	 utGA9sC8VKkCLpxCV1QwXDoYocojVCkSH3UNYKDxva1yQ9y9dPdwyAEqKBkpRu7TGQyV2
	 MJ+ybwpFL9K0ARYlKFUV3srswO+RcWq1yvyGKE0jJbizUn4i3l9tEBfIs1S2132uXjOt5
	 JHmuG/HEb8YH3XKCLn9Y5yqFjLOZr2Oe+qtHbjMhgHBiudfzQUhU+pigdMEn3xcbmP7Uw
	 c/0WPgTWDF6QXD1yAseOAvPBtia3hzSFRRQFtza+DXFWVHwqjOHbYMdTg8mlurEHDRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=w999rvyDjbZERWfmtoYcbqqixIAnh6xwPCofU2jlJKw=;
	b=oijiINgchbjGRl2LUZFvdUAoNhcgk+H3+wOsvKwSmJwM88TDriovUWK3cuqhTANBrBSa
	 VGdHp/nWKl7TP4i7aXcvMLIZ4OgXF7GWlByy9iWniuesUpnyWTzHuKGZQJbIoJNG3YTjD
	 0F/lXInl73VzV3YSAUXzBhTK5l3wZUy87ka31WbpvytnW9wOFANuBo8zUtqkSAnvR8w6Y
	 XXLi1jEblAezHg83FXJHnbkCSXw/a6NPCJ3Pn/5tOT05EO1G1smo/N2azfW4Q2yR4bijD
	 C3FjOwcCcerurDtDQttgdNC8bW2uul3BhHv8mKlEqGnfbpQc0EzRXWVTLMtyfanj0wA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514282;
	bh=w999rvyDjbZERWfmtoYcbqqixIAnh6xwPCofU2jlJKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KNpuKsD0bspvNFJvEyrG8qCBQ+AGae/s89bqy4aYrKw6/f3/lehZZ7Za2VyXzXWti
	 14YbDTLVtD/GhZwFzByjsGs1hKcwcDK5+jUtfOMH1AmGoE0JEMuzTh+YPDQa/Rseo3
	 A/lqKJOIAQdTN5EowqvjAU/J0JZLjNRodqa3xrM8vka7i3jBn+fbCziXqIAeGRzoG0
	 1OjZ9mt7Pal+ybOD2Hb9KMYNHBueJViRt/LvQmw9O3+wmQQGZEPVLtALF9kmZlkmgx
	 FmjdFks6gasjVNYWHx4DxPm9nU24oAHlQT9k6gWJQP+cDsCRULAABOGLgFuxfP9waJ
	 gchr3VSDjXb7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B217D410C5;
	Thu, 17 Dec 2026 13:31:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7DF30D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6EC7460F14
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MAyu1cjk_BLf for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4774B60ED7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::534"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::534; helo=mail-ed1-x534.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=luzJVylY
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4774B60ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:16 +0000 (UTC)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6b88aab58fdso40326a12.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503835; x=1798108635;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w999rvyDjbZERWfmtoYcbqqixIAnh6xwPCofU2jlJKw=;
 b=luzJVylYGvOtrk24qkuDK7V5oP0fUMOYeZVzSE8nceY5MEgjJKlFVbsVyON5b4iEtf
 4ah3duH0fj62eqW7oJpU8KJsit5CZ543BiaVHVi+jF9X3gn5w6hS6WhhCtx/C7/66MJz
 kyPEXltO2J2B3ElIxTZfLoE4cYKdymMkjqjUQDpwudTduaHVnzJb/XnZKMilFV4hLLtn
 TxsHfIu5JVVUFO/gvIWUdv8OZTh6UR6xBm6cOLbrw8NXyCUs5bHPbcoVtNezhLRCkutq
 npAwe1xmIzZM73jEKWROwizoSNdBF83WbyMV5dVBvzwHtdCsn405gvcnAKSLRNZutDk1
 FuJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503835; x=1798108635;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=w999rvyDjbZERWfmtoYcbqqixIAnh6xwPCofU2jlJKw=;
 b=N/iLzESMANlo6dWKYt0bSqciueRQ/Wanm5x8okHQPAsn5qygojfXAGZfhK9l4PkMbn
 71BRoTnq+Zsi72gYaZ8rabDXlxVczHoHiIN/oJf/XNNcy/pAaoJ9dXU8IhB6uspgzAq3
 3jFRllJNiPQDgzWCbp69zbkG8dW0cagV3zRyKD28KY2CVUrj0mlmZ0KpAryS6huP01u2
 2HqyyJGl5Q11FqWD5jE3DvS99FPMd0BcFmxv5MDuF0cnB/JiNAbEK6yObPBlUmZEcHVr
 85UM0CIeiW64PY2F87q9LmPcpkhOoK1OkvGpJWY39BNiCaoGZFRgOI5rraFlEsFApJa0
 ApOA==
X-Gm-Message-State: AB4q+uFs1YmoCIrziYKkgO/6mxqzQEG7MJQmPr9B1vuH1041SSYcwuGk
 tmyfpxvuCoXrP6PS0BFf9FySShfN/5Jvn79jYBc80p/MFQjuwBjBbHPsiCzdfbOzXG85XVaJzck
 mtUH4
X-Gm-Gg: AZFdTZdY1a29vntrYMbHTXya2PAUIcyuICk4FiXC60oh9UswLNXF2jRWx+HYVpftYXc
 J08dvKlm6sA95zWyC5X6dHe9AGqjhmmKAJjY8PSrCfSuCC6T1tFDJefM8dFiYsxAiMrWwnrh280
 IHeDswCQas3YV0XgjDrOyB4GSs4FWoAsQRfjwGSD7vII13vH56hfv2iuKGN+XU0QcrgMUS8wyLM
 5J/L/4np770gNXSmsjKzz5ntK0Njazi71ZaAOzVpc/92cJh+iqq2VYkkAAWCYK9zfVzc09csa/5
 XI95BkHURJPv0hYaYG0qWcvILUQPUiMFYOpV65ldUnS89B01NuJq1GKjTPbAay60tQ4lNIxwQ07
 ypG0ZneaUl37ChCZEPkEwUWraC4u47s81Y4Hfh+QRFQQlqssvngyKilqyrG2rlZ6aDm5HBNgLu9
 sLJgAMMBLWVk2CIZ1pVIN6OXy7BlLuSGRWqR5HgZZM+a7z2t69XKz500TWvcuBSBUPKol3hrjwH
 xVcJR0xL2534hZkN3HC/nxt8lhovg+YNSKlxJyMxj7Y5Lz37y0kAuuXpEEFuJgKtXaWl9IWW4ey
 2aoCJGlhMnT27gAowPV6/5iOtq1kzktWErQUp8l7+AMv41lz5qxLeBRfha7mkzz+57CvCP39QUv
 +tJLWSvB1MYLB4sk71QyWrD1jcUAaDio=
X-Received: by 2002:a05:6402:795:b0:6ba:382a:57ba with SMTP id
 4fb4d7f45d1cf-6cb346cdf87mr786106a12.2.1797503834812; 
 Thu, 17 Dec 2026 02:37:14 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c803625fc5sm2953906a12.3.2026.12.17.02.37.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:14 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Raymond Mao <raymond.mao@linaro.org>,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 05/16] pkcs7: support MicroSoft Authentication Code
Date: Thu, 17 Dec 2026 11:36:42 +0100
Message-ID: <20261217103653.2814395-6-anders.roxell@linaro.org>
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

From: Raymond Mao <raymond.mao@linaro.org>

Populate MicroSoft Authentication Code from the content data
into PKCS7 decoding context if it exists in a PKCS7 message.
Add OIDs for describing objects using for MicroSoft Authentication
Code.

Signed-off-by: Raymond Mao <raymond.mao@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 .../external/mbedtls/include/mbedtls/oid.h    | 30 ++++++++++
 .../external/mbedtls/include/mbedtls/pkcs7.h  | 10 ++++
 lib/mbedtls/external/mbedtls/library/pkcs7.c  | 60 +++++++++++++++----
 3 files changed, 90 insertions(+), 10 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
index dc70d3267425..4c141ab6bd06 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
@@ -235,6 +235,36 @@
 #define MBEDTLS_OID_PKCS9_CSR_EXT_REQ           MBEDTLS_OID_PKCS9 "\x0e" /**< extensionRequest OBJECT IDENTIFIER ::= {pkcs-9 14} */
 
 
+/*
+ * MicroSoft Authenticate Code OIDs
+ */
+#define MBEDTLS_OID_PRIVATE_ENTERPRISE              MBEDTLS_OID_INTERNET "\x04\x01" /* {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) */
+#define MBEDTLS_OID_MICROSOFT                       "\x82\x37"  /* {microsoft(311)} */
+/*
+ * OID_msIndirectData: (1.3.6.1.4.1.311.2.1.4)
+ * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 4(4)}
+ */
+#define MBEDTLS_OID_MICROSOFT_INDIRECTDATA  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
+    "\x02\x01\x04"
+/*
+ * OID_msStatementType: (1.3.6.1.4.1.311.2.1.11)
+ * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 11(11)}
+ */
+#define MBEDTLS_OID_MICROSOFT_STATETYPE  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
+    "\x02\x01\x0b"
+/*
+ * OID_msSpOpusInfo: (1.3.6.1.4.1.311.2.1.12)
+ * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 12(12)}
+ */
+#define MBEDTLS_OID_MICROSOFT_SPOPUSINFO  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
+    "\x02\x01\x0b"
+/*
+ * OID_msPeImageDataObjId: (1.3.6.1.4.1.311.2.1.15)
+ * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 15(15)}
+ */
+#define MBEDTLS_OID_MICROSOFT_PEIMAGEDATA  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
+    "\x02\x01\x0f"
+
 /*
  * ECDSA signature identifiers, from RFC 5480
  */
diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index aa9764e19a55..cfc013a759ca 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -136,12 +136,22 @@ typedef struct mbedtls_pkcs7_signed_data {
 }
 mbedtls_pkcs7_signed_data;
 
+/* Content Data for MicroSoft Authentication Code using in U-Boot Secure Boot */
+typedef struct mbedtls_pkcs7_conten_data {
+    int data_type;  /* Type of Data */
+    size_t data_len;    /* Length of Data */
+    size_t data_hdrlen; /* Length of Data ASN.1 header */
+    void *data;     /* Content Data */
+}
+mbedtls_pkcs7_conten_data;
+
 /**
  * Structure holding PKCS #7 structure, only signed data for now
  */
 typedef struct mbedtls_pkcs7 {
     mbedtls_pkcs7_buf MBEDTLS_PRIVATE(raw);
     mbedtls_pkcs7_signed_data MBEDTLS_PRIVATE(signed_data);
+    mbedtls_pkcs7_conten_data content_data;
 }
 mbedtls_pkcs7;
 
diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index 4e3b554f0ef8..060a7595a6ed 100644
--- a/lib/mbedtls/external/mbedtls/library/pkcs7.c
+++ b/lib/mbedtls/external/mbedtls/library/pkcs7.c
@@ -28,6 +28,13 @@
 #include <time.h>
 #endif
 
+enum OID {
+    /* PKCS#7 {iso(1) member-body(2) us(840) rsadsi(113549) pkcs(1) pkcs-7(7)} */
+    MBEDTLS_OID_DATA = 13,          /* 1.2.840.113549.1.7.1 */
+    /* Microsoft Authenticode & Software Publishing */
+    MBEDTLS_OID_MS_INDIRECTDATA = 24,        /* 1.3.6.1.4.1.311.2.1.4 */
+};
+
 /**
  * Initializes the mbedtls_pkcs7 structure.
  */
@@ -448,7 +455,7 @@ cleanup:
  *      signerInfos SignerInfos }
  */
 static int pkcs7_get_signed_data(unsigned char *buf, size_t buflen,
-                                 mbedtls_pkcs7_signed_data *signed_data)
+                                 mbedtls_pkcs7 *pkcs7)
 {
     unsigned char *p = buf;
     unsigned char *end = buf + buflen;
@@ -456,6 +463,7 @@ static int pkcs7_get_signed_data(unsigned char *buf, size_t buflen,
     size_t len = 0;
     int ret = MBEDTLS_ERR_ERROR_CORRUPTION_DETECTED;
     mbedtls_md_type_t md_alg;
+    mbedtls_pkcs7_signed_data *signed_data = &pkcs7->signed_data;
 
     ret = mbedtls_asn1_get_tag(&p, end, &len, MBEDTLS_ASN1_CONSTRUCTED
                                | MBEDTLS_ASN1_SEQUENCE);
@@ -492,25 +500,57 @@ static int pkcs7_get_signed_data(unsigned char *buf, size_t buflen,
     if (ret != 0) {
         return ret;
     }
-    if (MBEDTLS_OID_CMP(MBEDTLS_OID_PKCS7_DATA, &content_type)) {
+
+    /*
+     * We should only support 1.2.840.113549.1.7.1 (PKCS7 DATA) and
+     * 1.3.6.1.4.1.311.2.1.4 (MicroSoft Authentication Code) that is for
+     * U-Boot Secure Boot
+     */
+    if (!MBEDTLS_OID_CMP(MBEDTLS_OID_PKCS7_DATA, &content_type)) {
+        pkcs7->content_data.data_type = MBEDTLS_OID_DATA;
+    } else if (!MBEDTLS_OID_CMP(MBEDTLS_OID_MICROSOFT_INDIRECTDATA,
+                                &content_type)) {
+        pkcs7->content_data.data_type = MBEDTLS_OID_MS_INDIRECTDATA;
+    } else {
         return MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO;
     }
 
     if (p != end_content_info) {
+        unsigned char *tmp_p = p;
+
         /* Determine if valid content is present */
         ret = mbedtls_asn1_get_tag(&p,
                                    end_content_info,
                                    &len,
-                                   MBEDTLS_ASN1_CONSTRUCTED | MBEDTLS_ASN1_CONTEXT_SPECIFIC);
+                                   MBEDTLS_ASN1_CONSTRUCTED |
+                                   MBEDTLS_ASN1_CONTEXT_SPECIFIC);
+        if (ret != 0 || p + len != end_content_info) {
+            return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO,
+                                     ret);
+        }
+
+        /*
+         * U-Boot Secure Boot needs to calculate the digest of MicroSoft
+         * Authentication Code during verifying an EFI image.
+         * Thus we need to save the context of Content Data.
+         */
+        pkcs7->content_data.data_hdrlen = p - tmp_p;
+        /* Parse the content data from a sequence */
+        ret = mbedtls_asn1_get_tag(&p, end_content_info, &len,
+                                   MBEDTLS_ASN1_CONSTRUCTED |
+                                   MBEDTLS_ASN1_SEQUENCE);
         if (ret != 0) {
-            return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO, ret);
+            /* TODO: Other Content Data formats are not supported at the moment */
+            return MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE;
+        } else if (p + len != end_content_info) {
+            return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO,
+                                     ret);
         }
+
+        pkcs7->content_data.data = p;
+        pkcs7->content_data.data_len = len;
+
         p += len;
-        if (p != end_content_info) {
-            return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO, ret);
-        }
-        /* Valid content is present - this is not supported */
-        return MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE;
     }
 
     /* Look for certificates, there may or may not be any */
@@ -623,7 +663,7 @@ int mbedtls_pkcs7_parse_der(mbedtls_pkcs7 *pkcs7, const unsigned char *buf,
     }
 
 try_data:
-    ret = pkcs7_get_signed_data(p, len, &pkcs7->signed_data);
+    ret = pkcs7_get_signed_data(p, len, pkcs7);
     if (ret != 0) {
         goto out;
     }
-- 
2.53.0

