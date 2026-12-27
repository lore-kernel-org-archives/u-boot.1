Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E73606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bVTRQZVH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1vE3xR4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D74FA80D48;
	Sun, 27 Dec 2026 00:18:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eDSK9Xce5U1v; Sun, 27 Dec 2026 00:18:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CFB0C80C17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330684;
	b=oHqeJQ9WVP7eGmXwXTW8eD1Z5Bs9RldWJ1zgHfbOttCBSp3iYtTR/3H9vwiSJucOUnNU
	 rxJHWAafLKdZEDIPQK7m4dImhIEvGxDSdllbeClk1xiDmZ7yXPG4BEmwq7eWtXaOhe+gi
	 /imfJwS5eeL+Q8xfbjbt0HyfhFoKgLlLCyJC4Rw86bqWaFqHIZM60OyClhW3Vj56ZKIQ7
	 CvEFCNiqjWd9all2hm3iJAMZ3NJxTwBkt/+zL31IjbcLHjfRwU2PI241igMCH4XW2H459
	 Ewe9De0MXxtPM1u/N+H/Oxvm6Pz9jC1GWVoCdinS5itXrs90zmaeIp8gfJw2Q3pwHiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330684;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tmbX8KM+6bpRgMnrkhZP+2sx0TbA+5LxWtaxk4G1Xxw=;
	b=T/fdclz8Slovb7BTFcolgesIHaaGZ5ybE4UJxlkNHSolXrqWnaTL7Rl0sdaqMLlv924q
	 EhUDQeltxrkLNr6pzN+zOTY5qKcHQ/VKYgy17Li/9tqrbFLOHO/34Yio1TmLa1j4UkBN+
	 0+vSkpEZr7YSGbgxOrxsx4e1UxGX089jqCR8b/1RAuA4WgnePvEBCiUgqx63rDMI3KRsP
	 D//fUGted+nG4OIRUyMP8k03lkmPb1o512HDkwT5DmilqVgMCJb//rYxVNV5Sn3PlAvU8
	 pckNeVqeT0IA92y3mLkyE5R3WpUq8Ddfk6zNm70e+5Exg/8ieOD1l6CMdxA/VUjzA7w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1vE3xR4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330683;
	bh=tmbX8KM+6bpRgMnrkhZP+2sx0TbA+5LxWtaxk4G1Xxw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bVTRQZVH/bYwJ0JbDg8jxRKQ7IzRE6Y+qdDCX3filAEQK9hCwFYfOYWsEm19fZ8bH
	 c/YyiNZOYg39Kl3TXuL8i3M3rD72uVfMtvcjNkY607DrWXdkZm5Gt6mMzbTHtB1+YX
	 CbgBFy9dB1pN9bHDiiQvgCMctZG5Ogf8umrK7atq7RLiPr5gEgWUFjN4nxXGeU0cQc
	 hcnwc/ZXeqhazDkKdMdEpqxbzdhG7HD9klYh6+0/C7Wl4JqX/CdKPcX2PDQHxxgr/l
	 PWn8CY2TeszfQ2n7pHZDIKB6hbbamO+rrwSshxvUeAEaRScNvaI44x7sNJpG9fKyba
	 46l7VEvBqrTzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFB0C80C17;
	Sun, 27 Dec 2026 00:18:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BCE8649D
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A236380CAF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qzMWf21VY4NZ for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:17:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 81F9380C8A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=m1vE3xR4
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 81F9380C8A
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:55 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-721a72788bcso1316233eaf.1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330674; x=1798935474;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tmbX8KM+6bpRgMnrkhZP+2sx0TbA+5LxWtaxk4G1Xxw=;
 b=m1vE3xR4e5ZjDEhhodb7aQHS0Hge9lgua24I824+v+Jk4wtP/66Ec5z7vukARYaNt3
 1Iz19feUZvPqll7v9GKKUrzWffrYxvoqHc2YrdOk2InCjiCreZ67vNXWbfvzBT1bNVnj
 YvQ44YSmfwkZJYZ77g5HgK/KHvFm/7Uwd8vfOYX7+qAIxoG2wH4GGdXqJERTbW88pmkM
 Mu5xaaPVXxWXuTv6H1NS3n4fKRl1HDod5m16mx/k2JczEsatJqeNLd2SDsk4dZQ5A3g2
 9AP1jmyVP3Cb228WYxSCkQU0IkWPyf59mcpQEt0Hv2JAUq2QUG6/Hd4HBC0H9p9VchY5
 X1Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330674; x=1798935474;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tmbX8KM+6bpRgMnrkhZP+2sx0TbA+5LxWtaxk4G1Xxw=;
 b=xTxuNj5u1Off2r5uKGaQ7Umrre7em+ZFIbShODUkpQe4HqZ0YyJSBO0IjcobeE+pUl
 dK0efJCPc3YY3ECuAsMbTpwY0Oay873w+NYRbARnZ27UasMMUJYfGhkcGoXTbQ9SrHY1
 XnK+4SrrdEWUFnY7UTpWrwiY8swzAvJKMpa89YMr1GML6ACQtviJzRQCFLMC29Pwbp0N
 LDHIzC+SHiIVgASZKbQTOI342SUt77O3jO1htYe7ZsV6dY6iLEBMKwEb7W56/RQvQGTl
 yWUmw8stmwGXeykcVT7/y+Tk1x/NtrqScDQBl95akOo1CBqmgEz+cRzRp48gaf5Eimqp
 p+jg==
