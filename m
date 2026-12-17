Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB20D606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KdPT7mhO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVOyThY6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 857C460F8B;
	Thu, 17 Dec 2026 22:26:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1F1djfgsO2p2; Thu, 17 Dec 2026 22:26:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C694C60FDD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546416;
	b=N3TyvgewQQkVRlkPdVSYk+hhBi3wYg1lGNIy5iDif4pg1td3Ir6Pnszpd8kUa9xsbj2l
	 8tdpi5hi/qxb+4d4wx+fDOSveZ4J3tDO7enTW9IrkVDboEWxcXa3yAtd3T13CyQ602eO2
	 wZpBKQ6yHyxw9F+G1VP848A0/n+Qbd7Y+0O14CC9FoIFfzZeuMnFHYdsKrtnJ8T5LE55P
	 qksF+cNmSFlwqGw0dqagBv3z1VMuwLY3aI+8Llh4sj6isgA90DKCxRj00mXafK6G400An
	 b4DIrTNMm+jLDp2v9nIXZE6AELSynC2bFJlURrb1MKqhDTAyDtF0EmyAxROHFjGZBrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546416;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=riSvGQ6RfVgg8Rza/u75DDM59v021zqh1yCMNoW9F2c=;
	b=jBegytecEwIxO3hN+Pgyzgb03zYA0HSbNjFe/GrOJaWnUTmyGOPIpHqmcOQ+4SStnSQV
	 xdTB4iPh8HYVGEaQwPcpNEun/rAdiGw2FVl5Xs+UrP76W0dgw3eXzrpvMoqDMRtGN2I6f
	 Bp2Fa3K895VNOvfbvyM1vrEUxAkf9kfVU7Eztw9Z1tO2iDhbqgcHj5BGlTIiggAm+62Pp
	 G7Zu+gq71sTgOwNxO03pLoBuGXTCrenH//EQivaaM9ND5MBT2PtlsDdOStJW2vVRDa3u+
	 xM4IX82nMYIh6pX5D++9NJY5OOabztaVcdOLAkAAXWMajH8TvIHI/YXXkP8nJZu2FZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546416;
	bh=riSvGQ6RfVgg8Rza/u75DDM59v021zqh1yCMNoW9F2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KdPT7mhOvD+wYbiJPPYX3UtUW6Ix//Y4n+AfvmzDYZ7Y/dQu2ck/GLzIXro0OmetT
	 rNV8ckg+XAiJc9hOrqoesXp7o+u6f33CHbHh8N2BUvq2z7U9ZBNGU0VSYgmQGPDOFZ
	 9c5UEQc5AF+nmeIKilh6VhrbPljBsID8Q+BxKAG4UYP7LJuGUg0iyG9t0wcI+iprcf
	 tIW3H4WVjw4WRtYUXy+UF4spLt39OCND+rvA3s/4SSgDE0/NEtzmZiuzeGK13J5CxC
	 zEXT+CCH76/ZHETYmoawzY4/ma3ctoaY2TZVk/cuz/qxAlBlQKXHLl6l2AQlJv1I0P
	 kFnNFjh1NrHiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C694C60FDD;
	Thu, 17 Dec 2026 22:26:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B1072B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6CB6D40D3D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uWxK6jbysSGf for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 94A1E40D3B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::736"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::736; helo=mail-qk1-x736.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sVOyThY6
Received: from mail-qk1-x736.google.com (mail-qk1-x736.google.com
 [IPv6:2607:f8b0:4864:20::736])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 94A1E40D3B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:54 +0000 (UTC)
Received: by mail-qk1-x736.google.com with SMTP id
 af79cd13be357-94cae523e11so128953585a.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546413; x=1798151213;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=riSvGQ6RfVgg8Rza/u75DDM59v021zqh1yCMNoW9F2c=;
 b=sVOyThY6ckxEzwpVlg6qJSqMjbOPIEtg80au/mn1USylf3QrnMYAciaTzLo6g10+dS
 nJytW65FmHo2pQq9XSneLkzuZvhIxX/VcamXUx67xzSUrDjq01vUXfKBn6+F2GvBfRtt
 Ci9bAxzjU86DfM9ABnIDjHZU0WB2AwNZ2Kk/TN8YoBXZMRtKrLdYo3tgS2ctAalDh+aZ
 B7l0QmQ56/Z7shj3Sj9GZrRkvYiO0QnqS5MlvbgLhIgfubEYtuvCFYtXk4U5ZNharwwE
 qVZj+jueXeK+zPtv9cgIfcIbW08K2xgFpzPbRgkr5ognWQ0dzI2ivRy46MAv2/u3qBsA
 pBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546413; x=1798151213;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=riSvGQ6RfVgg8Rza/u75DDM59v021zqh1yCMNoW9F2c=;
 b=Vo/EMMI8cTQQ6B+Vt7PvzS3wsx2+oSkftgVK2RJsca8Tctz9/TKYRiPjdif0Z9cZtL
 QFzX8ZJ919uHtzXUQg0fTw2N9sezkbWOhn6pFNDO/D3D9PgI1H0cXTzWD/fzet9Md5T3
 fclTifyiz1o2v0GiGoWYZ/pGXWOPW8HRy5hk+n1Owey7uyWQAJRdqhwS3XUE2IODz1o7
 7GQ7hBO9arOtJfwu8UbbsKKmk1SVTNyXQuInNv/YDa6Fb0U8LL0LiC/HSRySXsXcTcTl
 4GuwTP6UAiOI4K6SBWZfTsfsKo2p4saZY/XutTyCvdNyR6FfJypX/fNXGuqEpEy3wfbA
 NbVg==
