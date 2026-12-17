Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB42606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p12qxHmi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHGPniPy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5839060BB2;
	Thu, 17 Dec 2026 22:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qr2Tr933kEk7; Thu, 17 Dec 2026 22:25:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C3F2160BA7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546352;
	b=k58PdVLXmzXytQschTmofaqBqkXAPpt1q5ykQ0zmgbCnIke+y8BAtfPXvnDLSdnvxLcI
	 E1QVZzMwfMnC/mmVu7r+6ZoMvSnlQ/4IY6gXHr+39EVSBmwcIvLHVuXuRc+q8K1QTH6g5
	 mPLmp+62NLa05xWRu/hP8jCshenPO7yQ7gQF4WPMw2OC3e+xiDsxJX+tl8syv7RYYGhmk
	 Y2YOkcVqSARQiI8ZPxRGY//OD4zBHBrNETQ8Tx5qry3dJ1G3kWicP16GdP7qi14+qa0gj
	 EozGYxN5RFWS/HpKwBoUiM+dBd7zVU6R6Pgbp5rThi8cO9KzO79bErNLMEkugEiclKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=e4Fdl1Nl+WZdw+jVsyb4BDkwwiMkEXgRNfNsdFGVv90=;
	b=AQD0815v4JuFmMJzcWaqlvNYNiNKfjQlRbGRO22afXFhguWilt/z8jnOwo1EmQqTSmad
	 mCjclzNAzDgMmpEkdsJfyp5C+RXJ+cfcoQF+2USikjCQIrVzElz4lpQBkyfhZ3nP5bw/D
	 kbAsWXC+bCUGxDL7OWyiblIwoedcMZ/39puDlXfcR7Xc4C0M9c4INQJhjFIXyHhr2Ur4e
	 W0oS2jv49XKqGQF6h/x79jSMWlPn2AVnRjlwHLoLyzTCMA06YnZU08Reaz57edNec+oTy
	 SMB1ldSGgvm2tPHSW+5ruAhbqru3X3H71DEWyNa7ZIbZjPH1IyId56r3IfTtPoMogTA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546351;
	bh=e4Fdl1Nl+WZdw+jVsyb4BDkwwiMkEXgRNfNsdFGVv90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p12qxHmiDkZI1XcJKDNetuFWAV9a3cULwMu5nIfinGOyLohg077/oWWScpuTWim56
	 H/JLHtysuicG9yA9T2qBVuIx1iZGuYIfa7YjO6WtWiavnt1cuxA6gk7bsEseqMvjDi
	 2z/5iArl7wm6TnjK7NrzlCx+Btlwf6G63Z/Ji8mf6U8CJRvnLPBj7K1bLACWjRNaCa
	 YXSlNU3Z4d/1kcZBubo5hoREhJic5F+Hl0AMO0VjVLTmwoqumb7w0e99cbiL9n/8YP
	 EV8lREtRkcZwrgxj2AvgnJqTElAbhHEwhBNyPM3+sOMuKN1yGoyrpXJfxTQvAWlOc4
	 P3q9/p4afH7Rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C3F2160BA7;
	Thu, 17 Dec 2026 22:25:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 941EDD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7A5A440D3D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DSuu3NDNKszZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:25:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D82540D3B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72f; helo=mail-qk1-x72f.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=qHGPniPy
