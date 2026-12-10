Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF0D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KYULD70P;
	dkim=pass (2048-bit key) header.d=osyx-tech.20260707.gappssmtp.com header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nrcdck64
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 675CE81FEE;
	Thu, 10 Dec 2026 14:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 015pGRRIUA9T; Thu, 10 Dec 2026 14:23:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AA7D282012
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912627;
	b=M4daoFavyrGkPcV23TxkqwLVagpYugeOizrEgJo9cgGci1SwkGnEjkI+DzVuRh37uQAj
	 5DFoprWbUB1lhgt3wzAK7obyI1zRf4dEi7S9rGrdIHxhK+hAHyiLtSzmVtSaNReV/mi0e
	 TNpyktBcuPAAPFvaPy7iEV17fA72Z3gL2BKW3CLaDWlyeZmZFBQIk1iLLYCqeY6kQ8hX4
	 ebkd0GuMzm9ekA8kDwTGAXJkyS/YnURLZZK1DVZ+G76iQskWFsxw+ZBtr0eSK4WM/9xb7
	 +sVO7bFhBOucXDgwX8YTnVtZMr2+iBA9p8eLWQv/jVi5cdHfmJ2TU11ZORuzNw6xbcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912627;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T5OVivNRMfns1ECHNpZzjg6++mfqKQ+K7iN8L+DLB9k=;
	b=nlzop0+JSXHauqhDmJ347kQgJC4yn1GtwTGzhUCCjh0YnuOVjcrs55x4pnmwSxMKtOb2
	 yWKoSHTjUOe2MGSMXwuEBpPmgEhmLVfoXQ/35TYKVFLTo35TEv/ZqbInnw2VVqNw4rqeM
	 GrlHXgYKfIQI6DANc99Meg0eqSYiiUrXMinr+orIO5UNtn0f7Gxk3/0s4iBfSWnkyUhu8
	 kAjm8EN+Nc05VNQsa3TJKJlWpa9EWjYveec/eOhvIt2Icm3kD7LKeYPEjvLD0gGJkFstw
	 DtMQ0f+4DUZ/OlaxhmrNbvA3siQqulLKqwlF5YOC1IqRte7O8lqo6PjPe7YsCVxB5Lg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912627;
	bh=T5OVivNRMfns1ECHNpZzjg6++mfqKQ+K7iN8L+DLB9k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KYULD70PXIMDD9xjhH1TMkUyfYf0bckCGHhKb9nV1W72AUcB0+XTsxNrkJBWHhW05
	 a05D4w97rsMbOvxOfeVIGHK0iB7wqPA9IOOFDGC+M6+0UpszeHW6acUhlg8hbWjV0q
	 m04evd8pKqJhozzcuU3VepnoPsNbAyG8AKXGBMmceFDFOXbdU8ak1/hWr/puK0tFgu
	 14RCJ4X0ADHGTun3CzIB8BAuPbAuuFBhkYjO8kh97qY2qE+i3Gt3jmExrZdyEwaN3z
	 G5vkatqv4aA17Ap/KwXalJ9fqEXfMPEeH3eX0o4f1NAMKBIjbTny2Dt2n/mu7CJiXW
	 2bV7sgA/oNzew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA7D282012;
	Thu, 10 Dec 2026 14:23:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 054CB426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DF4ED400BC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cb7bgnCAdclq for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 10:03:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 95A4540071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=jpeixoto@osyx.tech; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=osyx.tech
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=osyx-tech.20260707.gappssmtp.com
 header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=nrcdck64
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 95A4540071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:03:25 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so9730735e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=osyx-tech.20260707.gappssmtp.com; s=20260707; t=1796897003; x=1797501803;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T5OVivNRMfns1ECHNpZzjg6++mfqKQ+K7iN8L+DLB9k=;
 b=nrcdck64O/7kDIu9lHEJs3W2p5F18Reh1tj0bRkfkoQ2J0MyHq1iq4+P4TPG6oTxMP
 5NaqsN1I6UpoLyPE88uTPkbX/iblVeeWm+k19oXJ4ujx0lMZOxTEn48MVjaZmhQLzWN6
 fTYTMR02kk8Rh1NwuiwfVku874wuQJz29RKYzl+Jk3/uL6R5XowlmJm8wBhPNuFXdsnf
 UEBtFOrjYkiLSJz2qojLgWwWEYoG/I3nhwraf4mODVDWqLUtRU8WP0qFncHbDsQJvhSG
 jl9UmfErmVpGnpTxFS8lFcH4xeTSumwwIOxn51IxGgbMT9xn15OxmKke1P6ItNENJsNE
 ahrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897003; x=1797501803;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T5OVivNRMfns1ECHNpZzjg6++mfqKQ+K7iN8L+DLB9k=;
 b=V9BFCQl1YC35+kjRdMpXdb2OjBdifZr5WRYELE0vq19xo3aWI2aAnU1djebUDX7Tjv
 X/48FmoOfQNZwFKDo+uZtYPN1GD7GrV9QO8OrVYQrMH+APhswpthx3ghb985kImAHeFA
 hHLr5VFaXYllt/mdE8tjhrz8nCL6rJk0fNPpx+BfepSH411M9UGf3uh6FRe9O6Jhp/43
 ZVUlFsqaCfpiTigsINxa/dr9JRb57fvaHE5WK5JfxOy2rJ2ialrInql7Fmzb5fqrcyjJ
 bin9miwQVvXWTq9C5YnF4HIAagUawhnvGgx64r6qr1G6MImGs9EXcHsyAJJsTUfSTS7q
 rvog==
