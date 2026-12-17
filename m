Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762FE606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eXZ6kMFI;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Pfc0AqqG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E5084110C;
	Thu, 17 Dec 2026 13:31:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iYNI3qhbo45h; Thu, 17 Dec 2026 13:31:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2133241109
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514294;
	b=HrIEuIQ0fvC6SwmqauHgkD2+T2Ui7K58vCUcln8LgcpzljfMjm8/aCt+4cXtl7CpNeSF
	 SGrvNAiliL6M734pDN/ASwQBTY9zM+bigKPXrc8DfyqeHLKBUN/oJ3vrj/POV1JzfiXj5
	 NpidCpwEBc0gAQUR9UgzxQPBv+EmjzK7gIykhWe/LHYDMajWartonYsHJgOa6dMl0uqh/
	 +Cq4nilWdqK3IQZu7ozj+3pCDz5Fb5e/9gOW9fkr+ZuH2X7KNNg+XaKnsEI1/q0ubRNEI
	 p1UK6O2Ax6fPIEfgqoxxGC1Bi7HJ0HqfjU/JXY9zOCWNiTKO/OzrkKHUawbiKv/sZpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hQjbWdCtPwHt8FDmCW+9Dd19Dumxg8gRhMDARybpkJk=;
	b=czCLCf7aHDzPiFGh9noPXNSq/YjYOp+OTBQ+20B0VwJy3yuDtbH7RfpTMFfdGREZ0BXe
	 a9MYJ5YOvRQxzM8PYC3akUG+yW8985jk5mlujR09qMCCZs64yc/Aoo9Bv2sqjbgHlZ/IQ
	 f6BtA8TaBAdptGycc5PosrPj5rB71j1/Ds46amsKl3D4gfOrH2LGcWx/Xx0aaUNw6hvCK
	 GmblyliWV5A8wrWiulEctSY25BsT6g+uwl+lpag3iWLZf6a7wOSnhkP0Q3cpAMXeI6qS1
	 rHfTVE/OYNXD7R7XQLNd1jCFmYW4rlIyzmi0elfhit8ZN3uFpo3QhnPW22Y6qCDoVkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514294;
	bh=hQjbWdCtPwHt8FDmCW+9Dd19Dumxg8gRhMDARybpkJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eXZ6kMFIgUrZbdf3/jO7Op7rNman8H7H16GfgMYgh8rhn+2S5apieGj6tbgphVpsb
	 lY8raVlY72GqKQzr5zMmuZbDXMKzZChv7E17le4XuS9kLLhbBdWwU+3w994H88fxm8
	 03qfvFVS1RHvb1UEoa6I0uv5/MvfvkJzknirYjk4ClvK3Pj9t9TzdK9rM00cLzXSqD
	 XLZJlo5i6SonB9qSEZyQPYbSvnTXmDegoOgG3HLd6PJ8IM5mGZkMpiZQw1N5bcVFA1
	 P7hNjnbCJiMKYkwlAnp6ZUAUzilwbqKc42toVQrxma06rHx8dOXT1aVmZJ5mt8D6xA
	 f5HPXShy7FcUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2133241109;
	Thu, 17 Dec 2026 13:31:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 04C10105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EA38481F33
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JUQ_Pp1AmUJ3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0164C81EE9
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Pfc0AqqG
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0164C81EE9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:22 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c565af87cffso8262766b.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503841; x=1798108641;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hQjbWdCtPwHt8FDmCW+9Dd19Dumxg8gRhMDARybpkJk=;
 b=Pfc0AqqG5ZQcM//mW6uWSyI/RgHBF9GjvtTZODvos2aPJ95WXK/8D0gVGYVYoMF/LI
 QHjF6Xm0U4Q1erS5Ul/1BctLljPHxrkHL1lpc/ehtxxyhjLWvjSbeMfoU9Fmzr2tSvpb
 EjwFqRJX4zswNxrIP2W2TgelrGEzL9g6ihlMWqvNBNluVMLu3hWl0jKPKtGXkofYAwWh
 ddmSuSQEl8keY/0CMJEZJPzoJL5J22XrbU2+cLVntHauoiCpxbUm4oGA2zkdx5BsmKCl
 R51M5ecpSiHrLNUMB51i3E8jsQOiuco6q9LVyC5DMz/01Jk7F0ADTc2rrw2XmoRhnEWT
 calA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503841; x=1798108641;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hQjbWdCtPwHt8FDmCW+9Dd19Dumxg8gRhMDARybpkJk=;
 b=FEeGJO73RhqA6LS9WPvP2Ktlbc2pdtpqEGbb6GHTWnOpYtwFArS5QUQZmdfT2z+4G/
 oBdkUls5BfXHR69WmZY38eqdTs8oKR8EmDHRB3tPLkEhhPT1geaCLfTVUkKVRn9iVjKT
 LO1/9p6zmUHSO/PrIatRyxx7sgHWLn8pZvu/WNiNQZwZyM2Bb+L6hsJG/2RMxEnIiRHT
 EEnsGwIf/CQfauVuszyV64nmt/igba5gubq57zqJMB9voJHZqy8+uz7NRRZP+umgE/Vt
 FawlNAcNT2z/fQazbba8VB8WXyhoYStx46FZXB9wz7TeM2nYt7CYIIzq25DRU4AOfEeB
 rqLA==
