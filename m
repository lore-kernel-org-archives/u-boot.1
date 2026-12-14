Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F37F606A683
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 21:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b+4VPono;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=h0n+kDto
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B963F80D2C;
	Mon, 14 Dec 2026 21:38:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7m5ZkIzAwJ79; Mon, 14 Dec 2026 21:38:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70F7280C6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797284319;
	b=OUqcO/ybhq0yCq2mXFzlLKPdd0ON8olMP6zomsBSr/binwODhS6qVQj2HdkWAfHMTGnr
	 CwKT6JLPS0X/QgNyKB7P25VhYys0rVDoc1TWU56GZF4dIwKgKAUDJPQ8zVzrb63Q/XAxB
	 HBRpgtmq8oHBKbbhbXy+br12bXqMq+Xf0IkxILfjECglwB90SdFraY4nF7nNkQNr/HvaI
	 DE9XOCTjstsQ3HMqHvqrGjFPt8NxBTIvdN9Fin3+F/Fsop9WkeDA/QLPHApZmFdqBVxWg
	 TtLFZ6/ARcQM6Lbxdw6uM9ORcEfF56bi77+6R9NRQaTRifVlUIn3DNqt9+YNxWbYz1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797284319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kyJuW9USGb+dOihUdaOD+RpSw3MfS7fX7wBEYvO2xrI=;
	b=UFTwiyYL0U86nzwVzOsdwzYr1i9rQUJswWgsl+exFf4QpWin6yt1zboX/oOzDFjYgAwd
	 +8PAniDeHKlq/JTLvOC3AttvItsxjemOBtJUA3zhEjGOgVnXK104DXeRZqD8yBzHYPIjZ
	 WHFaBJcRJy4qQTBs18FSGjwc6ZkS8Mec9X5MXebS8z2+wNPrwDuBW0tpazZqOh7ZRN5vx
	 igowoOaeRC1iJmC8zZNFg8O0A5/bjIc+VgvSx1h6HYM9lyYx+4hQa9UHpoiI8XRENG5H9
	 CCQBRG70iEmltkmtBj6dj0aDgWE2XS0l+8YJWtAM7NlBvT2DoJZxyNAtCzTa+3nqGSA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797284319;
	bh=kyJuW9USGb+dOihUdaOD+RpSw3MfS7fX7wBEYvO2xrI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b+4VPonoa82SzgoHcNQqnq+TyCjC63NMbrEQhso9/Lwy4d7HIZUdOE6MIiIThhdrX
	 YYlAm6lQWbygs51nKrOe5I8Ev69BG1sm7MNdkWq06qkUgp5KyHMbzr7hPkiXv8mLvb
	 dGGkMVil8D0Rt8x9ul56bmthbUoMSWXvRRUUWdJIKYoxHtFBkua4kwLSSP2CV4wNf6
	 6qGU6sbiuw/1xOPcn8qWj1NWB6yj7i8KihvyrLxcRIB5jEFXg+vuALADDxHbeNEQhQ
	 PmtcCYu0mEtjZmnU4RPoRTVe3FmMVHqDKKecH8QMZSV9H+Km0rMj0ID0rAVjj9N8pn
	 y5XkNhZNr6Zgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 70F7280C6F;
	Mon, 14 Dec 2026 21:38:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B72D5D3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:38:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A8C0F40136
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:38:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ff1pj759vBeA for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 21:38:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B904D4008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=h0n+kDto
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B904D4008E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 21:38:37 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-53ec2cc397aso24651b6e.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 13:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797284316; x=1797889116;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kyJuW9USGb+dOihUdaOD+RpSw3MfS7fX7wBEYvO2xrI=;
 b=h0n+kDtoFyudCeeFe1+LYapcy1X2GN3YWjDwOQtl0CqdvE2Yi/K0Avup2R2HpKfYhJ
 kUZL/daWZjpWC9+oSn+cA779eFimIU4mVQgSgjnvzkac0vBCY3Q4fxAdpvMSNkPqj5rG
 RxpFyEGhUv7+bhJKxgSRr5fYFb78xQBB2sSIFOKwUJxy2UDn6LT97EUfg/gZet7uHWux
 cjB/W0VwmK+JykVJdS2qtc16s4ibbMJo8Py1pIMHX1XHeli+Q+vgcKNoOtnVTWAckV0H
 Q+Xr6sX8Xnw8p+GaBp4tMMycQkJvMftJPwbqhMvQ3KGIIX6oeB0YRfLM7rK/XJ9CtmIR
 ETVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797284316; x=1797889116;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kyJuW9USGb+dOihUdaOD+RpSw3MfS7fX7wBEYvO2xrI=;
 b=rGE2Dce0uUcBErm13ccPNsEhq1fTKtO633W3cta24jmnkDI0eb6nGd3dUAGiirUUnM
 t1hZZQED0LnN87Al6gk6XogkHoljUzXxgnAEPnDfVkJbohh2mc7+mJGqR6l+U3cG/piM
 69bQtC6dc6orBEsbadriZ1iyKckUlA4SiFrj5p6WSIUOlhQeuWpu5JA8Jbgl0UZXPKCv
 nKEW3CAOe+tZj5pyTYOOAAPvXqwPeVuQ4F5MeBdg4OaBXCGcgzcD4jI2nYbM5ULwipj1
 kLRdh0FzJgn7evVazywRFSupZMNO0XxrPdIT0YO+mcykCrsobYlcVzreHi0X65NljInr
 /PjA==
