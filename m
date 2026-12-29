Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597FA606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 21:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0X89rRYO;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ehLi2KYi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 34932606C7;
	Tue, 29 Dec 2026 21:26:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9CQoYknqIx66; Tue, 29 Dec 2026 21:26:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7F103606D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579618;
	b=LW3MM3PKidVQoK6OJGS4XoneYG5DI/ctzVXLUKhR/1R+qs61o0s+Q/QOh/ZAY8IFwjBQ
	 Wjjc7LEZ9S24ycMsKJ993kbp0jaknyfbRy3PeR8LO3+zUNiknTasdC6axzS+ztp6emm3S
	 yrgWOVgVo3D00yQX8OkPfFVdZDxBb4pzte3K3KzaP2l1CHIxWWP6gCfTmx3PdUw+pBrQy
	 Z8UdYc6q66GpByHSXq4an79WyRcwch6b6i0KwSE8NBOqk1ssWV0bJFJRZG6yYYd4hAc+C
	 35leDKGZ7e579hNP4gBGjP25Nqaa32KQawK75fr37YTgUUM1sXsLUq350LOFgeRztnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579618;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=iMVuRmzOjUn1qTqDeRs8PxTb/BOLXwXitWbWKfUH+2o=;
	b=pa+QEp5jXGxDskQfAua2QcyQ40aGGqB7GEVuxGm18bwapGXeiQ8S2W4RcJdC4B5Sfm6U
	 SPE727OedZb0GG+VCILf019buFB6BPjGvs0H0JbPCxR1MVKiplZ2alj+n8gad7UNLxgyz
	 R+3P2M6Ek3VPYf+Wxx7LYYb6L0YQmfA8T/8y8hswVhVm/6iavtoL8nOu/kdz6iTFj274R
	 ZznTH34oj3cOCAuLSOOcoTGjcINEjtag5cCAi47DIGf5uVuEP2Wze1tG7pMfREelcOgN4
	 W4wd9hy5WFxTpW3yThLQ2DCfdW6KpHGJe4npHHcaJUIJYuXOSmQrNsAUksqJLC6u1HA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ehLi2KYi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798579618;
	bh=iMVuRmzOjUn1qTqDeRs8PxTb/BOLXwXitWbWKfUH+2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0X89rRYOlvI9hwSaCGuYmRQfOoXZ/SgmmswIAzWqu/krGd09XiJnvagM1T4rl/V0z
	 wOuQ2jY0j18xiVgLylWczUCIJbM7V44M7mlLBEtB1Ub/ohKDHl0cyVp9PxBHD1Dl0/
	 hYYBhdMPttXvmFsxdi04esqMOVUbkHPiAN4m1LxjyFGggd1e+BoYsEado1GaJeBi34
	 7P4VmyUL80PdlGt/WsnXrLnX60rz79OLPAtjqE02CUoQVsZM/Yipr59Zp6LdRZxjIO
	 cVqT+/Wjh70vmmWswan6Xjz1q6mkeXGfQCi6A2TFCVHHoaV+gzPjichBm8p4dP2wXF
	 CRBvQeOTYHtYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F103606D5;
	Tue, 29 Dec 2026 21:26:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DE70491C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BFEA0606EB
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 477ZVXiLKZP1 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 21:26:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D4B20606A3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ehLi2KYi
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D4B20606A3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 21:26:39 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bdc09f8e68so58404465e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 13:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798579597; x=1799184397;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iMVuRmzOjUn1qTqDeRs8PxTb/BOLXwXitWbWKfUH+2o=;
 b=ehLi2KYi+Ro2W3vAM+wJnAtpEC2C7Af8WK5lVAb2Z2P4aJuAY8c1Z19MZVz0ZVJbjW
 wG2WaAyt9BTaYK5qwcVdO0DxdGR3qtFd2DiInlmOaoLP+qIwULroybStU8ETvovbvciw
 QRrdwNbuhw+fO2u/QFHAAcQTWka934UX3Ek41PRmZZRHgVrJcPOUrlrkcSwgRzRyCFHY
 5H0RKkHaMyHF1FLpsdTebzGaQvx3nwZhS1+7O8KN58vtzGMDzYRiP1Wjg9iGld2O2jRT
 lKrCwOpe6dJ89LwZ1ylpvQ70YAlmyLuWb0JFTCgEbEst6gO1X1PoxcyL2USDZDnai9ue
 0QnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798579597; x=1799184397;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iMVuRmzOjUn1qTqDeRs8PxTb/BOLXwXitWbWKfUH+2o=;
 b=k1YJOW9vii10EnyAm8vYAWG6+fM6nkJ+R1Skf+OAfWav89/Yy/NNqgB/JASSDiNHLY
 zhQyvJ3w3NmbHGOOKf60YsgtQJ5idb97i9/VctoUWyHRWpyHqUWJ/JzvS0kw4nOFxZIF
 CiAaRBvvDe6oji5WdRhJ8gVPCgPM8mfGw8q3AqvHfH4L5O114gBdqvUJ39tqr+gdDMbM
 UsbQslrNmWsg6YVQPmvliGgk3on+otYfp33D9sx50Jn9Lgxg+Lkj+0L9UjVJBiDVPpCF
 OJezvBenNopke+zg1b3g/FmSfZwpZMmDh873gZz94UThsm81fa2SMwwYSV1anM/C624U
 q2hw==
