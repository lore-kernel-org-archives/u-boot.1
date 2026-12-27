Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C475C606A31F
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z+9vn/iM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owqWu8NZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8516E405C2;
	Sun, 27 Dec 2026 00:17:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 93gdjODCol2y; Sun, 27 Dec 2026 00:17:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D1489405B5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330675;
	b=ZcWMQXBGzVj6Cw4yhOvttLRXmD14UfJ7RuZj7oMButbb61oI93zQIaNd/SyRL/KQxsGf
	 l/WkP8Y6qI/GzIcfFwqZResJrcaZY7N4+AopldkkllmSferBuSO8ru1FWB0RlGIUQc0Wu
	 hyh+ODkKlAEE1QxCI9t0fLILStEj5skDSMQKcdurgUeGf+0ZYtsw8V8d2kcBDeDpN/49U
	 7ioxLrn+zZfFVpBL8InisqBLj3WqAl/YwTPJgFlSODTGRXqKV+J+SMTbNW28+rBlEcLqP
	 ArYUuyQcshaSB23NFJw+qW9HgyMcUfcycZKlxbUajbObLFe/apoXcNR18yoMpol4XSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330675;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4NDd74hPJ4hcqhU6btsaPdAIsnKSWJLXLFnmku/+Xsc=;
	b=F6PadrIIx3rtdCCwuUHl5mLoJ9svk/9pm3AowYTcHBVGp/U0uVI+9N+BlOyZd3pR/Vfu
	 Jp3GEMzx1aC5Z0tdSwCqW1MM76iV2Nq0Ki4W54vQW6Yhx56K4wIKyvA4ve8okPRgBvPUR
	 GnU/n9K2vXU60nWnVI00Li4sN+U9Q1Eh5P/Su/EBltLpOEMJ+9TzakBT9V7zA9vZJqsZ+
	 iMaSuS/766MUJl6lV1c3E+n2vo+ob7nlg7QG9FISn/oCbSpX0w3yVpqN0CG7itjtrlh1s
	 FtUtWlX70P84iYXH5j6chcGaIAVgwZUYue8cmOShoKy/Vr01bzdk0dYrzzzeOINVjdQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330674;
	bh=4NDd74hPJ4hcqhU6btsaPdAIsnKSWJLXLFnmku/+Xsc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z+9vn/iMuSJiLzj8+2bpaXE0qbIPiwJ4yaFzJ8xuebPtd8WTYT4NNl+UBG7tC4nBH
	 Bl/D+9bkET+iztcEZQ9Z60q71MnSjkte+qQoU8kV951V1EIl6n/aV2R61Lqr6fR7OE
	 e8oj4ZXpayYmM4YMcMEX13Lhmflw1KTYH891IKLF9WvCjMvlPXNUqfBI5wVnr8Gwbg
	 amTej9847lHYYgrfjPFQ4DG0LzhsNsPjC9+TiN9Uj6tXtc8TB516HuGBKU+y47ToKO
	 FOPGu5SqOcWeJ7DZKmoKrQYU2RuTrQyVZPFQ+tWqzS2aGiMTPvAcVGupBRAEFFMpAc
	 CJy6KTmX3lwXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1489405B5;
	Sun, 27 Dec 2026 00:17:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CDEE266
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8F1A7605DF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Slkju_ZUEwI7 for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:17:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D7CD8605EF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=owqWu8NZ
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D7CD8605EF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:49 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-866a9a463b2so1739245a34.2
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330668; x=1798935468;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4NDd74hPJ4hcqhU6btsaPdAIsnKSWJLXLFnmku/+Xsc=;
 b=owqWu8NZU7AjfKAXYXhGwJlPDAUe15TKAZVukv5J5GQbVy5zulXxtK6RWrtTsvif0I
 oKyv8cMzim3tHYtSOj5c/bnpVrbIIe9Iyl5GKozheUOI25ote6MA0IHQKyJ0bnd2sQaj
 G+9A72N+rzPT0R16QA2NtkjUEOB9hBUpITciPFksuifcdI2Va/ycjlAS7WqdaWVih9eG
 DwZxeB5B4eynBcBmodIy+qxLVjxPnWiMf0N48oGo7JVN0EQXCNaLKy3sr0AF9BwxU7ZX
 w0h2XMuNwkhzdC4BrSwOdB6Q6ssGJyb36Nbzk17XXwV+azJcQqe7eqV70N8bSpehRe6+
 NGaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330668; x=1798935468;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4NDd74hPJ4hcqhU6btsaPdAIsnKSWJLXLFnmku/+Xsc=;
 b=scL4L9m1NwbPyMPALIuYWRxw4degWbMDpdkjVYqI5+89qvMrJcgcTpJNl/T4cQKaU6
 KwuceQs72MIU9LPFF7epFWj8JbZe/ND2OQHaMzjEEnQ5fSKlAbKPg4ohMOT80cXP6jnP
 GsTtwjitl/56NDFxWiTTcKCuNH6pExzsB6kK3wR+9zITOVgzhE8m11+3prQLg4/o2fvp
 KVWygryRZAM3/18Ery3tkRrlC6d1Luqj+X8t/yOesg8vcCKLQ9kdoqr32+s36sC31KFD
 Tph7iKlQpH07uY3RtF5y3cyEq6To1wmYQUKxro12x+MGI5JaKstshNcdRMxBaz7wynQ7
 6MuA==
