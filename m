Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70788606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 18:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=khkMpvdJ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Gf3mzIRQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 949108657B;
	Thu,  3 Dec 2026 18:05:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EynH-0cZoRJO; Thu,  3 Dec 2026 18:05:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AF98F866B9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796321152;
	b=awHFGXJSKnGGu6/SWOcujEkrWm8es1e9OR8mF0acYf0cVrhxcOYK4nAxY1Eq4wTzWH7b
	 zZPh71iyh52EQ9jo8ARjT2M/EbCx2tzINcerbDmBvvLvigzRCmb9M7Dv+FarWniCrsBob
	 cBYcTNSfHsC9dBnf7hl6m4ylulfe0tq217mSZzQh7Sy6adI2TpVi3d4ioFf5FZWTRIUa4
	 S4HeyqH1orCIt1vvf3Uts2CyYJsYyo8I/byoaKUVOHq+FAxtvgezQFj+BZQK5yFZs1Hko
	 by4GuBzUuj1WRHLxYOCf8wWT16K0xM+nSeFLcrBmXCOhwiBcyggIWKTu+8+sG1xgvMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796321152;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=F+JIaL0TCVSvBC7Npn2IJJUrwHQbswl4mY1BRYR512w=;
	b=RXM+JT1+a0Plj0PTjQlifIFxO0dB+m6YfutxiRnfJ84P+CdeDwWRgu+baSt0SsMoDyBG
	 HJ9MYTS6Q12s0Y6EX68MCP+lCbZ2l23nnFvCXhjkmyhKsPnxBtLS7DKi+ri67FLSbkYo5
	 xKucovC6j+Ho8zT9wJcvjiv697rkfqzSzNVTh2HF360RFjQs5LQkeLL8pJs8vdpTLeiLH
	 x99ilGet0UjRhFLgEgrfgqi3TihT0JB1BuD9CP/5yKyfXHFK5tU1y1jP9y1dJ0Mkc8bJp
	 OIdhKh+UKV0zS8qiudNc+wcSoy7RJx0NS5OB5D4iNyNBP0x16xxJVXPOIPszdVLTQ/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796321152;
	bh=F+JIaL0TCVSvBC7Npn2IJJUrwHQbswl4mY1BRYR512w=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=khkMpvdJQj4YSwqBRqlI43oM7kGPzXOEyCp5hktI8jYfK3j0WivtMkSi2L7kQEXpU
	 87GVyhdXSlcLtseE8VdwyC7o1GlwXcLWOW+7HC53qWv2fVd20QiEtjJuYla/5iLI4f
	 8JO4eLsVPKs1xZ59oD/V/Sf3goW2XLRmV2q//MXN1GttG5wcFc5fGgxp9oK/rmGN6w
	 P6R9d6p4WfRIxSLpPIfyvaOcdQRfMm3yOf/BMxVWPN1HM944WU//fXcJRPz6sxK4Uo
	 vIafz7gDcQaDN4dbR6SRDHi7F1H+8taPZUtDorFnT/YOgcDGpes0ikUfwR1ZMXKt3e
	 hqqE8y2poRPrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AF98F866B9;
	Thu,  3 Dec 2026 18:05:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 83DA72C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6A449407D8
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1p5otTNvWW3b for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 18:05:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 89F03406C1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Gf3mzIRQ
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 89F03406C1
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 18:05:45 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso51511f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 10:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796321143; x=1796925943;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=F+JIaL0TCVSvBC7Npn2IJJUrwHQbswl4mY1BRYR512w=;
 b=Gf3mzIRQJ74VWzx261xp7dwL8PDtYtTZRbRKn6quHOgvfsUxz9h7K9cH4QjoddvN78
 Lta81LA131ZLRV9YF4VSFuOVgNaNOa4jy93pcyYO7qddmlNeZCxfsvZkAN39IGZXA7RE
 7Ffmxl+vzwM7tRx5f1sTTEy+XpX9PqfBVJAa/r4Z702Q4/F20qIGiInPXVXidez0cPgS
 SlAGj5XNi1Ic9YHUQPL4h6Ff2184M2x6Gfa30yXTZILpRc5A3Jr6m7gp8hz+qQgqp9AC
 y42JyNd3rnJaqfj1YhKNv7/sGnngWmNYw7V/kD7WOggjZB3ujNIAD8W/9dqCEJ+5ZcP7
 p5jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796321143; x=1796925943;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F+JIaL0TCVSvBC7Npn2IJJUrwHQbswl4mY1BRYR512w=;
 b=UlvWc62SAByCDdomib19F0rpH4siO6tO9fAipTw+WUwQcOLzp+LSE6RHPmbMzOZuCW
 EWQMUBp67ZJtidqMhylQINTOgBDemFg7+YVCEqAK3d7Bfg3QAdIuRYgJH9lvQAd7ldHh
 t7rpJn60pbjNZDZL0y+H86vh/pdmOz674l/OoVxOoRf4rfl+CMkvaH/3oOdyisOGiDks
 j6VY7MeBu2J4+5yFE+/FzRhQf38tIZEGuT9UTQhp8o3IF1H3Br5X50U/tpjUJ2QNzJiS
 yYjsgU2zhATparZ0o9Heulm/Fa/GiwRppgFihB85L/DYKEumMKsnp49GG+UP/vFR+6rO
 aQ7w==
