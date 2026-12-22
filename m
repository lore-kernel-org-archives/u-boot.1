Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD413606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 08:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vG/DTv0j;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=IDpjXGXE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A472D4066C;
	Tue, 22 Dec 2026 08:51:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lC4uDMrpsDI; Tue, 22 Dec 2026 08:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E51D540663
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797929469;
	b=Wc2hAHvJMaAYF/11BswxFkEi8H1wnEDzsBSSwDf424wafkDRwVxGBLHCmZFHU2LB5N/O
	 AUvHQudooOvSRDDXglil8kvgTlsGVTKuEPmE2nuQEWAkLDXmVzptsCuVkXxMuj2pwWyed
	 xnnswxLnp+yR+ZtbYFWjC5LPQSZ5zuhZ86xbA7OZ2SoPdRRGzBiqq30Wt7AqvS+iOwJoM
	 XPXQbien6fFZckOj/XBbMB0xPb+vRlQ5OUFCK1NESZJkExRSzwV1d5VYzgGSq73BR+6Oq
	 7V7Oh3E9czKiAm78vsfNE6szX4pUCsguXwVSMxHrO4kSVY/bQlaO7TqBRQm4bmATVdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929469;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=D4jVh+Q6pwkon81MKdwI+RXjb53+ww0B1Esf1Mza28g=;
	b=QNj9Nxo9qFr8+Pkc2j+MxWbmncx6EGkzXryNgvbNEPIfO+C7Q9DEM4D3tqZ1b1Dj0ugl
	 zqoXYQwIUJqomCMOOxIsGv6A1vDn/IWKlaCBNqO5WTJQHtJPQVPjwyoQ/eOjEFo27uBci
	 Li2sbdsaE/Yj4E+xoKqX6CWmq3EKA8CAtCTo9YK4o381Umc+WeJXE5aGDVftBl0UDBs1H
	 ZtN2LiJ0u+7c+Y23HikqOEYPcs/xqCrCGw2zWhU4TysygU11mAGWVjEdbTrURVGcqUVOT
	 x/4bTAoeSbzfXmEG0P1XJklkywx/34+I2fvbMKLCpzM8C80CIaU5ksNIKfohMIMXVVg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797929469;
	bh=D4jVh+Q6pwkon81MKdwI+RXjb53+ww0B1Esf1Mza28g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vG/DTv0jNK2FlbChfA9hNLomp+aTO+otydUH3otpQUdTEn5SQaVozIWHVYp2gqLmb
	 jWQ9DyXkaSkcPcowNEPOR5zgZlFXwdjKVEkP26FNh0DMaAUs4qwy2+/tR9reXrs4CJ
	 7uIE6GOELVcWaNhATfWOXP7HKP0MneATQEQ2qe4xsIGkK4VvqmKZZ4Eodj8LAZgaN6
	 otlZVXsMJIy4iNHJBz2pc/oCBV9bhvaSdOgN+9crxpb637B8RekxPxPbrmiALsNuLv
	 6ur2myYxbBWWvFe+DrqGSNuXpHWhvv6ysDQoEtoCGnbY1/nPYx3slUz0LNT/8hijzs
	 l/u2BaAICqOcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E51D540663;
	Tue, 22 Dec 2026 08:51:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BD2D4EC9
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:51:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A291D80DC2
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:51:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UDjNNe6XK7kV for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 08:51:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 40FC480DBC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=IDpjXGXE
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 40FC480DBC
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:51:05 +0000 (UTC)
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 108A440218
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 08:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797929463;
 bh=D4jVh+Q6pwkon81MKdwI+RXjb53+ww0B1Esf1Mza28g=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=IDpjXGXEa4ej41Aszn0Fk6+rbkAj81zPlUrZIyliVjkpV8xhAbC+KTSmKY5qoEJ6l
 zs2x/AkXKyWvrIp5UOLS6xn0PL4IvwAXoOaMtOx1LLu7/wK+QzhThyE+qS/zp/Ggej
 PNEKSEbGNkolP8Apjrg211moKfa399UUcCPFuUoyKiyxPbcsVZvvp/DnnoBRTbVH8n
 yMmKvQbySHhEVmhWIH8mj2qesFWF/j/Pn3GDCAuxk6STqtQRFokS7AOnU4O3Z5EOsi
 K+Z4TLPOaiC0ejmw2tJFA4BR6Rjkz43QlXbomAmnx40GVPg2Dc52h/MR5pMevnZWZT
 4SpQt+80hoKo9nxLtnh7LoooTbH5dz5Qj4mdWVnDII7HWc44k44NGnNolpDk7eeaDP
 f6DIDFeK2PNpcT/kxLtrXzjP64K8gY9ZN9l8f5NDJ7I6JDshcgxyxikf76MRZ/BA0k
 EZsj852dun9zunzuxNnH2Edax6vHDMPEFFu44JrXt+KkalGnnIDz4/hlKbIGIF5nKT
 Lhdm/8r5Nsa4ovt/ddWUKWO7Oio1Y9xjjDmpVbFmL8f4lc/85NqEi4Q8aeaKAh4fvv
 2C0KEcOp5F7DfJWYz1GiY0k4IVhDMSvrCGwxHOJPyMSATwbPrbn24OSicywuneF3E9
 WLGWq0yGx7AcT0Fty1GYJfAU=
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4effafc7e82so303232f8f.0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 00:51:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797929462; x=1798534262;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D4jVh+Q6pwkon81MKdwI+RXjb53+ww0B1Esf1Mza28g=;
 b=HO3FMQ4Ekm5nxZYR2ukNLl0RxLQ0ML+bq3CLWfLFhe2Vspd802nFwsK/7Lnktp6htE
 +Aj9wjXel9IW0FuvdAxEXfa+tlt5N93GlnIy/SzSbEgEX12kPK4l6LrLxy8mevpywICn
 O2SHP3jS07BfAwXu64PHcaxLmYsASQx+Ewmjd4YJ1yKY5Cydo1LkKJlFd13pyQdPfZ4l
 +3Mm7ZEfFwMgM3i2gixb1nKgQqOd30jv0PvbI+FR1CF9/HUds0fciAWGvxXdD+Qc1JXD
 NU9k2y+v5IbV9YdAxEjzZHWgYYwRDgt8lX+lv9J04RTtB0BeGkE3aZFOHMoSzbzObwNC
 0WSA==
