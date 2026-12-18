Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF783606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X3pxkMcP;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LMedzO2T
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C249960884;
	Fri, 18 Dec 2026 11:32:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4yZSpkp27hG7; Fri, 18 Dec 2026 11:32:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02C4C60FAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797593547;
	b=Lh+FrVcyfRzbZoBxBT+dQUkf5pVbdVH2h0poBNkGoXSVBFiT9Lyg1eFO0ozOABA8xHba
	 Xn1SFX4xtNvefTuEIaeTXkjVGzpbe++7gz/5N8yiq+5/AzSM0T2ac/1F4ewnuFmzCer3w
	 dearjsFKRDhHAAHKRVz25tnqq+ISBETqLMKHNS+wkDdRlTK0y3WKz7EVhlJVtNfJ6hdnP
	 7upqiBpxuDy+jJqDIlTlTgSrWBJqSHSmCtkJ3Nqubaq237ufwNbRoDttmxnsxoSmshKyv
	 knLjEN6sWS6cGNLJSB5Q85NLlpXzVu/mALgR2u8OsPx9del+G+2RwUm10zuzTakulWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797593547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pWyXKxNK3KUS2Ip5zMk9fR/8NaLfTITdGOVHXFfltEA=;
	b=qnJHYyKqOUqLggT9SKHJIfkAdBYuZ8T7MXvOibSWB0CYkbhtr2Rtqe0HgAXwxGBvJKXT
	 NQe8W9F6yUrzJkH1dLp39U1XabIXYsKoCTi24CNMldKfjj5UWOz/Rz7/5Dlh+MSm3cxQA
	 awKhNXGqCjexuq0TbDgjUR/lifGpm78/fyM91jSfnXx4omGmVF3XweFAX5gKjfL5xn33G
	 l7FkWTBDzGCGY3vhDTZmPOR2Yb9i4XJ7rBTCC8GL2IPxYiBs8NfZ5UrDFrBJE1GOHxEoP
	 +lwYPYw65pBQBC2bpep9gUG/6Ph7fMsT3dQpfsAQj26dd+zQqQi8vOkw0ht6glkRIsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LMedzO2T;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797593547;
	bh=pWyXKxNK3KUS2Ip5zMk9fR/8NaLfTITdGOVHXFfltEA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X3pxkMcPApBwRcWpkKjHT0E7EFaASRdzAT75AGFhhfdlKJHsKKM0xWaejl4eRfFbA
	 ysCGyX7lrKucT81vsssKckPoP8Cde6ZZbFQnZF0t891eVDWAKTPqaDDbKsA3GkqzLs
	 gLBd8+kH8Z92Dp4j3zRFqEMCSpYqw7/Udp1qmDltvwVD+qx7qcqMJRbOFryOoX4ijX
	 qqtWcKCFitSkxl8CwNKJ2Ohn/ToSMqxgHB3x9ft4XJYYwFrVIpzx4Y6EkQapYfbWEY
	 fMrzzl/20rBKB0k6hADZTPGRahJHgsUpkwOiNm8iuWDsvgK62mImUOU3UmelcB4ZMy
	 s9M9/eXKTcWlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02C4C60FAD;
	Fri, 18 Dec 2026 11:32:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 64AE3D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:32:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4AAF460FAD
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:32:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ny_VS3Jdi16B for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:32:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 395A360884
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=LMedzO2T
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 395A360884
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:32:23 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so1387887f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 03:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797593542; x=1798198342;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pWyXKxNK3KUS2Ip5zMk9fR/8NaLfTITdGOVHXFfltEA=;
 b=LMedzO2TNlqmAOPCsV/sToJo0TCh1clk18venbmt699MZMGcjoxn4Mh5zdTn2d8Yai
 oiEbaxfNgBPhPclZuSez9PEW/HCWBgnaiXTeajHMFCyjcvxWjr7lqpu5up0RMvGhs88P
 GvcOI7uze7ghow2d4QEEUPn2KbSu94gY3WTwP62d5wd9qj1W098lIqnOO84nrrrLbveT
 NejXdrH6Z6pyLArG93z3nTm+pom8uRs1PTfS6GTx+BI4jF+vqE6XBoxiQtf00OtvX9NE
 JvUBz2vGhl4nc17xpbc6S//79wCK8r7jOl06tWzW41Hu3dIh5E9ytJR3wuiiqFixKMv5
 bj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593542; x=1798198342;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pWyXKxNK3KUS2Ip5zMk9fR/8NaLfTITdGOVHXFfltEA=;
 b=kqIqjj+4xbKcgkUkeIY7AHUtG59JMzWzxo4eWPvZIXOXbSFR2F2NMXJB2aJOtasqs8
 JMtg4KGjLMai1/ilNaWeaN/J1sKDx243Vg+kl1DNP6hAymT1IYGDlgHYxgVv1eiHvsdF
 F8r8uSa2r0F0JpEisIvMiu0CsTrcuTM6mwCiu9oUi1PsyOt4bxLvGmFuGEhQgVejPSaI
 4/0GjjruSEWvIDcKjH5H6NaUwQ1htHUfv/gU0wqJYM9BlnBmT+f71JWn0AKumu0frBnq
 IfgNzk6h7Fy3WDtqUUYoRMDaiDTK9iE72FtcPbJHX/Hn8BXQoHQtTbh5m3/13QxT2BPC
 AT8w==
