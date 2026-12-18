Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6367606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bHU2xxHH;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pAFmEAAE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92756608B9;
	Fri, 18 Dec 2026 11:11:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2bZZdSrnkGvd; Fri, 18 Dec 2026 11:11:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DAFCF60A6F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797592319;
	b=pikW3psll3dPs4SDjyHSDbfVUrYsSxBmu5Q+x+uqt11oGNyO4buD6t/1GtO6FrApZnk0
	 wUxLoNk4bJDqUGEpn/PYgi3PVlPFfNFDtXpBZbR8U0B1Psieiq89bq4Fk3/vai5QqQPqy
	 Us9+FN4Cb6jtfg9WfIPAGHR5PiUqPhOO391FhbpAQebVLtI7vPSxfq734q5VRSUPjfKn4
	 tBur1qgWz2ozDfBjz87L6WJmHK3eOU4EmlIMsGhYUIUTVyi2gKFAmuAnZyJttTHh50dhA
	 LHM2Dk2AvSb0x3qbAgNMQRqkm0lxn9Ti7lpBw1QX6fk8XGm24ktn/sgGeNsPaH3nWnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797592319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZAcUWLGd96uxTeBV1YJI10sJ5ifstnsLZhs/Xp4H/6k=;
	b=ppn+MUO+fawZ5zM3xkt3hH1BCwI8Pm0cgIzJWZ82jCf2eoWlKx6GjnYJDXr/9o1n0v9Y
	 EwqHHhsYAP8zkyVvdHlBxqoFuWLLNSoGKxFevkdjHuervKPE3BkODtI2EiG9K9oKCmONA
	 GDjWRYFJFXpkWhHMDIX0JmvDnrpN7r8UdoevWFA4qP1Oktu5MSCXZuzoFgQHWmiCxcz6D
	 8oYM0C0cfrDOfCI5g+auzOjKkGF9vWYdyzOPdPzkEVXplZgdqeYynsq+6zHcfxNbcxsTo
	 di1rBs2PmKxCQiy2/ddWk0X/DMvCyRrkV/r7loyelY8glyrkxD6Pvw/osNG/m0NRoiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797592319;
	bh=ZAcUWLGd96uxTeBV1YJI10sJ5ifstnsLZhs/Xp4H/6k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bHU2xxHHCyE8nCRzpXnqZZ/D8YxO3e5aJY0I+2gEOH0rSgRIPplWzcU9joVLd7DcM
	 yz+tPJIs2d1kEESIht/vQ4uIWKoBBkHyrqLvLVw1I5+3Gq96q3K037lorcqWoMdvzJ
	 nvauDZ18k56kRn2sVgR7HN+qGJhIoTGOZyBxQ5jrthvaHDe59CBLodCDElqBHyV8OW
	 vEqRTq92ksYPjY0jD/EYsJrkud1NCX3mUc4chH7N7QLTqF+yldXZTE3NFSzM6UEAbX
	 bmFJ1Azi2F7m+6ulYFFhx9OpK9CmtCrX1WWeEGEmv6zSkTp7HPEuwbJ66ba2ELNtTc
	 OHaPbYJtic2Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DAFCF60A6F;
	Fri, 18 Dec 2026 11:11:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EF411D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:11:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E0CD340286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:11:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X4PBYDLN7doT for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:11:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EEB6A40128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=pAFmEAAE
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EEB6A40128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:11:56 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so406775f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 03:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797592314; x=1798197114;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZAcUWLGd96uxTeBV1YJI10sJ5ifstnsLZhs/Xp4H/6k=;
 b=pAFmEAAEfrB6SgxWdxMT6DXxIi9d25Q+BjHKhDOWTzFLiSkgaWX5B/OanLaCYGFF0u
 CVZ4kFKS3FIylT+7uWYNFtMInRxCPySj9vfEQRihXm6pm5syTi3PG82oSe24R8SU+B+r
 QcelDzaCcvk/aX8g56pxQU3BNTz+dROjxPTHfrf/fx+uSxzUAFRoSouRe3mo3GTJBI/S
 LMrSerinmuYRtI7VaGuzzzy4chBLlfpPAScogGbNp7x3Rx/MPy40Axrws2akSqQnZv/M
 Xq7hv4jaOsasrahLbJZTBwPiGTWCuSEaGWjK6Rh4M6tkl1e49HbfxjozF/3Z4MAJyyx/
 4Hvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592314; x=1798197114;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZAcUWLGd96uxTeBV1YJI10sJ5ifstnsLZhs/Xp4H/6k=;
 b=YANYQ8SAxmdEgvQPWVynbvAVhU5erbjY+PtHUouM+Jrvm0cNRc/Mww03exLiFSXu2d
 MZ+vabLJNVOLrkTz2+plK6lWUWNL3JhQh69us9s/TVCJTLKBGEIMeZfJbKW8ZBcCaZrx
 9ieFvq5+Z1+qv6lSQEo8+3I+u3Dshx01Xoib2OaxnvW6C4mq7BJHlRLbcU8o6VvSv0n4
 WfVoueDUiZAK16Aw3JBk0dBi5/ohe5B9e1KbTOZrY5j8SsUBcL/iOi0QhcvX7We4IuJg
 Z8X+gTYim00Hx27b3tzfzSdHk6tMSKGtk5lK3xuzabmwhvcW/0Xc8T7hzKxFYHNgC5iO
 Lmfw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/wvrtQOz1hQFbol1XrA2qmjGTPdHmFAq5f4GCppIYr1YOyTm6VS1ehF4cOlz+HiTaYMRd+Sc=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEjv8YhfktyMsT7CszjAByz6nIW3MArPFn9t7jSF+4WQwlXL33g
 4t/DNqN38n9ORp3Wl43SSoeGSQdfmeiLQ6KX5yCE3Xp5r/APnlGeBwGUKMOiZOUSA5I=
