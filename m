Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7533B606A32F
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pFNFp3KI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZNqLPGG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4305061018;
	Thu, 17 Dec 2026 22:26:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KAGNdPVNWG37; Thu, 17 Dec 2026 22:26:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6E28960FA4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546386;
	b=i7YLdaYBmqwStmNGyGC/c4TxlWHZtQtlR8q0FmvQCRdj7S2J045BBdcCYLn3jSLn/F/V
	 OwBGzA8VJtKNgvx9xx1LFZfXVO6yRulV1gBiOYNkEMVsxc5oXuBGtWOUKbXXAVA/vjsYF
	 QSfuPDSsJVrpjBYAoo/ALShJHXUaDWUbaWNG7yR/1A6EWBpYrYaVHG7ctqUuy7ll6MZMK
	 jy7CLyjRfX3rrZCK73t6qsHRISt5DqY5sYXzHiZfCM6VVfj/KpoP3GQMDb+CMZiVLk7EY
	 K8+Xl+HGW9lOrFXOamdeLEP2Cl6oAI2RQTyqtj0vxoVSGNput/pWiR4KFbtxtHvMtxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=z72D1XOv7AWBgQE19FF0nL4pMOv5A9VwafPbXbR1moU=;
	b=j7TMEavhovDtNIxrCVKL/O8cRdcLC+VbJ2oHQjPAKcrSUuerNNEmOsz2Fs1NDsUU2nil
	 ksrLjE+PvVyavsEFUaauPYlBaENbIm9gM7Ga11okYIVrEBUAY1dGER3jtjzbNxYQGqKgZ
	 W+eLGaygMZiRHep5MVo/sdRZovodfC3oq4/T1WhPABtnsOv/AdHyRzdwF2u+/QyE/ssjf
	 QSPcTKbNwplhGi33uP5A63gq5w8dFPZutRX/1ZV7Vra634SbAIHCVMfAtO/rl60SJGeYt
	 f1PUVt/mX8UUbsl/WI/5l04o6N7Bwk7Wu6ru32b1Swbg8tIreedsWZ7Rif5E+U3DvhQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546386;
	bh=z72D1XOv7AWBgQE19FF0nL4pMOv5A9VwafPbXbR1moU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pFNFp3KIj8Wt1hwmwARzmezOKiYbIktVTKn7Ei2ASATcu3oxXxtQC9fsVDv2VjQNo
	 KF46kyU7Jl+Wo9uHRx2G4quXwpfvrl6au9vhVYhKCqTh6+47TnYDs3s8rzEgHfMTXY
	 acp29KFMTQ+3K5Kg9FZYGD6AC3riqnoHPhxt6Af5YLz3e35HtDjSkWNY2jzpHik53F
	 SpgAzDZllo4FKTsNlPZ97g8kF1WQ47yKR/RRsrYd10uJg8uvGlQ/YFZRjRWVmdWre0
	 5Y9WEr30q7SGTYa7F6Uft/BRy/ZEh+/9rGJEJjSs0KBehlPGRj98j9oD76wxoJj8mK
	 5Teqm8YaGaxhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E28960FA4;
	Thu, 17 Dec 2026 22:26:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BD76943D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AF90E822C0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BSJy3IHhwL8Q for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C855882272
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::734"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::734; helo=mail-qk1-x734.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fZNqLPGG
Received: from mail-qk1-x734.google.com (mail-qk1-x734.google.com
 [IPv6:2607:f8b0:4864:20::734])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C855882272
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:23 +0000 (UTC)
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-93f20c3aaa5so107675585a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546382; x=1798151182;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z72D1XOv7AWBgQE19FF0nL4pMOv5A9VwafPbXbR1moU=;
 b=fZNqLPGGUcIiD99LEz8FlLsLPD0yBX+h3PYITe4VdeO7uIqDG74fZng4cA8ZScF/JQ
 PmIZnIp9s2Y0c/FS35qEISbaeYOsE55O4KgxCpJvq+dMiyouxT+hpvYgpqEwGiWjPnH1
 s3SdGm34asKdop5An1BvjRCPPE0vcvAmPIBZzpC4WTtl0Cu+egRgJb4FTo68tyrhksR2
 trCCyws0sQE+lAprqbNlrb1TU7nwU0p+SS1++Yh0m3DDdkXQj9gpJCAlW1bvjwK1QP/f
 HcDIolB8aLJ5BmM4VwDuw4kdp63ox+q9ZABUaV3KLrocxNI2tmspiat3zhXHm/MVycOL
 GDPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546382; x=1798151182;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z72D1XOv7AWBgQE19FF0nL4pMOv5A9VwafPbXbR1moU=;
 b=RIdY4B5OblDy/Odfie0kLl9+bNupUHv/8lNjX4jnxgvjIDSTRMpp15OgjmQirkTntc
 bBwxyEBxL3etjAa3BawDEskbcfK7adCsQ+chd91YPe1RiVvgDqRCVpzqHuwB9DjnJsFu
 YCAAw3bV4KtKs6OFgpPiM+maLwZSEytwd0tyDtIlszEIYgxk8xA8trn7wa07jL8ckvQA
 uIX0+pkPLwKrNnSjOz32j6K1e+zx63hSspu9heGqEQ5sEVIOS2z3Mz1F7Lw13uGAO3nN
 ch5gaThvW8ygffwIoEiyd2I1eB0Tt8wmPFJ5RKaeR9Ir2HRoenCJeBjKNySoja9GXo4+
 ZDOA==