X-Forwarded-Encrypted: i=1;
 AL+hErHdN692jKFOB3yA+nsHYcb3gZQkmCijFL4uYnUaxdiCo4zQLbIAE0y7MiN1p1PtvUBPz2wEMVw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFrxRN3rrtl5oUfz0A9h4raggJWVFlRASjA9gH68W6016zzYl77
 4qGf+pdllPuv7UdE+gqvq3B4t1FjKqrd0X3qySceC51oGtazmtVHfSOTkCzkj4m9LPeCrtW3ALo
 D62+8
X-Gm-Gg: AZFdTZeytjMX1FWI538QoqZeYH5snMO5IgGP/qx2XDE9BBV70VG0jEPgagK+pFgg+/i
 LIV1yHFG7GZ1/y7N8vDSdHrQczB8bOuMg6uTUTg6O+FMkxg+2doLQc0bg7Feb3zMSMP9Q4BY8QQ
 HBrDmCfTnVbxzJDTtuxExDQhEHBPm9CAm/xfUuKwGGQyvfM86X6JOXljxjmJUJu5nbkXXk/dD7U
 Wn0KxnW2gFM0coh+obIpUePCgGEvtyzhUlAjZySA7eGSeCOakFChHSyaOF7qB/nHIZX1/J5vDFD
 Y/YMwUw+9lbBOV/7752jHhSgU4JkCxObieNmJycKCszCQ7oeKiVnrGXy6q0LggP23ixyE9qc7uG
 uKdj+LAUDvvScYXWDwsEDP1VdVpg8uvsUDytZ1LnXLBupUu7voQpJ2IKlbc7rjFxtyCE+yuNFqF
 kpef5IlWWbhvGhzJyRT6BKtq22K1iZS+GIkb7VfeuBBlUqjZDyHe8/h+AVfAXBhBCNClc9crFbs
 Qqy1WQGl189cmUHMZn2nU1NFVHIUKqCUMwU8QaPObxE3fOnTxgmcCSXVLmQDK+328MEVV1YeGBx
 L5YwQRRK9ht6XJ46doiyjPsbakndeZU5wnENWexAypWatoSLu//Jyw1oeVevVlo0CNEGdhwgogy
 5rcAr5LyjjGjZs1KtKlKxaHkS/nkX
X-Received: by 2002:a05:6000:200f:b0:491:6a7:b4ac with SMTP id
 ffacd0b85a97d-4ed7201c08bmr2619960f8f.56.1797593541508; 
 Fri, 18 Dec 2026 03:32:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5bf52882sm19115984f8f.32.2026.12.18.03.32.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 03:32:21 -0800 (PST)
