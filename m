Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAEA7606A32F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fO3xoJ/A;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q8/Tp9jd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 285D7812AB;
	Wed,  9 Dec 2026 10:32:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UwDMSo8i93-V; Wed,  9 Dec 2026 10:32:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4CE3E81286
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796812335;
	b=sr28VBvCGBuk8A/n3q6BXbN+rw8WTgZnNI6sN68FzrtYTk6sDBvt1aKwcGhQZ3I0ocrc
	 LFpP+sspiPEjq+GTN10kBGE/9zgTI1t87D4Ec+5oOXl+YeGNQrgKYmEgjq/S5mlb9OZFA
	 i5wIHAy6/dqU55BZ23zgyvla+Ar6VTqZnaNbk7z7i146uJVWyzQuRlKPPy8hXRiVyOpqf
	 W17j2YmAZp9loj43dFq/KqGTOji3r66wHYyfNhUBQFKSjZmEkhm4viWOhYheFqLkiK800
	 I3CvUxVrzCNcsjlceDK+akwZuin4JxLXrGwtNEEsrXFzZ2+E/2Enfr7Bi80BkFoC5Ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812335;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=x0cKHrB3c6uWusnjVj51DHe1sxbYjgk/LzTxwKVgP5I=;
	b=Rzo2k7JKCN4jnrYxPBDIGuMCyNvhT77uDRlM7xS2+YYlhqBHA1vd3+0RnHayCPn6Hq+K
	 GF/39G3ke1YHkXPTPGv7KplPIf53Q1Y93ilG2wsymrwHwZNVhWvjAuAyew9/K/tnz3Jxr
	 vYQYpc0BOLXMOrP6THrKbGwUoY4+NUUTjPtRvQEA1h6oVdac2oSXAR0JUWz6fKJ2Uz8iL
	 eZljFSWXl5MTdClrj/ebSea7V3DjkZAcH/bmmopVEersYX6zyAB0i3DaYXZ0m3pIbWzAm
	 kxcs6BDdawHgolpCgNU3RKE9DwfL5CrKLQUXCcA8YpQenelQnarCABTsEeZVtn7k6HA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="q8/Tp9jd";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796812335;
	bh=x0cKHrB3c6uWusnjVj51DHe1sxbYjgk/LzTxwKVgP5I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fO3xoJ/AKSqM+GqILMYXeIXBXvDWP1XMdPxvF1VbwxUIWVyotaTVsiJ8Bkz8TXKBC
	 MLiwt8HM/RM2MjfHSyrcywgaqKwGH10xbY/niWbekurfQ8iJCy3Kiaufn+bVphy+JJ
	 x3c7w/4JkuGQku3r5aVc+obt1xPWIPeuH7pts9mtD6Tel5QZ7SxLDPatr5y13ZAuqu
	 xB8IV8lhyfTYRWMONk8G9mm9wgKKnwC+qMy7Viq8cIdQ2NkmB+TCRjgK/kheQfxCVx
	 tYdk3yMnxSBP2cebn8UiWhp96+DmGAcdF9Tn+Dtj87rEcafSl3gLrT1xoQX+s85sim
	 mDzMtNYDKaHpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4CE3E81286;
	Wed,  9 Dec 2026 10:32:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 98E99325
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:32:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7EC4B810B0
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:32:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LT8dwbuMBfNs for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:32:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D72680D80
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=q8/Tp9jd
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6D72680D80
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:32:12 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so355727f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 02:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796812331; x=1797417131;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=x0cKHrB3c6uWusnjVj51DHe1sxbYjgk/LzTxwKVgP5I=;
 b=q8/Tp9jdMfFiKy8r3oYgWX/5liMpuA8MTAQu4j5b5ggG9VBmibc4kJ1oLYUcFLMlL9
 o4Yo2JILN7zGMEksi/Kqyy/gC8DSPxZqqYI6eKiTV6C0iPOj3GQceZbJUEKxf8WtOSyd
 RauZK6vB/I48SvR2WhIiDs9EMZGL+2WxJMA5PStgf9Zm8yMf/3fYtkNIK1+7mBi3m59J
 dew24OrzJ4+8JjSoIXebLk2DtR6rxZ+1eV/KUSfJo241mJH3EZOUxDtdyE3oupWr4xsf
 OYTTf54J97YLISaRG1sYyMY/1i8AvlqkW8Dw3bNAWdI1wh7QK9J1YYMxpYpcDQnAQg7Z
 AJuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796812331; x=1797417131;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x0cKHrB3c6uWusnjVj51DHe1sxbYjgk/LzTxwKVgP5I=;
 b=mYgDr0pr4onSCEgvsSke2zFWZ2NxJK7pEIphqIpw6uubIyLq+qxfMT+pC1yDjJ2miA
 EBVrXOBFAD9dzKRSr7arqZ7ARE4jlfDTa4kkIWPI6Pg2fPXF4Looea/P4a/n7MPxEKy1
 T1hEEKZtHrB4MKFCIJszVOGGFgN9Gwuagv3LUt1HimiWhg6Jkb0ylF7XRK1iH9vye/SJ
 tBYUQ7WiZ8fUU0brUailscLFQiEn1FRysYyZna94lUxgp672o1/MsJ6Arpr2x4FdSt/Q
 MSrdeJpM89NyjI5LOx53UuHyyqILAMV1pABxbzLqMaiRKBTl4cKYgBJT8FciUMYvp2tQ
 Unpw==
