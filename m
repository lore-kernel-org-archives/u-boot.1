Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8143D606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eUkjWA8s;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=L99IaFN0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B706810C4;
	Tue, 15 Dec 2026 15:03:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SRKHldAWG-fe; Tue, 15 Dec 2026 15:03:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 49B2A810B1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797347026;
	b=crp5j6iy7rNFb0ECDCOVlNd99VRj5a8fNWuifi6Ky+i9VhuMTUtk0D/JYNdQYXXCya/6
	 iNQ3TtOvGvSLe7rfFtRue0LT3w5uwvsK65Fbav3vkNwwHCCZmoj9O42pA3e8uoiocF861
	 RAlUezszVpaFEgFETHR37rirxu3HmiIbfT/5CLck/npfjgySssJceAbvZQQJCR+M5eA4R
	 ha46/DKVBf++sz0jrzY/QlOvyz1EzSGErCs7VgOcV463y+4SoEOMzfw8W34vQqGrIMy6d
	 mDubVXwTho0LTC5z34sq5BRhJ0Y7eprpQart5vSziwCXzWSSlCfWcLPVyA53VssXgpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347026;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rSkxymO9aq2LwYYz785rZr0euqICx5ahxeydiHVQ0NI=;
	b=gzTCAJ3lCNXWQjWNBWoER4/lcveg6yK36Vczjh7J+Fg4wHuNFl/w97mauZcrWBb4Yo4Q
	 RRngWExjGSFDz6UzITaPWsi4haJpYsSBrshU3nhCeTX65dkKgkeIFKaWrHBX59mn1VBSR
	 Al+10T4n4nj6g3naW0WeyGc7850xpww69qI025Rn2Dp+FcO1hnFwDlCrWJPfeAlfs7Wb2
	 O8kEA2bY5FLFv+bOGZ8m1PcgdbvK2bCitsH/Od5N8PQVH8CXWZK8KjomSmFcsXg2KUiZS
	 /jLvQsQhd2hSVLgrt39b9DxZ+e1uRHvTaYtLW6mGTbfHhDudzgcGn4rbKGbC7H2HrQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=L99IaFN0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797347026;
	bh=rSkxymO9aq2LwYYz785rZr0euqICx5ahxeydiHVQ0NI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eUkjWA8stD3OGH+Mmq5Ctx+Ic12Q3WusCE1/LtEPo+5Ofn+HdI6W4mKMajq3ulG7h
	 YTfEa7UozSzm64g5J/zkQYQYjXf8euZs+pgm+rcQ1PsEnbLGhXAGeHHN7lGzlhNRfP
	 Lze1bTf3vwS+zWHnO3Tn48dOOLOuNIyL4LSKgsGNyRo/CQX6smuzFqJrJv0II7T/AF
	 epnw6UslByiucYqrRGMnrQg4FBVjjGjvcMzC2pdHyJ+GjdrjMrXqFH68b0gW2TOV6D
	 pfWDyswBS0rODId5NDwt7RYOXEghO8Fidnk//j5TdApsZSsVlB1kZGoZuarIZkADSD
	 uxUAvzru3rx2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 49B2A810B1;
	Tue, 15 Dec 2026 15:03:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B38713C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:03:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 58DF9810B1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:03:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7j1MUT1W-IE1 for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:03:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 473DA810A5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22c; helo=mail-oi1-x22c.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=L99IaFN0
