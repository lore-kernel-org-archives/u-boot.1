Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A47606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zNXvJO9r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWvd/Vqw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95E116085E;
	Wed, 16 Dec 2026 13:12:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3rg9VBTrYMJe; Wed, 16 Dec 2026 13:12:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBE0160681
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797426777;
	b=bibsd704lXiAKxKNE8+mfZkYdYYljS3WG6jNBWDm4ICxbi2sU07bojM0njxBlZE97EZp
	 7yKJfyJSv9aFPhw0q7MRQBteG6k9SQle4EDiYkrxHQ9Z4ABdOzthwCuNJIY9Ff7KOcVnq
	 aEFnN+HuvlMEo4RxTJjHm1e3OtcVfxxidjt49a+Tmz5MnQoq0vbQnqR3MQXpHUBNbjAPG
	 7bqFeRx/Mgtz6oCzrRmDmK5L6+cXn4qpBCmJV1F8LQknvlNSE0MnXWWC6hmiTc2Loc+z+
	 46v54MfjLDAehGMNIIPOqANoOWmCtx7I4nmzVc2CuYFgz+NQNJd/xSheTYCYhT1w0HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426777;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=e4be6NQdYjp7kqFPSL+ywViVLhpPn/xp3X4+jD+CPL0=;
	b=S3fysQ2+Cw2oTSha5z2/MzxRasuDuJvt7GZg2uWy0tf9PeJRn7JqjK/rAfKatL6SVoOY
	 yfApsGK2CPj6XxhuRil4Y45kzTZaXQ5uUFu5gh9oNCEaiQfU+woj7iBaRtsHR7tAU/iG4
	 Y/XiCC15v5DHwmcuv1ufv8i0CVpscAWxOfkXlHtEkjlluJ2GEqClLCW0rUWRj+ywwnMuY
	 SQHp5ZR7kuGEuJmrQAsO6iP8+0ST9pccILSITkHp9ZyZWPPd8NFm4SgaAdWkD2qJp5dQO
	 y5pLpgtkBZHMB/NtRQZDul99RN/8GgxWoM1p1v+l1D2z/VhLGPg0MMWzjLUeiFqTYdw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797426777;
	bh=e4be6NQdYjp7kqFPSL+ywViVLhpPn/xp3X4+jD+CPL0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zNXvJO9r+ORLqrjmqFpqmr/QfaIrsAonSlS9S3lmlGZMwInVn3KcR2Qf/uBm+61BJ
	 NLnb2ZlXBz8phFrvCnmA38ujE0nJuVeQQhayF/3hjYvDIM0WhzkDACLtgazm7xMjtf
	 7R9xkjf8x7IvL/Eyxyqr4V/H+vKK5azHrdhAHAks62VhIOWfJl0N6vdflCxSV33iwJ
	 PctNu71vJ7i6nHUiwrtzdvgCGQQcDYqoBmJii8jfBaV7TvLy0TpqMbZJuH/ExB8TWq
	 WKJu3sBCfxPwPQxKDim9+wmUKX/JiET0s5vfp9aQ0opGEqmyQW8tQO3X2vei1eZYv+
	 VfVauUd34jhqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBE0160681;
	Wed, 16 Dec 2026 13:12:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C8DE372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:12:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2D918405CC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:12:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JKmMTs9Myd3P for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:12:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 777FB4008E
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LWvd/Vqw
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 777FB4008E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:12:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8989043C88;
 Wed, 16 Dec 2026 13:12:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D76341F00936;
 Wed, 16 Dec 2026 13:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426774;
 bh=e4be6NQdYjp7kqFPSL+ywViVLhpPn/xp3X4+jD+CPL0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LWvd/Vqw7lxGQdwZRUVvJy59zyBYT9zD0pCaWr4nm8iDQIdXYI4gMpMnY9E/CzUrK
 wzMP00d4phAvlXXP9x5J2EF4bvvNqm21hjQVM1eVXGws7S3ipv1kPM19DSQIurZlaR
 azwabSxe1cxQN0uQhCrqOzAST2ZygC/X0EhT9cT2pOcbbY+BkD88IIpxRquOd0mENi
 72Dis4mekk4r7h0WAK3+fQOktiDhbZ4ftozDF1lCBdiNm/Eb+96cv4aSnsNFFTMHhT
 apfnEEn/sK1wQR227pAg9PMfAEjK6DVvrmmEdAWwJVIbPBn4/A++/8gyed1h9E+1J4
 oFNfHUqm7elnw==
Date: Wed, 16 Dec 2026 13:12:48 +0000
From: Yixun Lan <dlan@kernel.org>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
Subject: Re: [PATCH 5/6] riscv: spacemit: k3: Read serial number from TLV
 EEPROM
Message-ID: <20261216131248-GKD284469@kernel.org>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
 <20261216-k3-fastboot-v1-5-52556f105a5f@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-k3-fastboot-v1-5-52556f105a5f@pigmoral.tech>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Juhui,

