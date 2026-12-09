Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD98606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 17:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Sc07PNxB;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ItfvAxW+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8504B60AB0;
	Wed,  9 Dec 2026 17:37:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7txiMlDZAVXT; Wed,  9 Dec 2026 17:37:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AED2C60A8F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796837839;
	b=KqaltcpFkuP9pdBBSMGvb/5QhcbGdew6+5zXUp6oqgxl0b4h1kmj8N3jnjsVjp42FgS/
	 6JDz3ROkyfi15YaHbk4HhOUO2Un4c3xO1DkmMzV/wmZrinMvp50LG0F+9PWetLyWp3eQ0
	 Px3p6mmEEQZVRG8RcP1NWhlYajen3KqCB1gj0X/UarAzx4Pt4LVluUwefVx1kzCF4j4QT
	 sqPsdNEy5ltk01P0W9pPbUCfkzcEEpSI2LKdXYPEIeNwm8Fn75Ak6s5ZVL2n6D818tOih
	 lXWyNWQb79czxa3G6sUqT+8gLBgyMRxlytdG7N+94R9+R/wxNuEpUbBZQEtI6VH2+ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796837839;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TN3jcCIS3rlbCCTSmMdIfQ6ry55glbcKi0T3ZG13hMo=;
	b=oILQvPBKcyLu5dCpE7ARjbibMYnhNJcelVQpGeiGKpHR5qoclNY6Jf5Ca+K6M/yTOTxQ
	 jbMWF+xVpMoV7m17eGMu50HElp+XzAOVWLQhEagfhDmfcjM133AbVDfqqK4mWNh0eKws0
	 Wc/lA1M2rvcTPCLfEINDO0U8AzTOdWUf0KmAEbmR9zb3c9RyG6PQj612m61jEJQQ8+1WP
	 BlqkBgX470awbvusE7/FSyEdHsfNcRNczZqAXAHvPYoPiIgA/tQ3zeP3SuaumTWA3+xHl
	 imSOqpWULap48HJ28fufHnXrei4Hod6F1t3f9xlYhL6RhHlIQ8ffjWx2oolONw/Sesw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796837839;
	bh=TN3jcCIS3rlbCCTSmMdIfQ6ry55glbcKi0T3ZG13hMo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sc07PNxBxxfi0Q29FeJkRA+UBSJYbmpq0dk0dFGXMmNz/VmcIDHBLiyxZk6un+Suz
	 PRDpMFDgwJbp6luKHWHa9kB1ZCfbE6IpqCttXn8XkOFCjtgWEOYGQNWHOkTkiJFtLJ
	 4awgmK8Xe76cpWwZt0XoaAHRSumdTufuu6jsIKcDVCNmWf1pfchXxl+mumVgDhHk/t
	 xArfwvivDf2acttAjHx8WHXIuiWR9qErtjD/a7GgTTLQQxTNrONTzLn1ThY4/6cBck
	 PNKR8NSHKUy6pZjCgh1NeQPgFgvEKBpXvHBrWdhMzRq3ExJE2VDWmoJ9AJNRXV39UY
	 ylXmXGSWrjjUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AED2C60A8F;
	Wed,  9 Dec 2026 17:37:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 970799E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:37:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 88986405A9
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:37:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EWvFVU8Srreb for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 17:37:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 779FC405A7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=ItfvAxW+
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 779FC405A7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 17:37:16 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so1006253f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 09:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796837835; x=1797442635;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TN3jcCIS3rlbCCTSmMdIfQ6ry55glbcKi0T3ZG13hMo=;
 b=ItfvAxW+S0LeLPzIUsveBo7DW708A4RLMtDxA1g0+qfANY2+iwHVihB1HgTPeBUm2d
 fIdBSsffJia0HeMhZBx6z2M61YctrexJ0aoaP8sbFrhAMGfRw8V/WBQ0DU1ohdr4LB5r
 MoCGfWAmGZS/HXeyjhvlF5WmZkuXVRY7fbFYCjG/DXjXDj8mQSnF0t8XXZ/D1kibtGFv
 l2p+WIxjSNmPDuariPodgTDecYQe4DcyJUUzTBCI8QlKaFpiwLV6BQC8uCSnwGDmEhU2
 KNgprSQb28Rw2cdkyubf/mXOhYwrgvPQa/ZqeaIQ4YVa6Ia6Kpl1RtewR+irjj97/Okz
 p5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796837835; x=1797442635;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TN3jcCIS3rlbCCTSmMdIfQ6ry55glbcKi0T3ZG13hMo=;
 b=WN/OHz12uIcDPS5nAByH3JeIprjFX338jpTFzo/7/849ZX51WCbI4LArXdJmWiOJYy
 FkcCld+US9QfoLsBVtjfbXO2Q9SLX5Y8oBuOT+Leb8q9I6BvVnDgPwjxAkd9Jn6kg/Qg
 IbZnHEJXhusIt0nw4Vi1Uz9L7z+nBgb/3S/vLhIYS2sz5R3QYQUr+djuz6EVe6fjMZMp
 MuR2oUMvoFt6wt6z4JpCmR5tH/V8VCiCijIPQaSBHUMUUjJkOyzt41aRYg5hCLpUcyb9
 mYjXOj9UjBPD89upCCGr93MEMXm2XEhApQNMzm4DWpjDOrCy1nn9Q0ZUmlJcoPht6tIK
 2n+g==
