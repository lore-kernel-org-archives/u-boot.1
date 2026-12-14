Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94963606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 23:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nu5qM1Qn;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KehdQsZa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E561E60AB8;
	Mon, 14 Dec 2026 23:22:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kNuRM5WBIHR1; Mon, 14 Dec 2026 23:22:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E0F756089A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797290575;
	b=HDakXL9ceJxeMc6Vu+umW2MAafElGmjlXmk481p9AOqvtBi8ZXp8+42LQG1sSvmn/1wk
	 qOA4aCrAfkU/V+AW8DdZ/jPtZ3mxplcXcBVx5FBb1EGVi0f6RL5i2oXpzc73xvJ1o4vPM
	 /fiUybwBSGE+jihl0bhgzMil1rgz/behb1veV432oaXwgQ1bQNdhcxGvKHokItlcXdgts
	 tw2dibEBoTt/MzlXPuXXnW9wan72hpY+Ill2+jj6IxQgZ1pZyX9KBDlkSaqu28sfMdUZu
	 yMHbkZEvfIgeUZV7tNQh6IjSnMb8J+l6D6F58l84hYQnKt3ke2mx8bqmVYw1b88oj8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797290575;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=59AVNuZ6WcLxmQHJxsYYe2po7Bick+lMBi4ifKTdiqY=;
	b=mjtfwXylR1JjC0yntadxmdKz+POjjb79/vCLvCOMa0UlWPxDezfFQWSPxQ2a33EOfiL8
	 kL/Jn/I4BwdRq0IVMP5H2fIoVL1LLK3ydpcA+koZByDDIeJN3f5h1YQAAKPEDHI2VUeYe
	 P2Z0jlzTqqC8QUP6jiMCCrBeCmofFA4rHhxRQRo3hNFRA4fLxWxysz7qUygbo0XbYQhqk
	 Lr3ohcT/tTvsdj109DifNM5EGXVTyjzvRMPsV1HyhY4lXHu0pUrQRZvDoNjsZdqqvvrJL
	 +KTePM4qIG02LdasWK7bh0yt0N9KB9AnpE65/6fOSEwXCGD6NzHfJ8HxWEoi/dvrQAA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=KehdQsZa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797290575;
	bh=59AVNuZ6WcLxmQHJxsYYe2po7Bick+lMBi4ifKTdiqY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nu5qM1QngYqoKoznNPV6AZBrjFPJJCblZ8yfmxbwRD7/HgnjHPOu54JIxun70SM1c
	 j3wEzaRdNBoIdFQn97u26ErRpU3Q3benalsZ50sXhHHqgqa5MSRihzA36BWy7a6rOU
	 eOgMEuvacxN3PASAMQrihfJFlcLxz2Mb+Dx/RAeqUAdHvwYmvWNNXiA4G1PELJJJyF
	 l+iUysJLo2czTW1gycq5Cnb9t7R78cecttSp7Hqe6T69Y6s7YMEs4YCEyLpUx5IV05
	 9lXQwmKEpbQHa3BpprxEXEyRGtvlnvHWxQB8nWFcWrxg0nX4hk8CJ8u1YeaZGjBBKx
	 pbXR/7ZMTyfOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0F756089A;
	Mon, 14 Dec 2026 23:22:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2010513C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:22:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11D246089A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:22:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y4KhVZYZyUq7 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 23:22:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 40922605F1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=KehdQsZa
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 40922605F1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:22:51 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-4d37b7b345cso39590fac.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797290570; x=1797895370;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=59AVNuZ6WcLxmQHJxsYYe2po7Bick+lMBi4ifKTdiqY=;
 b=KehdQsZaNfJl5Vo8eu2uG0UCkaKt082yrgmzARmebWg+afr9TEDeVrHON9ZyzKyspd
 /mZEx5CNmfU6L4Ojn8g9buiAmp+4UknIA5YP1B3lin9M8SH+frblB4b+cxHffdTOwbox
 qVC35IDPkbrRBS9OSqVX1NyU9Upf1QlOnHmnGBbk1jHhg+6a4sWruVHGa5XVrlLMXF6Z
 ZGfhixMVueX+/CTDosd9n8mCYyZPsZIM0xQFfYf/dlTLk6o/7M38VOoHaQoyUHaLu/K4
 UfUAVTJz+xjBEyzca2eRi/Po3Pfh2wbxmgMGDDLRhL59lR2uxJMTmw9PaTy9StN04BWg
 1lUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797290570; x=1797895370;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=59AVNuZ6WcLxmQHJxsYYe2po7Bick+lMBi4ifKTdiqY=;
 b=gJuCOhJC+PMuD27e/+2bEUvqdgGRVdkNuc8zX8WqIY4ZRJowhRgpCmeFh8Iwgb2i7E
 ZHTMe1SNTpXt9KbjT8s+ExEeGR33k5lhl3jrddYbTQ6LZdTBJLbKlwP5u5W9ic5qZ4Zu
 DkCtGLH+p0AnbjsmBjVFhIQ/qLEv3h40psgXNhtgVc3l85TEDbbW18zqfg9Sg1jadL1I
 UfI2GSFuyrbkGOXPdJMs94iz1l06DzqZP4cK+XWZbyrB2L6gINACCnLGh9AITvrSKTp1
 tbWGopTL9yyWKhjT9MZVhreM5OUrsApNtreEeN+WjX1C4PfGWp6UAGNHJ2XtX5A+lUnb
 bNaw==