X-Gm-Message-State: AB4q+uH4eyuNWedpe1hUrEwud53AVwPPHbRTcT77cQ2OWaf5jz/9zi6D
 OLakGEjdytwwR5h4jkVSjiDb3wH6U676KJAfDLW+d3Fjf3sf6fJChD/qjODFqlpl4oihIeOEgsw
 OsHQJ
X-Gm-Gg: AZFdTZcydsnFM5e+1ntozvoK5DtEwYG19qM+vWZSK/WSe0ile1CeOlY0lV/mF9B8oH2
 tu4DZmtaR1+pWJixAWMPKR3VPzWa01kkTFTNltIAaZXBvlHC8VL65Qn3g+OgU7TcJka7toFFKuY
 s1idh3Ekyc2WPp/B58EYz686Zos7Z7caGOVMVJfGG48pPyWRpXAxoCjqXUJ09NjW6P6byQPE57c
 DAnLYTz9TkPn8TgBzp91J3aNUGo354H9RpFzrL4FFVHBWxKacmP2r03jRaYISY2iymiD+vS1LVY
 slbJDu40dKYevT4mzgcFSVB9n78Ew/lyuMJxjwJpwPM8OhA0Pl6gyTHIxIfZSAkv2aZR8DLeRLp
 zTP3GKHs0IPv2JgXv+E7z45rzxFIw1skWeW5EBikP4OnqdPCNZDE9SjlemXSkFADbwpWg09SqIg
 2A+n4a4berdlSSRqSVx//PUg94SgodkbOlZOCJgPuzbc6wJgoqe+tHLxuBWcx53W5QMv+YnebJi
 4quaXt2hnwvYizTrpXRuGtjWmci3xf04u6ptDViIqrX2+2hD5qf3xNcZBOLf/tQ6Sepwiphm1OV
 jWkN7X+pZ3olAw4wR3D0bFZF9DOHLaIJV4GaYmIqFkTkzL/bBsb/bsuFvf3Ut65vrYPgS/FUm9P
 UXUu2+JHTmw==
X-Received: by 2002:a17:906:e2d3:b0:c55:738e:ef08 with SMTP id
 a640c23a62f3a-c56a30ea94fmr91013466b.0.1797503840106; 
 Thu, 17 Dec 2026 02:37:20 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef5eb7sm160565666b.76.2026.12.17.02.37.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:19 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 11/16] pkcs7: use a public enum for the content type
Date: Thu, 17 Dec 2026 11:36:48 +0100
Message-ID: <20261217103653.2814395-12-anders.roxell@linaro.org>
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

pkcs7_get_signed_data() saves the content type in
content_data.data_type as 13 or 24. These are the values of enum OID
in U-Boot's include/linux/oid_registry.h, so they mean nothing to
other users of Mbed TLS.

Add mbedtls_pkcs7_content_type to pkcs7.h and use it for data_type, so
a caller can compare with names. Remove the private enum OID from
pkcs7.c.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h | 12 +++++++++++-
 lib/mbedtls/external/mbedtls/library/pkcs7.c         | 11 ++---------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
index 95246ff9caee..1a49ad6109dd 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/pkcs7.h
@@ -106,6 +106,16 @@ typedef enum {
 }
 mbedtls_pkcs7_type;
 
+/**
+ * Content types of a PKCS #7 signed data message
+ */
+typedef enum {
+    MBEDTLS_PKCS7_CONTENT_NONE = 0,
+    MBEDTLS_PKCS7_CONTENT_DATA,
+    MBEDTLS_PKCS7_CONTENT_MS_INDIRECT_DATA,
+}
+mbedtls_pkcs7_content_type;
+
 /*
  * Authenticate Attributes for MicroSoft Authentication Code using in U-Boot
  * Secure Boot
@@ -149,7 +159,7 @@ mbedtls_pkcs7_signed_data;
 
 /* Content Data for MicroSoft Authentication Code using in U-Boot Secure Boot */
 typedef struct mbedtls_pkcs7_content_data {
-    int data_type;  /* Type of Data */
+    mbedtls_pkcs7_content_type data_type;  /* Type of Data */
     size_t data_len;    /* Length of Data */
     size_t data_hdrlen; /* Length of Data ASN.1 header */
     void *data;     /* Content Data */
diff --git a/lib/mbedtls/external/mbedtls/library/pkcs7.c b/lib/mbedtls/external/mbedtls/library/pkcs7.c
index f29447f0225a..96b09b396a41 100644
--- a/lib/mbedtls/external/mbedtls/library/pkcs7.c
+++ b/lib/mbedtls/external/mbedtls/library/pkcs7.c
@@ -28,13 +28,6 @@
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
@@ -550,10 +543,10 @@ static int pkcs7_get_signed_data(unsigned char *buf, size_t buflen,
      * U-Boot Secure Boot
      */
     if (!MBEDTLS_OID_CMP(MBEDTLS_OID_PKCS7_DATA, &content_type)) {
-        pkcs7->content_data.data_type = MBEDTLS_OID_DATA;
+        pkcs7->content_data.data_type = MBEDTLS_PKCS7_CONTENT_DATA;
     } else if (!MBEDTLS_OID_CMP(MBEDTLS_OID_MICROSOFT_INDIRECTDATA,
                                 &content_type)) {
-        pkcs7->content_data.data_type = MBEDTLS_OID_MS_INDIRECTDATA;
+        pkcs7->content_data.data_type = MBEDTLS_PKCS7_CONTENT_MS_INDIRECT_DATA;
     } else {
         return MBEDTLS_ERR_PKCS7_INVALID_CONTENT_INFO;
     }
-- 
2.53.0