X-Gm-Message-State: AB4q+uFSjEPmSDP2VS5q5GqRVHc8GPj10hJH9DYKc/iNfz5PAhbkaRv0
 wsoGNwSC/hd99//PEYWLOZpRxWuray3nJ0blSWJ7fDlFszq+lLTN/JNAB4SHHw==
X-Gm-Gg: AZFdTZeUr4XQknd0oxeEv57QFiu4bXug9UWLp0hUA2U2wTf5aj0AqYgNOc1HXd2QmRS
 SEbY7FQ8kMzJtTHtPC+2YY8gtz/g/TbSGF8Sk83xFAdN2MgQRBtI26MSvIxBe1deu6sMSk8iGYd
 Fy+FyCj2HNsWZydL6sGtgUkQUz4QijonKfVdrdo2tETKB6P909JfJg3bs49P4T079LmRD+FjQqB
 2O3FLxIScWM+T/iugRKGJGOI1RuBBi2B/m9Ia2hpFZAjS6EHYkuGWFALQ9MazA9i0FDafWgbSII
 1TstX6QQLIZrzf1P02psVzYr1qhiPRerP1EXewk+LppESD8yL6eoJJRD4kor1SV6Mceg72hVpYJ
 rbNtaw6pvVDSVwck4eEl1RMiDc7jKNRqsKd8M4Y+Iz9MvZ+QU705ushb/leTiFHppwaDdIra/F0
 6aaNoDMx7PtNJZSNTF6xOs0ksh1d1RjMK/tVjBseUIhW3O+A+0S19lB993k85YiuOD+zYRY8wcJ
 nQ2G5gctC/TPgK8BFPJozt7rwTvf3OVZuIm9SwQpBLG22I4jEtyx++nQbFnrMazeo9g7ernnTxF
 +ubzuTPY2KkPOsvUVfBE3tehcXMnPNfm7GCNwJ2HKeaUWjuF90pazThXMsbyMXRiJcLKAQ==
X-Received: by 2002:a05:620a:241b:20b0:949:686f:6267 with SMTP id
 af79cd13be357-94f1394365cmr453532785a.76.1797546382452; 
 Thu, 17 Dec 2026 14:26:22 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:22 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 10/25] mbedtls: Use PSA MAC and key derivation for SHA-256
Date: Thu, 17 Dec 2026 17:24:07 -0500
Message-Id: <20261217222424.834621-11-raymondmaoca@gmail.com>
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

Import a transient HMAC key with sign-message usage and destroy it
after computing the MAC. Preserve the empty-key case using an
equivalent zero-padded key.

Feed salt, secret and info to a PSA HKDF operation in order. Check
signed lengths before conversion and abort the operation on exit.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/sha256.c | 64 +++++++++++++++++++++++++++++++-------------
 1 file changed, 45 insertions(+), 19 deletions(-)

diff --git a/lib/mbedtls/sha256.c b/lib/mbedtls/sha256.c
index 9826e52977a..76e50ff0da3 100644
--- a/lib/mbedtls/sha256.c
+++ b/lib/mbedtls/sha256.c
@@ -11,12 +11,6 @@
 #include <u-boot/sha256.h>
 #include "hash.h"
 
