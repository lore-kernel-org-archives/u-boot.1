Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1E4606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dv8el981;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAEWLK7+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCA3140E6F;
	Fri,  4 Dec 2026 18:15:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W-clnoden0pX; Fri,  4 Dec 2026 18:15:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 31AF140EDD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408133;
	b=QmP1Xt0julC6eoOxqE3TIQg6u6iZ7XmfKLq7AaHWJjdxnWXPwDU0LPPbXExJXF/vdJN1
	 POSFR27Dh5w3M2XraSDCh42mNuc9G33lpx1lmKDCKDDuEzoqijc01nWmfgHgPWOQ4hNqc
	 kiHlBO5eCYKEEHmYmShW9kEpaq74CUFVjXW8jM+lBRrkjOWdEox64BSsPTxPGpigG4IoF
	 y1kKUXbRBQa5SVFCOqAP36WluqZtG+b7X1kB0huU3VEXiFGkhKQTCy3waSD7BVyEBcYzk
	 g+KEGF78t0MEve/MTBX/MjB9IKSYbNsdf/ki4StaCDsh7zpN5Nhdz6YWoPdRmKGBWcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408133;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3b5Jbilybp5zskzJI52VbcaHXInsje1OgMksyE/dj1U=;
	b=Z9bdIcqoy6WdVIq6GqUhwDtWdkTLrq/MS0YRyGiBxLcO46GczuFXy/p6EjCboIHROuDD
	 nzxZwzRKqjjROalawnAYjRLsnPzY/7bIf+x10MmnyQScoBV7ECirab9zBgkZO2OEoyogU
	 oNhVBub+8llaTxHdAzBU7nw9y+gF7mkfIs5k33AaF0keMdQ39LTgKyu04LEJq+wpQcWFh
	 G7XfmNVx9TbBR+pxF6ukHVwdMtbH7WsbCOjx5yValvIHYOdh+rIVYJzOzhAZiT4ngUTdP
	 MbFbRfUaOvj4X0yZI/lp9xa7zxHGFNoEb4d4TRQOmtJtVPsSBFx9xKr4/dIyApaY+bQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RAEWLK7+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408133;
	bh=3b5Jbilybp5zskzJI52VbcaHXInsje1OgMksyE/dj1U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dv8el981pFUh4qvygpghGjvJqqCs2MDC723DJxsMtTJ03Ok89VpAHTEMmGC+fUk8x
	 Ry4yNlaifgD+Q7+yi0yYJn1PBmuOQwOWw9G7UQHNDy6PSHnlH9Ro9CXum2h04a5/Zi
	 U8GFPsqGM9nxNGMEcJzU2xp2EEBGMaOPvVitj5UfMItWE//JV+vltGG6IjkrMWe6LD
	 U2/k+HekNaHV9yHInmL+apQd/nE2Ho3BaxuQ6QItDfpqiBBQnWstmi2MBgMANp+E0F
	 Btl6XeEgJYTDbHzrImT+cxj68m8GESNWw7LkCKCFKcvC3Tq8SkcDINksQ1Zsv77y1q
	 skjAnwFUPcdVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31AF140EDD;
	Fri,  4 Dec 2026 18:15:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 843239BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6A0F940AAB
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ef7sJrrm-PRU for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:14:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8078E40A55
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RAEWLK7+
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8078E40A55
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:14:53 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso739998f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796404491; x=1797009291;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3b5Jbilybp5zskzJI52VbcaHXInsje1OgMksyE/dj1U=;
 b=RAEWLK7+RvqsZ7U9OFjK/FQ70K+IyW2/8Y0fqqfHvvbr+m+lW/RzKCzsvmnYHi0K+3
 6hVhxI0RNzwFUIE9UBMGlPBRAqTxThwVGW9+hhy2LsQ6d3QJZzjfgyRl/UEMPOQViDh+
 w1gsfi2y6sn40nM57PsRffZz6dTMeOaeYrk+vLwQpp1uMGvAS0YQMmYKVpQ0clD/K0bp
 G8RElQzdN8A755Kn/QGKF+v0aR6hCFqIYvixH6aHJ0oic63tg2tqxLMUSkGfwObeMbhD
 nrvvz3eA/mpkYCax9mbAJpYf4DTXTcU28G8KRunvwz2rTBIae1CSIMM+rNr/VThs4ZyJ
 Ht1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404491; x=1797009291;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3b5Jbilybp5zskzJI52VbcaHXInsje1OgMksyE/dj1U=;
 b=wc5hIF5Ncdoy4ALGwBLszBkJWUQiV2XV+znr8jWgY6dEaGFZZfU8LwF+iRXNxqztNz
 BUyXRG8bKiyViJ+gUjJguUk/LzMWddXDMd+PKCe2BtQmO1XIp4raNV9KbOKRXS5nePmV
 5gOxkA2vU4oVE2lZfU4+U5Jj6exl8vX6jifbymg/l4V7qB1n1ccnkj5G5AlXZJf0riky
 HVTvSmfRqRcQDOJvXAXC0poADx6NslVWNvSBxReMieMCZPFj7YTSwgbZ7REI6sm2w2SA
 nDrkggh0+LKdkRhCtI65aJITCRlXMfkdk3ZikSGt4nXo/dfBhnI1QQsqNrfqM6MycPnL
 KQog==
X-Forwarded-Encrypted: i=1;
 AL+hErGwnIdT995QPsiFw25TvOBYVCPdkJ9wV4lDDoeFwVgMcMtpDwMq/SMeXLO9iamNC1VaHNoFOH0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGvTQijSKBgRMzxDz0Xqhtn+r5qIK/9pHY4mgDlDhIqIRxrqWUN
 hS+cKrfz7YxdL09zzsepyNAzxLeRzj0pZBhJRAX0xSczGwk8epHuSqXF