X-Forwarded-Encrypted: i=1;
 AL+hErF2BBgw8VxqesitTW0ZVfLnCD7nM4o268fCOSqkXJaHK2th3xQsZmsy7iW/MshShofd1bQM4v8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHgAAPG5jWCt0a4d4jeh06F/75NS2GfkbelGRNrj5SJqIZ8XFyf
 eveIKyO2Gc3Xy891aG+swoo1myyiB3bE/LGO6uD1oXB840NMYwLdo70y
X-Gm-Gg: AZFdTZdExlbR3sqnRoPqmgFKT//iO8xZ5RynBfM1xwcIQBJItW6NNP1OySRlg6jsUj4
 UupUnWqE3KAc+5Nxm0nr9fNEoNS9KTBzUbaE1BUl7aeZZa9V+/EVEyTSDjkjazITjHlOaQxKSoS
 yhwLKjX3X5ueHez92XJWKG7dwxum1wnKRyC4gxrQQwSC2/WFTBDGPPPXzL94nKokX87nR90CMwA
 A9h08zINug5PRZD4j9v+NxCLj8ICSYHLL5uxu1FVVMwB7vpmPeidMMQeJF3LkT+o2k8RCai8swC
 I7QbcVF/VkUalYncbbSp1jzGPANqGJX++J+exdT5oNvO4WMxAI1dXgfdxm5WVe02zo9ZeHgD4lh
 S/L/6l7mEY8pvviQvtQ30kVtbiM6PSNbd86brxP3QqmtmOubbGIg1E5q9Jqs3ezFRDQVkU0Pduk
 29rSVdsmGYeFGD7YBbB+nbo0n9NqEY7KiWuzIFXIv9EniqLPGrrmkTtMxPiqmPECbvA2CTgm6Xj
 AwC5gfYD7KeFOAtuloGy2L8Qke1ZDoezft9R13HtVcu7fSHaGK/RIYAMXXXzi2E+jzEl7iHanap
 CSSVAicJzE9MWVDN2Mo2D/bwlV437a9b8QEmSjgurvPTNZQa5Y4sTkwltuaKMe9uWoa0ewYbfQ6
 E+hKVngMwZZPNWbh6GwfxsJHUNxicN9dMgJmJGUarLWeQlR3nAY31TMHJQGCbotIIvPJ4iHpbck
 n+bHIatC4r0JjNqaYqiVoVHB16zT+iNYB394ggcH9szhqc7uzMdH3EimU0yM2jKwKD+rUTx9QfE
 gI=
