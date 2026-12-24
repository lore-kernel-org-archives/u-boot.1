Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DAD606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 09:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p3cxgZ40;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HcUxnrkt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A5AB340D32;
	Thu, 24 Dec 2026 09:13:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eQek4KYuQTPA; Thu, 24 Dec 2026 09:13:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 920E540C84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798103580;
	b=aE7uTvLMbRPRuCnyrG7uTe2fZ1+lotIriYBeDWZOgniQ2grLWPTaw371UPe9LxydDrhn
	 IlKT841WTgvS5s8DDhJpgnFG1LNv1HQFsEX/yJlCAilxNTyIdxfesEJ2lXpvOjEagl/4m
	 LPmy9gkY2K+4r+z3Xm30d98UXfJbIHnTttLuNh377Ljc/XjGMIXyvgX+SN71k9wsAhGB+
	 lNGCHwfd61cyshFpUJVtKnhrQXn+SMTZVNBKHPDBOE67hTyahpyJGqL/otAemUeSUnFxe
	 fiklOSwaG+cuFsKd3Mu6D9qrgeBbGK21hbNcDBZgtzuARibjLhtMiGHbLzeOSuSQOug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798103580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=G/RSx5SJnxj+b637mfOjxWptRSu05Pbc0bemrEO1Wi4=;
	b=APIXRQEC7ha3/Kvuvk9AK8rTJhzTM+LHyJbo3gDPQrog06mWfcyCX2b9tj8XrJKuCtoK
	 BqC9qramWxtkqYksAxlNS8I8UevSFbpeaF8pLauguSDk4ki5FGOCO65JMIBIFpeZHD/iw
	 oaWt8KDwIq/XEXxHF/03GRngN3/9Gqoo30SwGTD6+5LbHyN/JKOwjvReRkiaCOaDgksOx
	 zRilJe2rSU1lkhtMiXmWDgqBM042mprQzZtPz3YhtaMgB7KgKqpgYO8CMdJPGct+bxMdZ
	 /CDhJL4U+l2Xb7F901xROE37CvMgnkrIiXKb4+lJP8o5WHRBADRZ8WGjnZDx2c51Teg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HcUxnrkt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798103580;
	bh=G/RSx5SJnxj+b637mfOjxWptRSu05Pbc0bemrEO1Wi4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p3cxgZ40/NAvAlN9vB/faymEPNCIyde/F/XqWKp1wKA/nMDnjs3pp3n7Umbs40UjH
	 c2E1DjEskZrYWiiwptgF8NxMRpwxTlVKWF72ji7CUhHlv+g05w6hoEyGkYk+zgR8XQ
	 SuKvy1zjjM64mVOxCv7LGV5RDuBc4+PLOPYWBbKXCiJsjpZzNHevfyTTFjOJbjcFxE
	 UxYroaqASLGWzOc6wAu2AJxfQJdCK0BKikK6PQ79XYXiLf+5ZSIqT5dvEM+1mfyI+g
	 CI1Hz0z9WpEc+ao2PwoczhdvZb1CNFgKMXpSyLwq5x7+PLIlvRW8cS/dqewpLsCxjq
	 WXewMp55pwMQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 920E540C84;
	Thu, 24 Dec 2026 09:13:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C6263330
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:12:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C31E840C84
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:12:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5XwJ1X_Qcrd6 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 09:12:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4C43D40C81
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=HcUxnrkt
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C43D40C81
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 09:12:56 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso25504565e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 01:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798103574; x=1798708374;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=G/RSx5SJnxj+b637mfOjxWptRSu05Pbc0bemrEO1Wi4=;
 b=HcUxnrktMDp4i/2HBCEyzTgiu1IG8U8wadQDQYJ9K96JSgSv4kUM1j+ng7nBDui9oa
 NP0d51FDN7YmtANKdvoQN8tl/RYIviGcdS6j+oFxoqENDd5CkQ7qdr5dF9jckTV6/f0A
 m98d4awvY0AP8c6BKgKN8iqBQP9zT4hh78O3dfNkE7dfRhlYFq4oJ44vzSM1Xzb7VkIx
 V1iX85oFcU6jqaqY8XvXtQYpW7Ur9HY8iDUD++1zHQFnmuqygJ+mPiUAWe2ZUGx7KF/g
 P0o89MMGBb/4odJpcZjl/eX8k/qdjkn3sWOVnKdFV6QhKmiz5AlqgdUlNhwNdcwC1Zfd
 B2+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798103574; x=1798708374;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G/RSx5SJnxj+b637mfOjxWptRSu05Pbc0bemrEO1Wi4=;
 b=EJDdg2UcYW+sr0/eEWN4mc3gPJAcyLFDKtPDfFRsTF2g09SH8DQcy9/8PUujPnYt6D
 YPSW9FPoD1f9vZ0JSK9DnFMkQg9F43tQa1xa/KNrHQLPDndJaPL272mlPpsUB74clXR3
 N4+igcKijXpfHBHdYMiS8TYcKN5ZpEyl625YlS0x27tahcr+6gXvkNoe0DDTqlNMVyFv
 g2jdlNhw2Gm35QiNyJ2oqIM5KqDn8yj24Vr11NjYxGWZiv3SYTbUWB+X+Ht1lJKyY/yx
 ntk6kEKUHFM54fRPTh5dxYIy8eKYw5DUuqWGwf5KZMazqmzIIItyArglDm3DesCCiQpL
 vfCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHfbNoRzVAp9dnWB/ZdxlLsuBeH+Brz7EtnRAHs9+B3XCRUMLRnELmEQJ8PS9dVfC+QKH5Z11c=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHief7prSPgbt5BdZ545k4hkZngn7wMXQl6VRwH4rFySRdJs6El
 XRfmZ/y8eBP2YJ0TV5sEtrNWb1BbkTUwDwZVJlmyHB/6YHJuMwo5Vd+akhBf3LlialI=
