Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD93F606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 23:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eCOe5/NZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiRFllsP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8921D820BF;
	Thu, 10 Dec 2026 23:10:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vEAJiGLWSEv0; Thu, 10 Dec 2026 23:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3703A82099
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796944213;
	b=bHwDUVVhzwX6m94lraO3erE/agcfZeV5sPFvMBPRTrmCzqFjufs+Jk6xkAikQ/TOM5Mn
	 KE3i9OT3U4T8D3lxrGFuWoNkxDouJLSrrPoYyt4ccZgBXLjKrxkSPwIYpWS17PAXhpLFG
	 Al8aeFAC6XTfKeNVqlKwQr5KQMOCBws/e7ewh+se4/gKYdH6YWl2CpxR4nzfLV5dlksHP
	 FMQnQR70TqimrQCd8nEFDQ9ZPEsH7gGJwOMWLKU9wm1ls07XkqmyLhf63tBn9CB6uplkW
	 vuGqVyFDf/CP0/+JPcH1gjvLVd3cjEg0dG8tfYEIH5nwzD2m/9PGcEhUBlrvgipXDcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796944213;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ujV0foOvK+RhIFE1HocHKgAWvXgesuYhb6deRDsaKjY=;
	b=JzD9I/lEajZNqhd5ellN6QC76JMiHDBaTGNyGJDuJ8zZJYPTjxuM67IgzKHD0+PqaDZ7
	 917TvTvPyY4Jph0Up09B7D0sW4neesxVXMoPT2HGay9gWH6UFb3Y7r4G53xwC1Mnsq2q0
	 NxfwAV14yzKtbyO2PRKJ5rSsW7aIYVe1X6xJ0eKOriNDzn2ZjOadXhppeSstem4B34qU8
	 nWi8bj4J+sfVrDpYZhWq90ZVryT/+vX2Ept8k0dZkpKAFqcUbRsALGsjW66JsoCuenaPS
	 ZiZJz0mOWnxC5u3ZzIxS5uC2ad7qQti0yIyCNqHxqLNfSPMBAnjrwRI0VtgAlSfoCbQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qiRFllsP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796944213;
	bh=ujV0foOvK+RhIFE1HocHKgAWvXgesuYhb6deRDsaKjY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eCOe5/NZXlbt0O9zp2w2nBxUrdP7HDCWRMP/0pfG/422yeaC/3X47DPnDFsJ5bIBP
	 3hJ/rHuIQyVwtQGzDnaXVFZ/ZtFVFz/l8xw3vMemdPcVFdAzDg+J40WvhZbzUO9uhI
	 +aGOTwi5mluYVp3uvbbjhFise5XcrUQ4zaxUslVWTjp5gEYfDRZG48z8nPPnnZyj/Y
	 owEq4C8UVCeW6pZsohkFQ45yiX6d9ggX1K1/+XOQnx33L26pZ1GiTF0MNKN/ffVjmK
	 vfio9NPzwPY2VcroMpNG3ceUwAjs52BB9GrXR+gis2PC56ciQgODBzYFNQrk3Jftcm
	 RBRDVmkPMYvEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3703A82099;
	Thu, 10 Dec 2026 23:10:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AE47E317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D00082070
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLQH8HXHWklG for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 23:09:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 99B3882087
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qiRFllsP
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 99B3882087
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 23:09:49 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-4d198f1a591so94124b6e.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796944188; x=1797548988;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ujV0foOvK+RhIFE1HocHKgAWvXgesuYhb6deRDsaKjY=;
 b=qiRFllsPgaVdbTKXUNbwtcfcrJP6DWtSjhDfMeMN9XrikP8VfO5GBe9UZHbWe35QzM
 F3q0P+3Alg8j6rGwIXmyP1m0WUN9bAgLQZmQPYj/nCjRV0ysg+Mud5DZzkavqpl3NPGs
 oG610i7GvdwJtJRtCWugYPlHCm8JuMwqYazwVmzWHGWkTwkyJpNTODeDASaRBdV2kRyz
 vfFwYqH1NQ3Xh/5BWt/6n9Xf7swNj0VjOi/pD39w1YFLPpeA9aQqDiPbr81eQiolfe+b
 KI0sDxuTY9AYJzVUk+FifiHyy9tcvaYOLc0/tgXQANg/L1aK+KZouILmVljmNWLprK83
 FFdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944188; x=1797548988;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ujV0foOvK+RhIFE1HocHKgAWvXgesuYhb6deRDsaKjY=;
 b=BZDC0L//+ryAAUs8sITLzrxdI+OGhKvc+Nd3vNVWi3dn1GrlfSfVd+durbkVRsk29z
 xtMiKh2YicKhV4QtWXBqg+5cBdjU+7xMaJnEihXfWhhvfu64jemtL6CFqnX9EcrWUpDI
 Vs2Cqddm4ILdAodLLjoEypypDv6TgKHptR7WPtZ5WwUta7G6AD46L/evd7R8nQGEkSYn
 DjUtzisDWvUhlGwKRBWNwqYDLFzblEjK188qOuHcTqS2YVvvX+P+qwqgRMtIw0087Jmw
 x+2RPKSUrUyxMVeEvxdekODxzEKCzKpzeQ4v43dMpGjPP9YL0ShqW/ySgVHGIWcpa7Lv
 wI2g==
