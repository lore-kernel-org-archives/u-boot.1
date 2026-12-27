Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C70606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OpY0h9q6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qisoUBq7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 403AB403B1;
	Sun, 27 Dec 2026 00:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7wPMuNbSesji; Sun, 27 Dec 2026 00:18:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8CB15406C1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330686;
	b=MRDm4zQ1zkyhUKvWmzKDs93QlnxM49RYZx0mQX6RiCFoWyWDHMJlzRnXKQFZcdrCzz/q
	 aXDnwk2SErZxf28KTFDr9RjjdJSJqmQAQH5TwaDIjGr6rwbIP4JOkkK6TEr77cWJIFw0c
	 VgztvYKCsT0vO/gKJeno7vZw3hlj0SxJRVzuXmBqb7Njwb0nDOiUne8Gfm26FFfGZGw46
	 l2pSOB8RdOK0E7jZYQ5kFvOIJuTzJQW05ywC+Lw4fzsIJ1TeSek4ADgKOp5123j8QeiwN
	 1VZG6aulIygtw1pO4sw37JFeMIosjTCPTOUWgKVO843rfoIUBnNNW9zveb4JOFE5RrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330686;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=iEEZEr0R+FGSCrh/IEild8mp+q7B55/JWS53N2lQDkA=;
	b=Y+DM9wPOh9ws33KNMa6ZAcpfQXhuAZUvy69T8bvSODzgAMyjOpfO9gtt61aCAnWJqS+p
	 nFOl5BMpw2/YfoFHr0EGP8be4s5SY7jWfNxfrjLS+7mpMd+r3n+PQRZyDw5xt/TmhPziL
	 yovWJhP1yvuimGxix1QsBxbmXkHXVx0QZ9abpAzgaYltnhaUhF/ub3Pdm24XKsjlQ2+Xu
	 i5QtXINXBAdI3GOA6gKL6B0oq7Uhdyp3v1WxpGxChlSnXUJ5J6ZYVw3u4HMId7jdPER5Q
	 CqPPdgnB3Qj42THSubXSaaYCDFjyM4J5dlNUVPqVot/zsd3s5A0QIk5J5Mg9pppvYNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qisoUBq7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330686;
	bh=iEEZEr0R+FGSCrh/IEild8mp+q7B55/JWS53N2lQDkA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OpY0h9q6TLruEKRAjFZ7ndpk9Xi5qathySrx47yrQENbSvSTQGai4mbYgDPayf0Sy
	 aQxCGtdzOZ5NKF4sRn+bk+IFMzge6gogqaKP/9RKgsJteJ/sPJUT4nQ1oknKAUDgxc
	 KSRhJEttiBHsgb3Cgpoe93sYiRjPwmSsbnAWtTkqGirEMZj8aY3UJFSyfM1aoGkZAI
	 wc3SxP+kHv+c3Cb15HAafImxxnmU9qrZtMlLTGVvKwCuG/51y/pmY41zTXydbudVV+
	 2rfDK6Kn1r/z/gmaWtWfnA07KBJl40RVkBnixI33qOC40S60SWJFIQZVBD7y/sK7Ht
	 A0KjhG74/VCfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CB15406C1;
	Sun, 27 Dec 2026 00:18:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C83D6266
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C3C92405B3
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ia8xvIGOrbvu for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:17:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3350C405EF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qisoUBq7
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3350C405EF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:56 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8664d69383eso3137560a34.3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330676; x=1798935476;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iEEZEr0R+FGSCrh/IEild8mp+q7B55/JWS53N2lQDkA=;
 b=qisoUBq7huMMWEAmf1Tvs+Jz+UDtXBEnem915t67mMKeocL+40T4dAeS8BcvxDNKzA
 dAAaIlKyeg1o4RYYU7D3ODwfN0W13ksj+d01mcrGFuG+4oB9G+cAzvZ4wN1EVVyvMJ1Z
 6IwkRCOs4m90QlFYOlcgbzyOi2xfgYDmDckOqz4oiB9acJpZM9rokUQp79BtrjDqc6NF
 Lax14B65pJcZzaSThdiaXa0Jy/8ErrjG/NVP4BdXQNuMrFw0tT08a1Qmzr4RYgHgwnPg
 5Zra/jg0rBUl/V59/6WW9k16acfm8PQP1Jz1oqTZoUbaxXME9DhHy5DewFUfFXItRCqP
 WE0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330676; x=1798935476;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iEEZEr0R+FGSCrh/IEild8mp+q7B55/JWS53N2lQDkA=;
 b=zi6GrOeL9rJFlo5cJYk6bO1jP3Sd2hP85141pSk+3AfP/RqcXia/vtl8WX/1Tuinrm
 vHQIutEswPD1yBZRstMFdLBmYkOnsIHCy8HwCoKweUEKEkqJPBshRZUclpmBNqDL0MiG
 hUauKN8EYzUePrromw0ocGFsVrarzqfUckfVk14Ghc8DweO0Go6W7eKOzSk34saGPIBl
 vXh4YiYu0Izx+060BYE0/PZQvtEbdut0tX0cpnQ94GbKzJJPrORnswkv4+6S0LRVWy0Z
 16Yphc2JziFM7f3//6UBr/L2pcT6Fxf7131xOv8xRYRFdCeETmv8iJhxLpbGE7lnA1Jv
 OyvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFGB0S+iCcCW8OP757i5I+iZQK6hU3kuf9ZbUmNv8rSRYrEVJjLWS4FVGHbxSkaBX4nLJwM640=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHAQEGs9w/r/c3CaHfDbEmC5BcZgR9fXuf8T2n05c7CsT2ZUP9u
 CTX4SdMB8ftPcGfhKTJqh7CyJarJpb+HfW0H/VXjiEqlnjFs04XV9dkS