X-Gm-Message-State: AB4q+uH/EDHi2bbPMVwnJyBBr+ooscw523hHwzEktvwwVonYtKzMHzqk
 7iTOO2NGjcdpfmqJgZRFFhUj3rlZqi3kLhpHT9YkhpPPPF26l9JVMM1rYB2g0TCCk1Q=
X-Gm-Gg: AZFdTZevv+Rs6D/mLn9fd7D7Un3EMizb2y05sgeTQE9Kk+1JxAFi7KTS9jvm/veTHI0
 snshzVCcvqUO1VtsDTW0lYNB0KuVeATB24WZrkZOnUlm5xqSGEJGNRjaX0auQtO466lc+nbKXAI
 H/dsiyjvf84Qym7oubA81m5NGfxgCToXTywHgHHkBM4p9vUHshSw8MwuWegILUQu5TDJ2P/SVBA
 134U1lGg9kpGykBXkbOP4fa47ihZzMMCug9bYyDPqnFfHNl9sSiD3LzkLmnKQgVlOm3dXEiuAg3
 q79bd5RyFQrJlSCPxdn6F9f9lxMnntHW65Mr0ZQc8Pj5ZK70qxIDDQ9tvtm1Ecpuee5xAGTZLgn
 dZ84dTm+IwMqmWGTtS6a6OVDvGGbPFcnyQOBVW/iky96ri7xF6KV0DvxIVSvWACLl+DlndsRP2+
 pwkt+0RKu2qEcTVxj4+balU8x5yxChqAVe0tQLPnzR6yFWjMHAwVNOghCLZ2O2dAZhGphYSeVk8
 1SQKCU61NNipyS0pRLaVqWdw+zyy3AoPn0Ig2N2DCte/VS71htHUgrbJsikzyioMtTPRdSUsY3U
 v//QlkTiHoWGC9bAR3gNAeO2tM7iUc+ybAExn/0UqBwC6pc7QCvu+f3SYByZFnChg9TBOD6vicp
 imO/PfQ==
X-Received: by 2002:a05:6000:4805:b0:4b3:e605:1654 with SMTP id
 ffacd0b85a97d-4e049abfe9emr4588522f8f.52.1796812330913; 
 Wed, 09 Dec 2026 02:32:10 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:6cad:fa66:9ed6:ed74?
 ([2a0a:ef40:ee3:3401:6cad:fa66:9ed6:ed74])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a338d12sm5169128f8f.56.2026.12.09.02.32.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:32:10 -0800 (PST)
Message-ID: <32b48738-2bdc-403b-b711-cfd757f43be5@linaro.org>
Date: Wed, 9 Dec 2026 10:32:09 +0000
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
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <179677152464.2112139.10110521309960489670.b4-review@b4>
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

On 08/12/2026 23:12, David Lechner wrote:
>> Force a run of fsck on the newly created ext4 file system to remove the
>> orphaned file that is present despite being marked clean. If this is not
>> done the integrity tests will fail as they will detect the presence of
>> this orphaned file.
>>
>> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
>> ---
>>   test/py/tests/fs_helper.py | 6 ++++++
>>   1 file changed, 6 insertions(+)
>>
>> diff --git a/test/py/tests/fs_helper.py b/test/py/tests/fs_helper.py
>> index d6e0f5e65d7..7bfc076f05f 100644
>> --- a/test/py/tests/fs_helper.py
>> +++ b/test/py/tests/fs_helper.py
>> @@ -268,6 +268,12 @@ def mk_fs(config, fs_type, size, prefix, src_dir=None, fs_img=None, quiet=False)
>>                                         shell=True).decode()
>>               if 'metadata_csum' in sb_content:
>>                   check_call(f'tune2fs -O ^metadata_csum {fs_img}', shell=True)
>> +            # Cannot use check_call here as it will return an exit code of 1
>> +            # as it modifies the file system. The -f is needed as although the
>> +            # fs is marked clean, it is not really.
>> +            ret = call(f'fsck.ext4 -f -y {fs_img}', shell=True)
> 
> Do we need the /sbin PATH addition from the previous patch here too?
It is already there at lines 256-8.

Andrew