X-Gm-Message-State: APuU4Z/7Jyw3kwfXlaU3OwOT6ozl8KYapH7G2uhN8//NPvKF5WodwQXK
 QnxlXoAfLqcBTqN3zrmr8t83pgc9ZFocfICaCE8KDWj4x8OvAUhuzkYYsipQRlrqN4c=
X-Gm-Gg: AZFdTZdiDoxTIREukFTaoBZbdU5Qka+AJnpVKyuaVQSPIaMFGoT418/t9QNpqVmEXpu
 2CJVk0JwatBBhXa0uUdnlDMs79obNKf2qsvfMXmVgY7uhuGyn78cVpnQ5PZXkhYmn8CkFy2kWYe
 VoBse5DSogYVenFV4sMNH4xHxUMVLA12QPvhj69+skgrdAG51OkyslG00n50gZk3Wdt371pfdPM
 5cw4llfFzLgLIuBeRN0UXbl4zL3icO/wm2Zsm5ANWHuKMGusfAZxFcWg7IEkYRUx5WpKyli9qak
 YlobSyUPFmnyj2EUsgvd1an7HeV9UazWs9BbW6cOVmvFshdiKtt3e5uVWxLLxEmdSHUbAU8zace
 2vr2gRvObAK+YqCK2plXf594KFdk13l992KjziWR8QxgdcXgilTiyYuC4rNSDm7bqo1DLOSzlhl
 OP840ySR9wCLb48CBJEh9h94iw69Max2eZXngHJo4r6C5ZeR0JzZ978P77nynISXbvGFzUEgixq
 5zlJ+UUlbmWFsW+BxebqMuDe314H9rHE6Ef6LAsD/eyY/eDn5xlJhkw1GG5ANt3ap1CTlAWDZJm
 U0VEpgQ6COcxFKShbOHcni4SUwdu1R7vyQ7V21ltKe0/6jzEKC9y
X-Received: by 2002:a05:6000:29d8:b0:4a7:dcc2:a36f with SMTP id
 ffacd0b85a97d-4cf4c0f7bcbmr4045886f8f.26.1796321143283; 
 Thu, 03 Dec 2026 10:05:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0b0esm638098f8f.6.2026.12.03.10.05.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:05:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/5] riscv: dts: spacemit: k3: Add SPL device and
 image descriptions
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io, 
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Udit Kumar <u-kumar1@ti.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261203-k3-ddr-v2-3-44ee34164537@pigmoral.tech>
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
 <20261203-k3-ddr-v2-3-44ee34164537@pigmoral.tech>
Date: Thu, 03 Dec 2026 19:05:33 +0100
Message-Id: <179632113397.1655575.9923447977456774970.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796321137; l=578;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=Hl3v03QqZKVeerT/cQkt8y4EOxFbUDPH0eF9Lv6WvW8=;
 b=kN7EwrTDBJ3SVc7KbvgvFUvBmR3xT6eNwG8/uC1mp5Od2lZbVb+1DSwosc8DHnTOtMLCwqbzF
 l4LuKdIMVHCAAvVWgBTeVkmLFNqrvjY1GbzycM1uUrfbfoAJtIF7Wh2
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 14:26:32 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> Add the DDR controller node and mark the UART, I2C EEPROM, pinctrl
> controller, I2C pin configuration and required clock and reset providers
> for use before DRAM initialization.
> 
> Add a binman description for spl/u-boot-spl-mkimage.bin, combining SPL
> with the external LPDDR5 PMU IMEM firmware and wrapping the payload in
> a SpacemiT K3 boot image header.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
