Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E3E606A334
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 16:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m3OIwC/e;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=NZRRdj65
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A5F680CDC;
	Mon, 21 Dec 2026 16:39:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YhRUk-rxrqUC; Mon, 21 Dec 2026 16:39:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 57D3580CA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797871160;
	b=IvV/4a4VtzDnbSmrWuIARBPpQUo909Z4ig4Qf+6o7Oxyi/U2T0iuOyX9++Lu1Bnlfwph
	 SwIoL0z9vG5hI1MvU9t6i12Sa+hHIgCipJrH56byV75duplOVn7VcD8Mg9J67sXbbSXDM
	 IO48QaP4PBwdBGYaZ34SOErjbQfhtIrBlhgxMlD93meRPV8BX6vUX3REWKKT11QYmBwd0
	 e2m9iHBtmzNe3LPbNULls1Ma0adPjGNR/hrYMa48fqHGs/wG5jDObdEU79N2bXB6pJ5bx
	 LsTldXRKhloyAZAJm87qjriqheim0yIZd9NeKGSTq88Ix3mVXV4oX1OGasBrS+sI7Ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ig0Vh9GPXLa3o/UBrT9UE3gpAChoR+x/6ErIc3H5JRk=;
	b=WJHkebx7Gpx3kw3mJVokMmx+8D0sg37shquPzoTo6KSIzwV70qCns0xyVxbTn3DFpkcH
	 auQV/bEMQKuLZONApG/Cy0uVVyqikWEfcXpBtY0eE+aaH1mTExxJettFfuHYZwKd2BkMN
	 N2pIHjupWuudCD4nmG15b5q5DL1STmQW7+VRuDHFcSLlU2+C9zy/G7/N7QYAsRZkz8UlY
	 2eh53l+g32/47DcN3ZcjPb+5l2Tg3ryMLB1elVU0u92YDZ2mpKOamGZs0yux+HcA5xCQw
	 upodYQl8I9xfoyChtGNS1DQz3nPI4Mtjcztq0i+Fza2VWtdb2nDQanL7oaV5l8FfbeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797871160;
	bh=ig0Vh9GPXLa3o/UBrT9UE3gpAChoR+x/6ErIc3H5JRk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m3OIwC/emXtHdMHJN6evO5qWTrUUdsIfynDAHOfSHkhRKhE9VTB5x82rA8czqkb05
	 yP2rtye9BccmEhx52e+AoGd3b48aDXbR2cB75fqm/19rsMiNkpY1xZ9gOoeCv+kLJy
	 qRWGqC30VZT31cwqLsHtDAwwCELK15c4BKfpgyB54CE9bSGiZ37rNjJ5hLm7D/yLlk
	 4fRUiu+t0+oi1KIuNBw/HlbtRlkUxrn3Khy/KvObIdatTzDcHWaVWMAfp6pDvITxOZ
	 BPEwiCgRpZsvfVz0l1xA3ls7l7YeMCrFaRXVCM+rIe4etMg3ptaSBf043au/XpuMCx
	 a2CsjrcluXREw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57D3580CA9;
	Mon, 21 Dec 2026 16:39:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 42C656C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 16:39:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 34AA260603
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 16:39:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fwp8Qbi-mahU for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 16:39:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D776D605EE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=tan.siewert@9elements.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=9elements.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=9elements.com header.i=@9elements.com
 header.a=rsa-sha256 header.s=google header.b=NZRRdj65
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D776D605EE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 16:39:17 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so32020705e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google; t=1797871155; x=1798475955;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ig0Vh9GPXLa3o/UBrT9UE3gpAChoR+x/6ErIc3H5JRk=;
 b=NZRRdj65PIHeH+WOXo9FF8ZPJdI2BEqjI0IFLLVBHI84xtn35FUKwsm44fdnt9/PGf
 CKVp9ZpR4o5S0Fsn8VAs+EL+CJVE6TGaWXzHil1hzCGeHeBJT5EGjc9vhuE5vlE7Tser
 v2kdnEEqPdIIbVPSpG/2Qi7coHKR685hEw9DpWApME9cQ1F2lYMShb/GPJefGQxL6GOl
 08bNoQLR7+vbv07ibxuAXIPfPoQxUIYCOzKcJeEXfdZsjzIuT4ZuNtspyNRrlR4U1dMA
 GxVLVRgW5W04JF0Mh4x/hKNS3HuKCe1rG6Q/VROxzYpmwmGlvNAKwdRGH1bCudIu89xe
 rhsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871155; x=1798475955;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ig0Vh9GPXLa3o/UBrT9UE3gpAChoR+x/6ErIc3H5JRk=;
 b=ENhBv1EnQBTgNX/xV54tYr3GLQ9bbupTSIVXpANNzXghY9YKWMKWdTNwDEmQICltLz
 XBQY0xT3/BHWvO1IizVA7KTgy9qdXO5RWTLC3WJeHKjbLZpqg3ZgnQulAvaubPqz/Yqn
 +OrkHLkU8D9gJdWTGxqrJW6Htm7MIApmvlMwwq63xmE9mDfaLI/AaCSmXltcVbBNcCJb
 qT+setCe4ZeKE9LZpSnbCFewAi66fr++w6tMao1V4nMxEUW3X88e5rBHMgulVKGPWMsN
 TKBmRmQuxxeZih2aCCrOBIcwG/9VtckU/m9LpRHYoqjZM9QSrueNvRhXOn4xZdyTdZsl
 0tcA==