Received: from mail-qk1-x72f.google.com (mail-qk1-x72f.google.com
 [IPv6:2607:f8b0:4864:20::72f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0D82540D3B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:25:47 +0000 (UTC)
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-94958650b09so117391985a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546347; x=1798151147;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e4Fdl1Nl+WZdw+jVsyb4BDkwwiMkEXgRNfNsdFGVv90=;
 b=qHGPniPySM7K8akUxqnfbMKWkeUPDDkZNvtnr5ZqJjEait41jKp4BcdU6gHZtRpFsD
 FvN3fd3MxWBWizbK7C4/WXTPqz3JRGX69uyp+rEe3DtX5tvUuW/YQjGeuBPdryxvaep3
 LRXKYZTUTtXZF4VbO8gr+SFnoQIRHM7NEvy8bwNL/mKWKatKOevEbbhlIGnneHqRAFOU
 LAwOxoGAJWhrslDeaSaMgS0GOuY48HqeLUPd8wzJmkyEf9FDUXJRbfIZJcWDzuqngBf0
 +UbwkfnyktvtIFA/8ln95ES3OKhxJ53Ci83rZ5rJ/ntOKzx+S/nuSAzGmnvcqdgvyxrO
 8x+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546347; x=1798151147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e4Fdl1Nl+WZdw+jVsyb4BDkwwiMkEXgRNfNsdFGVv90=;
 b=nFa+KTsdx/zoTFJDdhq4X+FyK5O0hitspRJrG4AF2yenJnAE/Xz4yq3QsT88Bl1X8E
 eIMeX2uZaaP08TaivOjSAEk1ibfBQK5VH+VewnmcxrQfIXjZMhSZLJADMo1IPcCnTX9R
 WNSLJd9VMlkmAhRgg6xzlPjTmqqqVtlpLbuETwOTzKGfUtuVU2l3HvIvfFHH9z79yhAJ
 wlKks8VCBRtOOumjAiOyd4nk7aWCxstHVaH/TRaAmdiYKg7Qcqe5X6uIj8HKIjZXt+Ur
 1kzusWSxT+JlD0H/ozoXf7c4OCh/YYztDE8v5WFlqifrMximweqJpfT6B6a7yudprzP6
 relQ==
X-Gm-Message-State: AB4q+uHkxvJN3/sEI7mSFyynjRJ+kjnSVRzfxyaGQByPvJjHHo5q6ui3
 o0nUmIbGP1/Ze5MGqp4l6H5zGQ6U4CXcTQnMVecsBVEh3IE/0CYpcGY/PkjvDw==
X-Gm-Gg: AZFdTZcnO8vT5cN12yKWnOPGfmA1CnbubookmM4hswD5jobeNdmWT9OzdROyzLiDE3y
 dKdji8hHMlqQx2LllcOp7IJLLws+v5n20ht+wKpLcLtGJu4YwK7+JZhts9Oi0J/nRiuFhm6bpOr
 VyEV/LhyvqUl/CPNXqHNZTy915MjU508m2pvWKqJ9LJtn0HmMASQOreoH3Vz+18TLzLsSopizuc
 d6Yuq1ybiP/B0YMYSmDD/m3SJH0Nwdb0FVoRCbUTeMYWtXbGbXMuuUmPtDoz+Z1CeyERx5yyYLs
 K/Grs6cbGw9cUpbY85i6DCr0jdGwmSHhMXjwzujUsxvURhTS/TwcbKUAVv8QD+srB0jRCLxISFv
 DHmDHlZTK/c16Y9P1trXCzADHB1Q9kK/FQM9gt8ecwSIdjPEgocolLk62vXAC2QOhP2CQlUchfx
 zlZWab5b1hp9B6HE05SP94J8fezEUh2dn9TEX+NvvrFG8RNFseKA0JSMYexlbrnboOHgACvKMPo
 GlXEuncuOHdyaMqYP6ZGbJyiiwXS/rK0ZgYeFzFKfGaqOE/xTImz51l5XlsSH7fA8NJIfx1rkkZ
 tMhtxAhTvjQaboiokfVLlUgZCN6W2prSu98DmgpjvGcIqZi3ebxeEslOKICSf/5rcoQ0HQ==
X-Received: by 2002:a05:620a:2402:10b0:94e:82c0:d101 with SMTP id
 af79cd13be357-9504eb615b4mr41970985a.67.1797546346656; 
 Thu, 17 Dec 2026 14:25:46 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.25.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:25:46 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 01/25] mbedtls: Set aside the local 3.6 changes before
 updating to 4.1
Date: Thu, 17 Dec 2026 17:23:58 -0500
Message-Id: <20261217222424.834621-2-raymondmaoca@gmail.com>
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

Restore the original U-Boot import. The 4.1 port reapplies the EFI
extensions after updating the subtree. The old curve file is gone
and the framework gitlink will be omitted from the new import.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/external/mbedtls/framework        |   1 +
 .../external/mbedtls/include/mbedtls/oid.h    |  35 ----
 .../external/mbedtls/include/mbedtls/pkcs7.h  |  21 ---
 .../external/mbedtls/library/ecp_curves_new.c |  46 +++---
 lib/mbedtls/external/mbedtls/library/pkcs7.c  | 154 +++++-------------
 .../tests/suites/test_suite_pkcs7.data        |   4 +-
 6 files changed, 65 insertions(+), 196 deletions(-)
 create mode 160000 lib/mbedtls/external/mbedtls/framework

diff --git a/lib/mbedtls/external/mbedtls/framework b/lib/mbedtls/external/mbedtls/framework
new file mode 160000
index 00000000000..750634d3a51
--- /dev/null
+++ b/lib/mbedtls/external/mbedtls/framework
@@ -0,0 +1 @@
+Subproject commit 750634d3a51eb9d61b59fd5d801546927c946588
diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
index 43cef99f1e3..fdc25ebf885 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
@@ -238,11 +238,6 @@
 #define MBEDTLS_OID_RSA_SHA_OBS         "\x2B\x0E\x03\x02\x1D"
 
 #define MBEDTLS_OID_PKCS9_EMAIL         MBEDTLS_OID_PKCS9 "\x01" /**< emailAddress AttributeType ::= { pkcs-9 1 } */
-#define MBEDTLS_OID_PKCS9_CONTENTTYPE   MBEDTLS_OID_PKCS9 "\x03" /**< contentType AttributeType ::= { pkcs-9 3 } */
-#define MBEDTLS_OID_PKCS9_MESSAGEDIGEST MBEDTLS_OID_PKCS9 "\x04" /**< messageDigest AttributeType ::= { pkcs-9 4 } */
-#define MBEDTLS_OID_PKCS9_SIGNINGTIME   MBEDTLS_OID_PKCS9 "\x05" /**< signingTime AttributeType ::= { pkcs-9 5 } */
-#define MBEDTLS_OID_PKCS9_SMIMECAP      MBEDTLS_OID_PKCS9 "\x0f" /**< smimeCapabilites AttributeType ::= { pkcs-9 15 } */
-#define MBEDTLS_OID_PKCS9_SMIMEAA       MBEDTLS_OID_PKCS9 "\x10\x02\x0b" /**< smimeCapabilites AttributeType ::= { pkcs-9 16 2 11} */
 
 /* RFC 4055 */
 #define MBEDTLS_OID_RSASSA_PSS          MBEDTLS_OID_PKCS1 "\x0a" /**< id-RSASSA-PSS ::= { pkcs-1 10 } */
@@ -357,36 +352,6 @@
 #define MBEDTLS_OID_PKCS12_PBE_SHA1_RC2_128_CBC     MBEDTLS_OID_PKCS12_PBE "\x05" /**< pbeWithSHAAnd128BitRC2-CBC OBJECT IDENTIFIER ::= {pkcs-12PbeIds 5} */
 #define MBEDTLS_OID_PKCS12_PBE_SHA1_RC2_40_CBC      MBEDTLS_OID_PKCS12_PBE "\x06" /**< pbeWithSHAAnd40BitRC2-CBC OBJECT IDENTIFIER ::= {pkcs-12PbeIds 6} */
 
-/*
- * MicroSoft Authenticate Code OIDs
- */
-#define MBEDTLS_OID_PRIVATE_ENTERPRISE              MBEDTLS_OID_INTERNET "\x04\x01" /* {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) */
-#define MBEDTLS_OID_MICROSOFT                       "\x82\x37"  /* {microsoft(311)} */
-/*
- * OID_msIndirectData: (1.3.6.1.4.1.311.2.1.4)
- * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 4(4)}
- */
-#define MBEDTLS_OID_MICROSOFT_INDIRECTDATA  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
-    "\x02\x01\x04"
-/*
- * OID_msStatementType: (1.3.6.1.4.1.311.2.1.11)
- * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 11(11)}
- */
-#define MBEDTLS_OID_MICROSOFT_STATETYPE  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
-    "\x02\x01\x0b"
-/*
- * OID_msSpOpusInfo: (1.3.6.1.4.1.311.2.1.12)
- * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 12(12)}
- */
-#define MBEDTLS_OID_MICROSOFT_SPOPUSINFO  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
-    "\x02\x01\x0b"
-/*
- * OID_msPeImageDataObjId: (1.3.6.1.4.1.311.2.1.15)
- * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 15(15)}
- */
-#define MBEDTLS_OID_MICROSOFT_PEIMAGEDATA  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
-    "\x02\x01\x0f"
-
 /*
  * EC key algorithms from RFC 5480
  */
diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index a88a5e858fc..e9b482208e6 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -102,16 +102,6 @@ typedef enum {
 }
 mbedtls_pkcs7_type;
 
-/*
- * Authenticate Attributes for MicroSoft Authentication Code using in U-Boot
- * Secure Boot
- */
-typedef struct mbedtls_pkcs7_authattrs {
-    size_t data_len;
-    void *data;
-}
-mbedtls_pkcs7_authattrs;
-
 /**
  * Structure holding PKCS #7 signer info
  */
@@ -123,7 +113,6 @@ typedef struct mbedtls_pkcs7_signer_info {
     mbedtls_x509_buf MBEDTLS_PRIVATE(alg_identifier);
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig_alg_identifier);
     mbedtls_x509_buf MBEDTLS_PRIVATE(sig);
-    mbedtls_pkcs7_authattrs authattrs;
     struct mbedtls_pkcs7_signer_info *MBEDTLS_PRIVATE(next);
 }
 mbedtls_pkcs7_signer_info;
