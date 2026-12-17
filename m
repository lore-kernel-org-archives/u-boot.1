Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB4D606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pB80GYUX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGaQWtmI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7BC6C60BB9;
	Thu, 17 Dec 2026 22:26:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UCk0RCShJySz; Thu, 17 Dec 2026 22:26:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC3FC60FD3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546372;
	b=Uypu1YiYLY7cJwjCVUzo/HipaQW1fVdsgw12j8QEhMoRLvCtf7do2O8lwYtMFfnm7XMy
	 IN3RqDU1QpluiJpEId8G9kas8egznVcmRw9XpFZ/RFqjMz+E5MbTDJ8sIUlKpc8420rkd
	 G+hAh5p/vTZGSXj18QjJM4YMnTeHYFXM1ZkozsOrDV3DraNT85J697ros862p3gOjcDUf
	 J7WolAk09U2hgKNXJ/zFssOwU6UIXzmuiAM8Ot+8Y3hQ8SKPpy+0NGpNJLGuYPWjbvek9
	 oAYSuf1QPHY3+YM5yiJtcMmmbGDRjMFea4i8ylrMjyaA6VcexnUHxepD7kvAZwOaJ7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4i+Au+k2UHjBw/hNOo6LckFllbBFr7z9bv1uapeieOk=;
	b=fz81dEQf5NbV2tJaIsqbjWdtqtFfx8Mbeo4xjKG32Zqj8CCC5QUhYviZFqL9YNAsrFyB
	 VzArGWI5C9Sv36o/T0mazlKv7RXitRhjQPMbm5blELVjUJSkOy/PELuiapFvaRouWFFmW
	 Rt4v+jD+6NQ5j1TI1ysEC5h2jkzY3WemTDx6GWHMqSjgLaTIugngq8IPuI2mkIYWZFF/M
	 swxnUF2A771+Kmzu5FOZMCGRpD6gkPdva6UFt3tr633dZys6LRkuY5mIYs/73z+3z2b1N
	 4pyCKupJwtJ6ElLILmwSLjj0WNenhi39B6Qna/KTT2Lvf5TLSp59ordYT/AYZwZD2lA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGaQWtmI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546372;
	bh=4i+Au+k2UHjBw/hNOo6LckFllbBFr7z9bv1uapeieOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pB80GYUXpgLClSL7cunVtssAC03EloLZUrJ0fFBRk+KIZSIR+FSdIEWIxiX1FXR+Z
	 SX7heQ8/EL89N3WeGlJKfWTdfiE1g9wURBqZbM9Wp8ppX0VEiTEP/DW6ZPF5eEyMI4
	 NzpNpY3Ow32uVA56B2aynR1y6weyXAWH+J0fbdbBUyZo9C3X/IbxU2N8r4O/sdzv/I
	 D+FikR0a9vTmcOFrG6joOi5jCaulje8qqm2fuSjzPtVRDN/d6/sjbTFMMfbF2NeWlk
	 a252sduQtLXmC0hB/gyow+hSx5RZpSt6zeUVjRi8/gF5CLio9P/nmm65iJMHEK3M8n
	 T/hpSKJKqIBKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC3FC60FD3;
	Thu, 17 Dec 2026 22:26:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7AD2A2B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6576260FA2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JEb-FmBrofT0 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 223FD60FC6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72d; helo=mail-qk1-x72d.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vGaQWtmI
