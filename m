Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12555606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 11:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bdlr7ok5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8cdjE1/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4856406CF;
	Tue, 22 Dec 2026 11:14:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dfSR2HFg0lTc; Tue, 22 Dec 2026 11:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F27FA406D4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797938065;
	b=T/bx77MHzbrtisH5r4PwJLNl4vYBi6bd9EapcL/cDZWA6KILJJ9O3Doevw16qF0tM92j
	 pccXVWavMzIDOiQcKTPGSGBdlIKFxmffx7a7Y7LWMXGsAAj4+FC06t3t7dG3SL8RZnGXX
	 OTS1IeWhJpv2cMCvx1M3JbWS1ffeyctMxwmFVCu/Km5lz+aFFScV3F6Hiunv75Yv2fmvo
	 xwOgKWKR/tHuapNFCfuLaDVei7/v/NgD3fKG3DEn649jxSy6LQ8QUUeuML4qopYDnGqmW
	 chLwSvt+fgUKybarTe40SFieNsr9phL+I+J8aEFoDWivdUZ42VQsfeQNc832O4dKu+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797938065;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EQvN4Jq3DTkU8KQlkGzDWh8XVsWRlo9v4FFZGS8HMjo=;
	b=Hy0m4F31ScTFMWgCRt2iJSUDSwPUKKF++lLzo2uHWr925edY7T7IyOV+3GAp8ZHXC8uB
	 ntf9/KH84wcTqNuC+F+c+BkF4yRM50x4jXgWnJr0wNze9tMQ7WgTbzfPXPYjxG7wfAkIT
	 SF7GX3X85pCijasumUE46wri/h+kotqazNA366vhPn7zP6U+4cc8doS8zA76+doYFNPOG
	 xMsQDAkjNSPI6wOhXIv24+VXjqFq9lIClXlm2KiIwLiDbcsOtoXjjawOIV+CVmKeByP1A
	 7fW3BYRqIFPDsOFdqOHBgIgX8t/odfrNq+avZepsNiXJ5brv5Ee6OiS6ACOhVhd24LA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m8cdjE1/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797938065;
	bh=EQvN4Jq3DTkU8KQlkGzDWh8XVsWRlo9v4FFZGS8HMjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bdlr7ok5DyQUeVfp3Bz07ueBM2ufHcCfKkAXlkzYjgLjA7vK82RWAP09BG6N3KEOn
	 0o8URuJZEnJKqIDDOomEprnpc7aF0jYn/Bdul+jmS263dt7aNKhW4cJ4D0w8vw0EMR
	 KhY9/g0rdSaJ1T/1Q0zfvBnykNWVaF3cudqrQhw5JJjWNDNq5bU0E00y5IFp3gNj9Z
	 EmNaRi2Wh+LdGr7RS39j75L/qVD67isSTvnjU2UK14BeFl487LmF+G6QWYHSj65KFM
	 k90ZCH0SylfvZWjXmP/77SlN3YM6pSybHKkGM5UpAD41c1mDa9btAmgn1aDEVkDGcg
	 gW+J4WSNsbrMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F27FA406D4;
	Tue, 22 Dec 2026 11:14:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BABC9DF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 11:14:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1E48B406D4
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 11:14:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q_HA_LAZ-vds for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 11:14:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1F5EC406CF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=m8cdjE1/
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1F5EC406CF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 11:14:22 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ec69f21c42so439647f8f.2
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 03:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797938061; x=1798542861;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EQvN4Jq3DTkU8KQlkGzDWh8XVsWRlo9v4FFZGS8HMjo=;
 b=m8cdjE1/S8pzC96wy6RPqh2Qf3Jp52cRTIP+oAT4LYqyhIc/myXj1FC8Hzj9FCo5qO
 lJP6gkdPxoJ9MJsRKuLD6Pj9NQ4N6WXvItScbqzuv5ZZZC80fiyaODXLPnJM3Nxg/bz1
 P2lE+bV7SdPRyd+FYQaSH0xhQyVlaQmgGGqgu7OSWeUGc4uEvRD730aoQuMqauako2aB
 EHwmbP3/cPJ/2GOgPUV1OxVwrfYfBCtGSio6/b4FJX/McHIgTk8UQ0NOMYDPWpeBQw3k
 rVDVegQtDK5Wc9ENFZMmOhqGgHM2HiXg0QlwCFGJVXcc4azcy26JtqL44eCNhVuUB7Ka
 GRLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797938061; x=1798542861;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EQvN4Jq3DTkU8KQlkGzDWh8XVsWRlo9v4FFZGS8HMjo=;
 b=gyFDPh5Vu6nvTRxp5tdKhkl3VhAGnmpzDkMwZ7RYwibBcSafXSrAE1fdp7Thgx01zz
 WSDr/f5LxGNm6kiu55edWjTVvcgR69kFSlBCiBN4qgVS2naxRtrTiJGegvqe2BQ9Elam
 wkIigmMN2R63o+VSrpyZnzl28y/2BzpfU9mkEiHCjHGVnSnlzSJ9lD8EXwuHjOemdggc
 jNuoS4byZkFlhC8Fqfs7x7zfrQE3UaAnefzYQuoALI/1CnFxhmamFVl/mta6U1VLR5Ob
 G9SQhLF0zt9+hFJoo4zZI2r5NhSAMHxRH4jxz4fkvxHuLlmDLT4iaDPgWcwlUYsh+wuH
 8MWA==