@@ -143,22 +132,12 @@ typedef struct mbedtls_pkcs7_signed_data {
 }
 mbedtls_pkcs7_signed_data;
 
-/* Content Data for MicroSoft Authentication Code using in U-Boot Secure Boot */
-typedef struct mbedtls_pkcs7_conten_data {
-    int data_type;  /* Type of Data */
-    size_t data_len;    /* Length of Data */
-    size_t data_hdrlen; /* Length of Data ASN.1 header */
-    void *data;     /* Content Data */
-}
-mbedtls_pkcs7_conten_data;
-
 /**
  * Structure holding PKCS #7 structure, only signed data for now
  */
 typedef struct mbedtls_pkcs7 {
     mbedtls_pkcs7_buf MBEDTLS_PRIVATE(raw);
     mbedtls_pkcs7_signed_data MBEDTLS_PRIVATE(signed_data);
-    mbedtls_pkcs7_conten_data content_data;
 }
 mbedtls_pkcs7;
 
diff --git a/lib/mbedtls/external/mbedtls/library/ecp_curves_new.c b/lib/mbedtls/external/mbedtls/library/ecp_curves_new.c
index 0275661887b..035b23a1b41 100644
--- a/lib/mbedtls/external/mbedtls/library/ecp_curves_new.c
+++ b/lib/mbedtls/external/mbedtls/library/ecp_curves_new.c
@@ -4644,17 +4644,17 @@ static const mbedtls_mpi_sint curve25519_a24 = 0x01DB42;
 
 /* P = 2^255 - 19 */
 static const mbedtls_mpi_uint curve25519_p[] = {
-    MBEDTLS_BYTES_TO_T_UINT_8(0xED, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0x7F)
+    MBEDTLS_BYTES_TO_T_UINT_8(0xED, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0X7F)
 };
 
 /* N = 2^252 + 27742317777372353535851937790883648493 */
 static const mbedtls_mpi_uint curve25519_n[] = {
-    MBEDTLS_BYTES_TO_T_UINT_8(0xED, 0xD3, 0xF5, 0x5C, 0x1A, 0x63, 0x12, 0x58),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xD6, 0x9C, 0xF7, 0xA2, 0xDE, 0xF9, 0xDE, 0x14),
-    MBEDTLS_BYTES_TO_T_UINT_8(0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XED, 0XD3, 0XF5, 0X5C, 0X1A, 0X63, 0X12, 0X58),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XD6, 0X9C, 0XF7, 0XA2, 0XDE, 0XF9, 0XDE, 0X14),
+    MBEDTLS_BYTES_TO_T_UINT_8(0X00, 0X00, 0X00, 0X00, 0x00, 0x00, 0x00, 0x00),
     MBEDTLS_BYTES_TO_T_UINT_8(0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x10)
 };
 