X-Received: by 2002:a05:6820:1513:b0:740:3e63:3632 with SMTP id
 006d021491bc7-7403e633d8cmr9302296eaf.5.1798330674283; 
 Sat, 26 Dec 2026 16:17:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:17:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:25 -0700
Subject: [PATCH v10 06/17] crypto: aspeed: preserve Caliptra hash update
 boundaries
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-6-923fb363742a@gmail.com>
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

The Caliptra SHA accelerator consumes a stream of 32-bit DATAIN words.
cptra_sha_update() pads every update to a word, so splitting an input at
a non-word-aligned boundary inserts bytes into that stream. For example,
one byte followed by three bytes does not hash the same data as a single
four-byte update. This also affects one-shot hashing when watchdog chunks
are not word-aligned.

Keep a partial word in the context across updates and write it, padded,
only at finish. Empty updates must not write DATAIN, since that would
insert a word into an existing stream. An entirely empty message still
needs one DATAIN write at finish to start the streaming state machine,
with DLEN left at zero.

Reject cumulative lengths which overflow the 32-bit DLEN register before
changing the context or hardware. Share driver-local cleanup between
finish and the one-shot update-error paths, zeroizing the engine and
releasing its lock and context. Also free the allocated context when
initial hardware-lock acquisition fails.

Fixes: fca70d61817b ("drivers/crypto: aspeed: Add Caliptra SHA ACC support")
Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/crypto/aspeed/cptra_sha.c | 78 +++++++++++++++++++++++++--------------
 1 file changed, 51 insertions(+), 27 deletions(-)

diff --git a/drivers/crypto/aspeed/cptra_sha.c b/drivers/crypto/aspeed/cptra_sha.c
index 0dc00f306f1..62d6955493f 100644
--- a/drivers/crypto/aspeed/cptra_sha.c
+++ b/drivers/crypto/aspeed/cptra_sha.c
@@ -5,6 +5,7 @@
 #include <asm/io.h>
 #include <config.h>
 #include <dm.h>