Received: from mail-oi1-x22c.google.com (mail-oi1-x22c.google.com
 [IPv6:2607:f8b0:4864:20::22c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 473DA810A5
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:03:43 +0000 (UTC)
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-57297329b3eso486181b6e.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797347023; x=1797951823;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rSkxymO9aq2LwYYz785rZr0euqICx5ahxeydiHVQ0NI=;
 b=L99IaFN0qVH2iA/H56XAsvRWQ1j0BkVgR+Ol1Fxa3jjngSlUwN9wxK8uwSEZzzlyCV
 ZN1zbe7CQNJVWPxxCutRSw6cLu70LSODN7qsyEBFkUCB/oxuiJjGUJuOsv/K+0nCxNYn
 rAn9ZUR+KfB9aePkydSK+YzaD9d+WQXUjlLj25xLqeOdHiPdViIprKiKV0H9LFnAvwGL
 5BkVfdW/xLyW7eKpCAhalJBYF7RwaUhoWLcIBFWwNkY47wPWSIrIH5CMFLVvALuyCk6j
 sJld8ccgXDcWM52GtVRBoARRoZ+uPVSP16Gh5YwQhGARapyeM36esjsWFeg0s0OmTBUV
 J26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797347023; x=1797951823;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rSkxymO9aq2LwYYz785rZr0euqICx5ahxeydiHVQ0NI=;
 b=ucVHpNhOufqaagyphGNsgVDU5KMogTmJ5g/fhL/DJoPXCH2qnyLTYnkGPPY7FfnxbX
 6LqHzm2NF8vfMTSUjbDw4cHOkH1uAK28tes4e7euMa/mIovvSXmSLUfKkBDgM8IRprpr
 YY9409syga44XEwTYabCQgsecG8x24P8MeyhEys3raDKsTLYjB8UmSUWYlMbDbhobxsp
 zwLsgEXmhjkZpFHdBX8etSPUTdoEO9jelZdHL/x69tn8GcYYP8FWzGN7Nq5j0d10Eaa6
 kiEdBVtW410oHJ6NK1vIQqQmGmX0vUlwzUBmeOP8Vv3C18/fposqdgupyBpmGo+X6Qpq
 43zg==
X-Forwarded-Encrypted: i=1;
 AL+hErFBW0gTZonSyYqHQSx0KjY7fOLXc18YKkVH1eO9QcSRK71E0xlyjEzAfPnVaL8kSeFmu6Rb6tM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z89gwYGb1u5CcVWcnpVjkZYdt4+KkgCMiFyg0+U3UHIVnnPYtpY
 00R5D9T9SeIee3uHz9kqh0pJEskM5trmHIQnZ8h8a/+UZuMKyaC/swTjYZRZAmTxdO4=
X-Gm-Gg: AZFdTZfDXpmXc7yEKTc6UoqYVz8JI1QZobY9ek+rwgiAM8H7N/UptXFeznGoNnqww0K
 Z6tEmXD2ib3jJnAlDvNOexCVqItjLa51tkbB6ALIaG7/g9xrLFppoP3SC7PlugqaFalBot/mjCb
 K+vTrkMd0CaeHQf4o/fFU0qKdXwBWsqaLMPi0IGpv0qvqhvqw6Bt8Un9RCY+3Kl47ur1XWDzqmz
 Z139hdCGK/4/OgJR+N3qt8VOFhQKbO9dKP/PP1SxpsJU8OqUsP3b2q7nJ/nfChiHjxWq7Ab42kW
 Q8E8nNOt8yU9sKEgRRc+lSHs/rroxDc10olWw8YCF11CYapxL10VUzRFeK0AC58Ao73w5iTccX4
 H70rsE5uXnODJt+xhCU6++QBKCpvGWUdCtsmjQi0RmPTkmjlFdWsgoL6KkH0C0mdcCG1XjfRHqM
 zal5v8Ifj+4IXSmJJ4JbAKtrSGbHoKO/Tdfub9+0/yXLbMyAJXqPnjVU0a6cmsu75+Ys8NrleRV
 Q5/ZKgq+eoes96g/kK/yJW6zRVFNITkNz5r54sj1I87sgTHmcN73EdXIdCnm1bCnqAnHt0PYuRq
 C6xYkREfqEeltkA00z57pxDFKd/50cerEVavluJBgaHFaQcXh2Zqdjwe3BIDLl0lp7FnLmSIULn
 1eh0X9YxGqlmXvFNYkZdBpopt
X-Received: by 2002:a05:6808:c2b7:b0:576:4595:982e with SMTP id
 5614622812f47-57fedc256ebmr10651839b6e.34.1797347021197; 
 Tue, 15 Dec 2026 07:03:41 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:aace:f8aa:bd9a:c085?
 ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043e92dcasm1416507b6e.14.2026.12.15.07.03.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 07:03:40 -0800 (PST)
Message-ID: <85c005fa-eb4f-4547-8873-46ff2d898060@baylibre.com>
Date: Tue, 15 Dec 2026 09:03:38 -0600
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
 <192aa4d3-24c8-46fc-bebe-28061c2e3ef3@baylibre.com>
 <5cda2c01-3e01-42a8-a854-b2202120e2f0@oss.qualcomm.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <5cda2c01-3e01-42a8-a854-b2202120e2f0@oss.qualcomm.com>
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

On 12/15/26 3:56 AM, Balaji Selvanathan wrote:
> Hi David,
> 
> On 12/15/2026 3:08 AM, David Lechner wrote:
>> On 12/14/26 11:13 AM, Balaji Selvanathan wrote:
>>> Hi David,
>>>
>>> On 12/9/2026 10:29 PM, David Lechner wrote:
>>>> On 2026-11-19 11:01 -0600, David Lechner wrote:
>>>>>> The block backend can only look up partitions by name on the device
>>>>>> set by CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID, so a board with more
>>>>>> than one device on the configured interface cannot flash or erase
>>>>>> partitions on the others.
>>>>>>
>>>>>> Do the same as the MMC backend: look up the name on the default
>>>>>> device first, and if that fails, hand it to
>>>>>> part_get_info_by_dev_and_name_or_num(). This accepts "<dev>#<partname>"
>>>>>> to select a partition by name and "<dev>:<partnum>" to select it by
>>>>>> number, the same syntax used elsewhere in the disk layer. Since
>>>>>> fastboot_block_get_part_info() is shared by flash, erase and getvar,
>>>>>> all of them accept the new forms.
>>>>>>
>>>>>> Example usage:
>>>>>>     fastboot flash 1#boot boot.img  # partition "boot" on device 1
>>>>>>     fastboot erase 1:3              # partition 3 on device 1
>>>>>>     fastboot flash boot boot.img    # partition "boot" on the default device
>>>>>>
>>>>>> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>>>>>> ---
>>>>>> Changes in v3:
>>>>>> - Use '#' for name lookup to match the disk layer, instead of ':'
>>>>>> - Use part_get_info_by_dev_and_name_or_num() instead of a local parser,
>>>>>>     as fb_mmc.c does
>>>>>> - Move the NULL check fix to a separate patch
>>>>>> - Mention erase and getvar in the commit message
>>>>>>
>>>>>> Changes in v2:
>>>>>> - Newly created in v2
>>>>>> - Has only device selection syntax related changes
>>>>>> ---
>>>>>>    drivers/fastboot/fb_block.c | 12 ++++++++----
>>>>>>    include/fb_block.h          |  4 ++++
>>>>>>    2 files changed, 12 insertions(+), 4 deletions(-)
>>>>>>
>>>>>> diff --git a/drivers/fastboot/fb_block.c b/drivers/fastboot/fb_block.c
>>>>>> index 16b94b8a0b2..fb0face0429 100644
>>>>>> --- a/drivers/fastboot/fb_block.c
>>>>>> +++ b/drivers/fastboot/fb_block.c
>>>>>> @@ -146,13 +146,17 @@ int fastboot_block_get_part_info(const char *part_name,
>>>>>>            return -EINVAL;
>>>>>>        }
>>>>>>    +    /* First try a partition name on the default device */
>>>>>>        *dev_desc = blk_get_dev(interface, device);
>>>>>> -    if (!*dev_desc) {
>>>>>> -        fastboot_fail("no such device", response);
>>>>>> -        return -ENODEV;
>>>>>> +    if (*dev_desc) {
>>>>>> +        ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>>>>>> +        if (ret >= 0)
>>>>>> +            return ret;
>>>>>>        }
>>>>>>    -    ret = part_get_info_by_name(*dev_desc, part_name, part_info);
>>>>>> +    /* Then try <dev>#<partname> or <dev>:<partnum> */
>>>>>> +    ret = part_get_info_by_dev_and_name_or_num(interface, part_name,
>>>>>> +                           dev_desc, part_info, true);
>>>>> I have been using this patch for some work I am doing and it is quite noisy.
>>>>> part_get_info_by_dev_and_name_or_num() prints for every partition:
>>>>>
>>>>>     ** Bad device specification scsi foo_a **
>>>>>     ** Bad device specification scsi foo_a **
>>>>>     Couldn't find partition scsi foo_a
>>>>>
>>>>> even though everything works fine. Should we only be calling this if e.g. the
>>>>> name contains '#' or ':' to avoid the irrelevant error messages?
>>>>>
>>>>>
>>>>> And second point on the same line of code. Passing true for allow_whole_dev
>>>>> means that "<dev>:0" selects the whole device, not just the first partition.
>>>>> None of the commit message, documentation (patch 6), or code comments mention
>>>>> this. I assume this was intentional so should just be documented.
>>>>>
>>>>> -- 
>>>>> David Lechner <dlechner@baylibre.com>
>>>>>
>>>> I forgot I had made this comment and that this is still outstanding, so I sent a
>>>> patch to "fix" it already. :-)
>>>>
>>>> https://lore.kernel.org/u-boot/20261207-fastboot-multiple-flash-backends-v1-8-611b03ff70e5@baylibre.com/
>>> Sorry, was not able to address the comments for this series and now able to address it.
>>>
>>> Yes, it makes sense to call part_get_info_by_dev_and_name_or_num only when the name contains ":" or "#". Went through your patch and it does the job.
>>>
>>> Thanks,
>>>
>>> Balaji
>>>
>>
>> I should have been more clear with my last reply. I meant that you should
>> fix up your patch so that my patch is not needed on top of it.
> 
> Understood, pls find v5 here which incorporates fastboot_is_dev_spec: https://lore.kernel.org/u-boot/20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com/;
> 
> I left fb_mmc.c alone. The MMC noise was there before this series, and your patch also changes MMC behaviour: "-" no longer selects $bootdevice, and a device like "a" or "a.1" needs a ':'. I think that is better explained in your series. With v5, your patch only needs the fb_mmc.c hunk and its test, using the helper as is. If you'd rather I took the MMC part as well, I can add it as a separate patch.
> 
> Regards,
> 
> Balaji

Thanks. I will split out the MMC part, fix it up and send separately.