@@ -4698,26 +4698,26 @@ static const mbedtls_mpi_sint curve448_a24 = 0x98AA;
 
 /* P = 2^448 - 2^224 - 1 */
 static const mbedtls_mpi_uint curve448_p[] = {
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFE, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00)
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFE, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0X00, 0X00, 0X00, 0X00, 0X00, 0X00, 0X00, 0X00)
 };
 
 /* N = 2^446 - 13818066809895115352007386748515426880336692474882178609894547503885 */
 static const mbedtls_mpi_uint curve448_n[] = {
-    MBEDTLS_BYTES_TO_T_UINT_8(0xF3, 0x44, 0x58, 0xAB, 0x92, 0xC2, 0x78, 0x23),
-    MBEDTLS_BYTES_TO_T_UINT_8(0x55, 0x8F, 0xC5, 0x8D, 0x72, 0xC2, 0x6C, 0x21),
-    MBEDTLS_BYTES_TO_T_UINT_8(0x90, 0x36, 0xD6, 0xAE, 0x49, 0xDB, 0x4E, 0xC4),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xE9, 0x23, 0xCA, 0x7C, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF),
-    MBEDTLS_BYTES_TO_T_UINT_8(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0x3F),
-    MBEDTLS_BYTES_TO_T_UINT_8(0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00)
+    MBEDTLS_BYTES_TO_T_UINT_8(0XF3, 0X44, 0X58, 0XAB, 0X92, 0XC2, 0X78, 0X23),
+    MBEDTLS_BYTES_TO_T_UINT_8(0X55, 0X8F, 0XC5, 0X8D, 0X72, 0XC2, 0X6C, 0X21),
+    MBEDTLS_BYTES_TO_T_UINT_8(0X90, 0X36, 0XD6, 0XAE, 0X49, 0XDB, 0X4E, 0XC4),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XE9, 0X23, 0XCA, 0X7C, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF),
+    MBEDTLS_BYTES_TO_T_UINT_8(0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0XFF, 0X3F),
+    MBEDTLS_BYTES_TO_T_UINT_8(0X00, 0X00, 0X00, 0X00, 0X00, 0X00, 0X00, 0X00)
 };
 
 /*
diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index 01105227d7a..3aac662ba69 100644
--- a/lib/mbedtls/external/mbedtls/library/pkcs7.c
+++ b/lib/mbedtls/external/mbedtls/library/pkcs7.c
@@ -29,13 +29,6 @@
 #include <time.h>
 #endif
 
-enum OID {
-    /* PKCS#7 {iso(1) member-body(2) us(840) rsadsi(113549) pkcs(1) pkcs-7(7)} */
-    MBEDTLS_OID_DATA = 13,          /* 1.2.840.113549.1.7.1 */
-    /* Microsoft Authenticode & Software Publishing */
-    MBEDTLS_OID_MS_INDIRECTDATA = 24,        /* 1.3.6.1.4.1.311.2.1.4 */
-};
-
 /**
  * Initializes the mbedtls_pkcs7 structure.
  */
