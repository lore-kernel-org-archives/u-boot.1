Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32550606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QO4r25X1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tQw9nzqE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 116AA80CC2;
	Sun, 27 Dec 2026 00:18:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pHUq2Eo5nv4M; Sun, 27 Dec 2026 00:18:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3E43280E0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330700;
	b=orczlKBQ2Z5HzgZ+R8qPK5MEJ6xjbA0eZAKfFKI1p9YRNeIKq7TxY1sdeF4fNZUpny9c
	 iB8eqo+snAVQMT4ODleWvhHQ4EN3VAsS6CnuxhvioruIWmlQcxcAGUl764FkvRoCAkD55
	 pX39ZgiryWaw269hsE4OODZmBCF2epsFh6QrArH6iDWNlIeZwhTXvLuYXR1pyQtScHLy2
	 bqhJMuws+L03WFshw6KpCVUGjyrc/9l6ZYwmNsVfN1BR9r1fqZpiWnqExdTZf0UQvyX02
	 vkvjPIEqZLgK21fbfzL3kJjR1n/kyuKFQU/8Xe029ya7n6xuLfThJhsj6Zio8iS+BMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YlAV3VauzFk/VajIVNSvQmyXO/y4fpVmilYpSb0Djtc=;
	b=C4lTZcFqrWR58cg5CVco0pcjigd/YUGJqC9Tz1//UtAXVvenjGNnbxERWEY33NbgquER
	 WCQieiawSvGfMPGkfD6GJpuvpuzVUa0fhIPgJrpZlj6f4typn0u5kNVkX5o6xZMGWo2oI
	 29qqCvLdgF4wyQZ6r+JI/4/v5XuoA0XK0slvYRf6DxVIRaLRP+OdYPrrJTPVzWftk1uh6
	 2bonY7FBG4payP/iBIF+jbh9Kk+IGotWWDEUqCSWVJvKUuQmVFuRjj88i4e7Zy2VsMzVC
	 lFbkYvCCaLxZd4Yjw5wouWq8rIu+IohxCOZsmMq6nOhS9zOkMXkchLdL3zg7y1j6Guw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330700;
	bh=YlAV3VauzFk/VajIVNSvQmyXO/y4fpVmilYpSb0Djtc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QO4r25X13UeIIJZXa63JPqNbyYxJ4O8kiVb5GIqYsvzg1bjcEKFjJHBBasSmdzY2x
	 jBA7hPM9p/G/1v14YR1m3XPil0Mn44CUwszXbE5mXNpGH8T6vLxp6u6m8tPZbM1HmP
	 4LPx2pe0rJAW7JMxfk+3hW++azJX9YFYhC1iiwrBReIzutlpFJbMxXHDJD1rxIpcJs
	 rViu3IP5mmooniwbmyMoBKpg2VhaJZ5PhgOQcUHo/afM5uAueB94qqD4Hw56HY7Ch5
	 dctttdNmVs9EanRZwcBHGcsJ013yAhNcT6OKfqdcL9PaO6Fnmkr9HYUtJf9ynHiBo5
	 m4Q7hiLUcw85Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E43280E0F;
	Sun, 27 Dec 2026 00:18:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D5CD849D
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C51D8403F6
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L4OVJJEfXL8a for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:18:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 24F8A406CD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tQw9nzqE
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 24F8A406CD
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:06 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-86649c36fa0so4019454a34.0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330686; x=1798935486;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YlAV3VauzFk/VajIVNSvQmyXO/y4fpVmilYpSb0Djtc=;
 b=tQw9nzqEtf/gmPrHqa13KvqEZgNeDYaaZt0fK8/hyg/1pEByNdIS5AyNzbeKzm/ZPA
 OnBwyVw8CkbKwzdUCB/SwdkLDDKpSeATW4ZTFmiXRqRoM4T7AcCGrKQP1SzCDLBZ8Mlk
 sRUhCg+8IuGX85AqcIbFBP7WOw4niKx8Yu5/dubsmrUl/uKSlGwSxUn0Sh/ooffQt3sk
 aPPZ24+bwn93pNVjgNtzFGSByortDGsxbclupn7+pLsUH7ujtd+/gxqQJTg4I1NGUDEO
 eK3c/8Pt8hasXazcR2yi4StwP/7WuL0BaHsHJB49tHUzZSiwcK5rt7wZlkv55QlrWrke
 Q3xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330686; x=1798935486;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YlAV3VauzFk/VajIVNSvQmyXO/y4fpVmilYpSb0Djtc=;
 b=QSD1TcMUS7LVUvZzqLOR8WIwdsul9DSMRwucqHowlRiFs47Zz9Tps8/Dq4O9vx25aw
 gtMTyw1NrvcQ/IMALzNjgIlOysHpCHcAcjqdeGbsLQk/s/Q+A4W2GjsxGzSyYAZ0qnhM
 E/j0METyYtkJuzXjbtD9RTSxAZxAjgdedqZUGieIGe1df/QUOohZZeHHAtb/wWrGBAna
 DOtO5C16OfEx1IVispi/K//9XeI0Cu5mbDOx8HbY3SxgVtfrgsw9HO0z76kSZ3ezHuJP
 n8g2OGWGbxbxpGY9LeLGQnLVgHD/KWsQmn02ZSVBqEmksqbCeZvQdOvGCllD/06k9LGA
 Ml4A==
