Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31344606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jcc9O+xp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eI3YMD7b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06AA18225A;
	Thu, 17 Dec 2026 22:26:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9cWy2LkMbgdh; Thu, 17 Dec 2026 22:26:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5F5F782272
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546414;
	b=BScg9NjhG6munZu3/NcgKVCQQM9IxYNaCkMGKWvw4BkVFNIJvZsusP8fum3VznPr6Ios
	 A0JnaeAHJEyCA+/TcJxDxfF9TRnN21lNVpWCLkGd5PJJBXk/IBfHcqnKtu7XTcIeWx1WI
	 akpmwZ124W/EeKr1XfIb/mS3XyF8OGrCqGHPP4QtoDTfX0WhYDgAL98EtBkzyV5pNjVW+
	 N7hxKwRkyrn/ed2v0DMnaW1BYouO8yEbBuza+rmfQRe2u6jySZEgYOL5wzPJuCVnp0Daq
	 /p6txsuvMozGdfPdVs3jZ4RvUnPmiBcN0T7Ysq9Tn7/WwYe+05iyxSdGzEeCLXlAsJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Z5T6CV7Afz2ByFzZtaN1k1TxgkIVtBtBm5r2WuEdleY=;
	b=gBl1QGDmT83ZqBuBICB54sXJ8/yLztRoHDwIKNAX2a8Nq7OAiVnxcEXk1Rs9Jb9Tf58h
	 qVU3xeafAmIX2SdLoyT/mkt8+aIGm4TadmVMZREP2Rau2hu5ggfynrpiU86eER3wicQuS
	 kqTPQhpcEzuI6Ze/NpIxBQHFw1UU5A5IBlujuLi7VbhM0bd4IgPQx0zG+85pRxVzwI6zG
	 pZyYNpw2H8KaUwzh8rXUsosWrX+qGOhAvIfLNWfA9JsUFReCXLsMkp3UQWsKigId1f7ks
	 qZnLVMQOswrwM8pYjFiqWtPa/st9k2ws6xamduf51nfLBxaVwWNbwmCe9LcHutzxYqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eI3YMD7b;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546414;
	bh=Z5T6CV7Afz2ByFzZtaN1k1TxgkIVtBtBm5r2WuEdleY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jcc9O+xpbaau+q6bbsdix77QX1iHqd5r+PpFXa6K7fZJWHL/O/U3gL4g38PJIrtOb
	 o3RtxvSfJDT+BTD/NBKcAGmh81ulV8MhxOzMowqktvM89zSWyy7MRdfrOgzwYC+rOx
	 uzio7m/3IOVGnwvmP+gEHupDtskZRKXnrcEnSR9c1R255AniN3j2XrZeL1LOboFl6j
	 k/wNN+tICndH1fGeY1pg1vwqXG4gZ+v1DtAaNmpK2KkWdwc87ybm+vbbQFMYuDMQPt
	 tsyXr2DYoEFF6VN0ITTinkFZGEUZsvBU/Jkbae/NBpdEDHSIdV7tTq14d5QrvPa7dR
	 1oL7B7G1dpC8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F5F782272;
	Thu, 17 Dec 2026 22:26:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B661CF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9C48C8228C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qaruwgNNlB_g for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E919A8225A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72f; helo=mail-qk1-x72f.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eI3YMD7b
