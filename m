Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E251606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 18:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qILvFQ6f;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LtDHevAX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1E4A61386;
	Wed,  9 Dec 2026 18:43:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e4qYOTP9hgrM; Wed,  9 Dec 2026 18:43:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC5856F64B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796841745;
	b=VZYBX5avLPhw6JCJQKxMbv6Il6dQ1wj1lLbzmYZqENMV1SeFZKbfqKl9Jg0kSf14PbSZ
	 NQM+ZsTTajsS+CjQygia1MpjFpbRARxrb7ZjfyWOZMewYaye7gvtxcvgZZtnWSvUvnIwt
	 R2Bn3cWID0ktcmjob67RnOA4n7JCVgGRPhUadvzO2BDZW44ZVmUkUefodNXiRmxMBHV73
	 bjPSHLJaoFKVRn5cnm25g1f9uuiT+JUF+MEQZmvAuALLGF3QYuupWQn2nmFB1bY1IVd78
	 43Afb5Zl+h26RNXroR0q3ayqXjKAGOdsBFs41otxcvFSAZZ9A8ZAtRX2RbCmFOGh3xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796841745;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5qmtq+doGhxtztav2L/MwZ9nRrm8F0XwnxLJ9W3CsK0=;
	b=Oyb0JPSxrwUf/VhZRWbT5lee+X4UX5LyBYjROklen0sy1x1Imcsr2igt/r9RGu6ODHma
	 tBhmm0GGXzujK80b3fJRMYQPcSzZxfdH0AIrhRaigFQKNDVCNap3VxnAIYn/pNye5kGC1
	 l2qYK4wSQhUTs9Q5kL0hmD7IL/vRGIrveg6BUiTMta/UL/T3sjAFB9+lWTmqGEIAW37mG
	 HTO83gr4mF1BNxVpQIrxpjEQ1feJd6aYB5eTsghl0hxK/pHQucNcGlh3hd8FX1D0cTbdQ
	 VFE95l/X+AQc34esXSohHDP5G+FLz89es8LWDzzQBlbDEvjOBolongthi1vZcFmwk8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796841745;
	bh=5qmtq+doGhxtztav2L/MwZ9nRrm8F0XwnxLJ9W3CsK0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qILvFQ6fadQnp6G82bDpLirq2PFJGEYJ/iWrhbN85Ya6Vvny05ZRZnOdnQZycsElZ
	 IgXO7AVMYlaIh82JH2vBMu5xMZrpGv5e5CPMoqit9bAu9KPAI4ADQZRDE4CsvrF+6W
	 UsD4xD8/FqZHNwYqMf6cUSqjHwV3rFAOfY9oiqUHx0yXh6Oh7H3wW5c81R6iL7BdyN
	 ArNrOkbKNfsokSLqFdFaqm64WfwAKsFHjXQrKjPEc0VzeKMnwT9QfSEwThb0vbf3HH
	 GmIIeTCW+SmhrC7ereYKVLmAzMxqJZQGoFtcHkXJ5B7D2PFWrL1WicOVsjHWWYNPpp
	 Fm/raoQR2araw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC5856F64B;
	Wed,  9 Dec 2026 18:42:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DA9C3F9
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:42:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1F7FE4125F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:42:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BkBX-1BzoxxQ for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 18:42:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A195941076
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=LtDHevAX
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A195941076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 18:42:10 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71b7b706946so554749eaf.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 10:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796841729; x=1797446529;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5qmtq+doGhxtztav2L/MwZ9nRrm8F0XwnxLJ9W3CsK0=;
 b=LtDHevAXrw6KsdN6VCZFDcqvPVCEE7xD8w02bITjYvvR6A54Z+Va/ZyrerT+22pPmU
 cbJQA+nZhoDLRL2AetvvZ6pJABM8GUPK4fGD1xwDzbFy6CbX6qwAsIZisN113WRkkkfo
 whuoE7eO8mX3s9sX1YN0Wj0mHx/rr61DHNzGNGt7ZwZUmyXu/96y5MrwG+NmYflHljHc
 Qtvb2R/NbCYjpwCJIhXidEx1kdMSJ9/ADE8NoiolHP+MTXaJIAcUZl9OJA2rP66C7veo
 oEt7//37RyS9/uo7SCIrcs5xVGB6s9UGQm9pNuNEVQ46z31CCvXLBIgbTxMozx1S5QCl
 DdeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796841729; x=1797446529;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5qmtq+doGhxtztav2L/MwZ9nRrm8F0XwnxLJ9W3CsK0=;
 b=F1YcZRucoS+8E0myitem3U8PYmYHsuhDrnrIyP+qF58dYLowu1VIrMdU7OkNznPb5T
 xwATX0rsT7Bj0103F1OHeJR+bIcnlCEUn3HoQqkdTJf0jhpHJcunEuhLJXbtslHXeHoG
 8QStSBTRXYHfC6Y4qS0elnaphnNsf84SsOz5VPQMy2yg2f0iqPAuc4pQmNiB3ggY0QKi
 eg7kWWIZNld2OKrxf5CxCUMEGsr1lDduBN+xTzygbhDBQ19rNBvluTWtFFjffX/w/F4u
 0XUapqm3mvJZ+KyDY5v471eSe3yBjHtwWRkNXVHb0bfqHcPTEgEekFyTk8a+gD52d5Le
 16Kg==