X-Forwarded-Encrypted: i=1;
 AL+hErHKmes04u1SxlIjJ5wmKGMbRO2KQw3jXIp79U0Bu126FrK7F06LOBwRo9p7D7cRzLtbXnCfSF0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/2LW6q790PU9HXuFgQcyxZmnABj73Am+XFe7pKedKCMziTd0h1
 mvnwpMrkjZ3HaCytp00wFncad5lOkwsUNG+ZLeu3Cm0W/yta9wJvH//ILvcY5cp9IBA=
X-Gm-Gg: AZFdTZfR9vUu9TrpthRVzMPowUDZo/HciJs+3Hy4bqrLKwyxciGWjRfRUAVuU7bwH6w
 pDyIUm6qQVNK4w1afQj95fJsioIVhxzepcwXokrDygxjlKdSI4yMUBEXCtGQ2/g97D+gNNbmIYc
 Ll0SzvJpl6mnyJ/l4Xp3EWLP0Q5gB2p4tVUgjAolLxaNnkE3FDk+D7peOubs34GE1lCIxxLAX8r
 NyR1+NnY6fQqC2WGXSEhpDhop/GxLxevj10YFJGQdFLq0/vQuz+HbCg3la0dM68+T4pU78JWP/0
 wTQa7EOlcpkUUjD6wA9eh2ENDYpVJ0ugOjygQWoen3H/HxV6WJ/aVREdY9bizPrAR6rky+O4nE+
 BOoA+EI0nIrhBjn9oLrY7SUeypDfVJmTiW36rBxDrqUe89KfCR/9ZxOax4knUxdPdrHRX8waBDv
 XpSZslEBugQEm3ohUlsRvqhezpXAWo2FMELYn1c+3/0vhjlW5vY2ylHHk78ZaqLETbeDMj2+xwO
 BTgOk4S3tDEeaiak7usFBmFYgfmOKbMN2j0Xmb/wpkJOhlYhq7s/mAHYZW/K8S5jSqDKmnbj/Tz
 syZLnBfLeb6wRxFAtH17R/d78duaDkhcS3vqTT6CRyDkWJmTbgjPV1U+LfBJyRW+weCh3dAImg2
 au496TsBE/EUWHoEK5LGq1gbf
X-Received: by 2002:a05:6871:c306:b0:4ad:7e96:27e7 with SMTP id
 586e51a60fabf-50662411c68mr448726fac.22.1797290570486; 
 Mon, 14 Dec 2026 15:22:50 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9?
 ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc013686sm8667fac.11.2026.12.14.15.22.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 15:22:48 -0800 (PST)
Message-ID: <71b7463e-9319-44c1-8c3d-d70573d9b0a0@baylibre.com>
Date: Mon, 14 Dec 2026 17:22:46 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/7] fastboot: block: Add device selection syntax
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Simon Glass
 <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 Pengpeng Hou <pengpeng@iscas.ac.cn>
References: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
 <20261214-fb_gpt-v4-2-645c4b448c2b@oss.qualcomm.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261214-fb_gpt-v4-2-645c4b448c2b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 11:07 AM, Balaji Selvanathan wrote:
