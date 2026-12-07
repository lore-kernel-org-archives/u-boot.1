Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0171606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ALlyAaF1;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yxkyaEJb
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1571840662;
	Mon,  7 Dec 2026 17:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O82hlg79uN72; Mon,  7 Dec 2026 17:51:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 21D8140654
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796665911;
	b=nV4BZKMMP8JCyzRHYuAIRcVDys2dmtcVhxs5Sj5HH74eraKNgeyfVQwOGQ06caSlgjNd
	 Tines2LAk4r+vONZPoKjvbADqCoRZtoksV3f9KUf8MyLikw54i7WHl+NKl1LYTL2BV7eh
	 wx9K5eH9Il9iZwkVVr5/8FnKa0EVEwhwUHRctyl0Tw7ZLhYpV1yYk2SizpRRmBKk7hMPo
	 rZHxSANC1cIxnZG6Fk2x6UisRn9oNg8phOgKd6yMJtAXnmKCnHH5t+MVmjGvoTt3PJOXZ
	 jS5jmkjDo+WhzIPwm9nfz4FolRwGa37GQm6MyFmdu285KKFNwzYnQfTV9Atdp4PxIew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796665911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=a5SzeGeFxnMh+nq5K1ZZ2LOaUdmW2l9UTAstJczaUSI=;
	b=Clwi8EmnRznZJANgzGhREFsz1gs7CvTgmArGzEeFmsLUkJoEcL8hcmLxvh+ggfTHw6Ql
	 vKL4nFHbRFDMmuXTI38xXYjoi+pBxQpWD/KkkK3f3bZLj5Z7wCM/Ci0KB+MxV6/3idWiz
	 14Y/Sy3PB4AVjIPJIWF6/PdVzs7TLrSe+NtwbSAAbsOjv76Eq3x3lTCPP13t+XRBYSUmx
	 zuihco4R3TtrsWo/PLGzAc4i1TtSvEkmQsgAXEWPWMv6vNsRz6kjoVDrW6C6z0X7lQWPl
	 8gis9oGgQxchdaMSE5wM0VhG7rX0DajDhyVliahNS78o0+MCi+T+wEdslO5BbkcODjw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796665911;
	bh=a5SzeGeFxnMh+nq5K1ZZ2LOaUdmW2l9UTAstJczaUSI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ALlyAaF1pDKqeVPwhVN0R5rQD/QA3FEg4xvjhw5Ze4Un6S+D4KBHoMtTqEKl6mEjv
	 Kd9H90NzERlTZutQrhgiZlpgRKIy3VQ9tajjhzwWDaumYdpHTpGsgLVxqxNOUSVtXA
	 52dAuzv8qlJsb+6A6zKBk/Qo13a1U9TdDq27LiTQPtj7VqRZJxQE1MsEj0mVmwVtWE
	 L78PkNR5rvzqNcR5yxzdOWtxbbPbHryv65/beGgB8FXaytdzrb2XYEbVq1sDpOlVKT
	 ml84GmUV4ED8Og0o+jiLin4KUs8f86sWRQFLaoyDBZepRJ+6yn0zKa2FB/S9xnnAM4
	 XJ9SdUxNvVUdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21D8140654;
	Mon,  7 Dec 2026 17:51:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE53425C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:51:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D006740085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:51:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vIVtXmVgK0id for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:51:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4B08E40012
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=yxkyaEJb
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4B08E40012
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:51:47 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so36487585e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796665905; x=1797270705;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=a5SzeGeFxnMh+nq5K1ZZ2LOaUdmW2l9UTAstJczaUSI=;
 b=yxkyaEJbrMgBUOzGRREjob3+w8Z24h0ViVpj55GWbN8o7P78JI1ERKFv5eBv55+qs7
 EjEmXhFao7370YE01YgeGVmh4XetjBsbUCfIQuLx/4dDZKnxQJhqvIdyG2lw6arSM/Q6
 HWy8z6ejfukIm0b8AVpcTy0YrC277Pym6NYI2Jj5QVxJljLtQEU1+XyOfaLOePQ8AZ5d
 DNnXR0fb0b95QmmX2xqWYvKILgWp9IoLfnYbjavQU9S5DMG2ls3DceApgfly2G3IDjVF
 yA26vHhexyvOF11vlQPp+a5qoyzRgJU1a+bigrvE1vYQrLZRJUfjeyHefm/M24WiOjIr
 waIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796665905; x=1797270705;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a5SzeGeFxnMh+nq5K1ZZ2LOaUdmW2l9UTAstJczaUSI=;
 b=hAuHaIm3wVXZLPTgOcoWaagR8fc248B/0B4X+YYgO+trsAL+/1KqxOJmEVuga3vdjS
 CUHz/R7zB3XtzsH/mqH8bXzHEErVKG9NfYAgHvF5gLqShM6Znp8M8ILGQYVZnaFGf8OJ
 V5DWATSYeoriwSx7nuWqFs8rELO2JbgUipFXCE5QtQBh1ky14NDFJnATjem5M0j6JOHx
 o1bFWAJVM+4Ue6s0xSSSQ0QaHaYY5TUlTrda8IJvZ81lUVcrhCCM9ajxY4ovvj1UN3TP
 HM1eVYHkdA4CToFgk/Lpd32IM29/mLUOtDK3H5RpX9xoje1YmLmi0kl+SnukoWhJei12
 d/9A==
