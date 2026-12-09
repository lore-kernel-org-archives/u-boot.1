Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDAF606A33F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p0lmyBrW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAb7i9mE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C68681275;
	Wed,  9 Dec 2026 20:46:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vD8AqnP7msyz; Wed,  9 Dec 2026 20:46:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9520881E75
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796849203;
	b=pRDm49McjnW70Vuj+uRJ76ICUdY55k6e6m4h9IYtNGMEhDWupHlG59Kaf04DBjQuZehr
	 6uOw8S++biEE6KQ7ctnhIQ440XPwjYDRdXSfA0RyMgKaDdoVr/aOsonvETJ3WUAHBpy8s
	 sspnF8a8zap0grsuTFnUnhNog0csClGf+S1Ayct751mZX4r9P1IlyWuatXvzkhtq/ZgsS
	 OiYAfkkcOjZmXDHiRcLgeQHHhtQSZdf4b/rlXYLZABBF+Q3E6SaKvCOCo/2SnL9gGBG4i
	 ggiWUKH/uD7L8lzXavBXNaGsXhwocqRsP0F3FYd+BntjaqTEySiiigFvc5AaGjdZxfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796849203;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ClTO+lI4pfIq/IuYM+QsPdFNi3EdpVjEKThSDKvZiUA=;
	b=kE2OpVsX8CHlpWsjlngd8b1m8USAkEZIXTGMv4n8Rv1+7DW6OSFsBGdjuLGiKKGk/jEM
	 p0BIbIm6ZTBBvMTrCE0ZWTlVmpoR+rn+Yqcs7NRtv/wjKHQGSdpAIITIRN22c5vRUmrxr
	 BiVgAlN8jOP5TYMadr/4f+fHVtVZb9gb2v9hvZOpNcKJLFZ9acijZg3UG2c8pJs729dY1
	 OOB1WHYqr1XNwnAqykcV90ChfkKGdMdZC0b5t8zsI1Thilh+k+6HMjI0bXHHYCW5P3pal
	 r4ILzI0IFPkGaSQhlkXOJxNUBCS+JB2+CyRUY8S5hpzLWmPWurEGBzuuyx0tL8/a6rA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAb7i9mE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796849203;
	bh=ClTO+lI4pfIq/IuYM+QsPdFNi3EdpVjEKThSDKvZiUA=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=p0lmyBrWtcd1RV/R7CkMOo2CksNcHRfvDnH3uebBbzPiazrfrta8fIU9SZjBUk3+0
	 UUo3eBBJnc5GQu3EYnPTGMaTB7CMZbtAUcoEP5hEFHwQHvzrVzbFHxPUirW/bqVI8L
	 1mxtnludqreWsMNzQnxbMngxK1AGpJQ66rZtEbaxKMk14GA4zXKxG7R102YGFM1+gH
	 oN8XssRuGXbw7mHxdtlg03rpmbAw/9zS788z6mW/dW8StJwof9kwe6eePqe0ZyCEOL
	 FzJUpA3oHCOIBe/ppgz3ovA7aH8KJ+LCTB2HjhNb4Bl7LDlTaubV7ntUa+sHRPcySl
	 6IgJcLmrnHQnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9520881E75;
	Wed,  9 Dec 2026 20:46:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 74C2E372
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:46:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5A14281E75
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:46:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DrB4rmn91P9q for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:46:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9407781275
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BAb7i9mE
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9407781275
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:46:40 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-716d052dc23so664387eaf.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849199; x=1797453999;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ClTO+lI4pfIq/IuYM+QsPdFNi3EdpVjEKThSDKvZiUA=;
 b=BAb7i9mE3BseIsWOB8rh/m6RUEx1MLvKNBudcbAzdFKrF0MQO2oo4R0ZP51xPZDDYv
 VV3j/eTpvmmO7DImZ7xoBwuf9EwgI/+u6uv2kHT2XEMH8NenzCnaiBcWF4ZK4W15d0Q/
 Ja/R9aDmhojl4a5Xop4Srrs+6wN3oOaeha/zoCIp/05x+bmC3ET8Sa50PRoED6ShPKJy
 /NkoOBt1ojptLRmGlCF4tJjllHbZ4xP526dpPnffKbqbZqGu6d6mXvgkdFObhYEDd7GQ
 8m08NQqZsslBdii0DJx7P9J2e/fXxH1jm/msp0vcWhlFBUF9bXY8hIvvoD+te3paznBQ
 fTsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849199; x=1797453999;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ClTO+lI4pfIq/IuYM+QsPdFNi3EdpVjEKThSDKvZiUA=;
 b=KWJAQ67hCS62WzzmZrABIvKtPzOQok/xOgvsfcPzGqF7WcQ8Odv7eKv437X3P7Re1x
 pJLh/GpfSA6P+ikUNUmBZQb6vRAxiy1io4Mi1PocumQXWKZVKOaZY3dMvIilgpCR2M3+
 fL0wE1v0raqwDwCJrtHONdNL7YHGw4tsrstN8MpdOQ321kZJGgSpAHOqnndDRNcY5jCU
 E9oTQIwsidc1Fz0mHhguWhW4FoRPfZrd2KpHITw3pzwor95GKfSQYrz+YEdlHCO0ib61
 eqEdhvyJDUGDw7DqxxmOjy+caiwsAtcFs5TfgJfCYFIQCEdsrH8F5lO7QTikx8BsT++m
 Cf5g==