X-Forwarded-Encrypted: i=1;
 AL+hErEE/L00bI4gD6N4B/9kUgLAgNLGGxcxIuTeI9XcMm4qxpOPK78OP00Jl7ItU/KATxsyXoIOz+E=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9TuN0XlJ+0zSXu5I5Y4p1EF5wTqDQNfCybDLUNRCoXkkM4e6t4
 jprRNAcUD6aGjlGpoySOeb3eLYhccnL5CkiLJk87SFCUo7WnHRIwzmqTbUnGcnIUn8M=
X-Gm-Gg: AZFdTZdwnYpVm0RtfK+MhJZl5OIOgma3A35emcg2Wm4RqXRn1cJVUJCqZ1TU5y/siiw
 LV3WvXqM/MSqxLjoFUOpp+tJhh8g00f3vaPNiRr6va+SxPHJwaeZhJjwCvEO2z7HVBflh78XfwM
 bG/o7fPXvlb/PB8UiSc9/yoEbphUpBZi0Xj2/45cseXQhgwjguT94+LJNNzp2GOyrIkyg6qPPc/
 X71CavouBgMCiOZaOevPyuZajMgX3lIoyFg70ijcGKMIQ7oRGKlvD8Gc7og1zq9PvvrqKjTxDZX
 zgGVQAsMd0wimi3jIwN2yDXVLuQeqcv1x4YqpGguZTVEwfVmLEnQfJWr/wGU+h2RYCRUL7h5+ty
 ceFGkdsoLjp4gqH8lfaXzeZm9LQM3CHJuqBX9Pn+OcGD2/3FndDKMPrF/lLjE5rJsubjRGxwRPh
 qJ2Be1g9XkwL1affGpai1HdCZZ3UIO8GgIvpBYCkTSpCAJcFXnu7vhbrFproaj4GCUouEiYdS6D
 yfnnOnIzJNuWPD3iFAZUSrNQdUsYggHgmzuGdekP5EegREL9H2+fRjtZz1zj5hucyJBUlFv7hcp
 Bk8cldsVWaDTBfPOL2YzKI5RRwnfZ/l3adiamayp8HcUkIyxidMu71i1xg7FfiqHNB7lqsbtOyf
 X0tW59XFeoZlteaCGO9tFmGAQZovoChrNGGIQXwJ9QXuwMQ==
X-Received: by 2002:a05:6808:c2f3:b0:571:d998:332a with SMTP id
 5614622812f47-57fedd4c83dmr8334671b6e.47.1797284316202; 
 Mon, 14 Dec 2026 13:38:36 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9?
 ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fe7137f67sm7542753b6e.9.2026.12.14.13.38.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 13:38:35 -0800 (PST)
Message-ID: <192aa4d3-24c8-46fc-bebe-28061c2e3ef3@baylibre.com>
Date: Mon, 14 Dec 2026 15:38:34 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/6] fastboot: block: Add device selection syntax
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, Tom Rini
 <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Julien Masson
 <jmasson@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Simon Glass
 <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>
