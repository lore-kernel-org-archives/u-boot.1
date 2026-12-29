Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB12606A691
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LMjmQWVT;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YLcn2qZf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3CC8607D8;
	Tue, 29 Dec 2026 17:27:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nW2D3rmjQmR5; Tue, 29 Dec 2026 17:27:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 02444607FE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565236;
	b=b00aEUWWQUVRMDKX5zl0Yz8EZKkoA4tFS3EUKIdoSCcI8dns1TGEqnKcwevjfXuytiOR
	 xGTL39QcoZgicBsyVd2qM38NKG+HG3gKg9kigKT3nTsUwFCc+O93zvuVCQvsK2tX9A0pZ
	 oP9JCxx9ImWAna0oDGYgf77NUfedSUYtvEJ4rCgD42qVOSpZKL++FX018VVmfm9po10fy
	 foON5Y1Cb0GQMEgxPq9T0jiTN6mZfa6W30/QlqFltlvEDKhMSe0bYo+lWkKyrk9gy00J/
	 n3aNAdZPGx/84n4THouRPIJSjpqkSRMK1lZxMSsOAfvOaFjdo+0uzZHRjdR7aji9UCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OOPWJahNyZlOcohImmCTzUa9f565xWy+bQAh07RZSN8=;
	b=PxKdqOlipXjLajvLRZQuwgRYHOU7RZlYjOAZleiEP9SlLRfoWXQYVBIMFJRkbu2YqIt0
	 LfuWjVDz0QPwJAbpgmtPaOichz4YeAd0MUe54a65RY6jMW6ZFNA+iUyVov9gYMKiLFyzD
	 rPPB8H9t7L7y78HW7KqBQXxv65YZVXI+SRLgBoafP+ZOoO0TK4lr78cRzCag++At/uQzL
	 Dq6KnNybugH8jXrLcfZpgnnjY8KuX2ShGI5eBdooPcEXyY5QwZzreQNgGM9OBxbqU2Kuw
	 lb8pTww2cGfXYLslUQqOPp02aPTelCeiAQlXWwBxjT7ppTeM0EReivFmdjD+KUJvwiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565236;
	bh=OOPWJahNyZlOcohImmCTzUa9f565xWy+bQAh07RZSN8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LMjmQWVTuBd7LbpuXq2/BjA/qv/GK6xnqT4nlKlvMw/1QKt7YCG5ZzogspNgWKxxp
	 u7ZF6MTF3JZFvKX6Y0S1SRtDOzupcY9LYPVUzzd76aZBh2K1SKD/G89lH2/44cKuGX
	 eFRo06cRVi0NlWdv0Gcwk9M89fHGtBb9Z1RXdbiwGpkrVl1V5DDsn0M6l86yiqE7k2
	 DJ6NWLxuS/2tjrvw6h2u7kGPpH81j3uSO7wbzk9AcwEBfgjAN5evXeVe4FaDTUg1AQ
	 fJBrhMgOAeZU4j7tC6wHVge5WvvNuJYA6CTGGUeaw4Y4r6eQdDYRpPH5DSgFLDs09i
	 uxqaNZ5TylsQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02444607FE;
	Tue, 29 Dec 2026 17:27:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A047B1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 907EC401A1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hDkxLui1T1Vz for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org F0FB8400BC
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=YLcn2qZf
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F0FB8400BC
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:11 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4f151f8c807so3577030f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798565230; x=1799170030;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OOPWJahNyZlOcohImmCTzUa9f565xWy+bQAh07RZSN8=;
 b=YLcn2qZf68IQ+uKRjuIxleHGeIO4ch8rfZS18TIi/KYqes6kebd9pRKXVOKx7QQjH2
 ukXhWkrIRbc4KtiXJXaVkRbvhkIb6LZqRSaTOhwslBD+OAi3DhaoHgDh17rCJCcl00vC
 hhTB17ZkA/zZ+/2iO6ZeZPb694fGRBt73DUinI7qwVX8FqybkY/geZ8AhEUmfC0JhrDJ
 Ew3wKw9u4b28P6vTkx4iocHihHybxbFUB7g3MOSAOzof4k0TzUtNgZBVYdT/mlSnZSD/
 0NMpFJHa+WmRnCDiWCXr+JKjXK3bFobIkhyjKvAE4hBAnNziA5ehsCeKglueF6ABd1Co
 ZOoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565230; x=1799170030;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OOPWJahNyZlOcohImmCTzUa9f565xWy+bQAh07RZSN8=;
 b=FCY4kLIo0zZvEIOYxLB2K/BsflZXYHiHxZ0g7FYnVa7NkNjRlLEC/nXFqXE7tbbCcy
 FgiEFu/1lBPA3W6oiAHfuKrTFmh4rW2ZEqzI8Th7XJASu3FwJFmmteWtyRAM5Px/MuXw
 1/BqBC0tRhFru9OLpH8dbO3Dl9UPy5oHTbvHd4oEKvupZgNI8JtN8qJW/GnDX/Mxipbb
 n7r6+5kTPtHyXdlipMwnrGpOj72+CE8LCp8QajclML4E8hIEAlz6jGALO2m98sgLdyMx
 eXsyL1msiFJYZiCLOc8ERjlfFRp6zo6VjCNd1NnR3BFV6JLK/EHBkB5fkgxQgW4gSRGZ
 wVbg==