X-Forwarded-Encrypted: i=1;
 AL+hErG319TCSq+32rqkuUljULWf65d1MhgelkfqAB0jEkl9YQgd925OMNPY/N86+JHZKPGXBB0UKO8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEzca58ae+uH9FLiXZHwRpzeVs5f2WiLyGbORirU+PwUCXhIAFt
 mnzhUp3c1T60UL2P0Btv6OoFR0AQgBadcW8nki9C3JkBoNycmEiB5WkYgraKUaoFPZO7HxrN/tm
 ssSavU/k=
X-Gm-Gg: AZFdTZc2vXM3zPvO8HTyW7uK/GlIvo7obtYDEtnm66l+IPvnoCEs4xVKU5QVn6zl8gA
 b161qsvaJGQjM2sT2IOVlkcwRrNp8HbXENTLx5jsMEeKHf7HGYoGv0bBOnNli2z9vxWSPV574Oh
 HyhfgeunJkz/Q18f/GiJUqrQ5op8+OY9AOH6yUU+SfRa2jc9U3wNN9wp26Ew+qPPHomWfh3x+Qt
 ePHDWf6VydCrmTDlS12uq4NOgFAkB/8o1RsC0Q5iYYB1Lfbk5wwWBN1IJ9GJX2X66/RL/yw73Ya
 MmUBKfuRpkuUYmn4GsRv1UPZb8hcSJQN5ehNG5M8j+Pw2I7J5OrkjVW6U1RoeDMvl8S79uRW36T
 CCu+TdqwvInUe/y2Utsd0wRkIf3ApTJ3NtPbIcB/kRy1xhqzHphI4MNUURaH+gUzLuqAfoLhK29
 o6+qeNPgxWEvB24ISYG59JQUgCzYbsf1eMKt5U92tGAe0pyyK90tdmyj+fKlZeUHcOHbpWZKAFn
 KsTo9DyNyc+yLwcMCIlCN3Nyiv8HA+2r3EOFA56httUBpXRVrNMjKxFGFZ/FtM7DJU1zBGooAnJ
 xYQZLTt8cJGMkekJYC/G7p9ZK1SIhRknXpu1j1Ji6//13CsNvQswBSlk0gj12Pnx0PYZK++xVbS
 edvwe8CjHnqhkOiAsZIGcIqLc7A==
X-Received: by 2002:a05:600c:6291:b0:4bc:aa2:3079 with SMTP id
 5b1f17b1804b1-4bdb26a5052mr135492005e9.0.1797871154881; 
 Mon, 21 Dec 2026 08:39:14 -0800 (PST)
Received: from ?IPV6:2a01:599:842:afe7:c97:8f70:a802:7cab?
 ([2a01:599:842:afe7:c97:8f70:a802:7cab])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff14707a8sm4968490f8f.41.2026.12.21.08.39.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 08:39:14 -0800 (PST)
Message-ID: <2a4cf99a-044f-4b2c-af35-d7747ce113a1@9elements.com>
Date: Mon, 21 Dec 2026 17:39:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
To: "William A. Kennington III" <william@wkennington.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 Joe Wang <joe_wang@aspeedtech.com>, openbmc@lists.ozlabs.org,
 u-boot@lists.u-boot-project.org
References: <20261221080011.3505787-1-william@wkennington.com>
Content-Language: en-US
From: Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <20261221080011.3505787-1-william@wkennington.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

I reply as one of the owners of openbmc/u-boot.

On 12/21/26 9:00 AM, William A. Kennington III wrote:
> Hi Chia-Wei, Ryan, Joel, and Andrew,
> 
> We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
> v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
> against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
> drivers are already upstream, but a few early init and SDRAM deltas are
> still only in the SDK tree:
> 
> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>     - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>       HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>       eMMC check before FMC50[1]).

I saw that myself while working on the AST2600 code. I do have a fix for 
it in my local branch but never pushed it. Given that there is a fix 
from ASPEED I'd rather like to have them to push it to u-boot.

>     - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 0f45281acf,
>       9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M reset
>       on AC power-on, A3 UART1 routing, debug path disable, vault key
>       write protection, and USB port B device mode/PHY clock).

Some of these like the A3 UART1 Routing erratum or disabling the debug 
paths for A1 and A2 should, IMO, not be in ASM code. I'll look into it 
and send appropriate fixes after the holidays.

> 
> 2. drivers/ram/aspeed/sdram_ast2600.c:
>     - DDR4 arbitration/grant/priority register updates in ffdd5528a0
>       (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
>       req_high_pri_ctrl, and regs->config).
>     - DT-based ECC configuration from e971d16ae7 and fc48a99735.

For the future please also say from which tree you have the commit 
hashes. This email involves three trees (one of which I don't check 
regularly)...

(also, lol that there's an "aspeed,ast2600-sdram-edac" node but without 
a driver)

> 
> Are there plans to upstream any of these to mainline U-Boot? If not,
> would you be open to us helping upstream the fixes (either new patches
> for the SCU_HWSTRAP1 bug or forwarding existing SDK commits with
> original authorship and Signed-off-by preserved)?

I don't know about ASPEED's plans, but from my side my team and I were 
looking into reworking the AST2500 and 2600 code and upstream it.
I can't say much about it yet because of time constraints.

Cheers,
Tan

(ps: I've replaced u-boot at lists dot denx dot de with the new list 
address)