X-Forwarded-Encrypted: i=1;
 AL+hErHv23y0mQ92GDpIjS6vbAXT96q5k+k7mK+JLR1DbkYChcjnIaFtUtqnQy/sOSxaS0WVe5c6I+k=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFRIZ2NlxavgUk9QRfBHy7XWz3bv2aI8wBYKm0BrdTC59mcJdT9
 tedBfS1f4/CHDxJUiM0wb7zwnbPqXjWE7ro31080LPY3Oi9zgL1DyDsV
X-Gm-Gg: AZFdTZfeJh+TCk81EHghqa2pc0P/xSH59ZNLiYNwhbYD3FHB6AfiCY25hAkgXHY5/uC
 Fgs/63MakJRRws8S48HSxs5GJyg/D4oH+/AyJLfLI4CYRrgkZ9dmumsK4vEZkdTADwdgpVwmqrw
 zT7oVRCT7xGu11CEcgSB7pgiMiBOfXJo9d4LVApnw+gcFlqzJ90e4Gj6AZcmp4W4Fz07zMqX3Jd
 Hy7rRA/aG11D4ziC/U/kz7m0xYHWIx/ou96LBjlhNnqN+r0Zst57pnpWjhX9ePKoJjEDiu4eUYg
 BD/rrpQ0rOKOL2NZ8y0BwX9rSNNk+V/bpNlwXItCsBkoU7BM83dGfLgNdrX/ozM+eXTSCZr1UBy
 7WeBbU8EvOby898bdK6uZHsGoBBwOtniZdpPSjzobjUKKedeXKwrcS48ITkm0QvkezQyzo6qXwz
 Y7bla2t/fM2GGDnLI49cBEKBsrLPzbbpgnxE9f3JV7e0XhQezZGNrHAM387TQ9kJsHVmvEjyXyT
 Td9oTuXPzNcoiC9qCgWJyKWZHJS9Kr4MCTlc5FzSB3YwR+SIsD3HIhv/Aor8wGZ6UZcPGTrW5Ks
 453SiEMK+Y0I+hS+m3g9nMZo2+icJjziPwgJkA/W09A9swsrAUmBfumtEXGkX5gFF3o+g1uzkWn
 Lcee8nvHpQi5RTur+1zetvsPKKdf/WJbFzOez2P6uVkoyaKaVLimXZXCVZLl+UBV71VK0g3FV6y
 2eNdZj/4u/f6PW7x6qCuKlNLwKz4+R09B75lFT+z5/+NDL/7nVshSgIbH315beCp6GcX/WsLpnN
 CA=
X-Received: by 2002:a05:6808:1812:b0:4e5:a74e:d6c0 with SMTP id
 5614622812f47-57fc632548dmr1044376b6e.64.1796944188170; 
 Thu, 10 Dec 2026 15:09:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fc94f5f4esm246645b6e.13.2026.12.10.15.09.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:09:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:09:29 -0700
Subject: [PATCH v2 27/29] mtd: rawnand: bypass the corrected page cache for
 raw reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-27-d1da81f81c67@gmail.com>
References: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
In-Reply-To: <20261210-submit-sunxi-nand-mainline-fixes-v1-v2-0-d1da81f81c67@gmail.com>
To: Michael Trimarchi <michael@amarulasolutions.com>, 
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Cc: Andre Przywara <andre.przywara@arm.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>, 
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

A data-only raw read can return ECC-corrected bytes and a stale
bitflip count if a previous read cached the same page. For example,
an unaligned normal read caches the full page when the chip has no
subpage reader. The next read checks the page number and OOB buffer,
but not the access mode, before deciding whether to call the driver.

Bypass the cache lookup for raw reads so the caller gets the bytes
from the raw page accessor. Normal data reads can still use the cache.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 84a0af68cfb..6a5640a6e16 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2373,8 +2373,8 @@ static int nand_do_read_ops(struct mtd_info *mtd, loff_t from,
 		else
 			use_bufpoi = 0;
 
-		/* Is the current page in the buffer? */
-		if (realpage != chip->pagebuf || oob) {
+		/* A raw read must not reuse data read with ECC. */
+		if (realpage != chip->pagebuf || oob || ops->mode == MTD_OPS_RAW) {
 			bufpoi = use_bufpoi ? chip->buffers->databuf : buf;
 
 			if (use_bufpoi && aligned)

-- 
2.53.0