X-Gm-Message-State: AB4q+uFoAt29XZSVMFTjb3hKfSKjlrqLVcbYDSG+erTxAt9lHk8eLJKK
 cjbQgDai/6Wza6Ov8To9X5YgS5TlCivc5sUT1BliNpU92ATzzhjtXgWNFKghdQ==
X-Gm-Gg: AZFdTZfodF7l5hDtQ7mQtY1Z6gciOYB/ToZ6IkvOJJEZq74k9MJtrBFo0i/RRUf5WKC
 auJh8lqPq5U659eFyuFCru4Cbok2cD5aJS6BstgYcQAXLsO4nisu5LzaaUpVJclOcD97znN/rTf
 LXzJkWgIJHqJkUucCCZgWYjQhp+td4fSzcWMphZSvS8nqU5qZcMlx/xy8s04wdlpHpHIBVnq5P0
 tL3DDRT7e5NONtBafz9KOJ962lxWl/Yjx06ZyuRHBvufd2B4Pz0CBkagbQjakaZ5TSM26cGeLFT
 NloacVg0m2t2DO1xEq2s3ZG+GiNfN6scupv5emCCx3gDTOvw9DxvfQoRfauZvxmxPcUaE7yarqZ
 1j+kN647GUY3gpprbX25Ym8m97CvYN+2k+iSrxdytKXXV/ryiOtNmuqLhzZvZm5Y+1n46d/oUoL
 w7W1ZnjaJtMDV39TSto+bC/koRnXcCoY6COj6aiLkDt8MO0R3h2RZYL1rqEs/vcCHSMrzP2uPII
 hOtPgqFl7r2sDrkkluVIdjxws7k7QLAGdyX+Nvy3EJ7FBPuFurXrVp2xRuYCEZTNc45F3omDAhD
 f4rEthd4DfcqPl65ESkGEkRj9KiZBfZCCQz8l1N0tg10WHKl2uFhVaHR7VL3OCxggY56Mw==
X-Received: by 2002:a05:620a:44d5:b0:945:d852:1618 with SMTP id
 af79cd13be357-94f12f87a04mr597577485a.70.1797546413062; 
 Thu, 17 Dec 2026 14:26:53 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:52 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 19/25] mbedtls: Read RSA parameters from the exported public
 key
Date: Thu, 17 Dec 2026 17:24:16 -0500
Message-Id: <20261217222424.834621-20-raymondmaoca@gmail.com>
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

The PK context no longer provides the legacy RSA MPI fields. Export
the parsed public key in PSA format and decode its DER modulus and
exponent. Strip ASN.1 sign padding before passing the unsigned
integers to the existing RSA code.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/rsa_helper.c | 96 +++++++++++++++++++++-------------------
 1 file changed, 50 insertions(+), 46 deletions(-)

diff --git a/lib/mbedtls/rsa_helper.c b/lib/mbedtls/rsa_helper.c
index 3d94eee9954..42510983dcf 100644
--- a/lib/mbedtls/rsa_helper.c
+++ b/lib/mbedtls/rsa_helper.c
@@ -8,9 +8,7 @@
 
 #include <linux/err.h>
 #include <crypto/internal/rsa.h>
-#include <library/common.h>
 #include <mbedtls/pk.h>