X-Gm-Gg: AZFdTZf+5fu7qDrZ6Uby6rpRLnfpRX7fzAeFWVK6fLyxAFHcXtDJ4e8yqjf2+ywM3FI
 L7eZRlTNIpzS3ZKK2/rc6LgVT2/jzGPsexcqwMhQ0hWZr9NZoUD/RurSQo+KAuCHUv4Xk3JqcsI
 lNyU2P2nOsPCZuY8C0msR5/V/xK52Gujo7Sf/Gvnjle9R5S80aw5iMqpETXg/EBanTLd5RlTcXw
 r89mUj70UDhPr9MmQ0iN5eFrxogPm5G6q0ll6ZjlFILacR1E+Gp11RP4Qxo0cw3gVUWmAQOSaS/
 bbWqsK1UM/Cda1tClZt0ftk3n3JSrO3HxtPIMQsi4h9QrJ4PKdeBMPuyhEv59jLxT2ywTXquiMO
 lblsJ0S3UW5XoFc3vi+p17O8pwPfCPAvKXtM1vbiF8OuOVLFdxrK8GS7CJKM73rXHqoDWu2Ad5Y
 buTqPer/8KUAem+5P1we9iFVXrpvLHLPB6tnPgX6/ImOelcR4kQGXf89sthSv6NJBml9A4Wg5Uy
 jIfkKTSR1+7j4FyOpTPZu7ERBYZ1ovcmb0bCvEAXLuDn9QK+5vLX/HSX/ZGoN6jDKopZti9IayU
 KgSHF7PKxKGAvKNClbZRSDf2j2fJyqZSp6GiF7pJ9VCryQiwwsNMYi1x0GL2Q1/SXkUWglhjoqr
 PoJI+eLZykAZ6PTxjeU7scT6VmPxOtIN3/M5NBD2OAhCBzy1FPcAK5AYuEOhnyva1hZKCofnfRA
 pl640fB76+p/i+9Suj6HgM9GdwB7lu5mIwXVFC9ECzow6rtG0MFLz/C0IpvxwvjQSTNGcKbn1hE
 04jAES4nOp/WbraggupILjx
X-Received: by 2002:a05:6830:3146:b0:864:49db:888d with SMTP id
 46e09a7af769-86683ee2a37mr13232482a34.4.1798330675819; 
 Sat, 26 Dec 2026 16:17:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:17:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:26 -0700
Subject: [PATCH v10 07/17] crypto: hash: support hardware-only progressive
 hashing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-7-923fb363742a@gmail.com>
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

FIT configuration signatures hash multiple discontiguous regions through
the legacy progressive hash interface. This still requires a software
implementation even when image hashes use a driver-model hardware
provider.

Add provider selection for progressive driver-model hashing and use it
from hash_calculate(). Allow SPL_SHA256_LEGACY to be disabled explicitly,
link the SHA-256 software support only for a selected software backend,
and make legacy fallback paths reject an algorithm whose software
callbacks are absent. Let hash_block() use a driver-model provider when
there is no software callback, propagating provider errors rather than
calling a NULL function pointer.

Require the complete init, update, finish and abort lifecycle for
progressive provider selection. Add an abort operation to the software
provider and register Caliptra's existing cleanup helper with the new
interface. Use these operations to release a context after an update
failure. Finish and abort must stop hardware access before returning.

Keep HACE on its existing one-shot path: it cannot currently guarantee
stopped DMA after a timeout, so freeing its context is not a safe abort.
Providers without abort support are skipped before initialization,
leaving the legacy progressive fallback available.

Enable DM_HASH in the sandbox configuration so these driver-model
paths are built and exercised by the standard sandbox tests. Extend
the hash provider-selection test to cover progressive initialization
and error cleanup.