X-Forwarded-Encrypted: i=1;
 AL+hErEs9+b0g9gZkkEoWLvQRXRXIX5AktAglQpJqnjvygP6AMIVrwovBa6W+2GG8yYBbQJwPA3siYk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF56hZoN6F3Gyj/I2s3QPl6A9lEu3MOJapYMSjczPSz/6NxPEcq
 Rxnsg0r1NJ4/zDz8vaMAiDheV5e/uFmCYHfn6yR69AnxVB/JVsDMl6mD
X-Gm-Gg: AZFdTZedQuSl1nSsPY3SOIMQbN8h+tG4m8ffZrVv4AjvDUpvpjShKnqh3lHZfdtTkT7
 LZADt3WuqcRvpsHGrcxsX6hllO6NInVd60HsVy1Q2QvPXauhpFSsgRLNiJYsHTztxQ206rljiq1
 ektnKKkzI1ls7udaK+6UL3TvyIqGa3s0Mqi+9LENoa5kE3+MxFMWt67B7QsOMtPCk+NcrE/3cCF
 /nfPlcu8njBZANMj4V4Z2q/xYaBfO8YRZl+s143hXxylTFC4P17pleT8Yny9gki09Od9UsqBPG3
 HrvfpKXhLf6KlLt3nsRN/VRVVL56v2pssZHlBnL85z/u1g207Wp6Oe0WW+ViEYe167NtcJ8Tomw
 rE54du8BGq3AFXAF0KKD7C4E4PcnrwgOrn/o0U4hgk16MdYt1zkpxtOks/jX7ByznU5KSICcH7w
 VwXXqKFriFSeiVnRjjHWjjelUVTLkO0rG4wgXLQ80GUjIZx9qnqD8ngcT0WqUUx31k1975w8Zqd
 /aGrZpVjiZlzOinxxxyD9W1KOOIX9bLokCINeuyz86eUJabGdXhvc3Idsb6Gmy0hWPT3Rx+yvxX
 eanEp/zUM6zc7yjnSuuXTSxejm40L39KtmGDJmAOv1eRIMMexbOSaHmgz0mMIb0uXVODBXSt623
 eV05smmEHFfTLdUnJD3rNw5SVwpf6Vm5QqBZNRjgcJKxkF+Rg1NLsaQRMWPWOeG7VJTCHKC1tT9
 HSOCUoWsK7u4ZWBa3sGhHh4ibVmfMfhr6mrGdLkDMRYPnj78Wj6PBibfXxz5RY3vLH8NMvP8NyF
 go=
X-Received: by 2002:a05:6830:4427:b0:864:4bad:2e7d with SMTP id
 46e09a7af769-8668404d869mr11331799a34.16.1798330685637; 
 Sat, 26 Dec 2026 16:18:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.18.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:18:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:33 -0700
Subject: [PATCH v10 14/17] lib: ecdsa: support additional curve sizes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-14-923fb363742a@gmail.com>
References: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
In-Reply-To: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Ion Agorria <ion@agorria.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 u-boot@lists.u-boot-project.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Thierry Reding <treding@nvidia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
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

Hardware verifiers can support secp224r1 in addition to the curves already
handled by the FIT code. Share the curve-size lookup between the host and
target paths, add the ecdsa224 algorithm, and retain both upstream names
for P-521: ecdsa521 and secp521r1.

