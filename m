Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1268606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VIjhwa6g;
	dkim=pass (2048-bit key, unprotected) header.d=sigma-star.at header.i=@sigma-star.at header.a=rsa-sha256 header.s=google header.b=Rrg4s89n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9ADD80FF4;
	Tue, 15 Dec 2026 13:19:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IE0GMdtPyfSF; Tue, 15 Dec 2026 13:19:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1292A80FB9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340772;
	b=kTIiU0DlFN3w4Z8AKJFkZZr9k9r6qquuUCOchtTHcNF6Wy/MuRuhgSRHPHDAL93ImHKE
	 D2zAu2rtT3VRV5mUODy/nVjOcJE3ET/GRT6GjpXxKdTqOxfGmWSrXWcCjjImv3fGl4HRJ
	 y7ZtYg4K5qZjvVhV6moeWkAHdv7BfEmZvH2bz59q4Sn5FJkz56PT9zmuR4B/SvKzkx49X
	 6EF5NQ5scTdfEOY80pH2VgMcRqnydNBFiWkb0tuW8EAr4XI7u8IaYXwHwSl4pwQhbLRSa
	 HyopmSkqscpn1CfvNwyRqYAv21bo+GFfCoGdfQJudFfCRSuhjGX1X84X1vwpBv7TxMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JoqzrQoxJXFI/PUkYmWnDOhWL8u68MAZu+t8IZZlTtQ=;
	b=dDtXDxaJdFsrVW2MReOL1KCb5PbKx8bFYHrjW0MUdEng+BXiumMXHQkFhjPt/JQhnOAg
	 eg23SUlwXNW5EfRFvt7srDwFXaMv3E+yxaOkNSr2/D308U5oPx5OhRkt+Fx9qLUeCI0gl
	 nibLBIoCIAgQWSWSESYvyeJTog0KstPiIbIz0sXWqLjPuWny+phuD92QJ6XxHzfwD/SMY
	 jSVxJUwx9KPUknjjmKf7gFhRgwBMNXnXnZqPj+c4h/VxVZzhkI5E6+34HTzqB3xlf3Nj8
	 1vTsoGebl23qNRs20E5nRYwk7zbovKAQKmspQ+6yvt3542tBn8XezJ6F5EqtXeKOo4Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340772;
	bh=JoqzrQoxJXFI/PUkYmWnDOhWL8u68MAZu+t8IZZlTtQ=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VIjhwa6gMNgMvD9uARiHV0AdNtYU/uKuzy9Yg4up1ZEf6NOivwIqkwTI+sKW+ODCE
	 XYizz6v5NKkRTN2mIKqNLuhYMMmv/s4aIIS6sSOgDdKwUduP8Rjhw03X1EyqgGTpi/
	 HOrDTNCZZQhjvFoQc33l8hmciNaXZOCLAiLemXL5G2+slbdH/SkbmvKv0rtuPdGK2K
	 gT1NAN9W/k4E/EQxBNKXcWXrDJ7bRkhnK/xbNy/DBc7/bGiZalJSKrsx2ZHzPYafLb
	 IcZBNIh7qnjD/dF/gBbRBdkVaOMiagjopD15XxHJ4zYWR/fAazBDaEZDFE46JZrpno
	 rkQ4RhWL4cMzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1292A80FB9;
	Tue, 15 Dec 2026 13:19:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A05B91A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:46:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 86EF3606D0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:46:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ou6QjSStfcqw for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 07:46:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 98DB360649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=lorenz@sigma-star.at; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=sigma-star.at
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=sigma-star.at
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sigma-star.at header.i=@sigma-star.at
 header.a=rsa-sha256 header.s=google header.b=Rrg4s89n
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 98DB360649
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:46:10 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id C440F840D8; Tue, 15 Dec 2026 08:46:07 +0100 (CET)
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id B57618056B
 for <u-boot@lists.denx.de>; Tue, 15 Dec 2026 08:46:00 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=sigma-star.at
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=lorenz@sigma-star.at
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso200544f8f.1
 for <u-boot@lists.denx.de>; Mon, 14 Dec 2026 23:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sigma-star.at; s=google; t=1797320760; x=1797925560; darn=lists.denx.de;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:references:cc:to:from:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JoqzrQoxJXFI/PUkYmWnDOhWL8u68MAZu+t8IZZlTtQ=;
 b=Rrg4s89nY5z+R9YErUnOBjtO4fCvn+ozVDkEJGU4FH4iOQaKiHCvWRILMHyXLuECPq
 dC/CGEdODuWKyIS1/eqWwYXLfqgSuFeO3UjhFNVOl0OiQW+MiSRDci9l8ThTsVDZNBBS
 CJVpSnNgcUcsjOrqMT5lBdPfxu79QYkB07jdZhBMK43dtwisL8uqEkCwSJHfnfJAO3JF
 QayknvQgCWNMKKYGE65iQDV7izL+f1m9MEfao00/b9N1lu/cuGeZynTwyUDjjAoRU6lI
 CfKW2SVTd718JpqWItbWXkuI2wh/Fnre9NqdxLlRcNRmOkJTIqazajcOKHFqZAGeIUPX
 qWqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320760; x=1797925560;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:references:cc:to:from:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JoqzrQoxJXFI/PUkYmWnDOhWL8u68MAZu+t8IZZlTtQ=;
 b=VkX5Xtw9CDGwEQIPQaF3iuzGBikidWOqx6+o27R7FuXpvVzl03s1qfsqBfbFXZp9hO
 dTVziaXiRzYdR7hw3yut5QTfkbe8IjqGT8trAkFoF7MLIE3M9tFPWA0R+9CrYOyF7znw
 6QWs7xMx05Girf3oK8oHX/J9yj/XQwuzKtRbhmRWWwnOsS77RpLi37ME4LssPKONai9U
 dvJsDb9UU+1bTDS7oPivi06bMxwzZNoUdjWBQXrgEb464PVEKjDdZUTFgt3RGxa3sBuE
 tBweUhImri+Af9Dzv77nqzesCe4YAXVMcL4kwbXlkQGxENfeceLZDzeODIr+VVlACNf9
 /aVw==
