Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DAC4606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DQURXN+G;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z1zoQDk6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC2C240B45;
	Wed, 23 Dec 2026 20:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D4OoOfblu0cA; Wed, 23 Dec 2026 20:58:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CC02740B2A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798059539;
	b=J6R3BHnYsdR2eDmjPLXCGl8tRXOCYnLWXAym4Z83TckO4w6vSlwCYURYGkDwS0kDkE6P
	 UwCTteWhO9RGQ2RAkhSq1cLrUbWcXCs8bmcp/tlGnhSS1XsPH905Cfw4CvFvYlkZaRV7V
	 JuEvIrNupRVvRzUF/yE4DtBCcYPydYoPBk2Fx2bA8ayCGYz1FBP0RFj2wqIHuM7jiYJwz
	 gySjxRc6rNs46P+0cLgETOjtn7mtBt0umK4RKXQ/IMlpFbaFr0B4hfzv/K7AcVSivtvoE
	 KImt9EmO1KVL/OqCqTdcL7yJyUMDEI8IVEGHn7tncYIYtteWj/nKIisx35boxIoq1jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798059539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qxhLsoBtiq/2d8cQ1W5RdfpmZcp9fJeWVDuYHsUD/88=;
	b=Ffzt5A7Wc6JBhlPX49fVjkoWP+2Pls7Em0yUpmNURsEbHXhPgVRymHEZQlvUx/y7z5w5
	 hz/qq/gbn/IgTiu2qJQMfKfRY0Xtd8PyMc1WT120CJx5dnqq1Inh4rVRCGbVf58HCzxbf
	 Bc4UBgKx0KiWKwhCyRmw/UAVpTp9V9k0swAoPPK8eOWvFpfApnF8iU+y3zeVmDuwaqvVn
	 KwQj7ldbdTRO5fBZOeaRm+CidqzOH9gLgxnhh+SMNuLtoPFiVhwziZhRGVIyzHjTvYE76
	 HF4OhLl249PixQPMjBTfxleq0+/i1oLkiJb9AjEvwgmpCa/iH1V1glNbC0S0s9RNsVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z1zoQDk6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798059539;
	bh=qxhLsoBtiq/2d8cQ1W5RdfpmZcp9fJeWVDuYHsUD/88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DQURXN+G1uLmC6NYaA/yo/Upcy+zDbGiJux22E1TbVS8sor0Q+q0Nr+WAPPbanC+J
	 1tN8q68ljgT+SbEqBBuaLDJ0qnyxXNwF3F0+dsUn8BeHXyfEstuh/vhSn15yaxC0Rp
	 lFa3dpNhh3j65zB08EuBiTiuEsVPalUDSCMdWAhCLvmGUTqy7O8u+8x2ZbK+GzkP+T
	 523yfNgajxgeT/eZupdX44fpY8CI3ONdQB4FLaQfoIow6x6gkAfHNap9126wOzWoJI
	 /6wRkNQkjeGZLu0sptL5cC6A/LwakJJFLeGI3xIo2KkxWqghIUpZWcCCHK4UfgO2hs
	 f4cudPDuWIgzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CC02740B2A;
	Wed, 23 Dec 2026 20:58:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 53E3622D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:58:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3979340B2A
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:58:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0RYryf2ZQiPR for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 20:58:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F09E640B05
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Z1zoQDk6
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F09E640B05
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:58:54 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca7c7so14334745e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 12:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798059533; x=1798664333;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qxhLsoBtiq/2d8cQ1W5RdfpmZcp9fJeWVDuYHsUD/88=;
 b=Z1zoQDk6X9+k5mVGFjHy/des93qk2r9fqDolkhAC+TugD70V4KPzKdcP4azaRKWRmf
 A2DfDhskruDLE9vh8bSTEbEg5X4CXjvD9nyiMpVZShUv9cmLl2j6b6hXBTFjK6BFmpyn
 y1Kw/QbnNaQEWPZ6+KaNQGxrDNGgH479ZoOJz5RA9cQSdhsby5lQ3s0OPUQ5EQegnDZQ
 JnQcQ2qZ09vCOfF1RPEwT1zsW+qVp9dRMMeNNteRUQusRtt167t5F/pyvVkQZNf/+jGT
 oySB7y3ashvSJp6WnPo14aUenI7inQgzpuRe/XU42O/mmy6atMWTKDsOrMLu51FwaClQ
 vLZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798059533; x=1798664333;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qxhLsoBtiq/2d8cQ1W5RdfpmZcp9fJeWVDuYHsUD/88=;
 b=n/7MfDNyh3gZZyeTlPGpT/xrwgzRhS/5enAPFk+/dS3t8jl3rpN59AMk032UeFDDbT
 4lWPzVlblNwZzJEf+/RITkeikTee64DQdRdthibnqaRIAl0hnHTBHfB961nGbxMy5hKx
 +O+FxP/1WXl4ccnKCP2jLNQzp6ZVjRYZ7Th+vs649jsPER4IOdXFf67Hy3KImz0IGjhr
 EXco55vwlUtfMKHQmpzTX9c67GaCrkE/K1/Kz5S7CEu/CohA02jrnhjLdm2RQEFGgD3g
 I8gRdkyPceMRnNppUOE1yuXdi3giVyTbpVJV4I/S1r0X9U+CdlzysE8dH3fmQVxZvtWa
 ldzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQrcdPVKYffjtnrUgI8WLCgSXySsR92xcWcDadDrnCRAIHjS781uKLlIvLO68KfNYxI62VPbo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEVftWyHqPjmEX8OBEyJiS2oCR2hCahMBuHJJuBr8K0pv4SRFnN
 mPzi0RiB4FzkqhvenK3ClzKv65iaBuB4h5iw4w+n44c4X0blRKo805b40AbHfVkLuqo=