X-Forwarded-Encrypted: i=1;
 AL+hErFqI4oNmvm9DBg2iI7b96vzkmKjfYg+P0w/nTgPqtPLeOMeqC0U7EFoKC9Pcg918FK+FqPGi8w=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGY+ddmR4kZlHK+xiLZP7GbfsPzq7hYdbd+xVlzfQviyqTN7Hp4
 FzmDuEMr1Lc6/n1yTWx+bJzvvWjAUx7FNBs9BA/BBdrmoDkk1S7jG1rd
X-Gm-Gg: AZFdTZczY+c6AQx9FSfABQPbaWXJAUrvZAJPHT5TXEnu6dhU80bJPv1HGXSW9XzMgqi
 EULY1x6oYNJJmHcrteHLX5DtrL72bd3ji3KT6h3cRyeXk5eeFlaCstlJzrYddMCzkBitj55HE7H
 cvkEbQ5DFFP2S3c2He6QvA4d7m4hUkm5kVeHD25v/Q1uOAylJSbJ4OHFQfzG934OkheY7qFIU0l
 OuAWNXqbH07by4bACDfPaYhBZNnvlRs/sQ1Y24ibywJOYj1jmLakGBZQuf63JgUynzqeNw2+Qgb
 UlYQSjxRvH816U2cncRb7j9bXhN5u+rNAQlE6VZCS5MHjOMvm/53lrDCFakKXpzSpuSedJScHlq
 93KPyYgpxFxEQTSzvM5WgOczYO3WQJmAFb0wDrxCf9cgNvKRt29rlZ1dJ/b8nUpbBW7DaPmkXUQ
 ppqZDMzpVJAKeJnRh4tCci5Lq6URRYh+KkG+j2019Ta/fGXx50iFz4WMd6Wn/iZmkBvTaC/zS7c
 8k9i8Ga2BFEzfie3BHFMOnjcb+zORw/JmzorewUhK/q1V5ubwbpiyHukJo6EnD2U9nA3bJTLuwS
 PtEwsqfpjhBZh3y4vkSLTRjDIZH0IcSZqLzGNc/R7pwKWWHBYLa34oPPYIJYh9Eg7qi7CeCPMlj
 9qGC5WF8O0d5OrjC3Sho7QvwML3AorBktubGLsFLLgJTX3XomvJFU1OZrFYaaAtGY9A4lGotdqq
 QAWVTP+H4HAtIxj+0k+sZNBt3+Ew7T4StSG0SEtZOUPSkg+JuYrCUnigghHmgR572d5S7fRS2/J
 GnO
X-Received: by 2002:a05:6830:2706:b0:862:c089:d895 with SMTP id
 46e09a7af769-86683d73d24mr14165861a34.0.1798330668482; 
 Sat, 26 Dec 2026 16:17:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:17:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:21 -0700
Subject: [PATCH v10 02/17] crypto: aes: allow DM AES in SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-2-923fb363742a@gmail.com>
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

The AES uclass Makefile is already keyed by CONFIG_$(PHASE_)DM_AES,
but there is no SPL_DM_AES symbol to build it for SPL.

Add the SPL variant so SPL code can use UCLASS_AES providers, for
example when decrypting FIT images before loading U-Boot proper. Select
SPL_CRYPTO from SPL_DM_AES as well, since drivers/Makefile only descends
into drivers/crypto/ for SPL when SPL_CRYPTO is enabled.

Reviewed-by: Simon Glass <sjg@chromium.org>
Reviewed-by: Tom Rini <trini@konsulko.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/crypto/aes/Kconfig | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/crypto/aes/Kconfig b/drivers/crypto/aes/Kconfig
index 7e1b1b2875d..254cb598568 100644
--- a/drivers/crypto/aes/Kconfig
+++ b/drivers/crypto/aes/Kconfig
@@ -4,6 +4,14 @@ config DM_AES
 	help
 	  If you want to use driver model for AES crypto operations, say Y.
 
+config SPL_DM_AES
+	bool "Enable Driver Model for AES crypto operations in SPL"
+	depends on SPL_DM
+	select SPL_CRYPTO
+	help
+	  If you want to use driver model for AES crypto operations in SPL,
+	  say Y.
+
 config AES_SOFTWARE
 	bool "Enable driver for AES in software"
 	depends on DM_AES && AES

-- 
2.53.0