Received: from mail-qk1-x72f.google.com (mail-qk1-x72f.google.com
 [IPv6:2607:f8b0:4864:20::72f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E919A8225A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:51 +0000 (UTC)
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-94a7abed56aso127704285a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546410; x=1798151210;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z5T6CV7Afz2ByFzZtaN1k1TxgkIVtBtBm5r2WuEdleY=;
 b=eI3YMD7b0u5G5pz+ugLwaumfr/wKNYttIundcGudooauqChzwWsOVS3HnSWC2DW5Nx
 yJy/Vd1xKOa2Bt+1VVhU8ihuPhUTYih9I1Z+xfR7MWJtb/BIjl7XZZKd57cT0Sp/Nb/w
 gU2/aSY2clT9LJqHBTy/x381HL6ZAMeG6v8zFWTKmh7xhuMUPGkFeJATR5xyfyLPBYng
 ZY5gcdN0SQedTa/nNpRaA3xDLMDZOVOLID0AzJ8Lhmt+3w6gCGEDdWvCtOq9id9IzaFy
 6KdJENYCRrusQMPTpUFCP1tBXTj2/M+NCKw+qc8AJkQJ3cy5Ihu2JKHajA0mbp7paZcs
 7q1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546410; x=1798151210;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z5T6CV7Afz2ByFzZtaN1k1TxgkIVtBtBm5r2WuEdleY=;
 b=jIHuW9VGNkhYr/sMrpXgrfR3MEi+z5IJqljImuUCg2JMilZbD9a6pspoEFJJt27KrS
 0Vdf6bFI+9HZnVy+P45eo0ZCIxDsOIipp6OOr5g9KC54igF07xi1EcpF+74EEslnrkYS
 w9rkoN4tUkge1bvwGYP/Q0GtQiF8Igu8YFXIkSD2kxguhfoX6GuLBYO8gtZOKzQTJz9M
 pcJI8e3VKyd7E6Ta/QvHPR5oBrb84YCzkg+xGcazT10r8iyFEEMxkGsDBO/h8X3apTVF
 E7518D2NXiGsQ/j3kXA9Fuo1ej3SzDiS/+Wn+tdUW/gAapPPIFlboLRSn8iXOn6Df1tQ
 aymA==
X-Gm-Message-State: AB4q+uGZpINJfVZ7woXIi0l8mEFxa1VupypHWjj5d0pkJZdedFE+71Xr
 RN1Egl13MeliR998svzYCP8oUQPHWkGHc998F4a5Hxow6dcP4/VLflyqVtCNoQ==
X-Gm-Gg: AZFdTZfsJAWZPBS4+VH3BotKXutNRAcfkl3c8/qh0nHsnpFMTtJhecU+gh3iovm2F7o
 v+kpGdHoYLfyw0x4y/v3rIFE8/YIEO0uPpScyrygDxKnn4pp8I2XXVKJmc21i01gw54yAHxBwFT
 nw9fc66NOMwkuU+lORv7D0EIslKWRTRjtEvRD2BEXNY9sFrMAwfGmlAPGLyUIi2ULOfwQqNlvfK
 4dYFC/jEnzTGKHFu//Ww0FJUUErPcUJU4C58Q6PE9Ag8ZjgnXRYLS9yNKad+AORo4kvyiEPYWip
 t0cOrpEY68S0lti4Ne8GGZ9SCJ8KijrwTVcplv/j4QsXi4WY859SLesjSpeTQPes/tDXTqQwTY0
 xCYiPac0bqqwzNvm82TWNU7oO8gsgfrNfkge45oE/8HDnLQclMEyctwXE35mR9L6jUq8i7zoNW6
 AgORXfojCsNuNTljq69Fe9nQOXsFveRp8vac7Pwk05sbXhYNI8fLNUqG0IeAd/D8Czv7Jk/tltN
 4MTZPl91GCVchHRXG7yla4gNFitTZ8FtBCfO+BEjuxXEHEhk2B98+UFA9HMoYIkLq3pGj6ZsJZE
 gOnAWTVN0dlT8Kde8bABtj1imV5EGpjjx/syzElTwWbe0W3GWw+E9yv2NGlMgOGHPuAFlw==
X-Received: by 2002:a05:620a:6305:10b0:949:bd26:9334 with SMTP id
 af79cd13be357-94f129af65bmr465293685a.37.1797546410643; 
 Thu, 17 Dec 2026 14:26:50 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:50 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 18/25] mbedtls: Check the PSA key type before public key
 verification
Date: Thu, 17 Dec 2026 17:24:15 -0500
Message-Id: <20261217222424.834621-19-raymondmaoca@gmail.com>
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

Initialize PSA before parsing the DER key. Check for an RSA public
key using the PSA key type returned by MbedTLS 4 and retain the PK
verification API. Drop the dependency on the old internal header.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 include/crypto/public_key.h | 1 -
 lib/mbedtls/public_key.c    | 4 +++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/crypto/public_key.h b/include/crypto/public_key.h
index 25cfb68adce..f343ec062e3 100644
--- a/include/crypto/public_key.h
+++ b/include/crypto/public_key.h
@@ -13,7 +13,6 @@
 #ifdef __UBOOT__
 #include <linux/types.h>
 #if CONFIG_IS_ENABLED(MBEDTLS_LIB_X509)
-#include <library/common.h>
 #include <mbedtls/pk.h>
 #include <mbedtls/x509_crt.h>
 #include <mbedtls/md.h>
diff --git a/lib/mbedtls/public_key.c b/lib/mbedtls/public_key.c
index 5f73b99d4f2..4c215355e2d 100644
--- a/lib/mbedtls/public_key.c
+++ b/lib/mbedtls/public_key.c
@@ -55,6 +55,8 @@ int public_key_verify_signature(const struct public_key *pkey,
 	else	/* Unknown or unsupported hash algorithm */
 		return -EINVAL;
 	/* Initialize the mbedtls_pk_context with RSA key type */
+	if (psa_crypto_init())
+		return -EIO;
 	mbedtls_pk_init(&pk_ctx);
 
 	/* Parse the DER-encoded public key */
@@ -66,7 +68,7 @@ int public_key_verify_signature(const struct public_key *pkey,
 	}
 
 	/* Ensure that it is a RSA key */
-	if (mbedtls_pk_get_type(&pk_ctx) != MBEDTLS_PK_RSA) {
+	if (mbedtls_pk_get_key_type(&pk_ctx) != PSA_KEY_TYPE_RSA_PUBLIC_KEY) {
 		pr_err("Only RSA keys are supported\n");
 		ret = -EKEYREJECTED;
 		goto err_key;
-- 
2.25.1