X-Gm-Gg: AZFdTZePdz7jxwt79LLlSshERd8S1PrHQAcCnVopqT8ifkHmz7o/qv/NtIsG5D61WML
 StBU8NYhPdshcuHH7hTRuRH3pv49YhrjQO8v0a4GxODEMiLhWa+wyCATBoolE+wT+FBEunJ6748
 M+94GRhQrbp2bfGT2UjoV1b0SKjk+EeWMoHW6bmK58k6Ku4NP32lu/ZmRQkQcUnxvdOQCHcsb9A
 oEjOQ6L+AZxZCBaBFrrSBPINAuu42IFq/1OvS3XIboTvBbauC9k1U0b49Sl808cpk/menRnv/+Z
 lKxdH/nhyHBq4+ysaKGqiyrONEtPVNRbzD/qU3QLt9NhK7k2v3Z25p9pZh4J1CiOCQx3qBBr/v/
 zMhTZ41kQCht8HB+8QZlCKuADYLf0ljRqwisRb7VhufBsS76d7w3PvIxOdUu4x3qEXGz6hpWpDE
 TCBMgSiUcODSP2X2AfoPgjAnv1Scl7XTekXtrtdAw0N/MMqV1awLB3RDtB4fsny9rbz5wwWoR1F
 3yBAGlYGveXRYLPXKQDhFFNGyLgISqSe5SQ2/SqnfeF00GhVf/9WagAQ5OkhQ6r9LRPohgBxtRd
 s0Fdp8LLvWKDAsfTaoJ0gUmTEO0pkGkzHxhd0ZsHVXNRtpBT9G9VvGOfSGNJR/ouUtw4P/dgOmW
 DsGW46qYDY6K5
X-Received: by 2002:a05:6000:26c9:b0:4c6:5d10:b9d7 with SMTP id
 ffacd0b85a97d-4d1eced857fmr6022108f8f.53.1796404491222; 
 Fri, 04 Dec 2026 09:14:51 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace7csm5869388f8f.14.2026.12.04.09.14.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:14:50 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:14:44 +0000
Subject: [PATCH 1/3] lib: image-sparse: Cap the bounce buffer at 8 MiB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fastboot-nand-v1-1-ca2c67e58c99@gmail.com>
References: <20261204-fastboot-nand-v1-0-ca2c67e58c99@gmail.com>
In-Reply-To: <20261204-fastboot-nand-v1-0-ca2c67e58c99@gmail.com>
To: Sean Anderson <sean.anderson@linux.dev>, 
 qianfan Zhao <qianfanguijin@163.com>, u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Steve Rae <srae@broadcom.com>, 
 Maxime Ripard <maxime.ripard@free-electrons.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404485; l=1959;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=H2YKFZMiEnz/xtYIDWQM9KJLhD8qmJiWbs9vTHbpGHQ=;
 b=NR6K00C/GzwZtdKFxAUeuRwrkAxkfxmXDHdMJoUcVtjBg2xwFFHc26cwEV/FpSnUMaXEofTu6
 oplHx/ENAlaDCyC3NJOqk+GKhJ5+tvZ3sfeOawqCmZne5RJsowIJE/E
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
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

write_sparse_chunk_raw() copies each raw chunk through an aligned
bounce buffer of FASTBOOT_MAX_BLK_WRITE blocks. That is a block count,
16384, which makes an 8 MiB buffer with 512-byte blocks. But the
sparse block size is the storage's, and for NAND it's the page size:
32 MiB with 2 KiB pages, and 256 MiB with the 16 KiB pages of the MLC
NAND on the NextThing Co. CHIP. There memalign() fails on the 64 MiB
malloc pool, and every 'fastboot flash' of a sparse image fails with
"error writing the image" before anything is written.

Size the buffer in bytes instead, FASTBOOT_MAX_BLK_WRITE * 512 bytes
but at least one block, so that it stays at 8 MiB. Nothing changes
for 512-byte blocks.

Fixes: 62649165cb02 ("lib: sparse: Make CHUNK_TYPE_RAW buffer aligned")
Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

found when flashing a 1.4 GB UBI image into the CHIP's NAND with
fastboot: the first 30 MiB piece failed right away. With this patch
all 46 pieces were written, in two full runs, and the board boots from
the result.
---
 lib/image-sparse.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/image-sparse.c b/lib/image-sparse.c
index 48e5d8ee869..63fa26799be 100644
--- a/lib/image-sparse.c
+++ b/lib/image-sparse.c
@@ -55,7 +55,14 @@ static lbaint_t write_sparse_chunk_raw(struct sparse_storage *info,
 				       char *response)
 {
 	lbaint_t n = blkcnt, write_blks, blks = 0;
-	lbaint_t aligned_buf_blks = FASTBOOT_MAX_BLK_WRITE;
+	/*
+	 * FASTBOOT_MAX_BLK_WRITE blocks of 512 bytes, an 8 MiB bounce buffer.
+	 * Keep that size for larger blocks: with the 16 KiB pages of some NAND
+	 * the block count alone would ask malloc for 256 MiB.
+	 */
+	lbaint_t aligned_buf_blks = max_t(lbaint_t, 1,
+					  FASTBOOT_MAX_BLK_WRITE * 512 /
+					  info->blksz);
 	uint32_t *aligned_buf = NULL;
 
 	if (CONFIG_IS_ENABLED(SYS_DCACHE_OFF)) {

-- 
2.56.1