@@ -61,36 +54,6 @@ static int pkcs7_get_next_content_len(unsigned char **p, unsigned char *end,
     return ret;
 }
 
-/**
- * Get and decode one cert from a sequence.
- * Return 0 for success,
- * Return negative error code for failure.
- **/
-static int pkcs7_get_one_cert(unsigned char **p, unsigned char *end,
-                              mbedtls_x509_crt *certs)
-{
-    int ret = MBEDTLS_ERR_ERROR_CORRUPTION_DETECTED;
-    size_t len = 0;
-    unsigned char *start = *p;
-    unsigned char *end_cert;
-
-    ret = mbedtls_asn1_get_tag(p, end, &len, MBEDTLS_ASN1_CONSTRUCTED
-                               | MBEDTLS_ASN1_SEQUENCE);
-    if (ret != 0) {
-        return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CERT, ret);
-    }
-
-    end_cert = *p + len;
-
-    if ((ret = mbedtls_x509_crt_parse_der(certs, start, end_cert - start)) < 0) {
-        return MBEDTLS_ERR_PKCS7_INVALID_CERT;
-    }
-
-    *p = end_cert;
-
-    return 0;
-}
-
 /**
  * version Version
  * Version ::= INTEGER
@@ -208,12 +171,11 @@ static int pkcs7_get_certificates(unsigned char **p, unsigned char *end,
                                   mbedtls_x509_crt *certs)
 {
     int ret = MBEDTLS_ERR_ERROR_CORRUPTION_DETECTED;
-    size_t len = 0;
-    unsigned char *end_set;
-    int num_of_certs = 0;
+    size_t len1 = 0;
+    size_t len2 = 0;
+    unsigned char *end_set, *end_cert, *start;
 
-    /* Get the set of certs */
-    ret = mbedtls_asn1_get_tag(p, end, &len, MBEDTLS_ASN1_CONSTRUCTED
+    ret = mbedtls_asn1_get_tag(p, end, &len1, MBEDTLS_ASN1_CONSTRUCTED
                                | MBEDTLS_ASN1_CONTEXT_SPECIFIC);
     if (ret == MBEDTLS_ERR_ASN1_UNEXPECTED_TAG) {
         return 0;
@@ -221,26 +183,38 @@ static int pkcs7_get_certificates(unsigned char **p, unsigned char *end,
     if (ret != 0) {
         return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_FORMAT, ret);
     }
-    end_set = *p + len;
+    start = *p;
+    end_set = *p + len1;
 
-    ret = pkcs7_get_one_cert(p, end_set, certs);
+    ret = mbedtls_asn1_get_tag(p, end_set, &len2, MBEDTLS_ASN1_CONSTRUCTED
+                               | MBEDTLS_ASN1_SEQUENCE);
     if (ret != 0) {
-        return ret;
+        return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CERT, ret);
     }
 
-    num_of_certs++;
+    end_cert = *p + len2;
 
-    while (*p != end_set) {
-        ret = pkcs7_get_one_cert(p, end_set, certs);
-        if (ret != 0) {
-            return ret;
-        }
-        num_of_certs++;
+    /*
+     * This is to verify that there is only one signer certificate. It seems it is
+     * not easy to differentiate between the chain vs different signer's certificate.
+     * So, we support only the root certificate and the single signer.
+     * The behaviour would be improved with addition of multiple signer support.
+     */
+    if (end_cert != end_set) {
+        return MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE;
     }
 
-    *p = end_set;
+    if ((ret = mbedtls_x509_crt_parse_der(certs, start, len1)) < 0) {
+        return MBEDTLS_ERR_PKCS7_INVALID_CERT;
+    }
 
-    return num_of_certs;
+    *p = end_cert;
+
+    /*
+     * Since in this version we strictly support single certificate, and reaching
+     * here implies we have parsed successfully, we return 1.
+     */
+    return 1;
 }
 
 /**
@@ -307,7 +281,6 @@ static int pkcs7_get_signer_info(unsigned char **p, unsigned char *end,
     unsigned char *end_signer, *end_issuer_and_sn;
     int asn1_ret = 0, ret = MBEDTLS_ERR_ERROR_CORRUPTION_DETECTED;
     size_t len = 0;
-    unsigned char *tmp_p;
 
     asn1_ret = mbedtls_asn1_get_tag(p, end, &len, MBEDTLS_ASN1_CONSTRUCTED
                                     | MBEDTLS_ASN1_SEQUENCE);
@@ -369,23 +342,7 @@ static int pkcs7_get_signer_info(unsigned char **p, unsigned char *end,
         goto out;
     }
 
-    /* Save authenticatedAttributes if present */
-    if (*p < end_signer &&
-        **p == (MBEDTLS_ASN1_CONTEXT_SPECIFIC | MBEDTLS_ASN1_CONSTRUCTED | 0)) {
-        tmp_p = *p;
-
-        ret = mbedtls_asn1_get_tag(p, end_signer, &len,
-                                   MBEDTLS_ASN1_CONTEXT_SPECIFIC |
-                                   MBEDTLS_ASN1_CONSTRUCTED | 0);
-        if (ret != 0) {
-            goto out;
-        }
-
-        signer->authattrs.data = tmp_p;
-        signer->authattrs.data_len = len + *p - tmp_p;
-        *p += len;
-    }
-
+    /* Assume authenticatedAttributes is nonexistent */
     ret = pkcs7_get_digest_algorithm(p, end_signer, &signer->sig_alg_identifier);
     if (ret != 0) {
         goto out;
@@ -492,7 +449,7 @@ cleanup:
  *      signerInfos SignerInfos }
  */
 static int pkcs7_get_signed_data(unsigned char *buf, size_t buflen,
-                                 mbedtls_pkcs7 *pkcs7)
+                                 mbedtls_pkcs7_signed_data *signed_data)
 {
     unsigned char *p = buf;
     unsigned char *end = buf + buflen;
@@ -500,7 +457,6 @@ static int pkcs7_get_signed_data(unsigned char *buf, size_t buflen,
     size_t len = 0;
     int ret = MBEDTLS_ERR_ERROR_CORRUPTION_DETECTED;
     mbedtls_md_type_t md_alg;
-    mbedtls_pkcs7_signed_data *signed_data = &pkcs7->signed_data;
 
     ret = mbedtls_asn1_get_tag(&p, end, &len, MBEDTLS_ASN1_CONSTRUCTED
                                | MBEDTLS_ASN1_SEQUENCE);
@@ -537,57 +493,25 @@ static int pkcs7_get_signed_data(unsigned char *buf, size_t buflen,
     if (ret != 0) {
         return ret;
     }
-
-    /*
-     * We should only support 1.2.840.113549.1.7.1 (PKCS7 DATA) and
-     * 1.3.6.1.4.1.311.2.1.4 (MicroSoft Authentication Code) that is for
-     * U-Boot Secure Boot
-     */
-    if (!MBEDTLS_OID_CMP(MBEDTLS_OID_PKCS7_DATA, &content_type)) {
-        pkcs7->content_data.data_type = MBEDTLS_OID_DATA;
-    } else if (!MBEDTLS_OID_CMP(MBEDTLS_OID_MICROSOFT_INDIRECTDATA,
-                                &content_type)) {
-        pkcs7->content_data.data_type = MBEDTLS_OID_MS_INDIRECTDATA;
-    } else {
+    if (MBEDTLS_OID_CMP(MBEDTLS_OID_PKCS7_DATA, &content_type)) {
         return MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO;
     }
 
     if (p != end_content_info) {
-        unsigned char *tmp_p = p;
-
         /* Determine if valid content is present */
         ret = mbedtls_asn1_get_tag(&p,
                                    end_content_info,
                                    &len,
-                                   MBEDTLS_ASN1_CONSTRUCTED |
-                                   MBEDTLS_ASN1_CONTEXT_SPECIFIC);
-        if (ret != 0 || p + len != end_content_info) {
-            return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO,
-                                     ret);
-        }
-
-        /*
-         * U-Boot Secure Boot needs to calculate the digest of MicroSoft
-         * Authentication Code during verifying an EFI image.
-         * Thus we need to save the context of Content Data.
-         */
-        pkcs7->content_data.data_hdrlen = p - tmp_p;
-        /* Parse the content data from a sequence */
-        ret = mbedtls_asn1_get_tag(&p, end_content_info, &len,
-                                   MBEDTLS_ASN1_CONSTRUCTED |
-                                   MBEDTLS_ASN1_SEQUENCE);
+                                   MBEDTLS_ASN1_CONSTRUCTED | MBEDTLS_ASN1_CONTEXT_SPECIFIC);
         if (ret != 0) {
-            /* TODO: Other Content Data formats are not supported at the moment */
-            return MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE;
-        } else if (p + len != end_content_info) {
-            return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO,
-                                     ret);
+            return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO, ret);
         }
-
-        pkcs7->content_data.data = p;
-        pkcs7->content_data.data_len = len;
-
         p += len;
+        if (p != end_content_info) {
+            return MBEDTLS_ERROR_ADD(MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO, ret);
+        }
+        /* Valid content is present - this is not supported */
+        return MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE;
     }
 
     /* Look for certificates, there may or may not be any */