X-Gm-Gg: AZFdTZd+js5vOwJ+rCDBSWQiFH4giki5GHIKWPOTkg3QUxt4ARZu7ZMJuJIWWvkOwdY
 62hejlORGT8fSaBy64ka76uwrBFh351cqiH5eQ+tX34p7/Zdbi+lxbK+H5XPRfCJlylXn7RpHzt
 c39swtwAyFIdN/ksmQp1E4CMtskdsnXYX+aNhgsdeWqddnrv2yjt2qeK7/5M+PmavVZFf+RAInu
 azXLjxTrGc0oGG/T1VFDzuOdfA2bWVWsGffLsM6/D7wjblWspReDiwfUeejXMIIYJ0B248u8NyH
 56+pmAhWIOUys4VOmjoPc1yKnb7sS30QPCy6idYjxjLfHgesn6jYlm/konO21AyoTn+I5LEjreb
 pBcjtP2XG0Qferg0UNUvRybLKnQN9yxsjqqM90wAllYHZi4idM1XdJeGTYQtJfyFl/nY+nZxdqo
 DbJtV3Hjq5zWcYKm+NOqf3dyGv9CCfs1ksYfq6X206BJrONJeB2Uan1ckCELiN9Qwe95hSu98gU
 KyRZY19REFWt9XqlJ7PQYTHmwxtNWqTnS0MbeltzsAIfGvQv7343u905dimIlvbSxe7LNgpcs5c
 ZCNAnoTEqJM61vwIXRQpESKkwoID3YIKvi6FEBirKT4qwwrEQ+YuCfgvmKrTBlnap6sceHJL8mX
 9of6WujJFJBivmf82aFvuj8+goGVk
X-Received: by 2002:a05:6000:230c:b0:4ec:fa6:295b with SMTP id
 ffacd0b85a97d-4ec1f76f589mr8360707f8f.52.1797592314537; 
 Fri, 18 Dec 2026 03:11:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm19212546f8f.8.2026.12.18.03.11.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:11:54 -0800 (PST)
Message-ID: <93d4a23e-a9ff-40d9-8c33-3d4c1d77b3ab@baylibre.com>
Date: Fri, 18 Dec 2026 12:11:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/7] u_boot_pylib: gitutil: add a format argument to
 log_cmd()
To: Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
 <20261214-remove-patman-v2-2-6b57f86e3c0f@baylibre.com>
 <86259d8c-21e0-4c97-a221-3fbc6578e3b6@cherry.de>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <86259d8c-21e0-4c97-a221-3fbc6578e3b6@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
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

Hi,

Le 15/12/2026 à 12:18, Quentin Schulz a écrit :
> Hi Guillaume,
>
> On 12/14/26 8:48 PM, Guillaume La Roque wrote:
>> Let callers ask git for a custom format instead of adding --format to
>> the returned command themselves.
>>
>> Suggested-by: Quentin Schulz <quentin.schulz@cherry.de>
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   tools/u_boot_pylib/gitutil.py | 6 +++++-
>>   1 file changed, 5 insertions(+), 1 deletion(-)
>>
>> diff --git a/tools/u_boot_pylib/gitutil.py 
>> b/tools/u_boot_pylib/gitutil.py
>> index 80a41adfdcac..1035d081c3ab 100644
>> --- a/tools/u_boot_pylib/gitutil.py
>> +++ b/tools/u_boot_pylib/gitutil.py
>> @@ -15,7 +15,7 @@ USE_NO_DECORATE = True
>>       def log_cmd(commit_range, git_dir=None, oneline=False, 
>> reverse=False,
>> -            count=None, decorate=False):
>> +            count=None, decorate=False, fmt=None):
>>       """Create a command to perform a 'git log'
>>         Args:
>> @@ -25,6 +25,8 @@ def log_cmd(commit_range, git_dir=None, 
>> oneline=False, reverse=False,
>>           reverse (bool): True to reverse the log (--reverse)
>>           count (int or None): Number of commits to list, or None for 
>> no limit
>>           decorate (bool): True to use --decorate
>> +        fmt (str or None): Format to use for each commit (--format), 
>> None
>> +            for the default
>>         Return:
>>           List containing command and arguments to run
>> @@ -43,6 +45,8 @@ def log_cmd(commit_range, git_dir=None, 
>> oneline=False, reverse=False,
>>           cmd.append('--reverse')
>>       if count is not None:
>>           cmd.append(f'-n{count}')
>> +    if fmt:
>> +        cmd.append(f'--format={fmt}')
>
> question: do we need escaping here in some cases?
>
> I'm wondering what would happen if we had e.g.
>
> fmt="%H ' %s"
> fmt="%H '' --full-diff"
>
> I think it's fine as we don't use shell=True for subprocess.Popen(), 
> but maybe double check (maybe even with a test?)?
>
Actually we do Shell=false so it's ok but i will add a test to be sure 
we never have regression in the future on this.

Regards,
Guillaume

> Cheers,
> Quentin