X-Forwarded-Encrypted: i=1;
 AL+hErHS/wO3+NulkPh9LaRG5JgPZlkDYAsVcShBPkLyDsqvsyqcV2cZUQkXAU10geCc3MoLEDoLb/U=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFfOEP5KBNO9j5FtlDu9UV6Vz1lHG5Hhf0aburs0VJXE06YlwNJ
 YmP618DBTCLhu8rPEmIGTIY/vE9uZ3zyrsxQHFhXgiddA2qE2QXCvOcw
X-Gm-Gg: AZFdTZfytR2eHqBkbRZrtnZAYgDA6826rZvbIRQ/CJZiOaHTqMRunn7vH3oxhrWyfJm
 SjimNAVPCqLKEgaMuy+rmxIGAPSJ+s9qEr5nnxNQbNr4OvKbWwa2he16h6EKBgPCN1JU/cm8N3C
 9+Lm6Q3hCECZuL2S1KTthXp1n2yWqmoW56pw8UmaWa98f47ZdDxWqq7YlgEU0NwRRGR7mI4Vu5o
 W9fBTb3sBgTleUZ5iZ50OVxbi/Td9oS2PG3mlx+eCuEuur8KTMb7wFqcEZs37tFZVB607Wpmkq/
 LgsMcMsk+5V4B3UP1SXnLUYvVO+aVIIDGZ+iuNg8RlBpuEtvNQ7d5YP4l8hKyidHMLIJ98d4920
 NEqBlH8zKxY1DsHRNIdl+LtGrHFFEh5bb6s4xBxRxvErLK0tRPXubjRErB9sm8KZQQm77+T1o5y
 BInUxHh8CX+Q8fS7DCxxnQUsOODTuj5uyEw8OMj8/t6OGCTsQVJkYeh64KFbrZ8zwfMW1eF3iEH
 5glXB8fa26GcgLfdPd3ktJuaFC+LXuFxS4waqPH1nCAqY/CJBPgcvtVM7uP+xO/NV9zG5RYCoaQ
 BNsDODweI/r++vEQlAQ8qig4nLR6Zq6//aX8/JlcEqGz/D1Gt7XFUPIrih+ydLGwZJiVhQg0JU5
 zLpqWPkQxtCY2ne28Kw==