X-Gm-Message-State: APuU4Z8XOUcCV/xYwrXewNUbWX7rq25d9hldrU7DN5G7oETSF43sqP/O
 fp2mnCf6m2tHhxeCVKOI60mRunvtwBIdxmdJI9Nky8CcGHSWzrCAzhMUhi7QyUygSP4=
X-Gm-Gg: AZFdTZfBa4veMBw+ei6PTpnZ6boR5/3c+Ej2cgmK4lC5Q5o705ph36OW883fnYsez6q
 d+8SxcCwChThfN4jb46IfHAEJXZoIcW6SL5JLNmjzdi0/3AtB+iakvdrgk91QhX5M0PumGFVzlN
 E7o4mSnkuIxUO4I7xu6YDDOnApx2yGV2VWjiH9mE14BIpazzVpzrEMYIIhc06PysNfh8m1QMF19
 mn+TrMF6OIQWGJyaw548tF4P9uHqY6l+0FJ9HAXcgtJ/7QpTTAzPbj4Kt3gFP7c/SM/KmGvVfEe
 mEDzVhL9Z6T7XEWScnd5THJwKrB9YrlilSh83Spb0MSEdHedRphmL+Fy+APj6WK2VegYVSTRvZl
 LaiWsLCAqnsvoRVwOVte3/KzVIaYXovLYwQx9XJ7Tc2z5h/jzK8mjf1i2JXbBLbyq/cvOvShMmM
 3RP84kMuKPj+L73KE9daPDWjWLK+zy68w7a7oLGq/uzpfisbmH59NvtKHljmnjWFuRbDJ/V6v2f
 eB7KsxSISE9lDPrr26bOyPPZIINnuZxDfSAhqOSYernXFFik9AEmDK6D4m6xhrVAK0cNbEiNjju
 Rvq2XwFezaWe+wszSsaDeF6/TYe5OQ/iN/bjKIZZjl+uj4GxDF1IupJgPczsdSC6SVDiYjxFHdF
 rq8TlfniO5ZKfEQ6giEoR9W9x+dAi
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id
 5b1f17b1804b1-4bc0eccb793mr86106795e9.4.1796837835155; 
 Wed, 09 Dec 2026 09:37:15 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:6cad:fa66:9ed6:ed74?
 ([2a0a:ef40:ee3:3401:6cad:fa66:9ed6:ed74])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed61f92sm71070175e9.0.2026.12.09.09.37.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 09:37:14 -0800 (PST)
Message-ID: <cfb16d19-a93a-4c98-840d-6d6a29d9dfb8@linaro.org>
Date: Wed, 9 Dec 2026 17:37:13 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 14/14] test: Ensure ext4 file system is truly clean on
 creation
To: David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Kory Maincent
 <kory.maincent@bootlin.com>, Linus Walleij <linusw@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Tom Rini
 <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>,
 Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>,
 Michal Simek <michal.simek@amd.com>,
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
 <20261204-qcheck_fix-v4-14-3cdf2e164297@linaro.org>
 <179677152464.2112139.10110521309960489670.b4-review@b4>
 <32b48738-2bdc-403b-b711-cfd757f43be5@linaro.org>
 <179682996108.2112139.338582172138931087.b4-reply@b4>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <179682996108.2112139.338582172138931087.b4-reply@b4>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 15:26, David Lechner wrote:
> On 2026-12-09 10:32 +0000, Andrew Goodbody wrote:
>> On 08/12/2026 23:12, David Lechner wrote:
>>>> Force a run of fsck on the newly created ext4 file system to remove the
>>>> orphaned file that is present despite being marked clean. If this is not
>>>> done the integrity tests will fail as they will detect the presence of
>>>> this orphaned file.
>>>>
>>>> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
>>>> ---
>>>>    test/py/tests/fs_helper.py | 6 ++++++
>>>>    1 file changed, 6 insertions(+)
>>>>
>>>> diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
>>>> index d6e0f5e65d7..7bfc076f05f 100644
>>>> --- a/test/py/tests/fs_helper.py
>>>> +++ b/test/py/tests/fs_helper.py
>>>> @@ -268,6 +268,12 @@ def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False)
>>>>                                          shell=True).decode()
>>>>                if 'metadata_csum' in sb_content:
>>>>                    check_call(f'tune2fs -O ^metadata_csum {fs_img}', shell=True)
>>>> +            # Cannot use check_call here as it will return an exit code of 1
>>>> +            # as it modifies the file system. The -f is needed as although the
>>>> +            # fs is marked clean, it is not really.
>>>> +            ret = call(f'fsck.ext4 -f -y {fs_img}', shell=True)
>>>
>>> Do we need the /sbin PATH addition from the previous patch here too?
>> It is already there at lines 256-8.
>>
>> Andrew
>>
> 
> This jumped out at me because in the previous patch we added an env=local_env
> argument to check_call() for the fsck commands. Why not use the same way to
> modify the PATH everywhere?
Hi David,

In 13/14 I was adding the code to modify the path so using local_env in 
the check_call() is part of that fix.
In this patch the modification to the path is already present. Changing 
the way that modification is done seemed to me to be a separate change 
as it would affect other lines and so would require a separate patch to 
implement it. I can do this as a follow up if wanted.

Andrew