X-Gm-Gg: AZFdTZeT7Edd0YVXyCkzm9E7aG5djt2i1Po76LKVLGaIuCuy195lbtxKCGwFmOxnaJi
 d3jXliHLYB4oZv2G2a2/GR+GPRVnHFYdIW3BPTUdLpR6YVhDiTCeZz1+0jtwcq0qw65zMOX2AjH
 BsNgEnd50Btbpa8btPxwwenWmOJ9OEDvXK8CXFxowVASextAPjTcZl72p0Odja2ArqBdEb2MT36
 eoN07gbZZ+aWwEOH+abPgc6RWTzCCQYMsY/bSoDBfAN7blzEPjdn5f+oXPIeKdcRicx8qN9J8IV
 jQv5WJI4M/kmWo62979AKSytSDh4wjVIcLDCj2GfgoliJv581QvMYnuAXlQbIGZZTYBD1Y9BDGU
 90ruT+L5f5WYDafBd4KN0DIN91nyx09na/rYXTrlcQXUTe2+1tgGKQ5XdeZK6KN8Db/7oXrSS04
 PKFuyKkVXx0HAh73B+bsMR61ALuUgYRNdTWxUeZjYwVkwhZTUSkeCRiEJV1GN1V32VmCAPFwMrR
 iSOymNHuunuTUj3fKtac4P+/TnZae5yMjg2CBKGj2kudVrlQvBvbBAWH0WmH+CsaYDNkBb6gWQD
 NsZaXnWhGY51JLw7M6+Jpid+Uw+0dT+95BXpGtngPVjQRLBXnN5zScm1aNFwSeJErfPrTzJD1J2
 QQ3JWsLxKjNPZSAe1GvWrCcZ0OSGvBrCvCpLMbEmY3FDWbX4jd0TJsHm07TgcMy0lSQ5Vj/NKAC
 0gJPoLumEIV1o=
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id
 5b1f17b1804b1-4bdcf8d6685mr145222725e9.23.1798103574214; 
 Thu, 24 Dec 2026 01:12:54 -0800 (PST)
Received: from ?IPV6:2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb?
 (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm19203316f8f.47.2026.12.24.01.12.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 01:12:53 -0800 (PST)
Message-ID: <f7f6866a-6c29-4e39-a028-e874aba1fa07@baylibre.com>
Date: Thu, 24 Dec 2026 10:12:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/8] env: flash: Factor out the sector erase and write
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-4-65d35a7f7e67@baylibre.com>
 <540a327f-e7ae-4d48-8605-d7200c163107@mailbox.org>
 <785200bf-b598-4e86-b2ff-cc3997843f91@baylibre.com>
 <fe4ccc82-5465-455f-9107-41d482792de6@mailbox.org>
 <ab037320-7d63-4bfc-aca3-d210755f3098@baylibre.com>
 <680682d0-5038-4122-96f8-a786274e3cd5@mailbox.org>
