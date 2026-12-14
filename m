Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED43D606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n3nBWQYW;
	dkim=pass (2048-bit key, unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=Oa9Btxch
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 430F880CA6;
	Mon, 14 Dec 2026 16:32:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PsmG0SBaQDJr; Mon, 14 Dec 2026 16:32:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8075080C8F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797265922;
	b=GB2VnoGGW51dblYY5cVmQzwoLtdZSSRCiRVdvS0kl6XAvz+I9cSpqJkq5tw/QkG/JW6b
	 xcTXeg5/dJAn8NG5J/cTa7oS4vp8YWeXDUfW/Rmup1X7KvxQC6TL/CHXEvvzhtvNd3w8x
	 vHcQ/LMF5cGmyK3benvY7zZoXrQ8OhHr6jOYVMplB9Fn+Q8TeVzzH4P/EX9KACQ5Fsw9L
	 3Rp7zQJNut/vjGP/Qaprrsmko1evOQ9LDxf4+PuB/HQAy5aNuyE7DaIHYCHlFNk/jJnBy
	 toueRZq8uNG64tb2Noyc+3TJl2Mwol4jApvTvLUFkVgLVpSZSQWjs1ITT4L88y8ssFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797265922;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iSvZZUoTMlRmCo4p7c7swXvmtmFOEGwjlEWqhO7HKLU=;
	b=HuAglxHKgUCcNFUVJXFg85pp6XKkA/XIGX3hSkKZl7tuLRQNnMcnFnA8jvIZ9U4L+0hc
	 xsqHoZ9+vDE3ucTt2ar4Edni17Rk5wgZ/7q12KTuzRctBqDmhsw+d5L+3FHIp5D5GUqYS
	 0U65x2S0ekFkTkMQbZfAFgONgePS/pOX06Tui5Pw3D4Utb2ETSrt2Fj1MlgSnvxddCC09
	 tFSy0k7d5ASlMb7quXMLrz5ux+lyGrmjCW/dwV+OXQsrY60s3/EyrKNEaCpxw6YLcdDbs
	 Qx1vV6IEk7fUl9kMz8wB7nLc09jWa4qiru4n/4Z3TlBKsiPsgy9r2M1mnI2/VoferOQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=Oa9Btxch;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797265922;
	bh=iSvZZUoTMlRmCo4p7c7swXvmtmFOEGwjlEWqhO7HKLU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n3nBWQYW6slIhYeof4HYSBJXW7MRqtARFmK/8FQYAe15ztBwZYQJIJ/jD9laJkjj4
	 unK1IEtyTQeijKUQU2+4VEVG2UEXURgh40Mv1AaTtWACnzwvzF/0AbUeuSWRglVcD6
	 Jgzsgo3RhJ5E9GqrNSynAn5hQMQrXDzKvkGMPiZc7gDdy2dxL6OTYQPnpPUAjUmNJr
	 patBySbGgaWRQao8i7H7RkYRRCLPulUpuUuqD6LlR/icX5XAZUYEakBUVMRERP2eHa
	 24dhTu2+ArzQ3g6xUuy/NsUNfMddGxC6RIOmrV8L/l4UENYu8Nlz8uXePrCqiH59oz
	 SjROUjhYonT4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8075080C8F;
	Mon, 14 Dec 2026 16:32:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6607B111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:32:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 57BF780C7E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:32:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L3Udr4t8pyxj for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:32:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7513C80C3F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:1600:19:7ff8::42ae"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:1600:19:7ff8::42ae; helo=smtp-42ae.mail.infomaniak.ch;
 envelope-from=u-boot@0leil.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=Oa9Btxch
Received: from smtp-42ae.mail.infomaniak.ch (smtp-42ae.mail.infomaniak.ch
 [IPv6:2001:1600:19:7ff8::42ae])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7513C80C3F
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:31:58 +0000 (UTC)
Received: from smtp-4-0000.mail.infomaniak.ch (unknown
 [IPv6:2001:1600:7:10::a6b])
 by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jp5L40CHBzHVh;
 Mon, 14 Dec 2026 17:31:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797265915;
 bh=iSvZZUoTMlRmCo4p7c7swXvmtmFOEGwjlEWqhO7HKLU=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=Oa9BtxchFxlvJluVfoppUMBNluejgmzRx9qWuoRlH42fns6Nl8DLqW0Ez7myw9+/0
 buAdICdYCGGO6E2yFM9sHvfJIF1l0C2xFp5ByGlv6ZCQVeczvmDM5MovYbyRHIiYWN
 dXoLM1yPZS15H6QcoyZPSETBfGGK73K3hBp8YkvGWaGvjm2RcnLDS5peulX644c2W6
 bfhjuvfg0FIEP0VcrA80d6r+iyH3DxbRzTtzSdewbyEypo9euWtGb7fg+A+uAz7Nhv
 oJTgVdQH8mDAXiUKx6JF2q0dai9+hBzmgDUzmIKzmQWa987P6rfgMPBBPy14VWtvOs
 o0b+06GHWnDTg==
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jp5L240BhzJ5h; Mon, 14 Dec 2026 17:31:54 +0100 (CET)
Message-ID: <b7db21ef-76af-4a57-aac6-77be79492cba@0leil.net>
Date: Mon, 14 Dec 2026 17:31:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: rawnand: rockchip_nfc: set mtd->dev instead of
 writing through NULL
To: =?UTF-8?B?WWFsw6fEsW4gQ2Fu?= <ylcncn@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Kever Yang <kever.yang@rock-chips.com>, Tom Rini <trini@konsulko.com>
References: <20261030073705.164572-1-ylcncn@gmail.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <20261030073705.164572-1-ylcncn@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yalçın,

@Dario and @Michael, I see two other MTD raw NAND drivers are doing 
this, drivers/mtd/nand/raw/atmel/nand-controller.c and 
drivers/mtd/nand/raw/brcmnand/brcmnand.c. Maybe those need to be fixed 
as well?

On 10/30/26 8:37 AM, Yalçın Can wrote:
> rk_nfc_nand_chip_init() does `mtd->dev->parent = dev`, taken from Linux,
> where the device is embedded in struct mtd_info. In U-Boot mtd->dev is a
> pointer and still NULL at this point, so this writes dev to address 0x18.
> 
> Harmless while address 0 is RAM; on the RK3066 started from the boot ROM it
> is the ROM, and the write ends in an asynchronous external abort.
> 
> Set mtd->dev to the controller device instead, as other raw NAND drivers
> do.
> 
> Tested on an MK808B (RK3066) from the NAND ID blocks (H27UCG8T2BTR).
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>

I'd replace all the above with the commit message adapted from 
5d542302230f ("mtd: nand: cadence: Fix device assignment to avoid warm 
reset issue"):

"""
mtd: nand: raw: rockchip_nfc: fix NULL pointer dereference

     The driver currently does:
         mtd->dev->parent = cadence->dev;

This works in Linux because `struct mtd_info` embeds a `struct device`,
so `mtd->dev` is always valid and its `.parent` can be set.

In U-Boot, however, `mtd->dev` is only a pointer to a `struct udevice`.
Dereferencing it before assignment is invalid, which breaks the device
hierarchy and results in asynchronous external abort on devices where
address 0 is not in DRAM/SRAM.

Fix by assigning the device pointer directly:
     mtd->dev = dev;

This matches U-Boot’s device model, preserves a valid hierarchy.

Fixes: b12dc5d6fa76 ("mtd: nand: NFC drivers for RK3308, RK2928 and others")
"""

Does that work for you?

> Signed-off-by: Yalçın Can <ylcncn@gmail.com>
> ---
>   drivers/mtd/nand/raw/rockchip_nfc.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mtd/nand/raw/rockchip_nfc.c b/drivers/mtd/nand/raw/rockchip_nfc.c
> index d23a651f..c134045d 100644
> --- a/drivers/mtd/nand/raw/rockchip_nfc.c
> +++ b/drivers/mtd/nand/raw/rockchip_nfc.c
> @@ -948,7 +948,12 @@ static int rk_nfc_nand_chip_init(ofnode node, struct rk_nfc *nfc, int devnum)
>   
>   	mtd = nand_to_mtd(chip);
>   	mtd->owner = THIS_MODULE;
> -	mtd->dev->parent = dev;
> +	/*
> +	 * mtd->dev is still NULL here: `mtd->dev->parent = dev` (from Linux, where dev is embedded)
> +	 * wrote to address 0x18. Harmless only while 0 is RAM; on RK3066 started from the boot ROM
> +	 * (soc_remap = 0) it is the ROM, and the write ends in an asynchronous external abort.
> +	 */

issue: unnecessary comment

This isn't useful to the reader, this kind of information is best left 
in the commit log. Will remove when applying if you're fine with it.

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>

Thanks!
Quentin
