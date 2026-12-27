Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86B8606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oH7Lvk2r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ab8PSkUa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A384980CC2;
	Sun, 27 Dec 2026 00:17:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fRigjXwA7s3n; Sun, 27 Dec 2026 00:17:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C3E5380C8A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330678;
	b=paYZ/lPm4BHBmEyPuEIUmfI/oJnAdq5DPojJp6ZCAoIHLLUW9/0hgSN9JgnrpfsKOBZz
	 2uwOSQaltako5Bs6rSPTsViQeafZmEEaWn5J2gH5xW28szJ6uTU2zee5LqDFvnI7YiBhM
	 GS/qbVYEMQgG0ZbGbfDE1aTZeEF2r2oLHELICoolZahLzbYizY9EANKdaN1G8SE7mg/sn
	 99UKLlosxSF/j+t9ijL1r5TMXQsyZXJiZGtCYxxd9alBWPDFigAHCiKufzlDjliOGrLs6
	 F/o1sEjXOawY6MuyPkJTE1ojY72o8TrbXXvx84q1VEbY+HvKSMYxyX1v6nNMi4hOj3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330678;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CZRCakPdWsfJT/D+VjF8UX+DvMjAZNTVRjS/RKr1CK0=;
	b=dfy+LoIXeFFkhqrVKbcX03hxWCpIzljXZUe1NtIAfLnIkBZ5vvNxgaiOmjXsJY3IZzwe
	 pKgGrj3cOJSYhjp8LkjVowjp7f3vN9SqUeroXMc1O+wTVfaEM44cOLQfLf2iKt7bt1uhK
	 Vc2KWmREsV/ZbqV1E6sHzaAmbHlCW/F4PWm21wXdkyi6b/+Zrn8/hbuG9VTt7IBxSARoC
	 7sSTOyrPi5zgFgahvydCaEpb7rfo0/XTGWhfY2ARZmB2j/uV5UZyefhrWYcf7EaEP0g3o
	 wgH+RCG+CngznsBjxIhznL8v8xR7M3U7RoPVT3n1MlSEoURkd/GEU5OZmXq8vPTbjtA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ab8PSkUa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330677;
	bh=CZRCakPdWsfJT/D+VjF8UX+DvMjAZNTVRjS/RKr1CK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oH7Lvk2r84ZvaPTtdF4OuaFHLAx4QYoyuyDqv/X4crA6/8t09Spq9M/zO4qxGlxJ8
	 M1Yad2BtPVt36qYruJgTO2STvZQwdoVvCyY8XqPNB1Uu04ThhQBhvHO+WOsCvFLKRb
	 LTjGg0E5RZudCvSZUKR8SHaBpQPIKe9s8AOFWqbJ76ubTs/eo23ydp1wm+DCT4AdsS
	 RhTkn+1RNsI8nkpqpW8AGwXQT4N94rGJZFgSYqyAGmqyv1JATREtbb66e2wfpVvRNU
	 f70VUCyTDVTqMlPVbiMDvNevi2sLzz8A9LLuJxB9ILbuxhWB6eFpxrc/1j3ZxbLrZt
	 7qpuo9EHLo/nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3E5380C8A;
	Sun, 27 Dec 2026 00:17:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EAEBC43
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DD34F80C41
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZYdv8S8mUVNW for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:17:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5551680BCC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ab8PSkUa
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5551680BCC
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:50 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-865d82bfaecso2727178a34.1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330670; x=1798935470;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CZRCakPdWsfJT/D+VjF8UX+DvMjAZNTVRjS/RKr1CK0=;
 b=ab8PSkUaSviKgS5hvwM9MMdB+uLZ1XEyPtDqjq5YYju0LR5xY7uj7r/eBujsPA3brU
 O0ofQooQ4jdwKLgZWbWpwNgwfS7q1ELIRskvDSK7qPj6XnbWPL0vVtCxs9EbVA6Pyj1y
 h4yVbhM3UNejClVHxz3ZbbiWoU25Z56QFVgIXpcYFahw8/xyPteFBSIBGw7Cyrn7+QZD
 cXQ321E9ZTx/l5SsCg58cv2c0s9lX5eS3Umqh8M7Lt8vxevvFUXkdCdA8bTIyjNZ3CCW
 G3TLdTeOK5gSqj05l31E+r7l/2RznrPORIY7YE8rwu1GL9MhM5WdId7DY91iQ22m/w3p
 jyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330670; x=1798935470;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CZRCakPdWsfJT/D+VjF8UX+DvMjAZNTVRjS/RKr1CK0=;
 b=suPzP2xWYFWWUA26EYLKa34wuUsutgm8G3+EsDYfgmKFRYyDn6wREZkuON/G89euy7
 78yhOlJ368WSt/A95x5zzcIC9imQW5sfvs8oHVl03y3r2a+Dd71DcBdMEHDC/Tw01RFF
 RP4yUYvTiSh8kqz6m8tU7UvzYoOP9qStVMWvjsav2AtiktR5BdtHNHliEUsXdWrGx4+Q
 qwsw/gueYVOI23x8aMW/QCfYC2ra3lpLUrXTHwVwlj1IV9SjnT4W2xA6o6OV6Vh3MngK
 kRJQpZDtLbH6gc+uyn6Zyqosd0jregt+JFSwsUdLGR/zAzdQWGIO1YM3WKyRhrSOpNN/
 /MSw==