X-Received: by 2002:a05:600c:37c8:b0:4bd:a1d9:f159 with SMTP id
 5b1f17b1804b1-4bdcf895613mr32304635e9.6.1797938060668; 
 Tue, 22 Dec 2026 03:14:20 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm290911975e9.12.2026.12.22.03.14.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:14:20 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH v2] sunxi: reset the MMC0 pins in the SPL
Date: Tue, 22 Dec 2026 12:14:18 +0100
Message-ID: <20261222111418.1155018-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221015704.7debbe86@ryzen.lan>
References: <20261219221307.2140013-1-angelo.compagnucci@gmail.com>
 <20261221015704.7debbe86@ryzen.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andre,

The commit message is not clear, and the "part of a command"
explanation in it is wrong. I added debug code to the SPL and tested
again.

On Mon, 21 Dec 2026, Andre Przywara wrote:
> What is an "SD NAND"? Do you mean a normal SD card? Or raw NAND flash?
> Or SPI NAND?

SD NAND is the technical name of this type of memory, as stated in the
datasheet (Crystal Flash FLSD04GHFLT). It is an SD card in a chip,
soldered on the board. It speaks the normal SD protocol. It is always
powered.

> I don't understand why this is all relevant? The BROM seems to mux in
> the JTAG pins, so what? We program them back to mux 2 in
> mmc_pinmux_setup(), so what is the problem here?

mmc_pinmux_setup() sets the right mux. But at that point the card is
already out of step, and it loses the first command, which is CMD0.

> > CMD is then connected to a SoC output,
>
> What does that mean?

PF3 is the CMD line of the card. In function 3 it is JTAG-DO, which is
an output of the SoC.

> Is that a problem? The SD card should be offline at this point.

It is not offline. The BROM has just read the SPL from it, so it is
powered and in the transfer state.

> But we set the proper mux and should start from scratch, negotiating
> with the SD card?

Yes, but CMD0 is lost. The card stays in the transfer state, does not
answer CMD8, and the SPL stops with -110.

> I don't understand how putting the pins to HighZ temporarily helps here?

It disconnects the JTAG output from CMD. The pull-up on the board then
keeps CMD high, and the card ignores an edge on CLK.

> nor why this was never reported as a problem before.

I don't know. It needs CLK to rise before mmc_pinmux_setup(). There is
no pull on CLK on this board, as in the schematic of the SD NAND
datasheet. I have only this board to test.

These are the tests. All of them are warm resets, I did not test cold
boots.

Boots that fail with -110, with the pins changed at the SPL entry:
- pins as the BROM leaves them: 27 of 50
- only CMD out of JTAG: 0 of 20
- only a pull-down on CLK: 0 of 50
- this patch: 0 of 50, and 0 of 50 with an "mmc write" before the reset

Then I drove CLK low by GPIO from the SPL entry, made one rising edge,
and sent CMD13 by GPIO, without the MMC controller. Boots where the
card does not answer:
- no edge on CLK: 0 of 10
- one edge, pins as the BROM leaves them: 10 of 10
- one edge, CMD as input with pull-up: 0 of 10
- one edge, with PF0, PF1, PF3 and PF5 disabled and then set back to
  JTAG: 0 of 10

What I found:
- After the BROM nothing drives CLK. It reads 0 at the SPL entry and 1
  within about 5 ms.
- One edge on CLK, with CMD in JTAG as the BROM leaves it, is enough to
  make the card lose the next command.
- After a failed boot, CMD13 returns 0x00c00900: transfer state, with
  COM_CRC_ERROR and ILLEGAL_COMMAND set. So CMD0 had a CRC error, and
  CMD8 was illegal in that state.
- The mux alone does not explain it, because the last test ends with
  the same mux and works. It looks like the state of the JTAG port
  after the BROM matters too. I don't know what it puts on CMD, I have
  no scope here.

With this patch the problem is completely gone on this board. But it
looks like this is not the correct way to solve it. If you have any
idea, could you give me some advice on how to solve it properly?