Use BN_bn2binpad() to export public-key values without modifying the
BIGNUM or allocating temporary arithmetic objects. Preserve the existing
big-endian, 32-bit-cell-padded FDT encoding, including the 68-byte P-521
coordinates. RSA key properties retain their existing encoding too.
Keep fdt_add_bignum() errors in the libfdt namespace so callers can retry
when the destination FDT needs to grow.

Allocate the hash and raw signature buffers only for signing and
verification. Adding a public key with fdt_add_pubkey needs neither
buffer and supplies no checksum algorithm. Release the buffers on
error and transfer ownership of the signature to the caller on success.

Exercise all four curves and both P-521 names in the host FIT signing
test, check the exported coordinate widths and values, and verify the
signatures using the exported keys.

SPL ECDSA verification uses UCLASS_ECDSA, so make SPL_ECDSA_VERIFY
depend on SPL_DM.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/u-boot/ecdsa.h          |  22 +++++++
 include/u-boot/fdt-libcrypto.h  |   4 +-
 lib/ecdsa/Kconfig               |   2 +-
 lib/ecdsa/ecdsa-libcrypto.c     | 139 ++++++++++++++++++++++++----------------
 lib/ecdsa/ecdsa-verify.c        |  26 ++------
 lib/fdt-libcrypto.c             |  60 ++++-------------
 test/py/tests/test_fit_ecdsa.py |  40 +++++++++---
 tools/image-sig-host.c          |   7 ++
 8 files changed, 168 insertions(+), 132 deletions(-)

diff --git a/include/u-boot/ecdsa.h b/include/u-boot/ecdsa.h
index f0ac0f327e9..3d70b138026 100644
--- a/include/u-boot/ecdsa.h
+++ b/include/u-boot/ecdsa.h
@@ -8,6 +8,7 @@
 
 #include <errno.h>
 #include <image.h>
+#include <string.h>
 
 /**
  * crypto_algo API impementation for ECDSA;
@@ -64,8 +65,29 @@ int ecdsa_verify(struct image_sign_info *info,
 		 uint8_t *sig, uint sig_len);
 /** @} */
 
+#define ECDSA224_BYTES	(224 / 8)
 #define ECDSA256_BYTES	(256 / 8)
 #define ECDSA384_BYTES	(384 / 8)
 #define ECDSA521_BYTES	((521 + 7) / 8)
 
+/**
+ * ecdsa_curve_size() - Get the size in bits for a named ECDSA curve
+ *
+ * @curve_name: OpenSSL short name for the curve
+ * Return: curve size in bits, or 0 if @curve_name is not supported
+ */
+static inline unsigned int ecdsa_curve_size(const char *curve_name)
+{
+	if (!strcmp(curve_name, "secp224r1"))
+		return 224;
+	else if (!strcmp(curve_name, "prime256v1"))
+		return 256;
+	else if (!strcmp(curve_name, "secp384r1"))
+		return 384;
+	else if (!strcmp(curve_name, "secp521r1"))
+		return 521;
+
+	return 0;
+}
+
 #endif
diff --git a/include/u-boot/fdt-libcrypto.h b/include/u-boot/fdt-libcrypto.h
index b15d8a1eaf4..aa15561e225 100644
--- a/include/u-boot/fdt-libcrypto.h
+++ b/include/u-boot/fdt-libcrypto.h
@@ -19,9 +19,9 @@
  * @prop_name:	What to call the property in the FDT
  * @num:	pointer to a libcrypto big number
  * @num_bits:	How big is 'num' in bits?
- * Return: 0 if all good all working, -ve on horror
+ * Return: 0 on success, negative libfdt error on failure
  */
 int fdt_add_bignum(void *blob, int noffset, const char *prop_name,
-		   BIGNUM *num, int num_bits);
+		   const BIGNUM *num, int num_bits);
 
 #endif /* _FDT_LIBCRYPTO_H */
diff --git a/lib/ecdsa/Kconfig b/lib/ecdsa/Kconfig
index dac8bcf23dd..5be8f9eeac4 100644
--- a/lib/ecdsa/Kconfig
+++ b/lib/ecdsa/Kconfig
@@ -18,7 +18,7 @@ config ECDSA_VERIFY
 
 config SPL_ECDSA_VERIFY
 	bool "Enable ECDSA verification support in SPL"
-	depends on SPL
+	depends on SPL && SPL_DM
 	help
 	  Allow ECDSA signatures to be recognized and verified in SPL.
 