Content-Language: en-US, fr
From: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Autocrypt: addr=clegoffic@baylibre.com; keydata=
 xjMEafx9bxYJKwYBBAHaRw8BAQdAtc85GIwDXLz0rh9thWXC80Lji0otVDVncXT4qaS4j1fN
 K0Nsw6ltZW50IExlIEdvZmZpYyA8Y2xlZ29mZmljQGJheWxpYnJlLmNvbT7ClgQTFgoAPhYh
 BJjMiHuM4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsDBQkJZgGABQsJCAcCBhUKCQgLAgQWAgMB
 Ah4BAheAAAoJEH6EW4KtCh6Tt+sA/jVC35rY1npFlOy7YnncTdrID8Qf855JA78IzXgvzpGp
 AP9FkuuT80m66PP3DvgYX9kVnG17mSDKO0+v2W18v6ZgCM44BGn8fW8SCisGAQQBl1UBBQEB
 B0DMwF4u//aQyzsFlO8rPJ/cqsAuPH80IeIA3HOEo5mlVgMBCAfCfgQYFgoAJhYhBJjMiHuM
 4ZUwFqUPr36EW4KtCh6TBQJp/H1vAhsMBQkJZgGAAAoJEH6EW4KtCh6TdSgBAMDS0MiWCivt
 LjzZc9bs+P/xdXywUjDKq3lpQGJ6vZ0GAP9vI6DnN7vwVK6jt6/+0aBGkog5Ura9+WwRFEdM
 vLfPDQ==
In-Reply-To: <680682d0-5038-4122-96f8-a786274e3cd5@mailbox.org>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 10:48 PM, Marek Vasut wrote:
> On 12/23/26 9:58 PM, Clément Le Goffic wrote:
>> On 12/23/26 5:00 PM, Marek Vasut wrote:
>>> On 12/23/26 3:11 PM, Clément Le Goffic wrote:
>>>
>>> Hello Clement,
>>>
>>>> On 12/22/26 8:54 PM, Marek Vasut wrote:
>>>>> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>>>>>> Adding an erase operation to the flash environment driver would
>>>>>> duplicate the sector erase and write code of both env_flash_save()
>>>>>> variants.
>>>>>>
>>>>>> Factor it out into env_flash_rewrite_sect().
>>>>>> This also fixes both variants, which returned success when the sector
>>>>>> erase failed.
>>>>>>
>>>>>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>>>>>
>>>>> This really has to be split up into smaller chunks, else it is unreviewable.
>>>>>
>>>>> [...]
>>>>>
>>>>>> +static int env_flash_erase_write(ulong addr, ulong end, env_t *env_new,
>>>>>> +                 uchar *obsolete_flag, char *tail_data)
>>>>>
>>>>> [...]
>>>>>
>>>>>> +        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>>>>>> +              addr + CONFIG_ENV_SIZE, tail);
>>>>>
>>>>> [...]
>>>>>
>>>>>> -        debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
>>>>>> -            (long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
>>>>>
>>>>> [...]
>>>>>
>>>>>> -        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>>>>>> -            (ulong)flash_addr + CONFIG_ENV_SIZE, up_data);
>>>>>
>>>>> [...]
>>>>>
>>>>> There are various subtle differences which are real hard to spot unless the code is incrementally changed.>
>>>>> This is what I have in mind, compile-tested only:
>>>>>
>>>>> https://lore.kernel.org/u-boot/20261222195238.99502-1-marek.vasut+renesas@mailbox.org/
>>>>
>>>> Ok I get what you have in mind thanks for sharing.
>>>> I'll split it in v5.
>>> You can probably pick the 01..05 patches, they are simple and non-contentious.
>>
>> For v5 I took 01 and 02 as is, and reworked 03 and 04 into one patch.
> The 03/04 were kept separate to keep reviewing easier.
I would have changed the same code again later in the series. I kept the patch small, so it should still be easy to review.