X-Forwarded-Encrypted: i=1;
 AL+hErE92JiQrBzrVG0eoP0mcwwBMPIcutbt6bLNKj49PVTAEHl36RR74x9aHr3lEfVpnVpIBF3/tq0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHumnr8Hhcvcxp8uv0auVfsZ47ql+myGhnNlf2Hym4HJ7UBWI/T
 b/JQiI9qUS57y/4x/529pLWGW+C/7f1leGQ7+OYFYe8zIVNjhbJv48DE
X-Gm-Gg: AZFdTZfOSKArAi3Kj/rW1DBBQXe2qaFx3yNPilxkeuyUB9w2m8ufUk6RjtvxYY9zJNo
 MsIEZDwnApYkPtqlDw39SUQiX6D8oWs336Zi4S+3BWeyObywVqSl69foRLTNJIbTkRLJMntz1GP
 b/o6mRWL+qI7Icr96XGIGDy2E/hfMbuSgflD3sUu3ft8/QLlFE8fRqURHzIFpGS7EgzhYwWZExn
 Y2+ePGziMcUIa0RGZEDfGwB4i67LDcpbNubezYq42eY+fEz8V8VNUcl4HhGVs3OLaabT8eacB7T
 UyrVfDR5oDQurg9Z6FsUg4OeLYl0yNMhS1tt9APJLKMb6Eo10Zccg9i41Ng7FM+FeVrcZkazlyR
 46hbGCyuCveB5q3+pECqAYqDTYtSQROmLhCgdyHZbbTJ/jGnxY17zlzhJqfroBosq5JpyMGbO5J
 7a9xjXjsZF10onF7dbRiI/DFPr05hWVj5ltAoMSsBZJ+UPRUYoOMRpnCxXDsGIFZKn1G8iSRRvk
 m/yRK2eONcTbPwG0no49Vbs5Oiz4dW6VLYQX9z5K5vqrX22oKKz/Ja44yCHwD8vUXqWa3si+D2Q
 jflvpnX3VEumxXC0FbxWoFl5ujX6CxyBIt7whrtaHf8Hgw3BjSu7LIJPHdNBO2Y5qkf8J2Y0ebT
 QweK1lWOIsXzEKtY9tdtaMt0YD8EKpPXVCUF/FllIvXPDekEiACoiyQ8Bfw2NyDvNxt8hKLxpvx
 FcLw7/+uJ99u2LUVavRNea9PfVDgYLRzNBveEsFLUGHMEFOL1YKaISrxyrnU4LmHUI7Ljfr0AzZ
 t8=
X-Received: by 2002:a05:6830:2683:b0:866:5662:43d5 with SMTP id
 46e09a7af769-8668403ba98mr14017836a34.20.1798330669990; 
 Sat, 26 Dec 2026 16:17:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:17:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:22 -0700
Subject: [PATCH v10 03/17] crypto: hash: allow DM hash in SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-3-923fb363742a@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hash uclass is currently keyed only by CONFIG_DM_HASH, so SPL cannot
enable UCLASS_HASH independently. Any SPL code using hash_digest*() has to
rely on U-Boot proper also enabling DM_HASH, and the FIT hash path selects
the driver-model implementation with a non-phase-aware preprocessor check.

Add SPL_DM_HASH, build the hash uclass and software provider from their
phase-specific options, and use CONFIG_IS_ENABLED(DM_HASH) when selecting
the FIT hash implementation. Keep U-Boot proper's software provider out of
hardware-only SPL builds, where its algorithms may be unavailable. This
lets SPL FIT verification use a UCLASS_HASH provider without requiring the
U-Boot proper hash uclass.

No in-tree configuration enables both DM_HASH and SPL_CRYPTO, so the
Makefile object key switch does not remove hash-uclass.o from an existing
SPL build.

Reviewed-by: Simon Glass <sjg@chromium.org>
Reviewed-by: Tom Rini <trini@konsulko.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 boot/image-fit.c             | 50 +++++++++++++++++++++++---------------------
 drivers/crypto/hash/Kconfig  | 12 +++++++++++
 drivers/crypto/hash/Makefile |  4 ++--
 3 files changed, 40 insertions(+), 26 deletions(-)