@@ -700,7 +624,7 @@ int mbedtls_pkcs7_parse_der(mbedtls_pkcs7 *pkcs7, const unsigned char *buf,
     }
 
 try_data:
-    ret = pkcs7_get_signed_data(p, len, pkcs7);
+    ret = pkcs7_get_signed_data(p, len, &pkcs7->signed_data);
     if (ret != 0) {
         goto out;
     }
diff --git a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
index 2dd1c56109f..d3b83cdf0aa 100644
--- a/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
+++ b/lib/mbedtls/external/mbedtls/tests/suites/test_suite_pkcs7.data
@@ -14,9 +14,9 @@ PKCS7 Signed Data Parse with zero signers
 depends_on:MBEDTLS_MD_CAN_SHA256
 pkcs7_parse:"data_files/pkcs7_data_no_signers.der":MBEDTLS_PKCS7_SIGNED_DATA
 
-PKCS7 Signed Data Parse Pass with multiple certs #4
+PKCS7 Signed Data Parse Fail with multiple certs #4
 depends_on:MBEDTLS_MD_CAN_SHA256:MBEDTLS_RSA_C
-pkcs7_parse:"data_files/pkcs7_data_multiple_certs_signed.der":MBEDTLS_PKCS7_SIGNED_DATA
+pkcs7_parse:"data_files/pkcs7_data_multiple_certs_signed.der":MBEDTLS_ERR_PKCS7_FEATURE_UNAVAILABLE
 
 PKCS7 Signed Data Parse Fail with corrupted cert #5.0
 depends_on:MBEDTLS_MD_CAN_SHA256:MBEDTLS_RSA_C
-- 
2.25.1

