Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED03606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 18:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GAQ4ElRg;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lD8Q9+8X
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 39A7786703;
	Thu,  3 Dec 2026 18:05:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bJhjoWmtyL1p; Thu,  3 Dec 2026 18:05:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 486D3866F3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796321154;
	b=Qxf2r6eyMC5B/ks8rrxPEXf1YMTPQW2C3q3y+BlH9FaO7vzTloP37uWUeZAXHJMsKsr6
	 GW1dcrLBSxELw/hjiGRSwd9cP/uK7RoTp4eatKEGySh1JrmuaRLKNH/I8rE3DFUc+GaOC
	 Hnqkl5M15Ro249kpp8zenK+XI4LWrkZ7J3FVzzMSgopcDKRgOcp6SpHD1M9GHRw8ecqy8
	 VlXWA2oaRnTCyENYZk+RyV+a+vjxH3cQ8tJc3sQF02h5kZxaql8jL3b5hpz3JO9k0vdQm
	 kUfLTJctXYiPvY+3u5MGFYNRkdt6exaSslIHK8FPQVdQ8HCd8z+IGxv6Sv3D/faPBhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796321154;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ie707Lyl3Xa7H09glHUEO+dApS2gP9R3tkW57w1bz/k=;
	b=AXO8QlQovnQbH4iUGHcnYazVV3wxeZxmGlUrvaV3eu59TBUO8j65SnZKsq9EtYLNG5sU
	 8TNbIfctOg+DHJ+mtENgW2/dxzh6UQMGQm3kbbf8ARqthDGtbuDlKIhLmPoqCKTTkxPLo
	 qNSj/1LH3NXwBbGt/CSImtzHhUYSp/R5sKyjA5Wiun2tRkcSBIwnfW/Udoux+P3MYHN12
	 D1xwp8VOuBnRcm+AIJXmDKPjgL65XJnY/GGqLBUO1ikMhBTSd24dg/5SERSA4V5yhwCfh
	 QhiHXCJTWSeXBq/yihvQmrfA5H07/JZ3JaV3bo5JiRGHBjLGGsdN2lFUNuWuBoUY9BQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796321154;
	bh=Ie707Lyl3Xa7H09glHUEO+dApS2gP9R3tkW57w1bz/k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GAQ4ElRgTePu5x4MYy9a7LeOBdF8bPaKkn/yvCYSFGCdsgqtP3i/hIMI26FBNwbm0
	 1z1pUeNyrheZczEtyjOhLDguLJhQaFZ8DJ8OHJWsagAnLWcP1nmy6nxfPNjj7rhW8P
	 LkY538++nrlcUx0NFB0vUmzcB3QcR78I37oNU3myKdwyy3CW8CdWtntWQw09MfCe/X
	 1NeKTwFKd23lVpesgW0To8Nv2v038hMP5ak5gRbTzkS+2cnLIjd1eEYolLxAK1C5N/
	 ohGlJCCrPgkCkQ52+wjXLimIct2cDqlbnbrkLwZJzSXkQTiuvtvKNc1wXTAct7pBLq
	 OMDp/aGleV0cw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 486D3866F3;
	Thu,  3 Dec 2026 18:05:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B496340D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A70464008F
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o1Lii5CKp4_Y for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 18:05:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8C33940060
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=lD8Q9+8X
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8C33940060
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:46 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso105695f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 10:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796321144; x=1796925944;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Ie707Lyl3Xa7H09glHUEO+dApS2gP9R3tkW57w1bz/k=;
 b=lD8Q9+8XW8O83Y7hVNwBbWt/RqX4BoYxAGvU1Tf8NYIHzlFOG+CrsBDY0FxGkdXjp+
 k6srDGKy3QybB+rJY0kBbAkUt6Z0MycM/mNPHm8md0iD18ulBMepyIa9An6BpT9+G0wO
 sHcZIEYnGICe2f6R12i6fLMC0gfZNJGpBVRvyx2HZT/50sfd0ZAyn8kb3dh7Fqltjz99
 lTZv82KmTKs5hftSx0wOX619rA2zjwIuvQA0cLIq8QnmS+Gsp2D6koKq59sTxD4ID8bK
 te5d5MPko75i3Uo8ztgMSLZItCTEOxJnYftgfTMMmuD+NNEjoXZTkMsg2uuTN7714UI+
 HNLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321144; x=1796925944;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ie707Lyl3Xa7H09glHUEO+dApS2gP9R3tkW57w1bz/k=;
 b=NY1AJhrP/EPj58b5tKJdovljZQ7UjakiGjPiCtmWGGB+2kBvva0k227q/jO+CbYRfP
 yVl+yBk5mmdTw3whXdvuoJYSr+qJNEQtZ26VxlBdllEZL4Ht/DbAfiG/pNICt6JEY2+z
 P+MlrU4IsuToXfASBb3o1U46NirZmfEkWD+pNwTV3rcwonmAyES2bx/CMcEQ6fKwxRD/
 vG7v03HDIamVsPGwY6k4xG1bL39niylK3EH/UKTOmTXbWHwvHi2a8gBCDOQrhGXfhcHL
 AqKbVRyhmdIisGXF0QVrA1Zlw31tFNrGA2gIdx5RPYGO27u9LLpSRYGs/1MDzvWhisM9
 hUwg==
