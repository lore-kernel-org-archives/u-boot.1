Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765E4606A32D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bWnET2WX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AEfnD+qT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 544246100B;
	Thu, 17 Dec 2026 22:26:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YmhaZpdjSqEJ; Thu, 17 Dec 2026 22:26:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3CEC26100F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546390;
	b=AyqoV0RuaE/VsQTZddxc+2Do6Nz1XiqGBlZ8HtteUL5qgL4bKwhUuUrL0gYBS+sz0FW2
	 sGv1F9bSOKXoQYuZz0o1tqIGQEiWvcuZWjol8AKLqH/QvKLe/SjJ9hiIwrN7z3Y7mKRuw
	 QkXlyFxUMuDEsXFLVHGqY6VV/KK+KytsT6bqiMDKMpuhTSG/Xf4JhEC4/4rUU2vKbx8sR
	 Quk6gGbbpVomXCYK+YpL50R/a8Q8DFjjL7CysqPUacvshovJld70THPNGBZ9MqqulG+Yl
	 ZU6AEsiFDfspNv8W8/IHnqJVzoKnApgE34AojwOIVZQGZg56Nns6aLhLBci3WVJFp4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546390;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iXPoa7Pnk90GqudEu6WfHU7BLLDsXE2WdyoGaIRQrOE=;
	b=TzZSPMJXeC4MIabC1QR3EsQKyRnbq8gXa389Ox7RqQ5snsi2RUAFZVotpbp3m6UATfrT
	 qexEdzMczw0HMqWOKb4g29SR6cirIlAZH9rUktJJCJHLA7bu9dWzG0Tq8zoXfWWJBJHmR
	 HqkegqGk8KFM+6meKixFcW27uiET2PB3TLrvl/RAGAajkP5A1vn4xXpwwfTe5lqG37BsR
	 A2FGZwxZMV1gIrz3f9M608B1Igs2Q26UfJ14p4EXNXDBWWRPEtUmxDJKjfNWmc3o8GuZp
	 akzZ5jvxTzzkoo0nNDfohA7rS6/Rf4yC2g3i3gbql5LdxLOi8Bfmd1p72Ozsz1dU4Pw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546390;
	bh=iXPoa7Pnk90GqudEu6WfHU7BLLDsXE2WdyoGaIRQrOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bWnET2WXeE9dWT6Ijl5JqcuAueew9XBR8GuTLigfZrQzvU4VXNue9yGBhsqa5aFoR
	 3YS0vcAjwL9yvbeXXXvkOuxC4lwB1mM7iRBQn6YT12P/aH+F+qFiVnKegBTLg3V3PP
	 /OXcPp9BzhyoDsX+O+x6BcQDXEZBE3mJrkVE1/xDudmXkr+HBY624fTTtmmFnEM4G6
	 JUKNQ2X3amg0ABrZ7Df9OAJcZk89rDw3JBpLJYtvPNPam83hp/wBRg83ESvQxkS5yy
	 jEPUoQF4jpzCWOefYk0SWx49XlG0DvDV2ll8O/w2xR0bc41SA6BAyj5pEpzo0T3ztp
	 qBHorZoYEopQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CEC26100F;
	Thu, 17 Dec 2026 22:26:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1892643D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 151D7402AE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 06r2rTDLEVTn for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2CCD940286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AEfnD+qT