X-Gm-Message-State: AB4q+uE60qMEepKg9ItlJP5ZX+NEhXZVl0TrBBsclsdV4lOEi1Oe7TZc
 NsY9JH1mCkZto2KMGhHTjAjj5h0rdZQ8HjRJdp8AVWUgW4nsj7Ogj2/X5JYEquxvoVcsgI6VphA
 KIw6PKY0=
X-Gm-Gg: AZFdTZfJOkq3hs7f5HFZ7/JgTzBbiTvh+ypQQl8cwhRwkbHtBmka1IjEqL7evGB8zKd
 NIDMmf32vvXh9qfdwrTyg/HnD4WVFybau+s/ggG9LJFl97Z/aBQxP+qIiuGknq6rD6x0LFdKI3j
 IfX/SOrTPNufm+x7uRrBwFKI0GdDWSjrt1u/DysJ9YojCUXTIYQLUUvdwCpEPzewcZi8BWu1bF5
 tsrPvngB9baO4SfpaGAIa/6tYf+iGI0rg3VBuAQgcWjhMyh3T2gH/AOIHMPucR3BvX9R2P3ebL9
 0z+1qz7j99+sFPaF5fjKEdXy+TyBdJRxaUwW0rA/deZXIrFu2Fk0QBrY3DxCBNTjKUTv1UHD0fi
 vEK8CIG6+MiS2ktzh8X7GPSrfzlEyEY5OQnSdIiOXZ3NiZT/tbvfMbja81e73TcbCMBnBl/gwS+
 Uy/Y74cYBSkddQZurzcZM6fK/paZEpicCZHw3Bgxy3L2O6RMsHOK5mhp2id5r3TeipRGMtlecPz
 ezu2oURSl7jmwUlJKEr+0SdyzV5fGsSqRoWZ+1bqaqndd7B6T2367HV/FK8w4AbJ1NvLUk1ZK1m
 m8ni8dw6O3Aayt2bPioFxDUCoUqgjpu16uhsXxV/fp2Rv7YjlRDJttQsx1xLA+ZXsCPQitgO/Xq
 cp9SKwhj0EWmp6bNHA1N8q6Y4CRGT07ekqIClEmWsGt4y7n9p0csVwLaRbSp2ugKZojIDUMj9/Y
 gTBnKLCzyU4Z0qCMRseoH4ERLAh+iL5eim
X-Received: by 2002:a05:6000:4b07:b0:4d7:a608:3795 with SMTP id
 ffacd0b85a97d-4f00dbfc839mr38595624f8f.23.1798565230003; 
 Tue, 29 Dec 2026 09:27:10 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm49439264f8f.33.2026.12.29.09.27.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:09 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 29 Dec 2026 18:27:47 +0100
Subject: [PATCH v2 1/2] cmd: clk: Sort header includes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-clk-dump-display-error-v2-1-45f9c33a416a@baylibre.com>
References: <20261229-clk-dump-display-error-v2-0-45f9c33a416a@baylibre.com>
In-Reply-To: <20261229-clk-dump-display-error-v2-0-45f9c33a416a@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Qasim Ijaz <Qasim.Ijaz@analog.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798565267; l=704;
 i=jstephan@baylibre.com; h=from:subject:message-id;
 bh=6JEAuklVkcjVB0Atd5zkymW1dFjVPynFRCXc0YBTcBM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgphAWFBQbyQxHwqbCvwEwIl9NQxnNa
 Ewt+3w/AUXP10QAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QPpwIcTborxTnyl/8YS7yR1XoLbT5diCUnfqUG62hjqeXR1Fvd0ggv2Glg9b2zp6/FkaeCNh2HE
 on+h1P8fVRA4=
X-Developer-Key: i=jstephan@baylibre.com; a=openssh;
 fpr=SHA256:PPc8djUi3lnQXuiRHH4CZ/icbEYOsksrEsOV7pDEmZg
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sort the #include directives alphabetically.

No functional change.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 cmd/clk.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/cmd/clk.c b/cmd/clk.c
index 3c816a41730..43be9294676 100644
--- a/cmd/clk.c
+++ b/cmd/clk.c
@@ -2,12 +2,12 @@
 /*
  * Copyright (C) 2013 Xilinx, Inc.
  */
-#include <command.h>
 #include <clk.h>
+#include <command.h>
 #include <dm.h>
+#include <dm/device-internal.h>
 #include <dm/device.h>
 #include <dm/root.h>
-#include <dm/device-internal.h>
 #include <linux/clk-provider.h>
 
 static void show_clks(struct udevice *dev, int depth, int last_flag)

-- 
2.56.1