X-Gm-Message-State: AB4q+uH6K3QgJGS3SR8R38EXPaAqfkJx6Di2RIFrAbGnFrrQo66l3kGS
 JG+3S4xOOUjBY2QDA3UQCI1c1t5DNujTvxOTNeadOj4Hnu0WAo/m/g2taMyhpqlrt2g=
X-Gm-Gg: AZFdTZcGtUpCel7NxD+d0ZmcV6h4HIvIxBl4eYbkcGe4WnQDZSd/se5aVNVEMCnZNTp
 ftT+b8FffMFiKs3rPtrYIuM8/6WQk52vxLmzoDH+RvaUGynAEjWUFPJ9QvMw78Swx/HuqVnScRC
 y3e6g9pEynT9A9IH3Qkpg2TX9g5IE+U5m5oA3kLKiIJB7NeEu5hq8sM1S0IHld2WrrAoAFsfsl9
 t5DH2Dwhh9QWEbhsbgRNUhVUNoBy3HafnQ8DL+VewYnRvV5UsVuBR37Jw7wRzZPiaL/lS7jQQ1P
 i8x2bYtVoBKGTZ6zKGb1HpUY0EPDCiQuzhMJpflm35qpFuYZD1omE9MWTTIDLsPSxkbmg1jrf9s
 /qho8BY1L3+CKYCyoE7mssMOrj6KoVAhEMw4HPnxvn+cFNB83TpkAXbrUnGRHy439dXGIx4q2F4
 GyF/BtN4X8FBl53xPmH9Dv3jM1zpHmJyUl+4qD8zlHCFodIR/cQc+s12Miu/RmDhrF3GbEpWtl4
 3LPKEGPah9MGfjFxCSSEhqTUXhthkslKvIAL7jWIQ/mcYNauXFGkdp/X7cUe4Qca0c7SL4uE2f6
 KRPe9K/4V2tPOIqRq9hr0V9fcQHdefJGfNAQ2veT4UzILis+lj4uPefdG96CW8KZV7+ZWJ+D+YI
 TG1myMlLmFr+mDnC7Aqhm6X9J4cdYZ8de0thA/ew=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id
 5b1f17b1804b1-4bdcf8be67fmr366842895e9.29.1798579597608; 
 Tue, 29 Dec 2026 13:26:37 -0800 (PST)
Received: from localhost (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb95c42e5sm598498735e9.10.2026.12.29.13.26.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 13:26:37 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Tue, 29 Dec 2026 22:26:34 +0100
Subject: [PATCH v5 12/14] env: flash: Only mark a valid copy active in
 env_flash_load()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-clegoffic-env-flash-erase-v5-12-e055d9382a80@baylibre.com>
References: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
In-Reply-To: <20261229-clegoffic-env-flash-erase-v5-0-e055d9382a80@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Bradley Morgan <bradley.morgan@linux.dev>, 
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When both copies are blank, env_flash_load() still writes the active flag
into the current one and warns that it recovered the environment.
Check its CRC first, as it is done for the obsolete flag.

Boot with two blank copies, before this patch:

  Loading Environment from Flash.... done
  Un-Protected 1 sectors
  . done
  Protected 1 sectors
  *** Warning - some problems detected reading environment; recovered successfully

  *** Warning - bad CRC, using default environment

After:

  Loading Environment from Flash...*** Warning - bad CRC, using default environment

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 env/flash.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/env/flash.c b/env/flash.c
index 96838ca449fe..ad7ad8a39c1c 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -256,7 +256,8 @@ static int env_flash_load(void)
 	}
 
 	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
-	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
+	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE &&
+	    crc32(0, flash_addr->data, ENV_SIZE) == flash_addr->crc) {
 		gd->env_valid = ENV_REDUND;
 		env_flash_set_flag(flash_addr, ENV_REDUND_ACTIVE);
 	}

-- 
2.56.1