Message-ID: <53be1f20-2bc4-4495-934e-702800204b3c@baylibre.com>
Date: Fri, 18 Dec 2026 12:32:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/7] u_boot_pylib: gitutil: ignore log.showSignature in
 log_cmd()
To: Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261214-remove-patman-v2-0-6b57f86e3c0f@baylibre.com>
 <20261214-remove-patman-v2-1-6b57f86e3c0f@baylibre.com>
 <4e5fafdd-8f1d-4c39-bb6e-006ed9ba1224@cherry.de>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <4e5fafdd-8f1d-4c39-bb6e-006ed9ba1224@cherry.de>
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

Le 15/12/2026 à 11:33, Quentin Schulz a écrit :
> Hi Guillaume,
>
> On 12/14/26 8:48 PM, Guillaume La Roque wrote:
>> With log.showSignature set, git log prints gpg output for signed
>> commits, so the helpers counting 'git log --oneline' lines return too
>> many commits and buildman builds commits below the upstream. No
>> caller wants that output, so always pass --no-show-signature.
>>
>> Suggested-by: Quentin Schulz <quentin.schulz@cherry.de>
>
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
>
> Suggestion below.
>
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   tools/buildman/func_test.py   | 5 +++--
>>   tools/u_boot_pylib/gitutil.py | 2 +-
>>   2 files changed, 4 insertions(+), 3 deletions(-)
>>
>> diff --git a/tools/buildman/func_test.py b/tools/buildman/func_test.py
>> index fce615ba8b83..b369002d4c3b 100644
>> --- a/tools/buildman/func_test.py
>> +++ b/tools/buildman/func_test.py
>> @@ -301,9 +301,10 @@ class TestFunctional(unittest.TestCase):
>>               return command.CommandResult(return_code=0)
>>           elif args[-1] == 'upstream/master..%s' % self._test_branch:
>>               return command.CommandResult(return_code=0, 
>> stdout=commit_shortlog)
>> -        elif args[:3] == ['--no-color', '--no-decorate', '--reverse']:
>> +        elif args[:4] == ['--no-color', '--no-show-signature', 
>> '--no-decorate',
>> +                          '--reverse']:
>>               if args[-1] == self._test_branch:
>> -                count = int(args[3][2:])
>> +                count = int(args[4][2:])
>>                   return command.CommandResult(return_code=0,
>> stdout=''.join(commit_log[:count]))
>>   diff --git a/tools/u_boot_pylib/gitutil.py 
>> b/tools/u_boot_pylib/gitutil.py
>> index 59688aa71476..80a41adfdcac 100644
>> --- a/tools/u_boot_pylib/gitutil.py
>> +++ b/tools/u_boot_pylib/gitutil.py
>> @@ -32,7 +32,7 @@ def log_cmd(commit_range, git_dir=None, 
>> oneline=False, reverse=False,
>>       cmd = ['git']
>>       if git_dir:
>>           cmd += ['--git-dir', git_dir]
>
> suggestion: how about moving logic to here
>
> with:
>
> cmd += ['-c', 'log.showSignature=false']
>
> (NOT TESTED) so we don't have to check for its presence in 
> func_test.py (like we already do not do for --no-pager for example).
>
That's possible, but if I do this here, I'll need to add support for -c 
in _HandleCommandGit() and adjust the changes to _HandleCommandGitLog() 
in patch 5 accordingly.

I'm fine with either approach, whichever you prefer.


Regards,
Guillaume

> Cheers,
> Quentin
>
>> -    cmd += ['--no-pager', 'log', '--no-color']
>> +    cmd += ['--no-pager', 'log', '--no-color', '--no-show-signature']
>>       if oneline:
>>           cmd.append('--oneline')
>>       if USE_NO_DECORATE and not decorate:
>>

