Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3941B606A683
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=caNl4Ey0;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FQAU4kFk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 176AF40B0A;
	Wed, 23 Dec 2026 14:12:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VyLZHzHtokMV; Wed, 23 Dec 2026 14:12:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5188540B2E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035147;
	b=l7+O0nhzHhyBkCs44LPtKVYkSzIOvl3nJcllWcaRLW7BNSx3Nj9aGEUcGs8ksiaYw2C4
	 khuoXQFYrlk/t0thL11beLgL/BNDxkMMtbsG+Ig0EGgDPEVxNQi4mlXdGWYQS8YGpf+6Y
	 wo7tuKdBg5wR5dL2OZrp7IlkN/kJN/8lOg3DqdV7B+Xmf9OY/bzApjwNIUk1upYgCTukW
	 VsP6zjpdx1wOPAucJouqifaosMVkn5i2ilKC1LG+bB/O93y+cya2yTdjgs71musmdZB7q
	 jiS43swAjBn35Y1xfNeloAZgs6nxpycoVV+SBGxhYJxeLzx2ZvkVVoIaWj3QYfVoTFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3iQVlqh9HT/QXLoenmngdwrYG7iWx0pq9d1Q1tpchZ8=;
	b=Y93Ez1i8uFJ0bXI1hvcA0NghMtDNC528FTb6tveE/sDSl+ZVloSMaeMCss9iBOIhcWMA
	 yrwxDXPxryzRj6jXAqOaUL07UwIBKfAW5jOcjf+jwcHLS6Yi2hTr275vbga47t2c5vpXO
	 tukIl7VwgQQM389UrC1wf2pWsUZ44Hs451c5WDrgXx68U0I2CGhU2lirOrRZHIz6eenLs
	 9yFe9PcKiiT9plJK8xs57O8nQjbQmKyBsufwWE/+gpu6oYFnDNdqSx2InycZ2MVUGtSUk
	 ONsxJg7vjocZeFNsnWgpMAYRwDYsvqElz80KeIGCB/jo+u/1yHSpOgUKiS7bV4lUd6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035147;
	bh=3iQVlqh9HT/QXLoenmngdwrYG7iWx0pq9d1Q1tpchZ8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=caNl4Ey007IeQQXMcGtt7RLiHFHA4JyP1YwnJ1tQsKlNcXcCM3n+1p5QdDwNY1Pkc
	 J+JQ5Gpc8V7bmMHlZ3iGlOMI+8Kh+HFdrXcqCanD5m788wF7x8cO43uwlYFfepceUx
	 Up0WDsxGLNL2i/LEppEmzT52+oWt2pI+sB88A7G+zMvBovSn8AzlSlOJywGuKFlaB4
	 tLrTSQDGR8rCCEuRh5Y8tvbE2n1n1hDVtI04hYLbAmW8kYZhXCPmtMsx7RqqjBR2pi
	 QYk2i1ek13iy+T8H7kN3fhxZA+79wqwezzr+qQgD5flf7M1TeoVzjYibGBbEF/EO04
	 T8f2D0YNRzX/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5188540B2E;
	Wed, 23 Dec 2026 14:12:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9ACE0D3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8C6BF80FFA
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KdcvvNAij9u5 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:12:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B48980FF8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=FQAU4kFk
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B48980FF8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:12:24 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso14368565e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798035142; x=1798639942;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3iQVlqh9HT/QXLoenmngdwrYG7iWx0pq9d1Q1tpchZ8=;
 b=FQAU4kFkD90n2eknIfwv7Nsq2NG2OkkhZ1wq9i1/TU/MjL9DQJpzH6C5D5hULNthEy
 mkhu3WTG6iyqNTM0xz+c/rzIa/CvKlVSKapFfCjSTEktKIUcujaC5S86DqmWOSJVTnwb
 3l6SM/7jIoGl4q2OKLQWUcWApQLrRQnpxtrjF7I3Ev21fdJfw+xvLPqGNuXdgkkDHFKx
 EK2Py4RLCV8TChfsSjhTku4YXrqkH8OAMwXlomL9oL7pYztJAsmbYMP8ogqgLIupHmHP
 wJ91TFFEVTt2yHJdOTbPP8eFFPoelu2e0NOMoQ+x64a/Bu7sYATKjVM66DtuorVFE1bD
 IyuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798035142; x=1798639942;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3iQVlqh9HT/QXLoenmngdwrYG7iWx0pq9d1Q1tpchZ8=;
 b=YjxehMFqNYw7rju/ED7I1TvSPWJETUy1pbfdR3S0QbOf5iT4s070HYfCyCrRWe4teA
 upHBN2iZQFeE5EIPZZySfGdXFzjbcrHVyd4leWWn9LUbtZYEQ4xnjICCxAEF3mpuo06/
 TqFZCjFvHAcHqnm+MPuV8PT1XDY9Pdf8hRXSyLtaHSEQPCzF2pNUOIH34X0SE3ECLfrR
 xv0l4s9g5LlChc2Wknc+a5dhWkoOod/HcCxfh29DgSpW4RP6mE+yWnhMkjy/zhOhpbFQ
 HAtimvnwJenm/gXuCNUBSBE7KdFwqksnBia+lEp6tMSL7WXFCniVpA8AoRPWg0eMVH1T
 dnaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHxzFlk0nTMoqtk0bDjEPCKEpf3lcr3PmVllTK9goUCjK06MyiCTnSCE1k/DT2eU1Ip0LW/J6Q=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHESSvo4ZZGsKG4yGbsfiNfhwnLeH1qnQpYG/2Q/03cqgx5HM2V
 elUhNrZCtgqsXbRlTvc6WVNBM8v7po1a+hKeBeTo703J0bgXAqvcjppxVAPWgFxuUnk=