diff --git a/lib/ecdsa/ecdsa-libcrypto.c b/lib/ecdsa/ecdsa-libcrypto.c
index 26fe24b8fbc..bb4cc89a5a5 100644
--- a/lib/ecdsa/ecdsa-libcrypto.c
+++ b/lib/ecdsa/ecdsa-libcrypto.c
@@ -33,7 +33,7 @@ struct signer {
 	EVP_PKEY *evp_key;	/* Pointer to EVP_PKEY object */
 	EC_KEY *ecdsa_key;	/* Pointer to EC_KEY object */
 	void *hash;		/* Pointer to hash used for verification */
-	void *signature;	/* Pointer to output signature. Do not free()!*/
+	void *signature;	/* Pointer to raw signature buffer */
 };
 
 struct ecdsa_public_key {
@@ -78,13 +78,8 @@ static int fdt_get_key(struct ecdsa_public_key *key, const void *fdt, int node)
 	if (!key->curve_name)
 		return -ENOMSG;
 
-	if (!strcmp(key->curve_name, "prime256v1"))
-		key->size_bits = 256;
-	else if (!strcmp(key->curve_name, "secp384r1"))
-		key->size_bits = 384;
-	else if (!strcmp(key->curve_name, "secp521r1"))
-		key->size_bits = 521;
-	else
+	key->size_bits = ecdsa_curve_size(key->curve_name);
+	if (!key->size_bits)
 		return -EINVAL;
 
 	key->x = fdt_getprop(fdt, node, "ecdsa,x-point", &x_len);
@@ -148,13 +143,8 @@ static int read_key_from_fdt(struct signer *ctx, const void *fdt, int node)
 		return ret;
 	}
 
-	if (!strcmp(pubkey.curve_name, "prime256v1")) {
-		nid = NID_X9_62_prime256v1;
-	} else if (!strcmp(pubkey.curve_name, "secp384r1")) {
-		nid = NID_secp384r1;
-	} else if (!strcmp(pubkey.curve_name, "secp521r1")) {
-		nid = NID_secp521r1;
-	} else {
+	nid = OBJ_sn2nid(pubkey.curve_name);
+	if (nid == NID_undef) {
 		fprintf(stderr, "Unsupported curve name: '%s'\n", pubkey.curve_name);
 		fdt_free_key(&pubkey);
 		return -EINVAL;
@@ -211,7 +201,7 @@ static int read_key_from_fdt(struct signer *ctx, const void *fdt, int node)
 	return 0;
 }
 
-static int alloc_ctx(struct signer *ctx, const struct image_sign_info *info)
+static int init_ctx(struct signer *ctx)
 {
 	memset(ctx, 0, sizeof(*ctx));
 
@@ -220,16 +210,21 @@ static int alloc_ctx(struct signer *ctx, const struct image_sign_info *info)
 		return -1;
 	}
 
-	/* No checksum when only adding the public key, e.g. fdt_add_pubkey */
-	if (info->checksum) {
-		ctx->hash = malloc(info->checksum->checksum_len);
-		if (!ctx->hash)
-			return -ENOMEM;
-	}
+	return 0;
+}
+
+static int alloc_sig_ctx(struct signer *ctx, const struct image_sign_info *info)
+{
+	ctx->hash = malloc(info->checksum->checksum_len);
 	ctx->signature = malloc(info->crypto->key_len * 2);
 
-	if (!ctx->signature)
+	if (!ctx->hash || !ctx->signature) {
+		free(ctx->hash);
+		free(ctx->signature);
+		ctx->hash = NULL;
+		ctx->signature = NULL;
 		return -ENOMEM;
+	}
 
 	return 0;
 }
@@ -242,8 +237,8 @@ static void free_ctx(struct signer *ctx)
 	if (ctx->evp_key)
 		EVP_PKEY_free(ctx->evp_key);
 
