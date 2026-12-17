Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC562606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qsQQHtxf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gINjJv59
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F90960F72;
	Thu, 17 Dec 2026 22:26:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id taGIikFrxoTj; Thu, 17 Dec 2026 22:26:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0DCDA60F8B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546368;
	b=DrARTybfw9pMUk+p2kczAzwUlqtUs8mb4ZSBrY7OKPg8jloqZn9YPAvW+PsxV4NGjlzn
	 sOnmI8ii2L2dIbAlW68gEoWAfC6B3IjkUj+bR6ty6sMdw1fFE7yPvMZjuWhrTCwBH6xyh
	 n3Cn+nXSvewqVDUGOv4+AAyrsRFfOzgHGFWzR2n8vUY9b1Zax10TjONN1WQSn/8kgYXUG
	 /bMbscgWC/sT5TCgPgTP7v0ZWtZHriLq4cDibtysoa/h5YBqTaegJjiZsmPbYHvSotyh0
	 F1td7GfMSiLl8MmlLeMgx8Cfa2FQNoEMWqqYimpY+cAdWIPgA3A0mPh/OfFHxtScdYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546368;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=u8bn++2YP8txBUmXXF5SrndFQXw7CAjlPMzmQsMFDp8=;
	b=E6cQ6tzKzyqLKD1LvwCW5n+Nt9NGhpcU+R2hFpB7xX0h8WzevSGE2oVqvVZH3HyIrsyW
	 NFrQiHJa72GECuR6j881sxtH6iBaeCfGh+ePud36NtXJo1ZkpwV1blWtcUPoFLp9Muh0Y
	 +AgJJ9zubuagqm4Z0FoVhEjIHG8muTmF+U53km1d5x38c1Zl7oY0bdwN9am2bL0mpRmI4
	 bhBc2nt2cZAIzhRolVb33rqvLWOSE4t07jyiE0RqaryUawYXXuGm3zPfAQ9VBhOHusPaO
	 03SoiatdUbWHHeuXNkzIf9mrvlzvdDSOuTdvcatWIM4DwDrbJ/54sOL0/Gq5GnYhxnw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546368;
	bh=u8bn++2YP8txBUmXXF5SrndFQXw7CAjlPMzmQsMFDp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qsQQHtxf2O5z7+EuME82Yo/WeF9v5SFS3bvBgHomXWuixb912QoiOUafVX3P1nF32
	 ab3hGuD+VTdV5+OUMEA0ORgnKMDPNsG76K/IoR1YqU+1qPQJwlLzXavGyFkkVio4Z/
	 zUTcVcVw4RH2ldlXRy4EJtSSOh3dGK206w6tfwJfdrFVKDs/qtLKOeU6QLtPI0MCGo
	 NsutiJH1PRsyfzofCBj9uvgAzIkPs0ztj0Tw7JE80aMwtW3F5eZSZRm8vvqcCJ6TZP
	 pyuLoMyr27iAKzk/8F4lL4qyzxqp42JnuB7ENhbx06xLkqdVZilCwnBAO6ziKIDhpm
	 Pd0SzICNtAhTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DCDA60F8B;
	Thu, 17 Dec 2026 22:26:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B76DEF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A8F9080C74
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n8iouVMJScjl for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8547382281
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::736"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::736; helo=mail-qk1-x736.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gINjJv59
Received: from mail-qk1-x736.google.com (mail-qk1-x736.google.com
 [IPv6:2607:f8b0:4864:20::736])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8547382281
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:05 +0000 (UTC)
Received: by mail-qk1-x736.google.com with SMTP id
 af79cd13be357-93f20b304c0so104060385a.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546364; x=1798151164;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u8bn++2YP8txBUmXXF5SrndFQXw7CAjlPMzmQsMFDp8=;
 b=gINjJv59nANtKDr9CBdndv5OwwM4eIZiwhI6fWZBqjksBGEdzi3yk2d+oAuKZKgvW+
 RYZgkTrJ6NGI7nfaS0vBhrUJiG5jXnkUJhhhI3Kc+PcAg3myVGesJFLOwhP9b/M/hlEQ
 mLwkrGjJILUssAJ62PEQWESqF8PIgmNw8SWO8jTaA5t5itxTKuSKNoZdQf2oNaBmMqK5
 I//agkgcE1ZSXHqgz8KrjHPONvQRBtCauJfia7VSgtK0b0arsVWrFNYujZz6lPOjL6u3
 8H/jISCVk0Dzi/SacFl1xVsjqjq11SpopRKSCbPoIegnwoazDtZtOoP0+ty2Tz2U86Ir
 m1vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546364; x=1798151164;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=u8bn++2YP8txBUmXXF5SrndFQXw7CAjlPMzmQsMFDp8=;
 b=RN1HY0LCBq3oz4txICJlNNuwUAIobSj9dPuwvFrOqAR6lOHEm8ZPVrnAL+ZMDj38fI
 IATf6AaMUG7ctK8cvZ6ZQ6HNXDjoIo+KokBXwtY61TxFeGtBTT4KRbQBv+c4EneD97S8
 eXNV7apFB6ryJKfbn9rpJg0p9NUCLlmr7Ueaf3Y/GiF7NlTOs1qxVK+kjpZ2CWHyFA5/
 g0xmIuxEcZk8oqHmOG5D74cigkdxidf4CxJD6Mn5suXyknN1lAC1qKK3FHpxBAGWxHBL
 KLJsvvxd32ZtstIBx2SNyVTVuA7ruDZw9GJhV2clFgCwflOJzQP5+i3cGoDTPBonI+9O
 Pfbg==