-#include <mbedtls/md.h>
-
-#if CONFIG_IS_ENABLED(HKDF_MBEDTLS)
-#include <mbedtls/hkdf.h>
-#endif
-
 const u8 sha256_der_prefix[SHA256_DER_LEN] = {
 	0x30, 0x31, 0x30, 0x0d, 0x06, 0x09, 0x60, 0x86,
 	0x48, 0x01, 0x65, 0x03, 0x04, 0x02, 0x01, 0x05,
@@ -43,13 +37,32 @@ int sha256_hmac(const unsigned char *key, int keylen,
 		const unsigned char *input, unsigned int ilen,
 		unsigned char *output)
 {
-	const mbedtls_md_info_t *md;
+	psa_key_attributes_t attr = PSA_KEY_ATTRIBUTES_INIT;
+	psa_algorithm_t alg = PSA_ALG_HMAC(PSA_ALG_SHA_256);
+	mbedtls_svc_key_id_t id;
+	psa_status_t ret, cleanup;
+	size_t len;
+	u8 zero = 0;
+
+	if (keylen < 0)
+		return -EINVAL;
+	ret = psa_crypto_init();
+	if (ret)
+		return ret;
 
-	md = mbedtls_md_info_from_type(MBEDTLS_MD_SHA256);
-	if (!md)
-		return MBEDTLS_ERR_MD_FEATURE_UNAVAILABLE;
+	/* An empty HMAC key and a single zero byte pad to the same block. */
+	psa_set_key_type(&attr, PSA_KEY_TYPE_HMAC);
+	psa_set_key_usage_flags(&attr, PSA_KEY_USAGE_SIGN_MESSAGE);
+	psa_set_key_algorithm(&attr, alg);
+	ret = psa_import_key(&attr, keylen ? key : &zero, keylen ?: 1, &id);
+	if (ret)
+		return ret;
+	ret = psa_mac_compute(id, alg, input, ilen, output, SHA256_SUM_LEN, &len);
+	cleanup = psa_destroy_key(id);
+	if (!ret && len != SHA256_SUM_LEN)
+		return -EIO;
 
-	return mbedtls_md_hmac(md, key, keylen, input, ilen, output);
+	return ret ?: cleanup;
 }
 
 #if CONFIG_IS_ENABLED(HKDF_MBEDTLS)
@@ -58,15 +71,28 @@ int sha256_hkdf(const unsigned char *salt, int saltlen,
 		const unsigned char *info, int infolen,
 		unsigned char *output, int outputlen)
 {
-	const mbedtls_md_info_t *md;
+	psa_key_derivation_operation_t op = PSA_KEY_DERIVATION_OPERATION_INIT;
+	psa_status_t ret, cleanup;
 
-	md = mbedtls_md_info_from_type(MBEDTLS_MD_SHA256);
-	if (!md)
-		return MBEDTLS_ERR_MD_FEATURE_UNAVAILABLE;
+	if (saltlen < 0 || ikmlen < 0 || infolen < 0 || outputlen < 0)
+		return -EINVAL;
+	ret = psa_crypto_init();
+	if (ret)
+		return ret;
+	ret = psa_key_derivation_setup(&op, PSA_ALG_HKDF(PSA_ALG_SHA_256));
+	if (!ret)
+		ret = psa_key_derivation_input_bytes(&op, PSA_KEY_DERIVATION_INPUT_SALT,
+						     salt, saltlen);
+	if (!ret)
+		ret = psa_key_derivation_input_bytes(&op, PSA_KEY_DERIVATION_INPUT_SECRET,
+						     ikm, ikmlen);
+	if (!ret)
+		ret = psa_key_derivation_input_bytes(&op, PSA_KEY_DERIVATION_INPUT_INFO,
+						     info, infolen);
+	if (!ret)
+		ret = psa_key_derivation_output_bytes(&op, output, outputlen);
+	cleanup = psa_key_derivation_abort(&op);
 
-	return mbedtls_hkdf(md, salt, saltlen,
-			    ikm, ikmlen,
-			    info, infolen,
-			    output, outputlen);
+	return ret ?: cleanup;
 }
 #endif
-- 
2.25.1