X-Gm-Message-State: AB4q+uFWIEcJWlImMxSDJgxe7vZWC+ARtOaqXhm0CgOsGpelNR0WvaBt
 eayU7cY7Bvi97vwC31f1o5fWOgnuIcDgdAJvS64y1/0g6IEdAdBR2tpqmrETpWGToms=
X-Gm-Gg: AZFdTZdOq1VTE60Ls5sJyUS3Hobd8EXIVeisa5y3nFmjLAlF4266eVbjRCAOQmrb94p
 PodvEMWtElNwjfQ78S2OTCmyghOhKFYxlPoI+Wbal6AJHY8dgIwTZw/BZCXrzjdcFCqT2h4ahfQ
 stZdqZlwNLdCLbUCuJBl9kwUILIrrIrGX38crSv8pEihcnkVDfV1jkVROpB11yhrb5bkVGaNWmU
 /+8YVOE7pPN/yZfjl+gh5sZgjzfuHSCv1l3wUyXsHcYiNMYEGjPaPGvu7yXHe3iqgw+JJfn24fq
 eaoeiRz912i+Qn/JO5gxRnPiDpv31/lnABtdXpQH5f5eIhMYfwD64HtacvgSuPztxAZbt2j64l+
 JqAD3AAcVuA2St75DBF7zsQCb+Q3c/PRDfu8eekOPjlnLtFMiVW/dDa/GK04IRvobdanVBNsP0D
 CBStiN7HfJbROVqF9KAisE18R31e+8pgra5e/hreY1+aQOR5jo30m4NRidnaHrOtfC8bNxjddSM
 aHkTeWm951n/q+qx87groNCAn+cGcAIOAnoyZBhC66uZZ0/VrcoiggjPCKFPgKFzT40IQmunHK8
 oOid1D424ncct7jYYQVG/ZSXD8AVDJBI5kp+sIt26Iry7oSgrqsgSwA=
X-Received: by 2002:a05:6000:208a:b0:4a6:bc53:246b with SMTP id
 ffacd0b85a97d-4e923cedf8fmr2048303f8f.30.1797320760025; 
 Mon, 14 Dec 2026 23:46:00 -0800 (PST)
Received: from [192.168.178.194] ([41.66.122.4])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e8f59aasm1766869f8f.30.2026.12.14.23.45.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:45:59 -0800 (PST)
Message-ID: <ebc22453-2d29-462a-8521-a44ff0fa44d6@sigma-star.at>
Date: Tue, 15 Dec 2026 08:45:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] spl: fit: add software rollback protection for
 verified FIT configurations
From: Lorenz Kofler <lorenz@sigma-star.at>
To: eli <xjmps7114@qq.com>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.denx.de, upstream+uboot@sigma-star.at
References: <20261104141117.12284-1-xjmps7114@qq.com>
 <tencent_6C5B293C811C2C4B1C6DC17B52A6E3C87E08@qq.com>
 <d469a383-2188-4b0b-a550-29e5d62267b1@sigma-star.at>
Content-Language: en-US
Autocrypt: addr=lorenz@sigma-star.at; keydata=
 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
 5OAWJ7yLRAI7WigUCHhbizN5NSso5ztVJWx89g==