diff --git a/boot/image-fit.c b/boot/image-fit.c
index 972d6fbdfe6..160d77dddb2 100644
--- a/boot/image-fit.c
+++ b/boot/image-fit.c
@@ -33,10 +33,8 @@ extern void *aligned_alloc(size_t alignment, size_t size);
 #include <malloc.h>
 #include <memalign.h>
 #include <asm/global_data.h>
-#ifdef CONFIG_DM_HASH
 #include <dm.h>
 #include <u-boot/hash.h>
-#endif
 #define aligned_alloc(a, s)	memalign((a), (s))
 
 DECLARE_GLOBAL_DATA_PTR;
@@ -1362,43 +1360,47 @@ int fit_set_timestamp(void *fit, int noffset, time_t timestamp)
 int calculate_hash(const void *data, int data_len, const char *name,
 			uint8_t *value, int *value_len)
 {
-#if !defined(USE_HOSTCC) && defined(CONFIG_DM_HASH)
+	struct hash_algo *algo;
+	int ret;
+
+#ifndef USE_HOSTCC
 	int rc;
 	enum HASH_ALGO hash_algo;
 	struct udevice *dev;
 
-	rc = uclass_get_device(UCLASS_HASH, 0, &dev);
-	if (rc) {
-		debug("failed to get hash device, rc=%d\n", rc);
-		return -1;
-	}
+	if (CONFIG_IS_ENABLED(DM_HASH)) {
+		rc = uclass_get_device(UCLASS_HASH, 0, &dev);
+		if (rc) {
+			debug("failed to get hash device, rc=%d\n", rc);
+			return -1;
+		}
 
-	hash_algo = hash_algo_lookup_by_name(name);
-	if (hash_algo == HASH_ALGO_INVALID) {
-		debug("Unsupported hash algorithm\n");
-		return -1;
-	};
+		hash_algo = hash_algo_lookup_by_name(name);
+		if (hash_algo == HASH_ALGO_INVALID) {
+			debug("Unsupported hash algorithm\n");
+			return -1;
+		}
 
-	rc = hash_digest_wd(dev, hash_algo, data, data_len, value, CHUNKSZ);
-	if (rc) {
-		debug("failed to get hash value, rc=%d\n", rc);
-		return -1;
-	}
+		rc = hash_digest_wd(dev, hash_algo, data, data_len, value,
+				    CHUNKSZ);
+		if (rc) {
+			debug("failed to get hash value, rc=%d\n", rc);
+			return -1;
+		}
 
-	*value_len = hash_algo_digest_size(hash_algo);
-#else
-	struct hash_algo *algo;
-	int ret;
+		*value_len = hash_algo_digest_size(hash_algo);
+		return 0;
+	}
+#endif
 
 	ret = hash_lookup_algo(name, &algo);
 	if (ret < 0) {
-		debug("Unsupported hash alogrithm\n");
+		debug("Unsupported hash algorithm\n");
 		return -1;
 	}
 
 	algo->hash_func_ws(data, data_len, value, algo->chunk_size);
 	*value_len = algo->digest_size;
-#endif
 
 	return 0;
 }
diff --git a/drivers/crypto/hash/Kconfig b/drivers/crypto/hash/Kconfig
index 72b955ac791..597dea15186 100644
--- a/drivers/crypto/hash/Kconfig
+++ b/drivers/crypto/hash/Kconfig
@@ -4,6 +4,18 @@ config DM_HASH
 	help
 	  If you want to use driver model for Hash, say Y.
 
+config SPL_DM_HASH
+	bool "Enable Driver Model for Hash in SPL"
+	depends on SPL_DM
+	select SPL_CRYPTO
+	help
+	  Enable the hash uclass in SPL so SPL code can bind and use
+	  UCLASS_HASH providers through the driver model. This is useful for
+	  FIT verification paths that want to calculate image hashes through a
+	  hardware hash accelerator before U-Boot proper is loaded.
+	  HASH_SOFTWARE provides a device only in U-Boot proper. Enable a
+	  hardware hash provider for SPL when selecting this option.
+
 config HASH_SOFTWARE
 	bool "Enable driver for Hash in software"
 	depends on DM_HASH
diff --git a/drivers/crypto/hash/Makefile b/drivers/crypto/hash/Makefile
index 33d88161ed4..46015204ca1 100644
--- a/drivers/crypto/hash/Makefile
+++ b/drivers/crypto/hash/Makefile
@@ -2,5 +2,5 @@
 #
 # Copyright (c) 2021 ASPEED Technology Inc.
 
-obj-$(CONFIG_DM_HASH) += hash-uclass.o
-obj-$(CONFIG_HASH_SOFTWARE) += hash_sw.o
+obj-$(CONFIG_$(PHASE_)DM_HASH) += hash-uclass.o
+obj-$(CONFIG_$(PHASE_)HASH_SOFTWARE) += hash_sw.o

-- 
2.53.0