-	if (ctx->hash)
-		free(ctx->hash);
+	free(ctx->hash);
+	free(ctx->signature);
 }
 
 /*
@@ -279,7 +274,12 @@ static ECDSA_SIG *ecdsa_sig_from_raw(void *buf, size_t order)
 	s_buf = (uintptr_t)buf + point_bytes;
 	r = BN_bin2bn(buf, point_bytes, NULL);
 	s = BN_bin2bn((void *)s_buf, point_bytes, NULL);
-	ECDSA_SIG_set0(sig, r, s);
+	if (!r || !s || !ECDSA_SIG_set0(sig, r, s)) {
+		BN_free(r);
+		BN_free(s);
+		ECDSA_SIG_free(sig);
+		return NULL;
+	}
 
 	return sig;
 }
@@ -347,10 +347,6 @@ static int load_key_from_fdt(struct signer *ctx, const struct image_sign_info *i
 	if (!fdt)
 		return -EINVAL;
 
-	ret = alloc_ctx(ctx, info);
-	if (ret)
-		return ret;
-
 	sig_node = fdt_subnode_offset(fdt, 0, FIT_SIG_NODENAME);
 	if (sig_node < 0) {
 		fprintf(stderr, "No /signature node found\n");
@@ -407,7 +403,9 @@ static int prepare_ctx(struct signer *ctx, const struct image_sign_info *info)
 	int key_len_bytes, ret;
 	char kname[1024];
 
-	memset(ctx, 0, sizeof(*ctx));
+	ret = init_ctx(ctx);
+	if (ret)
+		return ret;
 
 	if (info->fdt_blob) {
 		return load_key_from_fdt(ctx, info);
@@ -421,10 +419,6 @@ static int prepare_ctx(struct signer *ctx, const struct image_sign_info *info)
 		return -EINVAL;
 	}
 
-	ret = alloc_ctx(ctx, info);
-	if (ret)
-		return ret;
-
 	ret = read_key(ctx, kname);
 	if (ret)
 		return ret;
@@ -444,11 +438,18 @@ static int do_sign(struct signer *ctx, struct image_sign_info *info,
 {
 	const struct checksum_algo *algo = info->checksum;
 	ECDSA_SIG *sig;
+	int ret;
+
+	ret = algo->calculate(algo->name, region, region_count, ctx->hash);
+	if (ret)
+		return ret;
 
-	algo->calculate(algo->name, region, region_count, ctx->hash);
 	sig = ECDSA_do_sign(ctx->hash, algo->checksum_len, ctx->ecdsa_key);
+	if (!sig)
+		return -EIO;
 
 	ecdsa_sig_encode_raw(ctx->signature, sig, info->crypto->key_len);
+	ECDSA_SIG_free(sig);
 
 	return 0;
 }
@@ -466,9 +467,15 @@ static int ecdsa_check_signature(struct signer *ctx, struct image_sign_info *inf
 			       sig, ctx->ecdsa_key);
 	if (!okay)
 		fprintf(stderr, "WARNING: Signature is fake news!\n");
+	else if (okay < 0)
+		fprintf(stderr, "ERROR: ECDSA signature verification failed\n");
 
 	ECDSA_SIG_free(sig);
-	return !okay;
+
+	if (okay == 1)
+		return 0;
+
+	return okay < 0 ? -EIO : -EPERM;
 }
 
 static int do_verify(struct signer *ctx, struct image_sign_info *info,
@@ -476,6 +483,7 @@ static int do_verify(struct signer *ctx, struct image_sign_info *info,
 		     uint8_t *raw_sig, uint sig_len)
 {
 	const struct checksum_algo *algo = info->checksum;
+	int ret;
 
 	if (sig_len != info->crypto->key_len * 2) {
 		fprintf(stderr, "Signature has wrong length\n");
@@ -483,7 +491,9 @@ static int do_verify(struct signer *ctx, struct image_sign_info *info,
 	}
 
 	memcpy(ctx->signature, raw_sig, sig_len);
-	algo->calculate(algo->name, region, region_count, ctx->hash);
+	ret = algo->calculate(algo->name, region, region_count, ctx->hash);
+	if (ret)
+		return ret;
 
 	return ecdsa_check_signature(ctx, info);
 }
@@ -496,11 +506,16 @@ int ecdsa_sign(struct image_sign_info *info, const struct image_region region[],
 
 	ret = prepare_ctx(&ctx, info);
 	if (ret >= 0) {
-		do_sign(&ctx, info, region, region_count);
-		*sigp = ctx.signature;
-		*sig_len = info->crypto->key_len * 2;
-
-		ret = ecdsa_check_signature(&ctx, info);
+		ret = alloc_sig_ctx(&ctx, info);
+		if (!ret)
+			ret = do_sign(&ctx, info, region, region_count);
+		if (!ret)
+			ret = ecdsa_check_signature(&ctx, info);
+		if (!ret) {
+			*sigp = ctx.signature;
+			*sig_len = info->crypto->key_len * 2;
+			ctx.signature = NULL;
+		}
 	}
 
 	free_ctx(&ctx);
@@ -515,8 +530,12 @@ int ecdsa_verify(struct image_sign_info *info,
 	int ret;
 
 	ret = prepare_ctx(&ctx, info);
-	if (ret >= 0)
-		ret = do_verify(&ctx, info, region, region_count, sig, sig_len);
+	if (ret >= 0) {
+		ret = alloc_sig_ctx(&ctx, info);
+		if (!ret)
+			ret = do_verify(&ctx, info, region, region_count,
+					sig, sig_len);
+	}
 
 	free_ctx(&ctx);
 	return ret;
@@ -582,42 +601,54 @@ static int do_add(struct signer *ctx, void *fdt, const char *key_node_name,
 	group = EC_KEY_get0_group(ctx->ecdsa_key);
 	key_bits = EC_GROUP_order_bits(group);
 	curve_name = OBJ_nid2sn(EC_GROUP_get_curve_name(group));
-	/* Let 'x' and 'y' memory leak by not BN_free()'ing them. */
 	x = BN_new();
 	y = BN_new();