This permits SPL to retain SHA-256 FIT support while relying exclusively
on a hardware hash provider.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 boot/image-fit.c                  |   2 +-
 common/hash.c                     |  35 ++++++-
 configs/sandbox_defconfig         |   1 +
 drivers/crypto/aspeed/cptra_sha.c |   1 +
 drivers/crypto/hash/hash-uclass.c |  44 +++++++-
 drivers/crypto/hash/hash_sw.c     |  20 +++-
 include/hash.h                    |   3 +-
 include/u-boot/hash.h             |  32 ++++++
 lib/Makefile                      |   4 +-
 lib/hash-checksum.c               |  30 +++++-
 lib/mbedtls/Kconfig               |   2 +-
 test/dm/hash.c                    | 211 ++++++++++++++++++++++++++++++++++++++
 12 files changed, 370 insertions(+), 15 deletions(-)

diff --git a/boot/image-fit.c b/boot/image-fit.c
index 23ef0001ba8..51844500f34 100644
--- a/boot/image-fit.c
+++ b/boot/image-fit.c
@@ -1386,7 +1386,7 @@ int calculate_hash(const void *data, int data_len, const char *name,
 #endif
 
 	ret = hash_lookup_algo(name, &algo);
-	if (ret < 0) {
+	if (ret < 0 || !algo->hash_func_ws) {
 		debug("Unsupported hash algorithm\n");
 		return -1;
 	}
diff --git a/common/hash.c b/common/hash.c
index 5cbb4926c1d..e7141f69796 100644
--- a/common/hash.c
+++ b/common/hash.c
@@ -38,6 +38,14 @@
 #include <u-boot/md5.h>
 #include <u-boot/sm3.h>
 
+#ifdef USE_HOSTCC
+#define SHA256_SOFTWARE_ENABLED 1
+#else
+#define SHA256_SOFTWARE_ENABLED \
+	(CONFIG_IS_ENABLED(SHA256_LEGACY) || \
+	 CONFIG_IS_ENABLED(SHA256_MBEDTLS))
+#endif
+
 static int __maybe_unused hash_init_sha1(struct hash_algo *algo, void **ctxp)
 {
 	sha1_context *ctx = malloc(sizeof(sha1_context));
@@ -65,6 +73,7 @@ static int __maybe_unused hash_finish_sha1(struct hash_algo *algo, void *ctx,
 	return 0;
 }
 
+#if SHA256_SOFTWARE_ENABLED
 static int __maybe_unused hash_init_sha256(struct hash_algo *algo, void **ctxp)
 {
 	sha256_context *ctx = malloc(sizeof(sha256_context));
@@ -91,6 +100,7 @@ static int __maybe_unused hash_finish_sha256(struct hash_algo *algo, void *ctx,
 	free(ctx);
 	return 0;
 }
+#endif
 
 static int __maybe_unused hash_init_sha384(struct hash_algo *algo, void **ctxp)
 {
@@ -273,14 +283,14 @@ static struct hash_algo hash_algo[] = {
 		.chunk_size	= CHUNKSZ_SHA256,
 #if CONFIG_IS_ENABLED(SHA_HW_ACCEL)
 		.hash_func_ws	= hw_sha256,
-#else
+#elif SHA256_SOFTWARE_ENABLED
 		.hash_func_ws	= sha256_csum_wd,
 #endif
 #if CONFIG_IS_ENABLED(SHA_PROG_HW_ACCEL)
 		.hash_init	= hw_sha_init,
 		.hash_update	= hw_sha_update,
 		.hash_finish	= hw_sha_finish,
-#else
+#elif SHA256_SOFTWARE_ENABLED
 		.hash_init	= hash_init_sha256,
 		.hash_update	= hash_update_sha256,
 		.hash_finish	= hash_finish_sha256,
@@ -451,9 +461,21 @@ int hash_block(const char *algo_name, const void *data, unsigned int len,
 		      *output_size, algo->digest_size);
 		return -ENOSPC;
 	}
+	if (algo->hash_func_ws) {
+		algo->hash_func_ws(data, len, output, algo->chunk_size);
+	} else if (CONFIG_IS_ENABLED(DM_HASH)) {
+		enum HASH_ALGO id = hash_algo_lookup_by_name(algo_name);
+
+		if (id == HASH_ALGO_INVALID)
+			return -EPROTONOSUPPORT;
+		ret = hash_digest_wd_lookup(id, data, len, output, algo->chunk_size);
+		if (ret)
+			return ret;
+	} else {
+		return -EPROTONOSUPPORT;
+	}
 	if (output_size)
 		*output_size = algo->digest_size;
-	algo->hash_func_ws(data, len, output, algo->chunk_size);
 
 	return 0;
 }
@@ -634,6 +656,13 @@ int hash_command(const char *algo_name, int flags, struct cmd_tbl *cmdtp,
 					goto done;
 			}
 		}
+		if (!algo->hash_func_ws) {
+			printf("Hash algorithm '%s' has no available provider\n",
+			       algo_name);
+			unmap_sysmem(buf);
+			free(output);
+			return CMD_RET_FAILURE;
+		}
 		algo->hash_func_ws(buf, len, output, algo->chunk_size);
 done:
 		unmap_sysmem(buf);
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index e96af72b06d..ec1bcac06f8 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -206,6 +206,7 @@ CONFIG_CLK_RPMI=y
 CONFIG_SANDBOX_CLK_CCF=y
 CONFIG_CLK_SCMI=y
 CONFIG_CPU=y
+CONFIG_DM_HASH=y
 CONFIG_DM_AES=y
 CONFIG_AES_SOFTWARE=y
 CONFIG_DM_DEMO=y
diff --git a/drivers/crypto/aspeed/cptra_sha.c b/drivers/crypto/aspeed/cptra_sha.c
index 62d6955493f..644fd8b2c9f 100644
--- a/drivers/crypto/aspeed/cptra_sha.c
+++ b/drivers/crypto/aspeed/cptra_sha.c
@@ -261,6 +261,7 @@ static const struct hash_ops cptra_sha_ops = {
 	.hash_init = cptra_sha_init,
 	.hash_update = cptra_sha_update,
 	.hash_finish = cptra_sha_finish,
+	.hash_abort = cptra_sha_abort,
 	.hash_digest_wd = cptra_sha_digest_wd,
 	.hash_digest = cptra_sha_digest,
 };
diff --git a/drivers/crypto/hash/hash-uclass.c b/drivers/crypto/hash/hash-uclass.c
index ffca19af2de..0340eecf3f6 100644
--- a/drivers/crypto/hash/hash-uclass.c
+++ b/drivers/crypto/hash/hash-uclass.c
@@ -119,11 +119,43 @@ int hash_digest_wd_lookup(enum HASH_ALGO algo, const void *ibuf,
 	return found ? -EOPNOTSUPP : -ENODEV;
 }
 
+int hash_init_lookup(enum HASH_ALGO algo, struct udevice **devp, void **ctxp)
+{
+	struct udevice *dev;
+	int first_probe_err = 0;
+	bool found = false;
+	int ret;
+
+	for (ret = uclass_first_device_check(UCLASS_HASH, &dev); dev;
+	     ret = uclass_next_device_check(&dev)) {
+		found = true;
+		if (ret) {
+			if (!first_probe_err)
+				first_probe_err = ret;
+			continue;
+		}
+
+		ret = hash_init(dev, algo, ctxp);
+		if (!ret) {
+			*devp = dev;
+			return 0;
+		}
+		if (!hash_op_unsupported(ret))
+			return ret;
+	}
+
+	if (first_probe_err)
+		return first_probe_err;
+
+	return found ? -EOPNOTSUPP : -ENODEV;
+}
+
 int hash_init(struct udevice *dev, enum HASH_ALGO algo, void **ctxp)
 {
 	struct hash_ops *ops = (struct hash_ops *)device_get_ops(dev);
 
-	if (!ops->hash_init)
+	if (!ops->hash_init || !ops->hash_update || !ops->hash_finish ||
+	    !ops->hash_abort)
 		return -ENOSYS;
 
 	return ops->hash_init(dev, algo, ctxp);
@@ -149,6 +181,16 @@ int hash_finish(struct udevice *dev, void *ctx, void *obuf)
 	return ops->hash_finish(dev, ctx, obuf);
 }
 
+int hash_abort(struct udevice *dev, void *ctx)
+{
+	struct hash_ops *ops = (struct hash_ops *)device_get_ops(dev);
+
+	if (!ops->hash_abort)
+		return -ENOSYS;
+
+	return ops->hash_abort(dev, ctx);
+}
+
 UCLASS_DRIVER(hash) = {
 	.id	= UCLASS_HASH,
 	.name	= "hash",
diff --git a/drivers/crypto/hash/hash_sw.c b/drivers/crypto/hash/hash_sw.c
index 4590e225481..63a775d904f 100644
--- a/drivers/crypto/hash/hash_sw.c
+++ b/drivers/crypto/hash/hash_sw.c
@@ -218,6 +218,13 @@ static int sw_hash_update(struct udevice *dev, void *ctx, const void *ibuf, uint
 	return 0;
 }
 
+static int sw_hash_abort(struct udevice *dev, void *ctx)
+{
+	free(ctx);
+
+	return 0;
+}
+
 static int sw_hash_finish(struct udevice *dev, void *ctx, void *obuf)
 {
 	struct sw_hash_ctx *hash_ctx = ctx;
@@ -225,9 +232,7 @@ static int sw_hash_finish(struct udevice *dev, void *ctx, void *obuf)
 
 	hash_impl->finish(hash_ctx->algo_ctx, obuf);
 
-	free(ctx);
-
-	return 0;
+	return sw_hash_abort(dev, ctx);
 }
 
 static int sw_hash_digest_wd(struct udevice *dev, enum HASH_ALGO algo,
@@ -253,16 +258,20 @@ static int sw_hash_digest_wd(struct udevice *dev, enum HASH_ALGO algo,
 				chunk = chunk_sz;
 
 			rc = sw_hash_update(dev, ctx, cur, chunk);
-			if (rc)
+			if (rc) {
+				sw_hash_abort(dev, ctx);
 				return rc;
+			}
 
 			cur += chunk;
 			schedule();
 		}
 	} else {
 		rc = sw_hash_update(dev, ctx, ibuf, ilen);
-		if (rc)
+		if (rc) {
+			sw_hash_abort(dev, ctx);
 			return rc;
+		}
 	}
 
 	rc = sw_hash_finish(dev, ctx, obuf);
@@ -284,6 +293,7 @@ static const struct hash_ops hash_ops_sw = {
 	.hash_init = sw_hash_init,
 	.hash_update = sw_hash_update,
 	.hash_finish = sw_hash_finish,
+	.hash_abort = sw_hash_abort,
 	.hash_digest_wd = sw_hash_digest_wd,
 	.hash_digest = sw_hash_digest,
 };
diff --git a/include/hash.h b/include/hash.h
index 8b3f79ec473..b50a80010ea 100644
--- a/include/hash.h
+++ b/include/hash.h
@@ -115,7 +115,8 @@ int hash_command(const char *algo_name, int flags, struct cmd_tbl *cmdtp,
  *			allocated enough space for the hash. This is possible
  *			since the caller is selecting the algorithm.
  * Return: 0 if ok, -ve on error: -EPROTONOSUPPORT for an unknown algorithm,
- * -ENOSPC if the output buffer is not large enough.
+ * -ENOSPC if the output buffer is not large enough, or a provider error
+ * if the algorithm is only available through driver model.
  */
 int hash_block(const char *algo_name, const void *data, unsigned int len,
 	       uint8_t *output, int *output_size);
diff --git a/include/u-boot/hash.h b/include/u-boot/hash.h
index 7dba66047f5..456a73b6c4e 100644
--- a/include/u-boot/hash.h
+++ b/include/u-boot/hash.h
@@ -51,10 +51,41 @@ int hash_digest_wd(struct udevice *dev, enum HASH_ALGO algo,
  */
 int hash_digest_wd_lookup(enum HASH_ALGO algo, const void *ibuf,
 			  const u32 ilen, void *obuf, u32 chunk_sz);
+/**
+ * hash_init_lookup() - Start hashing with the first supporting provider
+ *
+ * Probe each hash device in order and initialize the first one which supports
+ * @algo. The selected device is returned for the matching update and finish
+ * operations.
+ *
+ * @algo: Hash algorithm
+ * @devp: Returns the selected hash device
+ * @ctxp: Returns the provider's progressive-hash context
+ * Return: 0 on success, -ENODEV if there are no providers, -EOPNOTSUPP if no
+ * provider supports @algo, or another negative error from a provider
+ */
+int hash_init_lookup(enum HASH_ALGO algo, struct udevice **devp, void **ctxp);
+
+/*
+ * A successful hash_init() returns a context which must be consumed by
+ * exactly one hash_finish() or hash_abort() call. Both operations release all
+ * provider resources, including when they return an error. Before returning,
+ * they must ensure that hardware can no longer access the context or buffers.
+ * Providers without a safe abort operation are skipped by hash_init_lookup().
+ */
 int hash_init(struct udevice *dev, enum HASH_ALGO algo, void **ctxp);
 int hash_update(struct udevice *dev, void *ctx, const void *ibuf, const uint32_t ilen);
 int hash_finish(struct udevice *dev, void *ctx, void *obuf);
 
+/**
+ * hash_abort() - Discard a progressive hash operation
+ *
+ * @dev: Hash device selected by hash_init() or hash_init_lookup()
+ * @ctx: Progressive-hash context to release
+ * Return: 0 on success, or a negative provider error
+ */
+int hash_abort(struct udevice *dev, void *ctx);
+
 /*
  * struct hash_ops - Driver model for Hash operations
  *
@@ -66,6 +97,7 @@ struct hash_ops {
 	int (*hash_init)(struct udevice *dev, enum HASH_ALGO algo, void **ctxp);
 	int (*hash_update)(struct udevice *dev, void *ctx, const void *ibuf, const uint32_t ilen);
 	int (*hash_finish)(struct udevice *dev, void *ctx, void *obuf);
+	int (*hash_abort)(struct udevice *dev, void *ctx);
 
 	/* all-in-one operation */
 	int (*hash_digest)(struct udevice *dev, enum HASH_ALGO algo,
diff --git a/lib/Makefile b/lib/Makefile
index e4663900c50..f2b6a0ca8b7 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -80,8 +80,8 @@ obj-$(CONFIG_BLAKE2) += blake2/blake2b.o
 
 obj-$(CONFIG_$(PHASE_)MD5_LEGACY) += md5.o
 obj-$(CONFIG_$(PHASE_)SHA1_LEGACY) += sha1.o
-obj-$(CONFIG_$(PHASE_)SHA256) += sha256_common.o
-obj-$(CONFIG_$(PHASE_)SHA256_LEGACY) += sha256.o
+obj-$(CONFIG_$(PHASE_)SHA256_LEGACY) += sha256_common.o sha256.o
+obj-$(CONFIG_$(PHASE_)SHA256_MBEDTLS) += sha256_common.o
 obj-$(CONFIG_$(PHASE_)SHA512_LEGACY) += sha512.o
 obj-$(CONFIG_$(PHASE_)SM3) += sm3.o
 
diff --git a/lib/hash-checksum.c b/lib/hash-checksum.c
index 1970a741294..e3e7f6adb7f 100644
--- a/lib/hash-checksum.c
+++ b/lib/hash-checksum.c
@@ -4,11 +4,13 @@
  */
 
 #ifndef USE_HOSTCC
+#include <dm.h>
 #include <fdtdec.h>
 #include <asm/byteorder.h>
 #include <linux/errno.h>
 #include <asm/unaligned.h>
 #include <hash.h>
+#include <u-boot/hash.h>
 #else
 #include "fdt_host.h"
 #endif
@@ -20,13 +22,39 @@ int hash_calculate(const char *name,
 		    int region_count, uint8_t *checksum)
 {
 	struct hash_algo *algo;
-	int ret = 0;
+	int ret;
 	void *ctx;
 	int i;
 
 	if (region_count < 1)
 		return -EINVAL;
 
+#ifndef USE_HOSTCC
+	if (CONFIG_IS_ENABLED(DM_HASH)) {
+		enum HASH_ALGO hash_algo = hash_algo_lookup_by_name(name);
+		struct udevice *dev;
+
+		if (hash_algo != HASH_ALGO_INVALID)
+			ret = hash_init_lookup(hash_algo, &dev, &ctx);
+		else
+			ret = -EOPNOTSUPP;
+		if (!ret) {
+			for (i = 0; i < region_count; i++) {
+				ret = hash_update(dev, ctx, region[i].data,
+						  region[i].size);
+				if (ret) {
+					hash_abort(dev, ctx);
+					return ret;
+				}
+			}
+
+			return hash_finish(dev, ctx, checksum);
+		}
+		if (ret != -ENODEV && ret != -EOPNOTSUPP)
+			return ret;
+	}
+#endif
+
 	ret = hash_progressive_lookup_algo(name, &algo);
 	if (ret)
 		return ret;
diff --git a/lib/mbedtls/Kconfig b/lib/mbedtls/Kconfig
index 66bc16db451..7ea0800554a 100644
--- a/lib/mbedtls/Kconfig
+++ b/lib/mbedtls/Kconfig
@@ -359,7 +359,7 @@ config SPL_LEGACY_HASHING
 	bool "Use U-Boot legacy hashing libraries (SPL)"
 	select SPL_MD5_LEGACY if SPL_MD5
 	select SPL_SHA1_LEGACY if SPL_SHA1
-	select SPL_SHA256_LEGACY if SPL_SHA256
+	imply SPL_SHA256_LEGACY if SPL_SHA256
 	select SPL_SHA512_LEGACY if SPL_SHA512
 	select SPL_SHA384_LEGACY if SPL_SHA384
 	help
diff --git a/test/dm/hash.c b/test/dm/hash.c
index 6adf916dc77..8472f8a48e6 100644
--- a/test/dm/hash.c
+++ b/test/dm/hash.c
@@ -10,13 +10,84 @@
 #include <dm/root.h>
 #include <dm/test.h>
 #include <dm/uclass-internal.h>
+#include <hash.h>
+#include <image.h>
 #include <u-boot/hash.h>
+#include <u-boot/hash-checksum.h>
 #include <test/test.h>
 #include <test/ut.h>
 
 static int unsupported_calls;
 static int success_calls;
 static int hard_error_calls;
+static int unsupported_init_calls;
+static int success_init_calls;
+static int hard_error_init_calls;
+static int update_error_calls;
+static int finish_calls;
+static int abort_calls;
+
+static int hash_test_unsupported_init(struct udevice *dev,
+				      enum HASH_ALGO algo, void **ctxp)
+{
+	unsupported_init_calls++;
+
+	return -EOPNOTSUPP;
+}
+
+static int hash_test_success_init(struct udevice *dev, enum HASH_ALGO algo,
+				  void **ctxp)
+{
+	success_init_calls++;
+	*ctxp = dev;
+
+	return 0;
+}
+
+static int hash_test_hard_error_init(struct udevice *dev,
+				     enum HASH_ALGO algo, void **ctxp)
+{
+	hard_error_init_calls++;
+
+	return -EINVAL;
+}
+
+static int hash_test_update_error_init(struct udevice *dev,
+				       enum HASH_ALGO algo, void **ctxp)
+{
+	*ctxp = dev;
+
+	return 0;
+}
+
+static int hash_test_progressive_update(struct udevice *dev, void *ctx,
+					const void *ibuf, u32 ilen)
+{
+	return 0;
+}
+
+static int hash_test_update_error(struct udevice *dev, void *ctx,
+				  const void *ibuf, u32 ilen)
+{
+	update_error_calls++;
+
+	return -EIO;
+}
+
+static int hash_test_progressive_finish(struct udevice *dev, void *ctx,
+					void *obuf)
+{
+	finish_calls++;
+
+	return 0;
+}
+
+static int hash_test_progressive_abort(struct udevice *dev, void *ctx)
+{
+	abort_calls++;
+
+	return 0;
+}
 
 static int hash_test_unsupported(struct udevice *dev, enum HASH_ALGO algo,
 				 const void *ibuf, const uint32_t ilen,
@@ -53,17 +124,43 @@ static int hash_test_hard_error(struct udevice *dev, enum HASH_ALGO algo,
 }
 
 static const struct hash_ops hash_test_unsupported_ops = {
+	.hash_init = hash_test_unsupported_init,
+	.hash_update = hash_test_progressive_update,
+	.hash_finish = hash_test_progressive_finish,
+	.hash_abort = hash_test_progressive_abort,
 	.hash_digest_wd = hash_test_unsupported,
 };
 
 static const struct hash_ops hash_test_success_ops = {
+	.hash_init = hash_test_success_init,
+	.hash_update = hash_test_progressive_update,
+	.hash_finish = hash_test_progressive_finish,
+	.hash_abort = hash_test_progressive_abort,
 	.hash_digest_wd = hash_test_success,
 };
 
 static const struct hash_ops hash_test_hard_error_ops = {
+	.hash_init = hash_test_hard_error_init,
+	.hash_update = hash_test_progressive_update,
+	.hash_finish = hash_test_progressive_finish,
+	.hash_abort = hash_test_progressive_abort,
 	.hash_digest_wd = hash_test_hard_error,
 };
 
+static const struct hash_ops hash_test_update_error_ops = {
+	.hash_init = hash_test_update_error_init,
+	.hash_update = hash_test_update_error,
+	.hash_finish = hash_test_progressive_finish,
+	.hash_abort = hash_test_progressive_abort,
+};
+
+static const struct hash_ops hash_test_no_abort_ops = {
+	.hash_init = hash_test_success_init,
+	.hash_update = hash_test_progressive_update,
+	.hash_finish = hash_test_progressive_finish,
+	.hash_digest_wd = hash_test_success,
+};
+
 U_BOOT_DRIVER(hash_test_unsupported_drv) = {
 	.name = "hash_test_unsupported",
 	.id = UCLASS_HASH,
@@ -82,6 +179,18 @@ U_BOOT_DRIVER(hash_test_hard_error_drv) = {
 	.ops = &hash_test_hard_error_ops,
 };
 
+U_BOOT_DRIVER(hash_test_update_error_drv) = {
+	.name = "hash_test_update_error",
+	.id = UCLASS_HASH,
+	.ops = &hash_test_update_error_ops,
+};
+
+U_BOOT_DRIVER(hash_test_no_abort_drv) = {
+	.name = "hash_test_no_abort",
+	.id = UCLASS_HASH,
+	.ops = &hash_test_no_abort_ops,
+};
+
 static int hash_test_unbind_all(void)
 {
 	struct udevice *dev;
@@ -111,7 +220,16 @@ static int hash_test_bind(const struct driver *drv, const char *name)
 
 static int dm_test_hash_provider_selection(struct unit_test_state *uts)
 {
+	const struct image_region region = {
+		.data = "test",
+		.size = 4,
+	};
+	struct hash_algo *legacy;
+	typeof(legacy->hash_func_ws) saved_hash;
+	struct udevice *dev;
 	u8 digest[32];
+	void *ctx;
+	int output_size;
 	int ret;
 
 	ut_assertok(hash_test_unbind_all());
@@ -138,6 +256,32 @@ static int dm_test_hash_provider_selection(struct unit_test_state *uts)
 	for (int i = 0; i < sizeof(digest); i++)
 		ut_asserteq(0, digest[i]);
 
+	if (CONFIG_IS_ENABLED(SHA256)) {
+		/* Hardware-only builds have no legacy hash callback. */
+		ut_assertok(hash_lookup_algo("sha256", &legacy));
+		saved_hash = legacy->hash_func_ws;
+		legacy->hash_func_ws = NULL;
+		output_size = sizeof(digest);
+		ret = hash_block("sha256", "test", 4, digest, &output_size);
+		legacy->hash_func_ws = saved_hash;
+		ut_assertok(ret);
+		ut_asserteq(32, output_size);
+		for (int i = 0; i < sizeof(digest); i++)
+			ut_asserteq(0x5a, digest[i]);
+	}
+
+	unsupported_init_calls = 0;
+	success_init_calls = 0;
+	ret = hash_init_lookup(HASH_ALGO_SHA256, &dev, &ctx);
+	ut_assertok(ret);
+	ut_asserteq(1, unsupported_init_calls);
+	ut_asserteq(1, success_init_calls);
+	ut_asserteq_str("hash-success", dev->name);
+	ut_asserteq_ptr(dev, ctx);
+	abort_calls = 0;
+	ut_assertok(hash_abort(dev, ctx));
+	ut_asserteq(1, abort_calls);
+
 	ut_assertok(hash_test_unbind_all());
 	ut_assertok(hash_test_bind(DM_DRIVER_GET(hash_test_hard_error_drv),
 				   "hash-hard-error"));
@@ -151,7 +295,74 @@ static int dm_test_hash_provider_selection(struct unit_test_state *uts)
 	ut_asserteq(1, hard_error_calls);
 	ut_asserteq(0, success_calls);
 
+	if (CONFIG_IS_ENABLED(SHA256)) {
+		legacy->hash_func_ws = NULL;
+		ret = hash_block("sha256", "test", 4, digest, NULL);
+		legacy->hash_func_ws = saved_hash;
+		ut_asserteq(-EINVAL, ret);
+		ut_asserteq(2, hard_error_calls);
+		ut_asserteq(0, success_calls);
+	}
+
+	hard_error_init_calls = 0;
+	success_init_calls = 0;
+	ret = hash_init_lookup(HASH_ALGO_SHA256, &dev, &ctx);
+	ut_asserteq(-EINVAL, ret);
+	ut_asserteq(1, hard_error_init_calls);
+	ut_asserteq(0, success_init_calls);
+
+	ut_assertok(hash_test_unbind_all());
+	ut_assertok(hash_test_bind(DM_DRIVER_GET(hash_test_update_error_drv),
+				   "hash-update-error"));
+	update_error_calls = 0;
+	finish_calls = 0;
+	abort_calls = 0;
+	ret = hash_calculate("sha256", &region, 1, digest);
+	ut_asserteq(-EIO, ret);
+	ut_asserteq(1, update_error_calls);
+	ut_asserteq(0, finish_calls);
+	ut_asserteq(1, abort_calls);
+
 	return 0;
 }
 
 DM_TEST(dm_test_hash_provider_selection, UTF_SCAN_FDT);
+
+/* A provider needs safe abort support only for progressive operations. */
+static int dm_test_hash_no_abort(struct unit_test_state *uts)
+{
+	struct udevice *dev;
+	u8 digest[32];
+	void *ctx = NULL;
+
+	ut_assertok(hash_test_unbind_all());
+	ut_assertok(hash_test_bind(DM_DRIVER_GET(hash_test_no_abort_drv),
+				   "hash-no-abort"));
+
+	success_init_calls = 0;
+	ut_asserteq(-EOPNOTSUPP,
+		    hash_init_lookup(HASH_ALGO_SHA256, &dev, &ctx));
+	ut_asserteq(0, success_init_calls);
+	ut_assertnull(ctx);
+
+	success_calls = 0;
+	ut_assertok(hash_digest_wd_lookup(HASH_ALGO_SHA256, "test", 4,
+					  digest, 4));
+	ut_asserteq(1, success_calls);
+	for (int i = 0; i < sizeof(digest); i++)
+		ut_asserteq(0x5a, digest[i]);
+
+	ut_assertok(hash_test_bind(DM_DRIVER_GET(hash_test_success_drv),
+				   "hash-success"));
+	ut_assertok(hash_init_lookup(HASH_ALGO_SHA256, &dev, &ctx));
+	ut_asserteq(1, success_init_calls);
+	ut_asserteq_str("hash-success", dev->name);
+	ut_asserteq_ptr(dev, ctx);
+	abort_calls = 0;
+	ut_assertok(hash_abort(dev, ctx));
+	ut_asserteq(1, abort_calls);
+
+	return 0;
+}
+
+DM_TEST(dm_test_hash_no_abort, UTF_SCAN_FDT);

-- 
2.53.0