X-Gm-Message-State: AB4q+uFFQflPsLvbE++OzzFUTccQEMXNFek9Bdg2+ccGUf7mSrRAHR4z
 EEX3xrsDO6K1gCPKlpV8TuC7rrA+tRTrZ/m0c0DS2fiJW/R6T+FlWrkQinpfIaZkFZ9risQfyNQ
 AxzzOPjiLzhKrk06Sb4S/DFK0NJvEB+/5euariz5eHZuE2hQ2by5LcAckJLZbnj/h6CTEX+kNDy
 L515/pWUqacg==
X-Gm-Gg: AZFdTZc6VrD+8WFC95HUSsrpUXwoykwwX6qi9HFI1be1lpo0dtaeHQCRR9WgrvFO3tc
 oEd8Fi/LP64dE6gh++Q3feZk2ZZp1wBSN2lgfB3KGs8l2ZerHWeUILc6UvRmaN+ieeX21h1i/4r
 xXBaBBXShaqXRZeTPtnlwmrMRxtudukGEDeroBvnVWfPRzRpl6MQ7CZ0gT7pcSKsTBw8j1qniHC
 oP/ECXFOt7+KP85vJiNxRU/g0N5FHROd1pZ8eOy8zPaJu9udmMoX2S1xeAPVnSXfWBiILPn9ngt
 eOdRJNUbGdfeaFze3bBM9GKLT9RJ1WlroAt7SOhpYTaVnT7Z8PcRNH9yURrmtAY9mzQO4L1cNT9
 T0gl+UiNtcWEpKSPvmoM/xUCFO4wJg1CO8CZw16XU2Z0mJh3GpaX6wMNPzjcrPXwxNpPXzpSZye
 wFtVQ8gOV446ztKDXYf6mK8hH0Iprih0tAg/OldiBc8pn+IAPay9vtUixzLrt1S6K/jR4B0T6nW
 ZoPyBG8sxk=
X-Received: by 2002:a05:6000:26c1:b0:4ac:84c:70df with SMTP id
 ffacd0b85a97d-4effe7c3938mr2054302f8f.45.1797929462568; 
 Tue, 22 Dec 2026 00:51:02 -0800 (PST)
X-Received: by 2002:a05:6000:26c1:b0:4ac:84c:70df with SMTP id
 ffacd0b85a97d-4effe7c3938mr2054259f8f.45.1797929462101; 
 Tue, 22 Dec 2026 00:51:02 -0800 (PST)
Received: from ?IPV6:2a02:908:1242:30e0:3cb6:5b8b:4027:b62f?
 ([2a02:908:1242:30e0:3cb6:5b8b:4027:b62f])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef405b942dsm23100811f8f.20.2026.12.22.00.51.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 00:51:01 -0800 (PST)
Message-ID: <c92cef4d-1606-4158-90fc-6a054277d3e3@canonical.com>
Date: Tue, 22 Dec 2026 09:51:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/22] lib: charset: Move u16_strncmp() and u16_strnlen()
 to their own file
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
 <20261219094219.1582403-3-ilias.apalodimas@linaro.org>
 <f38844c4-4055-4a37-adaa-078e5e1fa748@canonical.com>
 <CAC_iWjLzU55Yws9zuiuJCKNK1SdzOKH_G55MZxCGyiLeyX-h-A@mail.gmail.com>
Content-Language: en-US
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <CAC_iWjLzU55Yws9zuiuJCKNK1SdzOKH_G55MZxCGyiLeyX-h-A@mail.gmail.com>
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 09:47, Ilias Apalodimas wrote:
> Hi Heinrich,
> 
> On Tue, 22 Dec 2026 at 09:19, Heinrich Schuchardt
> <heinrich.schuchardt@canonical.com> wrote:
>>
>> On 12/19/26 10:40, Ilias Apalodimas wrote:
>>> We are trying to compile the EFI runtime code as a standalone .o.
>>> u16_strncmp() and u16_strnlen() are needed by the EFI runtime so
>>> move them to separate files we can compile from U-Boot proper and
>>> the EFI runtime object.
>>
>> u16_strncmp() is consumed at runtime via macro u16_strcmp().
> 
> Macros are always inlined no? I don't think I have to change anything here.

I was just trying to understand why u16_strncmp() was in the change set. 
When I grepped for it I could not find the runtime usage.

> 
> [...]
> 
>>> +}
>>> +
>>> +size_t __efi_runtime u16_strnlen(const u16 *in, size_t count)
>>> +{
>>> +     size_t i;
>>
>> This does not not pass checkpatch.pl:
>>
>> WARNING: Missing a blank line after declarations
>>
>>> +     for (i = 0; count-- && in[i]; i++);
>>
>> ERROR: trailing statements should be on next line
> 
> Yes, but I was just moving code around, so making no changes was
> easier to move/review. Do you want me to fix those up in the current
> version?

The patches should pass checkpatch.pl. Just add a remark to the commit 
message why formatting changes were made.

Best regards

Heinrich

> 
> Thanks
> /Ilias
>>
>> Best regards
>>
>> Heinrich
>>
>>> +     return i;
>>> +}
>>