+	if (!x || !y) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
 	point = EC_KEY_get0_public_key(ctx->ecdsa_key);
-	EC_POINT_get_affine_coordinates(group, point, x, y, NULL);
+	if (!EC_POINT_get_affine_coordinates(group, point, x, y, NULL)) {
+		ret = -EINVAL;
+		goto out;
+	}
 
 	ret = fdt_setprop_string(fdt, key_node, FIT_KEY_HINT,
 				 info->keyname);
 	if (ret < 0)
-		return ret;
+		goto out;
 
 	ret = fdt_setprop_string(fdt, key_node, "ecdsa,curve", curve_name);
 	if (ret < 0)
-		return ret;
+		goto out;
 
 	ret = fdt_add_bignum(fdt, key_node, "ecdsa,x-point", x, key_bits);
 	if (ret < 0)
-		return ret;
+		goto out;
 
 	ret = fdt_add_bignum(fdt, key_node, "ecdsa,y-point", y, key_bits);
 	if (ret < 0)
-		return ret;
+		goto out;
 
 	ret = fdt_setprop_string(fdt, key_node, FIT_ALGO_PROP,
 				 info->name);
 	if (ret < 0)
-		return ret;
+		goto out;
 
 	if (info->require_keys) {
 		ret = fdt_setprop_string(fdt, key_node, FIT_KEY_REQUIRED,
 					 info->require_keys);
 		if (ret < 0)
-			return ret;
+			goto out;
 	}
 
-	return key_node;
+	ret = key_node;
+
+out:
+	BN_free(x);
+	BN_free(y);
+	return ret;
 }
 
 int ecdsa_add_verify_data(struct image_sign_info *info, void *fdt)
diff --git a/lib/ecdsa/ecdsa-verify.c b/lib/ecdsa/ecdsa-verify.c
index 341486de2d3..26e8590cd4a 100644
--- a/lib/ecdsa/ecdsa-verify.c
+++ b/lib/ecdsa/ecdsa-verify.c
@@ -13,24 +13,6 @@
 #include <malloc.h>
 #include <u-boot/ecdsa.h>
 
-/*
- * Derive size of an ECDSA key from the curve name
- *
- * While it's possible to extract the key size by using string manipulation,
- * use a list of known curves for the time being.
- */
-static int ecdsa_key_size(const char *curve_name)
-{
-	if (!strcmp(curve_name, "prime256v1"))
-		return 256;
-	else if (!strcmp(curve_name, "secp384r1"))
-		return 384;
-	else if (!strcmp(curve_name, "secp521r1"))
-		return 521;
-
-	return 0;
-}
-
 /*
  * This function fills keys with valid pointers (x and y) so
  * the caller must then free those pointers with fdt_free_key().
@@ -49,7 +31,7 @@ static int fdt_get_key(struct ecdsa_public_key *key, const void *fdt, int node)
 		return -ENOMSG;
 	}
 
-	key->size_bits = ecdsa_key_size(key->curve_name);
+	key->size_bits = ecdsa_curve_size(key->curve_name);
 	if (key->size_bits == 0) {
 		debug("Unknown ECDSA curve '%s'", key->curve_name);
 		return -EINVAL;
@@ -174,6 +156,12 @@ int ecdsa_verify(struct image_sign_info *info,
 	return ecdsa_verify_hash(dev, info, hash, sig, sig_len);
 }
 
+U_BOOT_CRYPTO_ALGO(ecdsa224) = {
+	.name = "ecdsa224",
+	.key_len = ECDSA224_BYTES,
+	.verify = ecdsa_verify,
+};
+
 U_BOOT_CRYPTO_ALGO(ecdsa256) = {
 	.name = "ecdsa256",
 	.key_len = ECDSA256_BYTES,
diff --git a/lib/fdt-libcrypto.c b/lib/fdt-libcrypto.c
index 090246b44e9..bd9d0907a0e 100644
--- a/lib/fdt-libcrypto.c
+++ b/lib/fdt-libcrypto.c
@@ -5,68 +5,34 @@
  */
 
 #include <libfdt.h>