X-Gm-Message-State: AB4q+uEuxvpPYzyTbtclE3I4qLjPWLx1u4+nMhH7PJQbWH+3B1Snrjob
 VLzeENv1e1T1QJ5Xdrq5DqhXIO7/olp6z6bK6oD9iQ1NZ0TSuwQiOgBJt07U3A==
X-Gm-Gg: AZFdTZdSpWBjqvg/JixuQ1PYjtX1P1LYu+fT+J7czs3D8h5R7/cbvlKSQswqcVrPZAf
 p13E478N4bOStjtMgq3iGBhcrToHrG12HbVi35qlyqxJ1Euhe7HoRRpVa7T25qaHorcH+Y6cuBo
 KuE2pHK5Fl8InlxHwnYd5z80jYWhihZkAozdCu/cu9Qtyqjjb6bKhTpcsgizCYEQqQT+0enLz0Y
 sOr8UQdDzUgzzqb25iC4jSdCwL6cJRjl+9oLIgt/qPieygYWnEU9Oem54zpcgTtQpAWqh/DNb2d
 JZUapnxjjt0SERDJC0Ek1mqLKFyx+NyLQ7vRzL/dYLccb9eZ9BhAJElzExk/yq3S16mt0QuMV15
 BmiZ2Gb/SmhQe5/IUwWuqEDjCjna+tGf7lkqAQNqHQk+XibUbxcOmwSooGZIFCGJJALsbBj/I5u
 pgTbUL/C8CJxQ+65nTu9oXwhy4wKBs8KK3+CVrjRm7KmcBZb9tU48EQtRNPieg4roSg1ryQR3En
 O4emsBfP2OTeZHbh2o/2YReK1gtvKKDoEEYHMNvGZ1l9O6jODT/fswvn/JkXOyH/NsdSk2w7VT9
 feUL+GZd2+KSIzF0Uhuo0Cmcd0yFU8buEHOF9hbX/LiZcUmuAaS9GCnmETYlJACU4HQgag==
X-Received: by 2002:a05:620a:4691:b0:944:12d5:fd45 with SMTP id
 af79cd13be357-9504e490810mr58347185a.70.1797546364029; 
 Thu, 17 Dec 2026 14:26:04 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:03 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 05/25] mbedtls: Adapt the alternate hash headers to
 TF-PSA-Crypto
Date: Thu, 17 Dec 2026 17:24:02 -0500
Message-Id: <20261217222424.834621-6-raymondmaoca@gmail.com>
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

The built-in hash driver now includes its primitive definitions from
mbedtls/private. Provide matching headers under the alternate include
directory so mixed configurations continue to use U-Boot contexts.
Embed the SHA-512 context to avoid dereferencing an uninitialized
pointer.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 .../{md5_alt.h => alt/mbedtls/private/md5.h}   |  6 +++---
 .../{sha1_alt.h => alt/mbedtls/private/sha1.h} |  6 +++---
 .../mbedtls/private/sha256.h}                  |  4 ++--
 .../mbedtls/private/sha512.h}                  | 18 +++++++++---------
 4 files changed, 17 insertions(+), 17 deletions(-)
 rename lib/mbedtls/port/{md5_alt.h => alt/mbedtls/private/md5.h} (92%)
 rename lib/mbedtls/port/{sha1_alt.h => alt/mbedtls/private/sha1.h} (91%)
 rename lib/mbedtls/port/{sha256_alt.h => alt/mbedtls/private/sha256.h} (96%)
 rename lib/mbedtls/port/{sha512_alt.h => alt/mbedtls/private/sha512.h} (81%)

diff --git a/lib/mbedtls/port/md5_alt.h b/lib/mbedtls/port/alt/mbedtls/private/md5.h
similarity index 92%
rename from lib/mbedtls/port/md5_alt.h
rename to lib/mbedtls/port/alt/mbedtls/private/md5.h
index c6e8eabf68a..c9abeeff400 100644
--- a/lib/mbedtls/port/md5_alt.h
+++ b/lib/mbedtls/port/alt/mbedtls/private/md5.h
@@ -6,7 +6,7 @@
 #ifndef MD5_ALT_H
 #define MD5_ALT_H
 
-#include <image.h>
+#include <linux/types.h>
 #include <u-boot/md5.h>
 
 typedef MD5Context mbedtls_md5_context;