X-Forwarded-Encrypted: i=1;
 AL+hErE1o1Sc8oB3xv+6ycOEzvByy6oJAeP6WuXh86TlhAMigKseiI8Pys/ZBoej46eAKWIRGDwkEtA=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z82WMbgI+jvnZfsj0iJSeHZuiFBGTC9N76S45VT12qdXVJb4Kva
 0zfN4PCHWbmWIozXNH7fnpkFE0NoUhKAPQgzf6odWv8VFAXB7UMqxBzo+05WP27z5Wes
X-Gm-Gg: AZFdTZfBqabtVVakR5nQdjLQkQmk3wkAnEzO7ocliL7LrIzY+09n/UfeYb+5RK0LQ/T
 5IyZ00cSS1ODt2zZLl6FujG6icUpfN5/0PNGhg0aey02/zwinJkBwJsOJOIApAd2eMo4/YeJury
 NtRBEKFYtjYRXSKtuKMA3cZcBzNPIfej1ZnZrMjxnMK5PWNdPEVj6H7ND2H+LV9jrk8yuAiDUAp
 VnoCL9QkpDCIicB2VIyfSHPOgPR0W6UQNgK/478mAGlxd54DLmJf/FggKDKJv31s1EbK4NrMv4g
 5MmZihW+jSSxlVatyCDxXbNdgvpoA+vqq97c9cvswS9AgAJUoSTiWlwYynTa1TKwu3mZsRFVgRg
 x2nsoajuUXIG1JMZWD37rZJ2Vj9opFFgNpO7v4lIdvt9QgCrSqyuOlXIGjb5W2rqmvLFEpUhTB3
 BJyC4r+ih4pM32gYvgvWtny8d31T40d/sgt3+NDhzcnsXcAAMHnfr809gHSN+ml9IeH/vzwD83E
 Z3x0CRVR3qS2qMnAgNuj1OuNLlHano0uT+xdvY7T79eTYrq4O9t54Z9WGc7CfUiSl/y2yfBRYKW
 +zp7geglTpEhvfB8add9BVAY2yIG+XZhPIb0ifrieBHguw==
X-Received: by 2002:a05:600c:a088:b0:4bb:6375:aa41 with SMTP id
 5b1f17b1804b1-4bc0ed372d9mr99428775e9.27.1796897003472; 
 Thu, 10 Dec 2026 02:03:23 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:9c5f:6f93:707b:16a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad0f187sm19836745e9.4.2026.12.10.02.03.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:03:22 -0800 (PST)
From: "=?utf-8?q?Jo=C3=A3o_Peixoto?=" <jpeixoto@osyx.tech>
X-Google-Original-From: =?utf-8?q?Jo=C3=A3o_Peixoto?=
 <joaopeixotooficial@gmail.com>
Date: Thu, 10 Dec 2026 10:03:13 +0000
Subject: [PATCH 2/2] avb: bounce buffers that are not aligned to
 ARCH_DMA_MINALIGN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-android-dma-align-v1-2-368fafc930fc@gmail.com>