+#include <limits.h>
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/iopoll.h>
@@ -36,6 +37,8 @@ enum cptra_sha_modes {
 struct cptra_sha_ctx {
 	enum HASH_ALGO algo;
 	uint32_t dgst_len;
+	u32 pending;
+	u32 pending_len;
 };
 
 struct cptra_sha {
@@ -75,8 +78,11 @@ static int cptra_sha_init(struct udevice *dev, enum HASH_ALGO algo, void **ctxp)
 	cs = dev_get_priv(dev);
 
 	/* get CPTRA SHA lock */
-	if (readl_poll_timeout(cs->regs + CPTRA_SHA_LOCK, reg, reg == 0, 1000000))
-		return -EBUSY;
+	if (readl_poll_timeout(cs->regs + CPTRA_SHA_LOCK, reg, reg == 0,
+			       1000000)) {
+		rc = -EBUSY;
+		goto free_n_out;
+	}
 
 	/* zero clear SHA */
 	writel(CPTRA_SHA_CTRL_ZEROIZE, cs->regs + CPTRA_SHA_CTRL);
@@ -102,33 +108,42 @@ free_n_out:
 
 static int cptra_sha_update(struct udevice *dev, void *ctx, const void *ibuf, uint32_t ilen)
 {
+	struct cptra_sha_ctx *cs_ctx = ctx;
 	struct cptra_sha *cs;
-	uint32_t din_be;
 	uint32_t dlen_sum;
-	uint8_t *p8;
-	uint32_t i;
+	const u8 *p8 = ibuf;
+
+	if (!ilen)
+		return 0;
 
 	cs = dev_get_priv(dev);
 
 	/* update length */
-	dlen_sum = readl(cs->regs + CPTRA_SHA_DLEN) + ilen;
-	writel(dlen_sum, cs->regs + CPTRA_SHA_DLEN);
-
-	din_be = 0;
-	for (i = 0, p8 = (uint8_t *)ibuf; i < ilen; ++i) {
-		if (i && (i % sizeof(din_be) == 0)) {
-			writel(din_be, cs->regs + CPTRA_SHA_DATAIN);
-			din_be = 0;
+	dlen_sum = readl(cs->regs + CPTRA_SHA_DLEN);
+	if (ilen > U32_MAX - dlen_sum)
+		return -EOVERFLOW;
+	writel(dlen_sum + ilen, cs->regs + CPTRA_SHA_DLEN);
+
+	/* Preserve incomplete words across update boundaries. */
+	while (ilen--) {
+		cs_ctx->pending = (cs_ctx->pending << 8) | *p8++;
+		if (++cs_ctx->pending_len == sizeof(cs_ctx->pending)) {
+			writel(cs_ctx->pending, cs->regs + CPTRA_SHA_DATAIN);
+			cs_ctx->pending = 0;
+			cs_ctx->pending_len = 0;
 		}
-
-		din_be <<= 8;
-		din_be |= p8[i];
 	}
 
-	if (i % sizeof(din_be))
-		din_be <<= (8 * (sizeof(din_be) - (i % sizeof(din_be))));
+	return 0;
+}
 
-	writel(din_be, cs->regs + CPTRA_SHA_DATAIN);
+static int cptra_sha_abort(struct udevice *dev, void *ctx)
+{
+	struct cptra_sha *cs = dev_get_priv(dev);
+
+	writel(CPTRA_SHA_CTRL_ZEROIZE, cs->regs + CPTRA_SHA_CTRL);
+	writel(0x1, cs->regs + CPTRA_SHA_LOCK);
+	free(ctx);
 
 	return 0;
 }
@@ -143,6 +158,16 @@ static int cptra_sha_finish(struct udevice *dev, void *ctx, void *obuf)
 	cs = dev_get_priv(dev);
 	cs_ctx = (struct cptra_sha_ctx *)ctx;
 
+	if (cs_ctx->pending_len) {
+		/* Only the final word may contain bytes beyond DLEN. */
+		writel(cs_ctx->pending << (8 * (sizeof(cs_ctx->pending) -
+					       cs_ctx->pending_len)),
+		       cs->regs + CPTRA_SHA_DATAIN);
+	} else if (!readl(cs->regs + CPTRA_SHA_DLEN)) {
+		/* An empty stream still needs a DATAIN write to leave idle. */
+		writel(0, cs->regs + CPTRA_SHA_DATAIN);
+	}
+
 	/* trigger SHA calculation */
 	writel(0x1, cs->regs + CPTRA_SHA_EXEC);
 
@@ -158,12 +183,7 @@ static int cptra_sha_finish(struct udevice *dev, void *ctx, void *obuf)
 	for (i = 0; i < (cs_ctx->dgst_len / sizeof(*p32)); ++i, p32++)
 		*p32 = be32_to_cpu(readl(cs->regs + CPTRA_SHA_DIGEST(i)));
 
-	/* release CPTRA SHA lock */
-	writel(0x1, cs->regs + CPTRA_SHA_LOCK);
-
-	free(cs_ctx);
-
-	return 0;
+	return cptra_sha_abort(dev, ctx);
 }
 
 static int cptra_sha_digest_wd(struct udevice *dev, enum HASH_ALGO algo,
@@ -189,16 +209,20 @@ static int cptra_sha_digest_wd(struct udevice *dev, enum HASH_ALGO algo,
 				chunk = chunk_sz;
 
 			rc = cptra_sha_update(dev, ctx, cur, chunk);
-			if (rc)
+			if (rc) {
+				cptra_sha_abort(dev, ctx);
 				return rc;
+			}
 
 			cur += chunk;
 			schedule();
 		}
 	} else {
 		rc = cptra_sha_update(dev, ctx, ibuf, ilen);
-		if (rc)
+		if (rc) {
+			cptra_sha_abort(dev, ctx);
 			return rc;
+		}
 	}
 
 	rc = cptra_sha_finish(dev, ctx, obuf);

-- 
2.53.0