X-Gm-Message-State: APuU4Z/iCD4NbUKdygBq+4og6uOSFZHZQzU8fYO2yBuc7E8WBMiWLt6K
 bfbE2jw46icSA+HIzVmrMco/oCBgLWetuhnfdjSur285fcAJ800MACJvDMMPWDawKyU=
X-Gm-Gg: AZFdTZfZfjoQfjQcFOv8Lw85QDEcxTUJkJtqSIqdVGvOHLeFgWNlVcukzYXBlnceciW
 izYEbCHq55zPxiytXaHPQwY3CWNEwpGLy0IS1FJXxFevjbyCxAumNjIJ9bLhqKfxYD05MmaETYb
 OdH9s7u80e0/SDY4K4vFex/TkJnF7P1Fj3kBCv4R0r8NR8f6mGSmsvXP50CMlPrRZ1wX6kpSVee
 8+QPCqqlt6tRaqd8HxohmOXdJobaAPtx0rxs6B0bXH/hPvmDiHPRoSyP709O+hF640/Allmlu8n
 B5SQ3V8UtgE+4n/bZ4kNMwtz+KMBSkp1JMSJI7ha+F7Sj6NzUxju/DfwAbJeTEZskvbdPhfzhkj
 VFYW+nsUbLDcumL1RlnrJi8V8Dl5zWHBU243ouxnRBA83WDM9CyCaPH3D+Tb/QT04a/RlE8XHt6
 8M/EdjyTwIkTdOEKKBeDICpMjRBbbRcuHWXee6TzBvvbdDJEDuQQYoZkWV8Hgh+LUnp3TNen7Am
 mGNZKL9SZLsaATUY/GRl18aFynDetT13Dfu+0I9yd3XBfw67ZOWhE0Vag5r9vRIY00FPlatBU9e
 x/i0RwVVHS59wsZlt0swkW5oSX2KKXo9wsM4X5UomFO+M6KuXiE=
X-Received: by 2002:a05:600c:468c:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bb88944bf5mr861122795e9.35.1796321144401; 
 Thu, 03 Dec 2026 10:05:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0b0esm638098f8f.6.2026.12.03.10.05.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:05:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/5] configs: spacemit: k3: Enable SPL support
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Udit Kumar <u-kumar1@ti.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261203-k3-ddr-v2-4-44ee34164537@pigmoral.tech>
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
 <20261203-k3-ddr-v2-4-44ee34164537@pigmoral.tech>
Date: Thu, 03 Dec 2026 19:05:33 +0100
Message-Id: <179632113397.1655575.3043472088766657273.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796321137; l=698;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=X1V+FmFKzbTkr5x2ofO/nh9gclXuDHba/PNBrEgGZzE=;
 b=3QYWuvbuakfzINhdvpT7LCUGVJLajTiybau60Df4fxHWFRfF6VQWTLzQJoH5K6s+vn7+xklNm
 jPSzRYdTJwtCgShce15qOeOX3cHGzdRDQYgyQ8uyy7Tlf9kw75tymOy
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 14:26:33 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> Enable the clock, reset, pinctrl, I2C and EEPROM support needed to read
> the DDR part number, along with the K3 RAM driver for LPDDR5
> initialization.
> 
> Place SPL at 0xc0801000, leaving 4 KiB at the start of SRAM for the boot
> image header. Limit SPL to 256 KiB and allow another 64 KiB for the DDR
> PMU firmware, placing BSS after this reserved area at 0xc0851000.
> Reserve 4 KiB for BSS and set the initial stack top to the end of the
> 512 KiB SRAM window at 0xc0880000.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