X-Gm-Message-State: APuU4Z+gmyUAcUDf/KKfoiy3HM/uJxFydhgWXWos220jMNIu44DLfYBO
 ofzG3mvqvxAs7nkbkWNidmm4Pe+SroMVZisSkxlkjAPKy5BFUl/25tCTnHHzukwWItnIqLAoy4C
 RCzWFYn8=
X-Gm-Gg: AZFdTZfOWc3DtIs1/KzSK53rKhZATq4zIR1ORzbhauXT3eB67k8I5e+EJwG8jx5ASUK
 /RmalaUhto323w4reLuwuiy4sX1XQzARnxfcarFtpvEZIVC/hEyNZ30FQv8JmEXqypMOXr/m99y
 y4mEOhRok/M+Sw+HP5OUGRF7UUBY76ve4xP3vMRFKNSa2V4tsWmybPklXLHCssIfWDDK0jheV1X
 ZX82+LKdoh8Gc/pIKRn5nS3cIdvjRRatobhw7DqT9Gg8LwEyAYBIMXHUD0W8ODE9NBF+mO1yZBL
 JvFm13DwWMcaf4e5rRnxXfcTd6oy+easrSRx+XZ49qKH9xuInVQpROLWlEeXLFJJwO2iHL3WbWP
 j1JYva0wWXhCfp9m7Fb3Jxi4Sa2C5e8xWT7tneVua0B/CCxT48fdxzlHatQDnBUMMZJMGMKQvUd
 1q7EUVRTYxideZ1vR5hkCvIci1g22nfQ28iujRHnHa5OAH5JnBXdGL8wesgNYBj/dK3KPMO/nbu
 8pAnAuvvum2+poQhMIXVFJEd/+S7nlO5dl8fPsRfaF/tPgvfFjDxpSnZ9kwW6RIbaxG8AIfaz1F
 zKa02u1X8lRPyaxWNX+uc6xh+5+Xf0CR6ljRvhDk07qPg/nmZVH0gI9UJ8h7vjyXqhpf/EjCH5F
 1Q2QILZM=
X-Received: by 2002:a05:600c:1384:b0:4bb:e25c:e9f6 with SMTP id
 5b1f17b1804b1-4bbeb8eed24mr240563835e9.30.1796665905400; 
 Mon, 07 Dec 2026 09:51:45 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:9e03:152d:243c:f713?
 ([2a0a:ef40:ee3:3401:9e03:152d:243c:f713])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c5206bsm3824015e9.13.2026.12.07.09.51.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 09:51:44 -0800 (PST)
Message-ID: <fa9e6993-04a9-4fca-9dc4-5b46111b3e53@linaro.org>
Date: Mon, 7 Dec 2026 17:51:44 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] test: Add more tools tests to CI
To: Tom Rini <trini@konsulko.com>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Quentin Schulz <quentin.schulz@cherry.de>
References: <20261123-ci_more_tests-v1-1-52e9984f42cb@linaro.org>
 <20261205155426.GA2656162@bill-the-cat>
 <a14cc0aa-4533-4036-a968-d6c0cf1d76e2@linaro.org>
 <20261207163158.GJ3176972@bill-the-cat>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <20261207163158.GJ3176972@bill-the-cat>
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/2026 16:31, Tom Rini wrote:
> On Mon, Dec 07, 2026 at 02:53:21PM +0000, Andrew Goodbody wrote:
>> On 05/12/2026 15:54, Tom Rini wrote:
>>> On Mon, Nov 23, 2026 at 03:19:18PM +0000, Andrew Goodbody wrote:
>>>
>>>> 'make check' runs various tools tests that were not being run by the CI
>>>> scripts. Add the missing tests to the CI scripts so that CI will be a
>>>> complete super set of the local test runs such as by 'make check'.
>>>>
>>>> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
>>>> ---
>>>> This patch is in response to Tom asking what is tested by 'make check'
>>>> that is not tested by CI. This is the simple answer that shows what
>>>> tests are not being run by CI. This does not claim to say whether these
>>>> tests are actually useful or not.
>>>> ---
>>>>    .azure-pipelines.yml | 4 ++++
>>>>    .gitlab-ci.yml       | 4 ++++
>>>>    2 files changed, 8 insertions(+)
>>>
>>> Unfortunately, today on next this now fails in CI:
>>> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165564
>>> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/165565
>>> and it looks generic enough I expect Azure to fail too.
>> Broken by
>> Commit 654a4823ee79 "board: tqma6: add support for variants with i.MX6DP/QP
>> CPU"
>>
>> It is missing a file
>>
>> $ cat configs/tqma6qp_mba6_uuu_defconfig
>> #include <configs/tqma6qp_mba6_defconfig>
>> #include <configs/tqma6_mba6_uuu.config>
>> $ ls -al configs/tqma6qp_mba6_defconfig
>> -rw-rw-r-- 1 andrew andrew 126 Dec  7 11:34 configs/tqma6qp_mba6_defconfig
>> $ ls -al configs/tqma6_mba6_uuu.config
>> ls: cannot access 'configs/tqma6_mba6_uuu.config': No such file or directory
> 
> Ah, OK. Adding the commit authors to fix the missing file. But, any
> ideas on how to make this a fatal error intentionally, in the future?
Hi Tom,

1) I am now not sure that the broken commit is actually the cause of the 
failures, but it should be fixed regardless.
2) There is a problem with the changes to .gitlab-ci.yaml, I missed off 
the ';' at the end of the lines. So I will have to send a V2.
3) This will likely depend on my other series to fix 'make check'.

I am still digging.

Andrew