X-Gm-Message-State: APuU4Z/V+Le1gWYXpD8SNRf2TOOGsfCvEMKWFU6Y4NcI4QrMh+P6N/Be
 qvy29iew8lgINCFb5YinMnVN9YXpI3VKRTbhzbEtMLbI/dG5kxXSkkBWihu5dgHyUitkkXNWBU/
 7AGBT
X-Gm-Gg: AZFdTZfHUSoF32xhNoMnMZeUZgNJBKbHvZoIEQbn5fprNZFHHbEXNnCkxuoG1UCmHpI
 F/DgDiiWHUWwRTGNfKepaNn69YJJLrgPXGxE8kmUtZzSx7wY/IEq+XxdpW6mrHyYdimlXblkCYt
 OgT3b3iWqhyL89Bbrn/X7a5Hx5wJXpfYN1Pe4DiE7CBWIRA0a5YvkPGUzPQEfBrXrznp+MwSqau
 9AgacNSA+sgA1UW2hZ+1TA1VjJ0VUbkRuchUMwC0T1wz9/m+pO5+B4iKr1uRgToTirmjLy2I3yd
 zQMSdhjCaGL1QDX9yKAxkHOfDOUgBKrG1Gclhzbl0BZff43HyDLaO9JxSImbQaphxliMmoL6cfw
 8pHff6djmjERE8R1TrdjhF2Kj85l7CRtIlhVM7F50xZnemfmnoD0J0G3RYGli7nYaKBqEwpPEQb
 lFMtiweG8PYnl5zGWh9CN+a5WumDYedriVRw2yQt4+i/rGuVe4t/WD7hGD9ZjfW4lcSgrxNjr9T
 gdVblH2ZJVyMH5bL0tEZK88c2/AM+xdG1vha9yje9g+X5v7UQTwmCGIBleaB/8VhDoRomaXQjFo
 ZILrpeeg9zW1GMo7Ha42gGcxELXo9TXrTEfABlZYTgke/hyhQYh6lt7dNTpuZZfqtxXKaO145nI
 JeIV+ZBO/EaZ+aOEVDQ==
X-Received: by 2002:a05:6820:617:b0:71b:89ce:bb6b with SMTP id
 006d021491bc7-71c29a57615mr2916701eaf.63.1796841728958; 
 Wed, 09 Dec 2026 10:42:08 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:da8:53d:8309:1726?
 ([2600:8803:e7e4:500:da8:53d:8309:1726])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c2ab45d84sm3013309eaf.1.2026.12.09.10.42.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 10:42:08 -0800 (PST)
Message-ID: <f4c748d7-229a-45ea-9a91-d048a9389ea0@baylibre.com>
Date: Wed, 9 Dec 2026 12:42:07 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 14/14] test: Ensure ext4 file system is truly clean on
 creation
To: Andrew Goodbody <andrew.goodbody@linaro.org>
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
 <cfb16d19-a93a-4c98-840d-6d6a29d9dfb8@linaro.org>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <cfb16d19-a93a-4c98-840d-6d6a29d9dfb8@linaro.org>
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

On 12/9/26 11:37 AM, Andrew Goodbody wrote:
> On 09/12/2026 15:26, David Lechner wrote:
>> On 2026-12-09 10:32 +0000, Andrew Goodbody wrote:
>>> On 08/12/2026 23:12, David Lechner wrote:
>>>>> Force a run of fsck on the newly created ext4 file system to remove the
>>>>> orphaned file that is present despite being marked clean. If this is not
>>>>> done the integrity tests will fail as they will detect the presence of
>>>>> this orphaned file.
>>>>>
>>>>> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
>>>>> ---
>>>>>    test/py/tests/fs_helper.py | 6 ++++++
>>>>>    1 file changed, 6 insertions(+)
>>>>>
>>>>> diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
>>>>> index d6e0f5e65d7..7bfc076f05f 100644
>>>>> --- a/test/py/tests/fs_helper.py
>>>>> +++ b/test/py/tests/fs_helper.py
>>>>> @@ -268,6 +268,12 @@ def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False)
>>>>>                                          shell=True).decode()
>>>>>                if 'metadata_csum' in sb_content:
>>>>>                    check_call(f'tune2fs -O ^metadata_csum {fs_img}', shell=True)
>>>>> +            # Cannot use check_call here as it will return an exit code of 1
>>>>> +            # as it modifies the file system. The -f is needed as although the
>>>>> +            # fs is marked clean, it is not really.
>>>>> +            ret = call(f'fsck.ext4 -f -y {fs_img}', shell=True)
>>>>
>>>> Do we need the /sbin PATH addition from the previous patch here too?
>>> It is already there at lines 256-8.
>>>
>>> Andrew
>>>
>>
>> This jumped out at me because in the previous patch we added an env=local_env
>> argument to check_call() for the fsck commands. Why not use the same way to
>> modify the PATH everywhere?
> Hi David,
> 
> In 13/14 I was adding the code to modify the path so using local_env in the check_call() is part of that fix.
> In this patch the modification to the path is already present. Changing the way that modification is done seemed to me to be a separate change as it would affect other lines and so would require a separate patch to implement it. I can do this as a follow up if wanted.
> 
> Andrew

Yes, that is fine. Just wanted to make sure we were intentional about it.

There are lots more opportunities for cleaning up inconsistencies like this
so if you want to do a follow up, great. Otherwise, there are probably more
important things to work on.