X-Gm-Gg: AZFdTZdHpzVrge6Eu+PrCjcz0WdRhIqFwzXmfMiJm4mhk374XOI6y4T+HH8fJxtfrV2
 +eZsrthmTBdINuGqNWy5atw35zlMzNZorOv9LgEvZVYV0RUOM6ESyy/Y520xI+6uitJi2GM70O3
 dAiDHPUe9RV2QduxfKzw7mjE2uhEPkmq8bOtMGiO+zDtnfSXfEHlQdT9atTbRAheq8ntuz6+DH+
 FQVA7M81IOKYCKCraU6Z6PsK6G04v/L7sJltqvn7LmkXSW/ssOLQl9PF4lS1z3ff+pVXFVTn2mp
 TmMRLrI1YOMRlAAqa8my+YgwLFYgmrFombjlXyrUW55uudwkAKGCOgp2/VdBpHJcb2HX+3aLMdZ
 IxqiT0PeIcwkotp6f4Z2Cgshz0GQacgxQqJr4kiT4PgeMnYuihVl1jjsqPFqccu2KDphxiqlG92
 6mtuScw9cFq1tDCOP5qi5Uj2deAA0ElsgjcPKJ+UW2oTj+xKLSGV/q38NFJ/dEZ59xCuKmgBBxr
 2cWlr5a3PTzSytONtT89juKToYiBQ7a8fM+/AdziQ8H2TR0q9D3GiVR91YgmQvWRDyDiGWNiDdZ
 OzUXWHvo7F8ohIAdxX1UhiZsgwRbv69TkU5cm154MbYdKOk6ztrMh4Xc2S1rtBljw9QKFYNYFfO
 BXbuIjLLNgwr8tWWW0rBe3eJHi0bfCmDcqykjROiNsPcWq53oBSZVUCQtrqJJ0EoBTfi3H7SkRX
 t4yA0stY4PL5s=
X-Received: by 2002:a05:600c:8b82:b0:4bd:c852:6e51 with SMTP id
 5b1f17b1804b1-4bdcf8df3e5mr115416405e9.30.1798035142542; 
 Wed, 23 Dec 2026 06:12:22 -0800 (PST)
Received: from ?IPV6:2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb?
 (2a02-842a-9b20-0d01-a06b-e180-2ea9-f6eb.rev.sfr.net.
 [2a02:842a:9b20:d01:a06b:e180:2ea9:f6eb])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef1efc1999sm33412392f8f.53.2026.12.23.06.12.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 06:12:22 -0800 (PST)
Message-ID: <92a3424f-6f92-498d-8b53-4650a4acc123@baylibre.com>
Date: Wed, 23 Dec 2026 15:12:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/8] env: flash: Define the redundant copy pointer in
 every build
To: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-3-65d35a7f7e67@baylibre.com>
 <25fb3302-a94c-43a9-93d3-2766d59c5a3f@mailbox.org>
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
In-Reply-To: <25fb3302-a94c-43a9-93d3-2766d59c5a3f@mailbox.org>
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

On 12/22/26 4:49 PM, Marek Vasut wrote:
> On 12/18/26 10:47 AM, Clément Le Goffic wrote:
>> flash_addr_new only exists with CONFIG_ENV_ADDR_REDUND, so code built
>> for both layouts has to test that option with #ifdef.
> 
> Both layouts of what ?

I mean with or without a redundant env.

> 
>> Also define it without a redundant copy. A static pointer with no
>> initializer is NULL, so such code can test the pointer instead.
>>
>> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
>> ---
>>   env/flash.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/env/flash.c b/env/flash.c
>> index 0148ce2b835c..3130b35250d0 100644
>> --- a/env/flash.c
>> +++ b/env/flash.c
>> @@ -62,6 +62,9 @@ static env_t __maybe_unused *flash_addr_new = (env_t *)CONFIG_ENV_ADDR_REDUND;
>>   /* CONFIG_ENV_ADDR_REDUND is supposed to be on sector boundary */
>>   static ulong __maybe_unused end_addr_new =
>>           CONFIG_ENV_ADDR_REDUND + CONFIG_ENV_SECT_SIZE - 1;
>> +#else /* ! CONFIG_ENV_ADDR_REDUND */
>> +
>> +static env_t __maybe_unused *flash_addr_new;
>>   #endif /* CONFIG_ENV_ADDR_REDUND */
> 
> There seem to be no users of this variable ?

User is patch 5. I'll fold that into it.

Thanks