X-Gm-Gg: AZFdTZeVo6WEUm4VoaknILKrlodCc/gnocHME84FoJojCKB4449IqZPdK+zSoVWe5Ac
 xJ4FEiKsRRKjYzaTCtSlV8IDqaFcfR0X7c1DevvKEbWplRiuLHrRoi/L9oEgXMN4OLr6epP3Q7d
 sK9GGZBFMkjAv+tLinfncSu/cJnxn0hZCCyuw+xJPR+rlwZeC/2b93KZGXZJuZOGZE1WGC5eeSv
 EMQ3VqWr6zzYa+7Q0GwlYEal4UreJkkORf2zPhn97BuhgzkifCDt7Wi5vHk0xiqLBK57F0N4YvL
 q6ugjQJQ4pfr71bpUPrQmTN0Tp0nkggbtQnPPSrtRDb3IE/RfxLM21NVl+S91+vhqKOvSTWeaJo
 Ki1fLGfKTn4BlWf1g9YzsjPBoaJE46DJSY817TSEErNFDUCef6hWUViuSTicaKK8OLOz1WWyXoU
 BDmiLxip0bN102qhPEy2Z4gc0NPtz2rKWcejsbZXN01ZyCcLvNExiDDH9Fe+X7rI/+Yiy6478NK
 67TJV5I3tGj8E+S6lL3VSskSmApmPQveOxxEDm0SlPVHQlu0EWsFf5Rns2WqyPbrNZSiAkDtND7
 Yz3T/HAQZaJPxkV8kaDbMb3YMhH8l2/3RhQ95Ar1mFxoVjRQZO+EQJ77B7/0vEY3UsFl5R0BSnU
 t3DHR4gKUS34rNY//W0hIHCxhhUbNuEsZflWcCTJ07Kuaw2SuI1sQ5LJTyVy2GavDhr1cAX4KOA
 NsoZlQVQ6fmHc=
X-Received: by 2002:a05:600c:4f47:b0:4bd:bed9:22b5 with SMTP id
 5b1f17b1804b1-4bdcf8d0815mr131736135e9.23.1798059532994; 
 Wed, 23 Dec 2026 12:58:52 -0800 (PST)
Received: from ?IPV6:2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb?
 (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102b098sm303605645e9.7.2026.12.23.12.58.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 12:58:52 -0800 (PST)
Message-ID: <ab037320-7d63-4bfc-aca3-d210755f3098@baylibre.com>
Date: Wed, 23 Dec 2026 21:58:52 +0100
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
In-Reply-To: <fe4ccc82-5465-455f-9107-41d482792de6@mailbox.org>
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

On 12/23/26 5:00 PM, Marek Vasut wrote:
> On 12/23/26 3:11 PM, Clément Le Goffic wrote:
> 
> Hello Clement,
> 
>> On 12/22/26 8:54 PM, Marek Vasut wrote:
>>> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>>>> Adding an erase operation to the flash environment driver would
>>>> duplicate the sector erase and write code of both env_flash_save()
>>>> variants.
>>>>
>>>> Factor it out into env_flash_rewrite_sect().
>>>> This also fixes both variants, which returned success when the sector
>>>> erase failed.
>>>>
>>>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>>>
>>> This really has to be split up into smaller chunks, else it is unreviewable.
>>>
>>> [...]
>>>
>>>> +static int env_flash_erase_write(ulong addr, ulong end, env_t *env_new,
>>>> +                 uchar *obsolete_flag, char *tail_data)
>>>
>>> [...]
>>>
>>>> +        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>>>> +              addr + CONFIG_ENV_SIZE, tail);
>>>
>>> [...]
>>>
>>>> -        debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
>>>> -            (long)flash_addr_new + CONFIG_ENV_SIZE, up_data);
>>>
>>> [...]
>>>
>>>> -        debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
>>>> -            (ulong)flash_addr + CONFIG_ENV_SIZE, up_data);
>>>
>>> [...]
>>>
>>> There are various subtle differences which are real hard to spot unless the code is incrementally changed.>
>>> This is what I have in mind, compile-tested only:
>>>
>>> https://lore.kernel.org/u-boot/20261222195238.99502-1-marek.vasut+renesas@mailbox.org/
>>
>> Ok I get what you have in mind thanks for sharing.
>> I'll split it in v5.
> You can probably pick the 01..05 patches, they are simple and non-contentious.

For v5 I took 01 and 02 as is, and reworked 03 and 04 into one patch.
I'll add your Co-developed-by and SoB trailer to it.

> I hope to get input on 06 , that one worries me a bit.

The new order LGTM

