Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2EF606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BsJIuABQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjEOWaWX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6D1E60FB2;
	Thu, 17 Dec 2026 22:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W0x5HmvHo1IB; Thu, 17 Dec 2026 22:26:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A9A6E60F6E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546399;
	b=SPgN/ONDTM3hH4yTGrAu7gYW+TqhI4m13QXqwXrSMsaXFWwTHqa61z7Xxkf1sDw3bUJY
	 sGOX0ex5kpDLYds29V0CwjUHTzfyrqCvMXRs8NvNXqIxwWlNhVYR6KofDKIMDcivHp2Kr
	 zmm1JYrziX1O1czlt4lk+V/QJIuZtv7e69rIeIMa81BfMCahrDj593JTJfR8L6i270F6U
	 skeQOWXV1U/xXJs7sV8rzvqJ09awdwo4dDNkjrgWEAI50IQM0Y2JHKnt8DxXWzzQwp4n5
	 ktlEYIQe9WvmQH61PSCV96iO4wteT1XFwk1FDv8b751DQwI5R/yNHn8x8DIS5OrDarg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546399;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rP0JWGzzGGkYJencmcflMaOJHckAacEC4LtY/tXQazk=;
	b=AfSJedFb4eyd9ekzP0u9zPGgXnVRB6me9fwOE9ZOvoBH2bKZ9xxbt6XcIb1CCGmohM8M
	 X6viEBRWJP4Csb/gR9QnaYq1REdyNB2SMWbY40q6F4gf30ycnUhTU7YXz43/EdVn5SiFu
	 bWQyrKDM1dSIhcQxN9cUSkCCRkWIY+5YatGSCrX4od6DQbvhb/9wANNcFuT4lZYMBYwv5
	 CZrZktvWNgOk50bhXlglIMxp3xB0o8okm9/yGuwQuSOeWuaRI7V/IFSJTmvqMdyMocDot
	 soO4AZ4uWq3crp6olM6apCi+ucjinmQDgCquQHLnxR7jVcYGehFuFa39Aj46gB6sHOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjEOWaWX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546399;
	bh=rP0JWGzzGGkYJencmcflMaOJHckAacEC4LtY/tXQazk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BsJIuABQJrdusJ8FiWrUt8lbcqs49WeMgvEBJFkU+OJdCIFO170JTiE5iFwA9HuSu
	 x3F0aZy45EZHUKXRSSvPUtVlPf9kSUQxJk+1cI3Sf0QaDzVloJhRIt60qF4Ysl9jRs
	 WceKhYURXIqaa3PInuyYYWn8c0DxXcn9T7ScPq1KUE6P517USW7SDS0BI/qG30xei4
	 9nJIoLrFVreNIbADS5+52I+dUC+HaWcwYI4KNDo2Il/PtS1pNU/tWyrltBo0qeXPeF
	 i/8midPtXGKIebrJAWF03rnxMpiZojDpOcffUgGvHE8tdU4YYn5YfUv214Iuxblpqs
	 0P42GqzPRhPEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A9A6E60F6E;
	Thu, 17 Dec 2026 22:26:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D983AD3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B7C7C60F86
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7n0_SO2ykNd for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BCD6260F6E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::732"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::732; helo=mail-qk1-x732.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MjEOWaWX
Received: from mail-qk1-x732.google.com (mail-qk1-x732.google.com
 [IPv6:2607:f8b0:4864:20::732])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BCD6260F6E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:36 +0000 (UTC)
Received: by mail-qk1-x732.google.com with SMTP id
 af79cd13be357-94b098d8ce5so84109785a.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546395; x=1798151195;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rP0JWGzzGGkYJencmcflMaOJHckAacEC4LtY/tXQazk=;
 b=MjEOWaWX/6maXDIa2onrSgY1cYdq6i2gbeVPhf/7oYLv5SHL4x/HLBQZtAxPQOKk1I
 Ub4aLXdNe3dXQIM9MoxonebUYpRKhfjTZoU6vGX0rWgdj13/dmxXfhYiWtNCvERP96Zi
 RsKKVg4Ll0mLshCmqt7EuJr8Z0X9LwaWIIaiYmqmE2I50q0c77Bd1dlS1avqBBQd2Dvf
 /AisEx8u666mLd3RlY/cmaIc491uZZU6K132ymFiu++iqynPWA8yClD5+DwLTK3F4B7W
 oJvbsuRKbX7mPhg9EWRLJdcg26W1huXkbRBnT8RhwaedJgYvPB3sKRtyXMhot8UtGGx4
 tMFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546395; x=1798151195;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rP0JWGzzGGkYJencmcflMaOJHckAacEC4LtY/tXQazk=;
 b=BgqDLCphUpB/qepBOio0Ks87jIFQZHNEEzY15LkafmWVbS2am6HWz5T97XBmLdiFLq
 qCme8AEupE1jbF65JFPPRj7v2kL+BGCgGsyHjSKdsFu1crAiduDcIeMZ2mDQeSoHJ2lF
 9Q9hPg9iqEmc06pVcIW1NqtdVtxbZbTlAfiA+Ea8dgoDUMzrPzJrxnAYB9vKGgxbtZSh
 ZilWEWdEL4nXT+z4kPkfYxA/WfZhpZnYbP38QncfILFCkhxnv8WIGALuhFwQcbWrGWDz
 owumsDsG3l+pOsAssKXZkpsORCpKtGcBAslRhDqISiy88ROkkbZ3K6fBL1AhZFo5BG5v
 hXYQ==