References: <20261210-android-dma-align-v1-0-368fafc930fc@gmail.com>
In-Reply-To: <20261210-android-dma-align-v1-0-368fafc930fc@gmail.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, u-boot@lists.u-boot-project.org, 
 Igor Opaniuk <igor.opaniuk@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Jan Kehren <jan.kehren@emteria.com>, 
 =?utf-8?q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2140;
 i=joaopeixotooficial@gmail.com; h=from:subject:message-id;
 bh=Z4TvVPRdLvDxyPg1L/5kA+F8tuft6Dgcplv/9xbqTHM=;
 b=owEB7QES/pANAwAKAWwUoQNh0fi4AcsmYgBrGnjmbHoJcYHN16qxk4YxQ/F9hSMtGBRcdtpDH
 XMLbcQC/iGJAbMEAAEKAB0WIQR3celkhBiXawyoPAhsFKEDYdH4uAUCaxp45gAKCRBsFKEDYdH4
 uPz8DACPUpcZwEoxtXRFCvMP/YB/Btyy5/SlYm/w2CGVOBS045OWr6ijTgkS11EPDV6oKB8dCvf
 apSxEKS1MbM3a0nBGXoG1U678/A9JNV7YKi84Vufvj3uyYTTorlck3u7P0UtY25BXcTmYseJnAv
 qlLVMN6Eqez+D6s/twJCoGDTNyY+TWfs1EMfhJ9zqrhGNtbsTFHeYzF8DTNXbIfuhAmTb5O/xRc
 cV4grx169qXmcLrTZSQfTpgSPvWtozjnxr5n89cA00wXOAJNDR8QOKg0IodxGskAnZsYs9yfIYE
 A7AH9cUsGuNlEUJ8RjA4ECrOIpeQ1NWglPj2LNbCafv56xEdNgelmw2XFeuffDVTRf02zXUWyja
 4PxAtjv1FivRdd+Hru4pa6rTWayk1W1IRjhYkrp5z5SgcWtOfgZ+pjsIO1KS8b0Eg4Tk5a9boZu
 ZlftBJdq8GT5GCb5nnm3vCHW5g6nKp5aZhgLDhaEPwaX19aD7fk3z4Zrk+ZgFxshbt1es=
X-Developer-Key: i=joaopeixotooficial@gmail.com; a=openpgp;
 fpr=7771E9648418976B0CA83C086C14A10361D1F8B8
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

avb_blk_read_and_flush() and avb_blk_write() hand the caller's buffer
straight to the block layer when is_buf_unaligned() finds it aligned,
and go through the sector buffer at CONFIG_AVB_BUF_ADDR otherwise.
ALLOWED_BUF_ALIGN is 8, so a buffer from malloc() counts as aligned.
libavb gets its buffers from avb_malloc(), which is malloc(): the
vbmeta images, and every hashed partition that the caller did not
preload.

A buffer from malloc() shares its first cache line with the chunk
header that malloc() keeps in front of it. On a system without coherent
caches, DMA into such a buffer has the problem that the previous patch
fixes in the Android bootmeth: where the cache invalidation around the
transfer discards dirty lines, the chunk header is lost and the heap is
corrupted.

Set ALLOWED_BUF_ALIGN to ARCH_DMA_MINALIGN. Only a buffer that starts
on a cache line, and so ends on one after whole blocks, is used as it
is. Any other buffer is bounced through the sector buffer, as the code
already does for buffers that are not aligned to 8 bytes.

This one was found by reading the code after the crash in the Android
bootmeth. It was not seen to fail on its own.

Fixes: 3af30e4443aa ("avb2.0: implement AVB ops")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: João Peixoto <joaopeixotooficial@gmail.com>
---
 include/avb_verify.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/avb_verify.h b/include/avb_verify.h
index 2b5b24958ae..4844046fc13 100644
--- a/include/avb_verify.h
+++ b/include/avb_verify.h
@@ -10,11 +10,16 @@
 #include <blk.h>
 #include <mapmem.h>
 #include <part.h>
+#include <asm/cache.h>
 
 #define AVB_MAX_ARGS			1024
 #define VERITY_TABLE_OPT_RESTART	"restart_on_corruption"
 #define VERITY_TABLE_OPT_LOGGING	"ignore_corruption"
-#define ALLOWED_BUF_ALIGN		8
+/*
+ * I/O goes straight to the caller's buffer only when DMA to it cannot share a
+ * cache line with other data: the buffers of libavb come from malloc()
+ */
+#define ALLOWED_BUF_ALIGN		ARCH_DMA_MINALIGN
 
 enum avb_boot_state {
 	AVB_GREEN,

-- 
2.53.0