On 13:09 Wed 16 Dec     , Junhui Liu wrote:
> Read the board serial number from the ONIE TLV EEPROM so USB gadget and
> fastboot report a valid device serial number in both SPL and U-Boot
> proper.
>
Does this mean it will actually show a valid serial number instead of
the string of "???????", and it shouldn't affect fastboot functionality
even without this patch? I think would be great to mention..
 
> Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
> ---
>  board/spacemit/k3/Makefile |  6 +++++-
>  board/spacemit/k3/board.c  | 17 +++++++++++++++++
>  board/spacemit/k3/spl.c    | 27 +++++++++++++++++++++------
>  3 files changed, 43 insertions(+), 7 deletions(-)
> 
> diff --git a/board/spacemit/k3/Makefile b/board/spacemit/k3/Makefile
> index 67f30a40e6c..f0345d11290 100644
> --- a/board/spacemit/k3/Makefile
> +++ b/board/spacemit/k3/Makefile
> @@ -2,4 +2,8 @@
>  #
>  # Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
>  
> -obj-$(CONFIG_SPL_BUILD) += spl.o
> +ifdef CONFIG_SPL_BUILD
> +obj-y += spl.o
> +else
> +obj-y += board.o
> +endif
> diff --git a/board/spacemit/k3/board.c b/board/spacemit/k3/board.c
> new file mode 100644
> index 00000000000..d9073926133
> --- /dev/null
> +++ b/board/spacemit/k3/board.c
> @@ -0,0 +1,17 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Copyright (C) 2026 Junhui Liu <junhui.liu@pigmoral.tech>
> + */
> +
> +#include <event.h>
> +#include <init.h>
> +
> +static int settings_r(void)
> +{
> +	if (IS_ENABLED(CONFIG_CMD_TLV_EEPROM))
> +		serial_read_from_eeprom(0);
> +
> +	return 0;
> +}
> +
> +EVENT_SPY_SIMPLE(EVT_SETTINGS_R, settings_r);
> diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
> index 1022a39a8ea..236ac162d72 100644
> --- a/board/spacemit/k3/spl.c
> +++ b/board/spacemit/k3/spl.c
> @@ -12,6 +12,7 @@
>  #include <dm/uclass.h>
>  #include <errno.h>
>  #include <fdt_support.h>
> +#include <g_dnl.h>
>  #include <linux/bitops.h>
>  #include <linux/string.h>
>  #include <soc/spacemit/k3-ddr.h>
> @@ -41,7 +42,7 @@ void spl_perform_board_fixups(struct spl_image_info *spl_image)
>  		fdt_fixup_memory(spl_image->fdt_addr, gd->ram_base, gd->ram_size);
>  }
>  
> -static int read_ddr_part_number(char *part, size_t part_size)
> +static int read_tlv_string(u8 type, char *buf, size_t size)
>  {
>  	struct tlvinfo_header *header;
>  	u8 contents[TLV_INFO_MAX_LEN];
> @@ -62,12 +63,12 @@ static int read_ddr_part_number(char *part, size_t part_size)
>  		if (entry->type == TLV_CODE_CRC_32)
>  			break;
>  
> -		if (entry->type == K3_TLV_CODE_DDR_PART_NUMBER) {
> -			if (!entry->length || entry->length >= part_size)
> +		if (entry->type == type) {
> +			if (!entry->length || entry->length >= size)
>  				return -EINVAL;
>  
> -			memcpy(part, entry->value, entry->length);
> -			part[entry->length] = '\0';
> +			memcpy(buf, entry->value, entry->length);
> +			buf[entry->length] = '\0';
>  
>  			return 0;
>  		}
> @@ -92,7 +93,8 @@ static int setup_ddr_plat(void)
>  
>  	plat = dev_get_plat(dev);
>  
> -	if (read_ddr_part_number(plat->part_number, sizeof(plat->part_number)))
> +	if (read_tlv_string(K3_TLV_CODE_DDR_PART_NUMBER, plat->part_number,
> +			    sizeof(plat->part_number)))
>  		plat->part_number[0] = '\0';
>  
>  	return 0;
> @@ -117,10 +119,23 @@ int spl_board_init_f(void)
>  	return 0;
>  }
>  
> +static void setup_usb_serialno(void)
> +{
> +	char serialno[33]; /* 32 chars max plus '\0' */
> +
> +	if (!CONFIG_IS_ENABLED(USB_GADGET))
> +		return;
> +
> +	if (!read_tlv_string(TLV_CODE_SERIAL_NUMBER, serialno, sizeof(serialno)))
> +		g_dnl_set_serialnumber(serialno);
> +}
> +
>  void spl_board_init(void)
>  {
>  	/* Initialize Zicbom block size for SPL cache maintenance */
>  	enable_caches();
> +
> +	setup_usb_serialno();
>  }
>  
>  u32 spl_boot_device(void)
> 
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