Received: from mail-qk1-x72d.google.com (mail-qk1-x72d.google.com
 [IPv6:2607:f8b0:4864:20::72d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 223FD60FC6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:08 +0000 (UTC)
Received: by mail-qk1-x72d.google.com with SMTP id
 af79cd13be357-93f3c616c84so109868885a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546368; x=1798151168;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4i+Au+k2UHjBw/hNOo6LckFllbBFr7z9bv1uapeieOk=;
 b=vGaQWtmI24XlkcOKaaviI1kNO101JxvrKTmraVHsxjBsgBxC/GxKpXCuGhXorT7R8/
 DZtalynbYfzxN8YO0sCsRVl0WJMsvJw+NxRvNhMEFTrxd6WizxM/+bhJmKPSZLtpit1B
 68Nr4wHkAl6u6VJIlasarfluAISedDbmTlzfS+CxihYF9OV879yyoIck5tl9f6J17jLm
 1HASpDpFQ3JExXtFF2hPgz+aGo2qo7xFccyxuJacPNJRRWPh6qkCsZEFhfgYJjfNp2hw
 CgrLRGWgEOGyrvzmEoGgGjWeXaL0ZJUK1C2wTog3FUjKa8r4S4qjL+Bd6Ti5ZxN5J6Kf
 PTgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546368; x=1798151168;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4i+Au+k2UHjBw/hNOo6LckFllbBFr7z9bv1uapeieOk=;
 b=HsFoerDNA/8MBdNykDrn8HHvCrMGCSaHVA7b63Vaw6WoqBXoLPLzfdSwBBfboUr2kv
 t53G6im44P8y6sw9lbYCz9/LYwirZXeYy19s46exEFiWtuJEDrhMgsC+501U8DjBmvC4
 tn013xnctsA72ER/3Q/Je4VPaRnZle518yNc9i9IMeM24FfIK5jnjSQ/FcOI1csgxjvO
 hkCe1DINZN30dW58oJ/3xqveExBaJVHBVuwATroC4xu96ttZVd60lSAgvLR1x08hJJNI
 jPvhqRor2BONvJwepFau6Rq8txRbbpE0c4aSov8de3uH6L3rYZ0OjwDT8STjJsD+Yvtg
 sSWw==
X-Gm-Message-State: AB4q+uFnmhBWmIRaoz8Gb3PP+HiFSL+2/rGNUs1Wrigf91tyxVq0lIA8
 evBFjUyQTjwR2bncEKm3CbFkOPSq5dyhLZJjkJeV93ML1+zXoZymNHAstgrvyQ==
X-Gm-Gg: AZFdTZdh1vi7UGt9cCP0MmpBve0noDNwj2kuwHt7xMNpsDZT9V1Wy3K+cd16GxJ66fN
 tjRB1e4UjU8BDtDKGX3VVb2S3m8iCqC7dFeSGSwoi16o/mBdmDLco5C0MZ4YD8BrZ9KIG2vswvJ
 NTPZqe1qGG48JoOQYdQOSQL481ViTlJkZJF9MHI0vEv9GrY82eC5T65scQOyL1hx9yVag2Cn0D2
 H5dhqohLLktjRitl34HJvv7ZJgCBUQrzYtiUIjXUTRzbwl0B7yUvIrpm0r8Dh+oYGseGIr1cc4S
 gt4Y9nnI0Fp8mcT1nmQ3Kx3AJ0RNqsgebnJnCSk2HFRExB9Dl42mNBfo2z+r4mRn3/ECyNm2JQy
 QZwreWimIg0yFJNvAnBbZNeQxwR7fQTX5PTq2wq7XlZLPRRj1Uu8AKdLMd/s7CrDrIzigXofvta
 SUXbWWUmM3F4pbFpXy12PIy0U3/mhOFJmia7JOYJcQKkYbYywEUGsG/ygKQJXK/bT5iLoSDcWuF
 GvzJBlB4zxYV7jRHkcH8YivB252kZWhQpMDK7JL/rvabT3AwChCkw1bz0Hgwzt2gvIdRRlSiWgx
 NQkqP83j+CquRlYCMVIP/s1s7aDeFoCcCAHo/pFjgAbHZavWwhTgEelrcTVv+Jgv2LIB4g==
X-Received: by 2002:a05:620a:4444:b0:94c:993a:82d9 with SMTP id
 af79cd13be357-9504a9873b0mr64407985a.5.1797546367754; 
 Thu, 17 Dec 2026 14:26:07 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:07 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Philippe Reynes <philippe.reynes@softathome.com>
Subject: [PATCH 06/25] mbedtls: Build the PSA core and selected crypto drivers
Date: Thu, 17 Dec 2026 17:24:03 -0500
Message-Id: <20261217222424.834621-7-raymondmaoca@gmail.com>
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

Replace the MbedTLS 3.6 object list with the sources from the
MbedTLS 4.1.2 subtree and its pinned TF-PSA-Crypto dependency.
Build the generated driver wrappers and the external RNG hook.

Select the built-in digest implementations only for phases without
alternate hashing. Keep certificate and TLS objects conditional on
the corresponding consumers.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/Makefile | 106 ++++++++++++++++---------------------------
 1 file changed, 39 insertions(+), 67 deletions(-)

diff --git a/lib/mbedtls/Makefile b/lib/mbedtls/Makefile
index b96db812afc..3c581d27ac3 100644
--- a/lib/mbedtls/Makefile
+++ b/lib/mbedtls/Makefile
@@ -23,73 +23,45 @@ obj-$(CONFIG_$(PHASE_)PKCS7_MESSAGE_PARSER_MBEDTLS) += pkcs7_parser.o
 obj-$(CONFIG_$(PHASE_)MSCODE_PARSER_MBEDTLS) += mscode_parser.o
 obj-$(CONFIG_$(PHASE_)RSA_PUBLIC_KEY_PARSER_MBEDTLS) += rsa_helper.o
 
-# MbedTLS crypto library
-obj-$(CONFIG_$(XPL_)MBEDTLS_LIB) += mbedtls_lib_crypto.o
-mbedtls_lib_crypto-y := \
-	$(MBEDTLS_LIB_DIR)/platform_util.o \
-	$(MBEDTLS_LIB_DIR)/constant_time.o \
-	$(MBEDTLS_LIB_DIR)/md.o
+psa := external/mbedtls/tf-psa-crypto
+builtin := $(psa)/drivers/builtin/src
 
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)MD5_MBEDTLS) += $(MBEDTLS_LIB_DIR)/md5.o
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA1_MBEDTLS) += $(MBEDTLS_LIB_DIR)/sha1.o
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA256_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/sha256.o
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)SHA512_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/sha512.o
-mbedtls_lib_crypto-$(CONFIG_$(PHASE_)HKDF_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/hkdf.o
+ccflags-y += -I$(srctree)/$(src)/$(MBEDTLS_LIB_DIR)
+ccflags-y += $(addprefix -I$(srctree)/$(src)/$(psa)/,core dispatch utilities extras platform drivers/builtin/src)
 
-# MbedTLS X509 library
-obj-$(CONFIG_$(XPL_)MBEDTLS_LIB_X509) += mbedtls_lib_x509.o
-mbedtls_lib_x509-y := $(MBEDTLS_LIB_DIR)/x509.o
-mbedtls_lib_x509-$(CONFIG_$(PHASE_)ECC_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/ecp.o \
-	$(MBEDTLS_LIB_DIR)/ecp_curves.o \
-	$(MBEDTLS_LIB_DIR)/ecp_curves_new.o \
-	$(MBEDTLS_LIB_DIR)/pk_ecc.o
-mbedtls_lib_x509-$(CONFIG_$(PHASE_)ECDSA_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/ecdsa.o
-mbedtls_lib_x509-$(CONFIG_$(PHASE_)BIGNUM_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/bignum.o \
-	$(MBEDTLS_LIB_DIR)/bignum_core.o
-mbedtls_lib_x509-$(CONFIG_$(PHASE_)ASN1_DECODER_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/asn1parse.o \
-	$(MBEDTLS_LIB_DIR)/asn1write.o \
-	$(MBEDTLS_LIB_DIR)/oid.o
-mbedtls_lib_x509-$(CONFIG_$(PHASE_)RSA_PUBLIC_KEY_PARSER_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/rsa.o \
-	$(MBEDTLS_LIB_DIR)/rsa_alt_helpers.o
-mbedtls_lib_x509-$(CONFIG_$(PHASE_)ASYMMETRIC_PUBLIC_KEY_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/pk.o \
-	$(MBEDTLS_LIB_DIR)/pk_wrap.o \
-	$(MBEDTLS_LIB_DIR)/pkparse.o
-mbedtls_lib_x509-$(CONFIG_$(PHASE_)X509_CERTIFICATE_PARSER_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/x509_crl.o \
-	$(MBEDTLS_LIB_DIR)/x509_crt.o
-mbedtls_lib_x509-$(CONFIG_$(PHASE_)PKCS7_MESSAGE_PARSER_MBEDTLS) += \
-	$(MBEDTLS_LIB_DIR)/pkcs7.o
+obj-y += rng.o
+obj-y += $(addprefix $(psa)/core/,psa_crypto.o psa_crypto_client.o \
+	psa_crypto_slot_management.o psa_crypto_driver_wrappers_no_static.o \
+	psa_crypto_random.o psa_util.o tf_psa_crypto_config.o)
+obj-y += $(psa)/platform/platform_util.o $(psa)/utilities/constant_time.o
+obj-y += $(builtin)/psa_crypto_hash.o
+ifndef CONFIG_$(PHASE_)MBEDTLS_LIB_HASHING_ALT
+obj-$(CONFIG_$(PHASE_)MD5) += $(builtin)/md5.o
+obj-$(CONFIG_$(PHASE_)SHA1) += $(builtin)/sha1.o
+obj-$(CONFIG_$(PHASE_)SHA256) += $(builtin)/sha256.o
+obj-$(CONFIG_$(PHASE_)SHA512) += $(builtin)/sha512.o
+endif
+obj-$(CONFIG_$(PHASE_)SHA256) += $(builtin)/psa_crypto_mac.o
 
-#mbedTLS TLS support
-obj-$(CONFIG_$(XPL_)MBEDTLS_LIB_TLS) += mbedtls_lib_tls.o
-mbedtls_lib_tls-y := \
-	$(MBEDTLS_LIB_DIR)/mps_reader.o \
-	$(MBEDTLS_LIB_DIR)/mps_trace.o \
-	$(MBEDTLS_LIB_DIR)/net_sockets.o \
-	$(MBEDTLS_LIB_DIR)/ssl_cache.o \
-	$(MBEDTLS_LIB_DIR)/ssl_ciphersuites.o \
-	$(MBEDTLS_LIB_DIR)/ssl_client.o \
-	$(MBEDTLS_LIB_DIR)/ssl_cookie.o \
-	$(MBEDTLS_LIB_DIR)/ssl_debug_helpers_generated.o \
-	$(MBEDTLS_LIB_DIR)/ssl_msg.o \
-	$(MBEDTLS_LIB_DIR)/ssl_ticket.o \
-	$(MBEDTLS_LIB_DIR)/ssl_tls.o \
-	$(MBEDTLS_LIB_DIR)/ssl_tls12_client.o \
-	$(MBEDTLS_LIB_DIR)/hmac_drbg.o \
-	$(MBEDTLS_LIB_DIR)/ctr_drbg.o \
-	$(MBEDTLS_LIB_DIR)/entropy.o \
-	$(MBEDTLS_LIB_DIR)/entropy_poll.o \
-	$(MBEDTLS_LIB_DIR)/aes.o \
-	$(MBEDTLS_LIB_DIR)/cipher.o \
-	$(MBEDTLS_LIB_DIR)/cipher_wrap.o \
-	$(MBEDTLS_LIB_DIR)/ecdh.o \
-	$(MBEDTLS_LIB_DIR)/gcm.o \
+obj-$(CONFIG_$(PHASE_)ASN1_DECODER_MBEDTLS) += \
+	$(addprefix $(psa)/utilities/,asn1parse.o asn1write.o oid.o) \
+	$(psa)/extras/md.o $(builtin)/psa_util_internal.o
+obj-$(CONFIG_$(PHASE_)ASYMMETRIC_PUBLIC_KEY_MBEDTLS) += \
+	$(addprefix $(psa)/extras/,pk.o pk_wrap.o pkparse.o pkwrite.o)
+obj-$(CONFIG_$(PHASE_)RSA_PUBLIC_KEY_PARSER_MBEDTLS) += \
+	$(addprefix $(builtin)/,rsa.o rsa_alt_helpers.o psa_crypto_rsa.o) \
+	$(psa)/extras/pk_rsa.o
+ifneq ($(filter y,$(CONFIG_$(PHASE_)RSA_PUBLIC_KEY_PARSER_MBEDTLS) $(CONFIG_$(PHASE_)ECC_MBEDTLS)),)
+obj-y += $(addprefix $(builtin)/,bignum.o bignum_core.o bignum_mod.o bignum_mod_raw.o)
+endif
+obj-$(CONFIG_$(PHASE_)ECC_MBEDTLS) += $(psa)/extras/pk_ecc.o \
+	$(addprefix $(builtin)/,ecp.o ecp_curves.o ecp_curves_new.o psa_crypto_ecp.o)
+obj-$(CONFIG_$(PHASE_)ECDSA_MBEDTLS) += $(builtin)/ecdsa.o
+obj-$(CONFIG_$(PHASE_)X509_CERTIFICATE_PARSER_MBEDTLS) += \
+	$(addprefix $(MBEDTLS_LIB_DIR)/,mbedtls_config.o x509.o x509_oid.o x509_crl.o x509_crt.o)
+obj-$(CONFIG_$(PHASE_)PKCS7_MESSAGE_PARSER_MBEDTLS) += $(MBEDTLS_LIB_DIR)/pkcs7.o
+obj-$(CONFIG_$(PHASE_)MBEDTLS_LIB_TLS) += \
+	$(addprefix $(MBEDTLS_LIB_DIR)/,ssl_ciphersuites.o ssl_client.o \
+	ssl_msg.o ssl_tls.o ssl_tls12_client.o ssl_debug_helpers_generated.o) \
+	$(addprefix $(builtin)/,aes.o gcm.o block_cipher.o cipher.o cipher_wrap.o \
+	psa_crypto_cipher.o psa_crypto_aead.o)
-- 
2.25.1