X-Gm-Message-State: AB4q+uFr0/Mr3EB3Z65EPp4YvzdSAPP1HCWlDHn5t2lFOEzPQAId7pdp
 BOZjn0fopnQvedZrGEidc0Sv9z0ZJ5z9BBAn5EgV27NKWxxXQdt98x557Iylxg==
X-Gm-Gg: AZFdTZcrd/E8QvvSL7mj8KAi3R3ClIzyGVGYryvpwLlP8vY3VOGFvo1oRi4s0Ag+YXX
 m2TNko2GqskZiSm1yQq5oU97rId3LtDp0EPfBvp9J/rOw8HaLCVpQwxl+vezbgNxT2WunbLtzG/
 JWWqDvO/XH8qbtjI7DVzbGdl9U8DIEvVzID9YSRu6hmMm/d0EuoGlc/y243kiFRey+ECU6zCOgc
 v9kJ4A0+7uIejzl7iT6epYT/lkv+83Mqlm24nHBaVtcBYj9cCMSKbnGNPuN+KFEBIHpgbUnGETA
 GEBKKQ5yZx+krt5JHPwAGBOB/pPshhth+9goHXkuYCjfUWwz4sQABlbq2BidCjnvlSbNzrnTrsm
 pwSCowsBP4avIeqKq3eSXpQw3cBDO+4kyXIh+Ead7HXGd/LU8hKqQLBtjGtzIF6qMJVE0uPiQXT
 FuVYMVV/86IXtIt19nkT8Q54Z5U6xkd+C5XMFA1j5M2stKipcosDfKNXLmer7T1ngPklleowgxT
 xAuAKuW447emqYRs1vEAM+zvMlrQxT0pXB44b4YvQWH+ngQJkdv4ZgO0/OJzw3QYO1uTupnIU4h
 RrrHZfBw8F06qJSO2tkbJrlURwbn0aiDXs5T5+orcvXvusB6ALpnCU8dbf83+zcrfI1tOg==
X-Received: by 2002:a05:620a:2941:b0:949:33a9:8eea with SMTP id
 af79cd13be357-94f0b74d70dmr647898285a.0.1797546395093; 
 Thu, 17 Dec 2026 14:26:35 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:34 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 13/25] mbedtls/external: Restore Authenticode content parsing
Date: Thu, 17 Dec 2026 17:24:10 -0500
Message-Id: <20261217222424.834621-14-raymondmaoca@gmail.com>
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

Port the U-Boot extension from 9acdd5339a0 to the MbedTLS 4.1.2
PKCS#7 parser. The upstream parser rejects embedded content. Accept
Microsoft indirect data and retain its type, ASN.1 header length
and payload so the EFI loader can verify the PE image digest.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 .../external/mbedtls/include/mbedtls/oid.h    | 30 ++++++++++
 .../external/mbedtls/include/mbedtls/pkcs7.h  | 12 +++-
 lib/mbedtls/external/mbedtls/library/pkcs7.c  | 60 +++++++++++++++----
 3 files changed, 91 insertions(+), 11 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
index dc70d326742..c5833c7c765 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
@@ -194,6 +194,36 @@
 #define MBEDTLS_OID_RSA_SHA_OBS         "\x2B\x0E\x03\x02\x1D"
 
 #define MBEDTLS_OID_PKCS9_EMAIL         MBEDTLS_OID_PKCS9 "\x01" /**< emailAddress AttributeType ::= { pkcs-9 1 } */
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
 
 /* RFC 4055 */
 #define MBEDTLS_OID_RSASSA_PSS          MBEDTLS_OID_PKCS1 "\x0a" /**< id-RSASSA-PSS ::= { pkcs-1 10 } */
diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index f2da99021cc..8b93176fb0c 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -30,7 +30,7 @@
  *    unauthenticatedAttributes and authenticatedAttributes. In Mbed TLS it is
  *    assumed these fields are empty.
  *  - The RFC allows for the signed Data type to contain contentInfo. This
- *    implementation assumes the type is DATA and the content is empty.
+ *    implementation also retains Authenticode content for the EFI loader.
  *  - The RFC doesn't put any constrain on the hash algorithm to be used, but
  *    this implementation by default rejects weak hash algorithms (i.e. RIPEMD160,
  *    MD5, SHA-1, SHA-224, SHA3-224). In general accepted hash algorithms
@@ -138,12 +138,22 @@ typedef struct mbedtls_pkcs7_signed_data {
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
index 6346cdc6b0f..411adda1b40 100644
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
2.25.1