-#include <mbedtls/rsa.h>
 #include <mbedtls/asn1.h>
 
 /**
@@ -27,69 +25,75 @@
 int rsa_parse_pub_key(struct rsa_key *rsa_key, const void *key,
 		      unsigned int key_len)
 {
-	int ret = 0;
 	mbedtls_pk_context pk;
-	mbedtls_rsa_context *rsa;
+	unsigned char *p, *buf;
+	const unsigned char *end;
+	size_t len, size;
+	int ret;
 
-	mbedtls_pk_init(&pk);
+	if (psa_crypto_init())
+		return -EIO;
 
-	ret = mbedtls_pk_parse_public_key(&pk, (const unsigned char *)key,
-					  key_len);
+	mbedtls_pk_init(&pk);
+	ret = mbedtls_pk_parse_public_key(&pk, key, key_len);
 	if (ret) {
-		pr_err("Failed to parse public key, ret:-0x%04x\n", -ret);
 		ret = -EINVAL;
-		goto clean_pubkey;
+		goto out;
 	}
-
-	/* Ensure that it is a RSA key */
-	if (mbedtls_pk_get_type(&pk) != MBEDTLS_PK_RSA) {
-		pr_err("Non-RSA keys are not supported\n");
+	if (mbedtls_pk_get_key_type(&pk) != PSA_KEY_TYPE_RSA_PUBLIC_KEY) {
 		ret = -EKEYREJECTED;
-		goto clean_pubkey;
+		goto out;
 	}
 
-	/* Get RSA key context */
-	rsa = mbedtls_pk_rsa(pk);
-	if (!rsa) {
-		pr_err("Failed to get RSA key context, ret:-0x%04x\n", -ret);
-		ret = -EINVAL;
-		goto clean_pubkey;
+	/* PSA exports a validated PKCS#1 RSAPublicKey (modulus, exponent). */
+	size = PSA_KEY_EXPORT_RSA_PUBLIC_KEY_MAX_SIZE(mbedtls_pk_get_bitlen(&pk));
+	buf = kmalloc(size, GFP_KERNEL);
+	if (!buf) {
+		ret = -ENOMEM;
+		goto out;
 	}
-
-	/* Parse modulus (n) */
-	rsa_key->n_sz = mbedtls_mpi_size(&rsa->N);
-	rsa_key->n = kzalloc(rsa_key->n_sz, GFP_KERNEL);
+	ret = -EINVAL;
+	if (mbedtls_pk_write_pubkey_psa(&pk, buf, size, &len))
+		goto free_buf;
+	p = buf;
+	end = p + len;
+	if (mbedtls_asn1_get_tag(&p, end, &len, MBEDTLS_ASN1_CONSTRUCTED |
+				 MBEDTLS_ASN1_SEQUENCE) || len != end - p)
+		goto free_buf;
+	if (mbedtls_asn1_get_tag(&p, end, &len, MBEDTLS_ASN1_INTEGER) || !len)
+		goto free_buf;
+	if (!*p) {
+		p++;
+		len--;
+	}
+	rsa_key->n = kmemdup(p, len, GFP_KERNEL);
 	if (!rsa_key->n) {
 		ret = -ENOMEM;
-		goto clean_pubkey;
+		goto free_buf;
 	}
-	ret = mbedtls_mpi_write_binary(&rsa->N, (unsigned char *)rsa_key->n,
-				       rsa_key->n_sz);
-	if (ret) {
-		pr_err("Failed to parse modulus (n), ret:-0x%04x\n", -ret);
-		ret = -EINVAL;
-		goto clean_modulus;
+	rsa_key->n_sz = len;
+	p += len;
+	if (mbedtls_asn1_get_tag(&p, end, &len, MBEDTLS_ASN1_INTEGER) ||
+	    !len || len != end - p)
+		goto free_n;
+	if (!*p) {
+		p++;
+		len--;
 	}
-
-	/* Parse public exponent (e) */
-	rsa_key->e_sz = mbedtls_mpi_size(&rsa->E);
-	rsa_key->e = kzalloc(rsa_key->e_sz, GFP_KERNEL);
+	rsa_key->e = kmemdup(p, len, GFP_KERNEL);
 	if (!rsa_key->e) {
 		ret = -ENOMEM;
-		goto clean_modulus;
+		goto free_n;
 	}
-	ret = mbedtls_mpi_write_binary(&rsa->E, (unsigned char *)rsa_key->e,
-				       rsa_key->e_sz);
-	if (!ret)
-		return 0;
-
-	pr_err("Failed to parse public exponent (e), ret:-0x%04x\n", -ret);
-	ret = -EINVAL;
+	rsa_key->e_sz = len;
+	ret = 0;
+	goto free_buf;
 
-	kfree(rsa_key->e);
-clean_modulus:
+free_n:
 	kfree(rsa_key->n);
-clean_pubkey:
+free_buf:
+	kfree(buf);
+out:
 	mbedtls_pk_free(&pk);
 	return ret;
 }
-- 
2.25.1