References: <20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com>
 <20261115-fb_gpt-v3-2-7ddd7ef832f6@oss.qualcomm.com>
 <179510771079.2216103.5715688744743238662.b4-review@b4>
 <179683557608.2113561.5985311394595006790.b4-reply@b4>
 <3c638623-bae5-4578-9396-ec1b8bd1e539@oss.qualcomm.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <3c638623-bae5-4578-9396-ec1b8bd1e539@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 11:13 AM, Balaji Selvanathan wrote:
> Hi David,
> 
> On 12/9/2026 10:29 PM, David Lechner wrote:
>> On 2026-11-19 11:01 -0600, David Lechner wrote:
>>>> The block backend can only look up partitions by name on the device
>>>> set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
>>>> than one device on the configured interface cannot flash or erase
>>>> partitions on the others.
>>>>
>>>> Do the same as the MMC backend: look up the name on the default
>>>> device first, and if that fails, hand it to
>>>> part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
>>>> to select a partition by name and "<dev>:<partnum>" to select it by
>>>> number, the same syntax used elsewhere in the disk layer. Since
>>>> fastboot_block_get_part_info() is shared by flash, erase and getvar,
>>>> all of them accept the new forms.
>>>>
>>>> Example usage:
>>>>    fastboot flash 1#boot boot.img  # partition "boot" on device 1
>>>>    fastboot erase 1:3              # partition 3 on device 1
>>>>    fastboot flash boot boot.img    # partition "boot" on the default device
>>>>
>>>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>>>> ---
>>>> Changes in v3:
>>>> - Use '#' for name lookup to match the disk layer, instead of ':'
>>>> - Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
>>>>    as fb_mmc.c does
>>>> - Move the NULL check fix to a separate patch
>>>> - Mention erase and getvar in the commit message
>>>>
>>>> Changes in v2:
>>>> - Newly created in v2
>>>> - Has only device selection syntax related changes
>>>> ---
>>>>   drivers/fastboot/fb_block.c | 12 ++++++++----
>>>>   include/fb_block.h          |  4 ++++
>>>>   2 files changed, 12 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
>>>> index 16b94b8a0b2..fb0face0429 100644
>>>> --- a/drivers/fastboot/fb_block.c
>>>> +++ b/drivers/fastboot/fb_block.c
>>>> @@ -146,13 +146,17 @@ int fastboot_block_get_part_info(const char *part_name,
>>>>           return -EINVAL;
>>>>       }
>>>>   +    /* First try a partition name on the default device */
>>>>       *dev_desc = blk_get_dev(interface, device);
>>>> -    if (!*dev_desc) {
>>>> -        fastboot_fail("no such device", response);
>>>> -        return -ENODEV;
>>>> +    if (*dev_desc) {
>>>> +        ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>>>> +        if (ret >= 0)
>>>> +            return ret;
>>>>       }
>>>>   -    ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>>>> +    /* Then try <dev>#<partname> or <dev>:<partnum> */
>>>> +    ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
>>>> +                           dev_desc, part_info, true);
>>> I have been using this patch for some work I am doing and it is quite noisy.
>>> part_get_info_by_dev_and_name_or_num() prints for every partition:
>>>
>>>    ** Bad device specification scsi foo_a **
>>>    ** Bad device specification scsi foo_a **
>>>    Couldn't find partition scsi foo_a
>>>
>>> even though everything works fine. Should we only be calling this if e.g. the
>>> name contains '#' or ':' to avoid the irrelevant error messages?
>>>
>>>
>>> And second point on the same line of code. Passing true for allow_whole_dev
>>> means that "<dev>:0" selects the whole device, not just the first partition.
>>> None of the commit message, documentation (patch 6), or code comments mention
>>> this. I assume this was intentional so should just be documented.
>>>
>>> -- 
>>> David Lechner <dlechner@baylibre.com>
>>>
>> I forgot I had made this comment and that this is still outstanding, so I sent a
>> patch to "fix" it already. :-)
>>
>> https://lore.kernel.org/u-boot/20261207-fastboot-multiple-flash-backends-v1-8-611b03ff70e5@baylibre.com/
> 
> Sorry, was not able to address the comments for this series and now able to address it.
> 
> Yes, it makes sense to call part_get_info_by_dev_and_name_or_num only when the name contains ":" or "#". Went through your patch and it does the job.
> 
> Thanks,
> 
> Balaji
> 
>>


I should have been more clear with my last reply. I meant that you should
fix up your patch so that my patch is not needed on top of it. 