+#include <stdio.h>
+#include <stdlib.h>
 #include <u-boot/fdt-libcrypto.h>
 
 int fdt_add_bignum(void *blob, int noffset, const char *prop_name,
-		   BIGNUM *num, int num_bits)
+		   const BIGNUM *num, int num_bits)
 {
-	int nwords = (num_bits + 31) / 32;
-	int size;
-	uint32_t *buf, *ptr;
-	BIGNUM *tmp, *big2, *big32, *big2_32;
-	BN_CTX *ctx;
+	int size = ((num_bits + 31) / 32) * sizeof(uint32_t);
+	unsigned char *buf;
 	int ret;
 
-	tmp = BN_new();
-	big2 = BN_new();
-	big32 = BN_new();
-	big2_32 = BN_new();
+	if (size <= 0)
+		return -FDT_ERR_BADVALUE;
 
-	/*
-	 * Note: This code assumes that all of the above succeed, or all fail.
-	 * In practice memory allocations generally do not fail (unless the
-	 * process is killed), so it does not seem worth handling each of these
-	 * as a separate case. Technicaly this could leak memory on failure,
-	 * but a) it won't happen in practice, and b) it doesn't matter as we
-	 * will immediately exit with a failure code.
-	 */
-	if (!tmp || !big2 || !big32 || !big2_32) {
-		fprintf(stderr, "Out of memory (bignum)\n");
-		return -ENOMEM;
-	}
-	ctx = BN_CTX_new();
-	if (!ctx) {
-		fprintf(stderr, "Out of memory (bignum context)\n");
-		return -ENOMEM;
-	}
-	BN_set_word(big2, 2L);
-	BN_set_word(big32, 32L);
-	BN_exp(big2_32, big2, big32, ctx); /* B = 2^32 */
-
-	size = nwords * sizeof(uint32_t);
 	buf = malloc(size);
 	if (!buf) {
 		fprintf(stderr, "Out of memory (%d bytes)\n", size);
-		return -ENOMEM;
+		return -FDT_ERR_NOSPACE;
 	}
 
-	/* Write out modulus as big endian array of integers */
-	for (ptr = buf + nwords - 1; ptr >= buf; ptr--) {
-		BN_mod(tmp, num, big2_32, ctx); /* n = N mod B */
-		*ptr = cpu_to_fdt32(BN_get_word(tmp));
-		BN_rshift(num, num, 32); /*  N = N/B */
+	if (BN_bn2binpad(num, buf, size) != size) {
+		free(buf);
+		return -FDT_ERR_BADVALUE;
 	}
 
-	/*
-	 * We try signing with successively increasing size values, so this
-	 * might fail several times
-	 */
+	/* Callers may retry with a larger FDT if the property does not fit. */
 	ret = fdt_setprop(blob, noffset, prop_name, buf, size);
 	free(buf);
-	BN_free(tmp);
-	BN_free(big2);
-	BN_free(big32);
-	BN_free(big2_32);
 
-	return ret ? -FDT_ERR_NOSPACE : 0;
+	return ret;
 }
diff --git a/test/py/tests/test_fit_ecdsa.py b/test/py/tests/test_fit_ecdsa.py
index e59390374af..d1180d5ecfd 100644
--- a/test/py/tests/test_fit_ecdsa.py
+++ b/test/py/tests/test_fit_ecdsa.py
@@ -11,6 +11,7 @@ This test doesn't run the sandbox. It only checks the host tool 'mkimage'
 """
 
 import os
+import shutil
 import pytest
 import utils
 from Cryptodome.Hash import SHA256
@@ -50,12 +51,13 @@ class SignableFitImage(object):
 
         return self.signable_nodes
 
-    def change_signature_algo_to_ecdsa(self):
+    def change_signature_algo_to_ecdsa(self, algo):
         for image in self.signable_nodes:
-            self.__fdt_set(f'{image}/signature', algo='sha256,ecdsa256')
+            self.__fdt_set(f'{image}/signature', algo=f'sha256,{algo}')
 
-    def sign(self, mkimage, key_file):
-        utils.run_and_log(self.ubman, [mkimage, '-F', self.fit, f'-G{key_file}'])
+    def sign(self, mkimage, key_file, key_dest):
+        utils.run_and_log(self.ubman, [mkimage, '-F', self.fit, f'-G{key_file}',
+                                      '-K', key_dest, '-r'])
 
     def check_signatures(self, key):
         for image in self.signable_nodes:
@@ -71,10 +73,17 @@ class SignableFitImage(object):
 @pytest.mark.requiredtool('dtc')
 @pytest.mark.requiredtool('fdtget')
 @pytest.mark.requiredtool('fdtput')
-def test_fit_ecdsa(ubman):
+@pytest.mark.parametrize('curve, algo', (
+    ('secp224r1', 'ecdsa224'),
+    ('prime256v1', 'ecdsa256'),
+    ('secp384r1', 'ecdsa384'),
+    ('secp521r1', 'ecdsa521'),
+    ('secp521r1', 'secp521r1'),
+))
+def test_fit_ecdsa(ubman, curve, algo):
     """ Test that signatures generated by mkimage are legible. """
     def generate_ecdsa_key():
-        return ECC.generate(curve='prime256v1')
+        return ECC.generate(curve=curve)
 
     def assemble_fit_image(dest_fit, its, destdir):
         dtc_args = f'-I dts -O dtb -i {destdir}'
@@ -86,11 +95,13 @@ def test_fit_ecdsa(ubman):
 
     mkimage = ubman.config.build_dir + '/tools/mkimage'
     datadir = ubman.config.source_dir + '/test/py/tests/vboot/'
-    tempdir = os.path.join(ubman.config.result_dir, 'ecdsa')
+    tempdir = os.path.join(ubman.config.result_dir, f'ecdsa-{algo}')
     os.makedirs(tempdir, exist_ok=True)
     key_file = f'{tempdir}/ecdsa-test-key.pem'
     fit_file = f'{tempdir}/test.fit'
     dtc('sandbox-kernel.dts')
+    key_dest = f'{tempdir}/key.dtb'
+    shutil.copyfile(f'{tempdir}/sandbox-kernel.dtb', key_dest)
 
     key = generate_ecdsa_key()
 
@@ -109,6 +120,17 @@ def test_fit_ecdsa(ubman):
     if len(nodes) == 0:
         raise ValueError('FIT image has no "/image" nodes with "signature"')
 
-    fit.change_signature_algo_to_ecdsa()
-    fit.sign(mkimage, key_file)
+    fit.change_signature_algo_to_ecdsa(algo)
+    fit.sign(mkimage, key_file, key_dest)
     fit.check_signatures(key)
+
+    # FDT coordinates retain the u32-padded encoding, including for P-521.
+    for name, value in (('x', key.pointQ.x), ('y', key.pointQ.y)):
+        output = utils.run_and_log(ubman, ['fdtget', '-tbi', key_dest,
+                                          '/signature/dev', f'ecdsa,{name}-point'])
+        coordinate = bytes(int(byte) for byte in output.split())
+        assert len(coordinate) == ((key.pointQ.size_in_bits() + 31) // 32) * 4
+        assert int.from_bytes(coordinate, 'big') == int(value)
+
+    fit_check_sign = ubman.config.build_dir + '/tools/fit_check_sign'
+    utils.run_and_log(ubman, [fit_check_sign, '-f', fit_file, '-k', key_dest])
diff --git a/tools/image-sig-host.c b/tools/image-sig-host.c
index 7145637a8b8..f6797147342 100644
--- a/tools/image-sig-host.c
+++ b/tools/image-sig-host.c
@@ -61,6 +61,13 @@ struct crypto_algo crypto_algos[] = {
 		.add_verify_data = rsa_add_verify_data,
 		.verify = rsa_verify,
 	},
+	{
+		.name = "ecdsa224",
+		.key_len = ECDSA224_BYTES,
+		.sign = ecdsa_sign,
+		.add_verify_data = ecdsa_add_verify_data,
+		.verify = ecdsa_verify,
+	},
 	{
 		.name = "ecdsa256",
 		.key_len = ECDSA256_BYTES,

-- 
2.53.0