Received: from mail-qk1-x72a.google.com (mail-qk1-x72a.google.com
 [IPv6:2607:f8b0:4864:20::72a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2CCD940286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:27 +0000 (UTC)
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-94a7abed56aso127671985a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546387; x=1798151187;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iXPoa7Pnk90GqudEu6WfHU7BLLDsXE2WdyoGaIRQrOE=;
 b=AEfnD+qTCMVJaGMv5bzd7LUdN+G07whz8xD/suHqIBG+n7F9vpUWxonwmsMTViZoQO
 RHjtCiAhd2TiDwuj8TNm12/8bYKxFHWF3NZQ+SgDMoL40UryaxETk72lsHE5wob4d2wk
 91E9vBMaVP0uRe7rdCZ8KyCD1884XWdMN7dCujIjCx9rdUEC72yYUCtdFoYxuCpxeu0a
 2gQ6BfWIqNf759/LtNJMkh7LsFfMxDS9mjkT4jA/o+J0Yv2kwNPvqlzoAfKOYlFO9nL9
 2EI59udmGB1vxKvrCfmVo7zisKIfgZGjTdycwxWCF/N3K5P6vP8WIuSiQMraH6pB0bG+
 XXpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546387; x=1798151187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iXPoa7Pnk90GqudEu6WfHU7BLLDsXE2WdyoGaIRQrOE=;
 b=Nt1s80qpUswK9Z/TXxJrGiSXpeI4vjHyUozsMCRa8m6wpl7FHo+e67QRoT1xrBGKVG
 BKLjqCghlO7cmbJLgaF67E5Zgf+HvgZMrXYvuqfMeWPi3gjWBwgwJmM7FyywcB1vEhMm
 vLim2N5r1nr//HiG97AY2LWJ/vxm1cnGzGBpEyQk5kR0RMY7g15z3D+E5ErOERJVBBEG
 emaWM7qyi8coyNRRhGZ47cRIDQbCmkHdFYXgKsnaXxJAwZSkEPY3C9qqD09QQjdYrXBr
 X2k3OHLyRvblC/tfk8KhoTBCVRCNnWJN6KhfRTch14coeh8cMLnkcIG2zDXani6+TDLY
 3j+w==
X-Gm-Message-State: AB4q+uGX5HXPXyBXL28PbJaeMDy84KwzcqXGufN1mghAWXzx9cQh1wc9
 K+GScFvkstDPb3dOfI1okHy9H2pQsNST9CVNHwRaYMwZOV/WUwBDWkV8SSw7hQ==
X-Gm-Gg: AZFdTZcht8zHM/XXKUZ6DVWj4hTKx4eww9xFzhaKKQmxkJBDYZOFleyf0yC9Ahdj2UW
 1/jFnb2dQTrHI/VrQCAR34U/b/tEy3N1Xw9cE4JLH/BNONFoSgA0rOcpXPxoDwB/13ZDl2n0Fhy
 mHpF0VEjHGdSBLAY5pS8AgHJen1jz2srd4eXVqmp5YBNQ7HqINQg6EkFAg90L6DyQz3evGRgt1Q
 Umamq4Cb1G5M4lWmiAc8Qcqul2MIpCCsm7hQ09QgwdHsKcdIJ0c/gWcB4RWHsSHuQBf3anBghVr
 sw93rr3pXsh/JthbRwOtjcQ5zV1t7FGObsBvTig94Dcb4LWeAprICCtozHw1ly0U2gtxAY7et5E
 wOhxS5ES5XSHInii4gndz4+QUFpVHkDu956jB36+yyGcx1ZNJosgTiytdFjspwkk1B22sWs3uNq
 MiGpMmb9WJkUsXTzJ/QPE/T4+sfmMFH4KugeuHFf+ElIwpvVxhxRwCcKmUL19vNEq3jcbyrUPPC
 E9PSuk5SQZ3UD6tyQEdgANK9ScIUc49omZemwMgw7mj2jMgn8qx2C34UlRTapEoUt9l9wNhAtRs
 UlsOqrGxevbUo4GKD1sPxgidostrl17sZ3sFjZwCLJZnRC4jjJ4LAmEYoBFIDcF6wJSXzg==
X-Received: by 2002:a05:620a:540e:20b0:94c:8eb6:d52d with SMTP id
 af79cd13be357-94f11ff6e9emr503387485a.14.1797546386617; 
 Thu, 17 Dec 2026 14:26:26 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:26 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Philippe Reynes <philippe.reynes@softathome.com>
Subject: [PATCH 11/25] ecdsa: Verify raw ECDSA signatures with PSA Crypto
Date: Thu, 17 Dec 2026 17:24:08 -0500
Message-Id: <20261217222424.834621-12-raymondmaoca@gmail.com>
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

Replace direct access to the ECP group and MPI fields with a
transient PSA public key. Encode the coordinates as an uncompressed
SEC1 point and pass the raw r and s values to psa_verify_hash().

Match the curve name and size, including the OpenSSL prime256v1
alias. Restrict the key to verification with the selected digest
and release it after use.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/ecdsa.c | 203 +++++++++++++++-----------------------------
 1 file changed, 70 insertions(+), 133 deletions(-)

diff --git a/lib/mbedtls/ecdsa.c b/lib/mbedtls/ecdsa.c
index ca4e572e638..faf440ac607 100644
--- a/lib/mbedtls/ecdsa.c
+++ b/lib/mbedtls/ecdsa.c
@@ -3,150 +3,87 @@
  * Copyright (C) 2026 Philippe Reynes <philippe.reynes@softathome.com>
  */
 
-#include <log.h>
+#include <linux/kernel.h>
 #include <linux/errno.h>
 #include <linux/string.h>
 #include <linux/types.h>
 
 #include <crypto/internal/ecdsa.h>
-
-#include "mbedtls_options.h" /* required to access private fields */
-#include <mbedtls/ecdsa.h>
-#include <mbedtls/ecp.h>
-
-static mbedtls_ecp_group_id ecdsa_search_group_id(const char *curve_name)
-{
-	mbedtls_ecp_group_id grp_id = MBEDTLS_ECP_DP_NONE;
-	const mbedtls_ecp_curve_info *info;
-
-	if (!curve_name)
-		return MBEDTLS_ECP_DP_NONE;
-
-	/*
-	 * This curve name is read in the FIT metadata.
-	 * When this FIT metadata are filled by mkimage (or binman),
-	 * the curve name is the alias/name provided by OpenSSL.
-	 * And for secp256r1, OpenSSL uses the alias prime256v1.
-	 * So here, we have to manage this OpenSSL alias.
-	 */
-	if (!strcmp(curve_name, "prime256v1"))
-		return MBEDTLS_ECP_DP_SECP256R1;
-
-	info = mbedtls_ecp_curve_list();
-	while (info && info->name) {
-		if (!strcmp(curve_name, info->name)) {
-			grp_id = info->grp_id;
-			break;
-		}
-		info++;
-	}
-
-	return grp_id;
-}
+#include <psa/crypto.h>
+
+static const struct {
+	const char *name;
+	unsigned int bits;
+	psa_ecc_family_t family;
+} curves[] = {
+	{ "prime256v1", 256, PSA_ECC_FAMILY_SECP_R1 },
+	{ "secp256r1", 256, PSA_ECC_FAMILY_SECP_R1 },
+	{ "secp384r1", 384, PSA_ECC_FAMILY_SECP_R1 },
+	{ "secp521r1", 521, PSA_ECC_FAMILY_SECP_R1 },
+	{ "secp256k1", 256, PSA_ECC_FAMILY_SECP_K1 },
+	{ "brainpoolP256r1", 256, PSA_ECC_FAMILY_BRAINPOOL_P_R1 },
+	{ "brainpoolP384r1", 384, PSA_ECC_FAMILY_BRAINPOOL_P_R1 },
+	{ "brainpoolP512r1", 512, PSA_ECC_FAMILY_BRAINPOOL_P_R1 },
+};
 
 int ecdsa_hash_verify(const struct ecdsa_public_key *pubkey,
 		      const void *hash, size_t hash_len,
 		      const void *signature, size_t sig_len)
 {
-	mbedtls_ecp_group_id grp_id;
-	mbedtls_ecp_group grp;
-	mbedtls_ecp_point Q;
-	mbedtls_mpi r, s;
-	int key_len;
-	int err;
-
-	key_len = DIV_ROUND_UP(pubkey->size_bits, 8);
-
-	/* check the signature len */
-	if (sig_len != 2 * key_len) {
-		log_debug("sig len should be twice the key len (sig len = %zu, key len = %d)\n",
-			  sig_len, key_len);
-		err = -EINVAL;
-		goto out;
-	}
-
-	/* search the group */
-	grp_id = ecdsa_search_group_id(pubkey->curve_name);
-	if (grp_id == MBEDTLS_ECP_DP_NONE) {
-		log_debug("curve name %s not found\n", pubkey->curve_name);
-		err = -EINVAL;
-		goto out;
-	}
-
-	/* init and load the group */
-	mbedtls_ecp_group_init(&grp);
-	err = mbedtls_ecp_group_load(&grp, grp_id);
-	if (err) {
-		err = -EINVAL;
-		goto free_grp;
-	}
-
-	/* prepare the pubkey */
-	mbedtls_ecp_point_init(&Q);
-	err = mbedtls_mpi_read_binary(&Q.X, pubkey->x, key_len);
-	if (err) {
-		log_debug("could not read value x of the public key (err = %d)\n",
-			  err);
-		err = -EINVAL;
-		goto free_q;
-	}
-	err = mbedtls_mpi_read_binary(&Q.Y, pubkey->y, key_len);
-	if (err) {
-		log_debug("could not read value y of the public key (err = %d)\n",
-			  err);
-		err = -EINVAL;
-		goto free_q;
-	}
-	err = mbedtls_mpi_lset(&Q.Z, 1);
-	if (err) {
-		log_debug("could not set value z of the public key (err = %d)\n",
-			  err);
-		err = -EINVAL;
-		goto free_q;
-	}
-
-	/* check if the pubkey is valid */
-	err = mbedtls_ecp_check_pubkey(&grp, &Q);
-	if (err) {
-		log_debug("public key is invalid (err = %d)\n", err);
-		err = -EKEYREJECTED;
-		goto free_q;
+	psa_key_attributes_t attr = PSA_KEY_ATTRIBUTES_INIT;
+	size_t len = DIV_ROUND_UP(pubkey->size_bits, 8);
+	u8 point[1 + 2 * DIV_ROUND_UP(521, 8)];
+	mbedtls_svc_key_id_t id;
+	psa_algorithm_t alg;
+	psa_status_t ret;
+	unsigned int i;
+
+	if (!pubkey->curve_name || sig_len != 2 * len)
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(curves); i++) {
+		if (curves[i].bits == pubkey->size_bits &&
+		    !strcmp(curves[i].name, pubkey->curve_name))
+			break;
 	}
-
-	/* compute r */
-	mbedtls_mpi_init(&r);
-	err = mbedtls_mpi_read_binary(&r, signature, key_len);
-	if (err) {
-		log_debug("could not read value r of the signature (err = %d)\n",
-			  err);
-		err = -EINVAL;
-		goto free_r;
+	if (i == ARRAY_SIZE(curves))
+		return -EINVAL;
+
+	switch (hash_len) {
+	case 20:
+		alg = PSA_ALG_ECDSA(PSA_ALG_SHA_1);
+		break;
+	case 32:
+		alg = PSA_ALG_ECDSA(PSA_ALG_SHA_256);
+		break;
+	case 48:
+		alg = PSA_ALG_ECDSA(PSA_ALG_SHA_384);
+		break;
+	case 64:
+		alg = PSA_ALG_ECDSA(PSA_ALG_SHA_512);
+		break;
+	default:
+		return -EINVAL;
 	}
 
-	/* compute s */
-	mbedtls_mpi_init(&s);
-	err = mbedtls_mpi_read_binary(&s, signature + key_len, key_len);
-	if (err) {
-		log_debug("could not read value s of the signature (err = %d)\n",
-			  err);
-		err = -EINVAL;
-		goto free_s;
-	}
-
-	/* check the signature */
-	err = mbedtls_ecdsa_verify(&grp, hash, hash_len, &Q, &r, &s);
-	if (err)
-		err = -EINVAL;
-
- free_s:
-	mbedtls_mpi_free(&s);
- free_r:
-	mbedtls_mpi_free(&r);
- free_q:
-	mbedtls_ecp_point_free(&Q);
- free_grp:
-	mbedtls_ecp_group_free(&grp);
- out:
-
-	return err;
+	if (psa_crypto_init())
+		return -EIO;
+
+	/* PSA accepts an uncompressed SEC1 point and the FIT raw r || s. */
+	point[0] = 4;
+	memcpy(point + 1, pubkey->x, len);
+	memcpy(point + 1 + len, pubkey->y, len);
+	psa_set_key_type(&attr, PSA_KEY_TYPE_ECC_PUBLIC_KEY(curves[i].family));
+	psa_set_key_bits(&attr, pubkey->size_bits);
+	psa_set_key_usage_flags(&attr, PSA_KEY_USAGE_VERIFY_HASH);
+	psa_set_key_algorithm(&attr, alg);
+	ret = psa_import_key(&attr, point, 1 + 2 * len, &id);
+	if (ret)
+		return -EKEYREJECTED;
+
+	ret = psa_verify_hash(id, alg, hash, hash_len, signature, sig_len);
+	if (psa_destroy_key(id))
+		return -EIO;
+
+	return ret ? -EINVAL : 0;
 }
-- 
2.25.1