X-Gm-Message-State: APuU4Z+XuBMXOSXzqT7IZoWuTVZpWehIjtVqctrLQAfwDaNXbHKB4qWK
 PMRRGxX2ClLbQ9aYpHJEy+XIRiQ7QWpFY8lM19BFH+nBEE8HWofGAzrZwxFzcNTy
X-Gm-Gg: AZFdTZdn5cWLsK2w4sEksRujVUvMqUaldka2NP1Jloh1YXZ+5sUbMbc0+UqB99LSq/p
 EPkENIJWp6p1Jy9O1Rqgp6riJwH7I7egbIStMUURQeL1KlO5Lc9x9Bg8eHufYGuRQbNOrQjEkUY
 RwD/R52TXhRjJLYx5HEdZusATnCJL/63U/GDITB9gZ1Bk593NC/FeYI7HbZpZuQQV8PCCQDnaoC
 xgykkr0TYK78i6wZGWTkGTkTPqq+Hnlhi8LtJi/CJlSgLYRK/7xfra6sLu6EvS/GLg5JjwC4l5F
 RFfIA3EidiH3ti6TVgOpe/NH9h4VV3gGqHbAGVD8vTgFW+cNpd7wAD23SnSd3R0Ch+1W//JZ6LH
 WRCHx/MPiLTAzImBMWgiv1M5TvCe3DCFvfwxev9TUsN+QSM9s9kL773HKgcaQpB3DUElv6AYK8B
 Kv1NyjZvpY+Tik7Llhf2bJgOBik8hwToqdMKNPppqc+sPriE0AK4rtx0Car4X+I3XZQJalBoCsk
 XedPsb4ZLxVZ9znCsbAHIMKP8s7eFZiFcfC21QflC83cBK3+4VV7/o8QneLkPfafQUvyzW90WoA
 2lNoKatInRzoxFWzltlKJZqnoHGFxkcxT+eRqt7YQeTGKyY4bn5pg/nwCx3T0pHpnKLZgumlF72
 h6/XAt8+2m56EtP2JK0kuiEtMFt0KEI7P7W0mx1TFZw0TOrJh2HeEUjfurxxttBE2h6+gUq7gsd
 HYFmsa1gd8+emXYf7GnQhUTXfwa4UMoNPWy3Tt7EvcKrc/7eYovMjPfII=
X-Received: by 2002:a05:6820:1692:b0:71b:bfdb:69c5 with SMTP id
 006d021491bc7-71c29c20856mr3085448eaf.53.1796849199143; 
 Wed, 09 Dec 2026 12:46:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2acdb6adsm3352400eaf.13.2026.12.09.12.46.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:46:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 13:46:25 -0700
Subject: [PATCH] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-999b3cac40cc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQrDIBCF4auEWXdADZG0VyldqJnEKdQUx0gh5
 O417fKDx/92EMpMArduh0yVhdfUoC8dhOjSQshTMxhlrDbqirL5Fxcsq0T2DksYxlQXLX1sS6w
 a1Uh2npTtnfPQMu9MM39+F/fH363xpFDOLhzHF5UNfEiEAAAA
X-Change-ID: 20261209-submit-toshiba-tc58nvg1s3h-id-v1-08e6fd063aab
To: u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>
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

Older Toshiba 2 Gbit SLC NAND chips return the same first five ID bytes
as the TC58NVG1S3H, and are therefore identified as one. The 43 nm chip
on the Seagate GoFlex Home, which returns 98 da 90 15 76 14 03 00, is
then set up with a 128-byte OOB and an 8-bit ECC requirement instead of
the 64-byte OOB and 1-bit requirement the Toshiba extended-ID decoder
derives for it. Data written with the previous layout can then fail to
read back.

These five bytes describe the density and organization of the chip,
which are the same across generations; the process node is only
encoded in the sixth byte. Match all eight bytes the TC58NVG1S3H
returns, as most other Toshiba entries do, so that other chips are
decoded as before.

Fixes: 1dee9a4539b7 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/nand_ids.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nand_ids.c
index 966972beca2..a327695a62c 100644
--- a/drivers/mtd/nand/raw/nand_ids.c
+++ b/drivers/mtd/nand/raw/nand_ids.c
@@ -33,8 +33,8 @@ struct nand_flash_dev nand_flash_ids[] = {
 		  SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_512),
 		  2 },
 	{"TC58NVG1S3H 2G 3.3V 8-bit",
-		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76} },
-		  SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, SZ_512),
+		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76, 0x16, 0x08, 0x00} },
+		  SZ_2K, SZ_256, SZ_128K, 0, 8, 128, NAND_ECC_INFO(8, SZ_512),
 		  4 },
 	{"TC58NVG2S0F 4G 3.3V 8-bit",
 		{ .id = {0x98, 0xdc, 0x90, 0x26, 0x76, 0x15, 0x01, 0x08} },

---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
change-id: 20261209-submit-toshiba-tc58nvg1s3h-id-v1-08e6fd063aab

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