In-Reply-To: <d469a383-2188-4b0b-a550-29e5d62267b1@sigma-star.at>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eli,

Are you planning to send a new version of this patch?

Otherwise I'm happy to pick it up. I have  a version lying around
that I could send.

Regards,
Lorenz

On 11/5/26 11:14 AM, Lorenz Kofler wrote:
> 
> 
> On 11/4/26 3:11 PM, eli wrote:
>> A verified FIT is authentic but not necessarily current: replacing the
>> next-stage image with an older, still correctly signed image reintroduces
>> vulnerabilities fixed in newer firmware.
>>
>> After signature verification succeeds, compare the configuration's
>> 'version' property (covered by the signature; missing counts as 0) against
>> CONFIG_SPL_MINIMUM_FIT_VERSION and refuse to boot if it is lower. 0
>> disables the check.
>>
>> Validated on real StarFive VisionFive2 (JH7110) hardware: signed
>> version=2 FITs pass, a correctly signed version=1 image is rejected
>> independently of hash verification.
>>
>> Signed-off-by: eli <xjmps7114@qq.com>
>> ---
>>   boot/Kconfig         | 11 +++++++++++
>>   common/spl/spl_fit.c | 24 ++++++++++++++++++++++++
>>   2 files changed, 35 insertions(+)
>>
>> diff --git a/boot/Kconfig b/boot/Kconfig
>> index ae6f09a6..7ec0bde1 100644
>> --- a/boot/Kconfig
>> +++ b/boot/Kconfig
>> @@ -224,6 +224,17 @@ config SPL_FIT_SIGNATURE_MAX_SIZE
>>         device memory. Assure this size does not extend past expected storage
>>         space.
>> +config SPL_MINIMUM_FIT_VERSION
>> +    int "Minimum acceptable version for FIT configurations verified by SPL"
>> +    depends on SPL_FIT_SIGNATURE
>> +    default 0
>> +    help
>> +      Software rollback protection: when verifying a signed FIT, the SPL
>> +      compares the selected configuration's "version" property against
>> +      this value and refuses to boot if it is lower (a missing property
>> +      counts as version 0). This rejects older but still correctly signed
>> +      images. Set to 0 to disable the check. See doc/develop/spl.rst.
>> +
>>   config SPL_LOAD_FIT
>>       bool "Enable SPL loading U-Boot as a FIT (basic fitImage features)"
>>       depends on SPL
>> diff --git a/common/spl/spl_fit.c b/common/spl/spl_fit.c
>> index 46ebcabe..9dcc58a0 100644
>> --- a/common/spl/spl_fit.c
>> +++ b/common/spl/spl_fit.c
>> @@ -781,6 +781,30 @@ static int spl_simple_fit_parse(struct spl_fit_info *ctx)
>>           if (fit_config_verify(ctx->fit, ctx->conf_node))
>>               return -EPERM;
>>           puts("OK\n");
>> +
>> +        /*
>> +         * Anti-rollback: a correctly signed but older FIT must be
>> +         * rejected too. The configuration's "version" property is
>> +         * covered by its signature; a missing property counts as
>> +         * version 0. CONFIG_SPL_MINIMUM_FIT_VERSION == 0 disables
>> +         * the check.
>> +         */
>> +        if (CONFIG_SPL_MINIMUM_FIT_VERSION > 0) {
>> +            u32 version = 0;
>> +            const fdt32_t *verp;
>> +
>> +            verp = fdt_getprop(ctx->fit, ctx->conf_node,
>> +                       "version", NULL);
>> +            if (verp)
>> +                version = fdt32_to_cpu(*verp);
>> +            printf("## Checking rollback version: FIT %u, minimum %u ... ",
>> +                   version, (u32)CONFIG_SPL_MINIMUM_FIT_VERSION);
>> +            if (version < CONFIG_SPL_MINIMUM_FIT_VERSION) {
>> +                puts("REJECTED\n");
>> +                return -EPERM;
>> +            }
>> +            puts("OK\n");
>> +        }
> 
> 
> Hi eli!
> 
> On i.MX with HAB (CONFIG_IMX_HAB), SPL_FIT_SIGNATURE is usually not set, since
> HAB already authenticated the whole FIT. Therefore with HAB the minimum version
> check never runs, because it is inside the
> 
>      if (CONFIG_IS_ENABLED(FIT_SIGNATURE)) {..}
> 
> block.
> 
> I think it should be moved out of this block.
> 
> BR,
> Lorenz
> 
>>       }
>>       /* find the node holding the images information */
> 

-- 
sigma star gmbh | Eduard-Bodem-Gasse 6, 6020 Innsbruck, Austria
UID/VAT Nr: ATU 66964118 | FN: 374287y