> The block backend can only look up partitions by name on the device
> set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
> than one device on the configured interface cannot flash or erase
> partitions on the others.
> 
> Do the same as the MMC backend: look up the name on the default
> device first, and if that fails, hand it to
> part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
> to select a partition by name and "<dev>:<partnum>" to select it by
> number, the same syntax used elsewhere in the disk layer. As in the
> MMC backend, allow_whole_dev is set, so "<dev>:0" selects the whole
> device. Since fastboot_block_get_part_info() is shared by flash, erase
> and getvar, all of them accept the new forms.
> 
> A "<dev>.<hwpart>" name leaves the device on that hardware partition.
> Switch the default device back to hardware partition 0 before using it,
> so that a later plain name is not looked up on an eMMC boot partition
> selected by an earlier command.
> 
> Example usage:
>   fastboot flash 1#boot boot.img  # partition "boot" on device 1
>   fastboot erase 1:3              # partition 3 on device 1
>   fastboot erase 1.1:0            # all of hardware partition 1 of device 1
>   fastboot flash boot boot.img    # partition "boot" on the default device
> 
> Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> ---
> Changes in v4:
> - Switch the default device back to hardware partition 0 before the
>   lookup
> - Document that "<dev>:0" selects the whole device
> 
> Changes in v3:
> - Use '#' for name lookup to match the disk layer, instead of ':'
> - Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
>   as fb_mmc.c does
> - Move the NULL check fix to a separate patch
> - Mention erase and getvar in the commit message
> 
> Changes in v2:
> - Newly created in v2
> - Has only device selection syntax related changes
> ---
>  drivers/fastboot/fb_block.c | 38 +++++++++++++++++++++++++++++++++-----
>  include/fb_block.h          |  6 ++++++
>  2 files changed, 39 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
> index 16b94b8a0b2..9607bbfee65 100644
> --- a/drivers/fastboot/fb_block.c
> +++ b/drivers/fastboot/fb_block.c
> @@ -124,6 +124,30 @@ static lbaint_t fb_block_sparse_reserve(struct sparse_storage *info,
>  	return blkcnt;
>  }
>  
> +/**
> + * fb_block_get_default_dev() - Get the default device on hardware partition 0
> + *
> + * A "<dev>.<hwpart>" name leaves the device on that hardware partition, so
> + * switch back to hardware partition 0 before using the default device.
> + *
> + * @interface: Block interface name
> + * @device: Device number
> + * Return: block device, or NULL on error
> + */
> +static struct blk_desc *fb_block_get_default_dev(const char *interface,
> +						 int device)
> +{
> +	struct blk_desc *desc = blk_get_dev(interface, device);
> +
> +	if (desc && desc->hwpart) {
> +		if (blk_dselect_hwpart(desc, 0))
> +			return NULL;
> +		part_init(desc);
> +	}
> +
> +	return desc;
> +}
> +
>  int fastboot_block_get_part_info(const char *part_name,
>  				 struct blk_desc **dev_desc,
>  				 struct disk_partition *part_info,
> @@ -146,13 +170,17 @@ int fastboot_block_get_part_info(const char *part_name,
>  		return -EINVAL;
>  	}
>  
> -	*dev_desc = blk_get_dev(interface, device);
> -	if (!*dev_desc) {
> -		fastboot_fail("no such device", response);
> -		return -ENODEV;
> +	/* First try a partition name on the default device */
> +	*dev_desc = fb_block_get_default_dev(interface, device);

Sorry, I think my v3 comment about hwpart was wrong after looking at this
again. blk_get_dev() already selects hardware partition 0 (it calls
get_dev_hwpart(ifname, dev, 0)), so the default device is never left on a
boot partition, and the desc->hwpart branch in fb_block_get_default_dev()
can never run. Please double-check this and if correct, we can drop
fb_block_get_default_dev() and the commit message paragraph about it, and
use blk_get_dev() directly here and in patch 5.


> +	if (*dev_desc) {
> +		ret = part_get_info_by_name(*dev_desc, part_name, part_info);
> +		if (ret >= 0)
> +			return ret;
>  	}
>  
> -	ret = part_get_info_by_name(*dev_desc, part_name, part_info);
> +	/* Then try <dev>#<partname> or <dev>:<partnum> */
> +	ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
> +						   dev_desc, part_info, true);
>  	if (ret < 0)
>  		fastboot_fail("failed to get partition info", response);
>  
> diff --git a/include/fb_block.h b/include/fb_block.h
> index 189c708e2f0..8bbe58d4ff9 100644
> --- a/include/fb_block.h
> +++ b/include/fb_block.h
> @@ -12,6 +12,12 @@ struct disk_partition;
>  /**
>   * fastboot_block_get_part_info() - Lookup block partition by name
>   *
> + * The partition is first looked up by name on the default device. If that
> + * fails, @part_name is parsed as "<dev>#<partname>" or "<dev>:<partnum>",
> + * as done by part_get_info_by_dev_and_name_or_num(). "<dev>:0" selects the
> + * whole device. The default device is switched back to hardware partition 0
> + * before the lookup.
> + *
>   * @part_name: Named partition to lookup
>   * @dev_desc: Pointer to returned blk_desc pointer
>   * @part_info: Pointer to returned struct disk_partition
> 