@@ -50,8 +50,8 @@ static inline int mbedtls_md5(const unsigned char *input,
 			      size_t ilen,
 			      unsigned char output[16])
 {
-	md5_wd(input, ilen, output, CHUNKSZ_MD5);
+	md5_wd(input, ilen, output, 64 * 1024);
 	return 0;
 }
 
-#endif /* md5_alt.h */
+#endif /* md5.h */
diff --git a/lib/mbedtls/port/sha1_alt.h b/lib/mbedtls/port/alt/mbedtls/private/sha1.h
similarity index 91%
rename from lib/mbedtls/port/sha1_alt.h
rename to lib/mbedtls/port/alt/mbedtls/private/sha1.h
index cbfe0ddc478..58f2f0ab1b1 100644
--- a/lib/mbedtls/port/sha1_alt.h
+++ b/lib/mbedtls/port/alt/mbedtls/private/sha1.h
@@ -6,7 +6,7 @@
 #ifndef SHA1_ALT_H
 #define SHA1_ALT_H
 
-#include <image.h>
+#include <linux/types.h>
 #include <u-boot/sha1.h>
 
 typedef sha1_context mbedtls_sha1_context;
@@ -50,8 +50,8 @@ static inline int mbedtls_sha1(const unsigned char *input,
 			       size_t ilen,
 			       unsigned char output[20])
 {
-	sha1_csum_wd(input, ilen, output, CHUNKSZ_SHA1);
+	sha1_csum_wd(input, ilen, output, 64 * 1024);
 	return 0;
 }
 
-#endif /* sha1_alt.h */
+#endif /* sha1.h */
diff --git a/lib/mbedtls/port/sha256_alt.h b/lib/mbedtls/port/alt/mbedtls/private/sha256.h
similarity index 96%
rename from lib/mbedtls/port/sha256_alt.h
rename to lib/mbedtls/port/alt/mbedtls/private/sha256.h
index 80be94b0a06..80da3691eca 100644
--- a/lib/mbedtls/port/sha256_alt.h
+++ b/lib/mbedtls/port/alt/mbedtls/private/sha256.h
@@ -6,7 +6,7 @@
 #ifndef SHA256_ALT_H
 #define SHA256_ALT_H
 
-#include <image.h>
+#include <linux/types.h>
 #include <u-boot/sha256.h>
 
 typedef sha256_context mbedtls_sha256_context;
@@ -61,4 +61,4 @@ static inline int mbedtls_sha256(const unsigned char *input,
 	return 0;
 }
 
-#endif /* sha256_alt.h */
+#endif /* sha256.h */
diff --git a/lib/mbedtls/port/sha512_alt.h b/lib/mbedtls/port/alt/mbedtls/private/sha512.h
similarity index 81%
rename from lib/mbedtls/port/sha512_alt.h
rename to lib/mbedtls/port/alt/mbedtls/private/sha512.h
index 596f17ae4da..cae3532ba09 100644
--- a/lib/mbedtls/port/sha512_alt.h
+++ b/lib/mbedtls/port/alt/mbedtls/private/sha512.h
@@ -6,11 +6,11 @@
 #ifndef SHA512_ALT_H
 #define SHA512_ALT_H
 
-#include <image.h>
+#include <linux/types.h>
 #include <u-boot/sha512.h>
 
 typedef struct mbedtls_sha512_context {
-	sha512_context *ubctx;
+	sha512_context ubctx;
 	bool is384;
 } mbedtls_sha512_context;
 
@@ -31,9 +31,9 @@ static inline void mbedtls_sha512_clone(mbedtls_sha512_context *dst,
 static inline int mbedtls_sha512_starts(mbedtls_sha512_context *ctx, int is384)
 {
 	if (is384)
-		sha384_starts(ctx->ubctx);
+		sha384_starts(&ctx->ubctx);
 	else
-		sha512_starts(ctx->ubctx);
+		sha512_starts(&ctx->ubctx);
 
 	ctx->is384 = is384;
 	return 0;
@@ -44,9 +44,9 @@ static inline int mbedtls_sha512_update(mbedtls_sha512_context *ctx,
 					size_t ilen)
 {
 	if (ctx->is384)
-		sha384_update(ctx->ubctx, input, ilen);
+		sha384_update(&ctx->ubctx, input, ilen);
 	else
-		sha512_update(ctx->ubctx, input, ilen);
+		sha512_update(&ctx->ubctx, input, ilen);
 
 	return 0;
 }
@@ -55,9 +55,9 @@ static inline int mbedtls_sha512_finish(mbedtls_sha512_context *ctx,
 					unsigned char *output)
 {
 	if (ctx->is384)
-		sha384_finish(ctx->ubctx, output);
+		sha384_finish(&ctx->ubctx, output);
 	else
-		sha512_finish(ctx->ubctx, output);
+		sha512_finish(&ctx->ubctx, output);
 
 	return 0;
 }
@@ -75,4 +75,4 @@ static inline int mbedtls_sha512(const unsigned char *input,
 	return 0;
 }
 
-#endif /* sha512_alt.h */
+#endif /* sha512.h */
-- 
2.25.1

