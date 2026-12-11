Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9490606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rK3p3HS7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=giYyA43I
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C770060697;
	Fri, 11 Dec 2026 10:27:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ph4J5TRZlTLU; Fri, 11 Dec 2026 10:27:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 179976066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796984856;
	b=jzJdD6DNyOAJK5tG/ig2mmQa4b33/QZFz+g9LbAr0hy5gRBk2wzDqRarIqEwjqePuM85
	 K/5/cLLHLiUsyPJq4D21CgdUFjHBj4CWGZaIGyzlp7c+YKqW3S8oubdEOc8WmTf1vEuSk
	 BD3aEUUvb2+FWJ0ueK1BlVCgCxEKfZFMt3eFe4l5+pZmb9xF/hraUKaZlAlEfTP5n8NXV
	 VsQ3cflOfrV4dW+egVkmBjMaI9l1b9dHdiWrb34zhwdLa9fIGYtqkhoRpG3Ad5pTDeE2E
	 7utdK3Qk9CMdVkDGzv/qIztlu6FxBodIsetV7PIYmW1lfHa/lsEY2HVYtlw52Ix0w6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796984856;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mIQeiUibyYX8Yy7le+rfkaDExpmkJsCrVE1sHPvuTO0=;
	b=RpCOZ++TrzB8/KYbfCyHdbA5cCbUUWj8BcLZInewKma6C1uZpG1qv3CTrV7mu3s3z4Ip
	 boW5AQ9AWSTdzeZ+6ZUVUnNXW/dXBKYHSD6YLNfbHNdV5EdJ3bMFb0Qps9WsB42Hr4Cvs
	 o9zgPojVmmmm2PeL8ElNMi+tWah83GYCZVRBPZM5xifX1JAXbp+HgtJghxoPd2DId1+tz
	 8W/r7N4+pyKVsliUpqm8/nC/LS2aicU5+HgcQjGe2s1bTp7IHUluS4F9gcmlNYI45ngUv
	 dK+KAcy59EKljkVXEqFLkC3sGGLM9Hlj1Ic05uz5Dw8vwTI9JyjJ4ZZFncRhlW470Wg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796984856;
	bh=mIQeiUibyYX8Yy7le+rfkaDExpmkJsCrVE1sHPvuTO0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rK3p3HS7y9uUCG2cnLk3796Chj3WgLa/Z6x1P3ftNirhu2gcJfKmqPEuQ4JpijpB/
	 A2/YV3vSUkQyIdnuxo4IJelXAdGm3M/sFOYa7zzzEcqk0+NbylnmY4R03EmVSWZRqp
	 T3N4vm2Ayy18ALkvoF/8zTIhT/rEiAHXCt8Nd1WMKKa/Sy1re2oxnwIjZalcjzFsfV
	 mDVV8755UBTCwaudtbWNDcFS/e352k4swqTCAFnMupb26E+TPlW/XIoinbWfjAjSdd
	 HOhw5x2Hzp9eaP5Rp3QfoZhxdDpm4U1fmeXcBR56JhnnmFO9WfkpErZJPdUs3MKAmF
	 m7CM9UHalg3rA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 179976066C;
	Fri, 11 Dec 2026 10:27:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F70E2FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:27:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 116EE80C86
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:27:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5sObfw6gVOFX for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:27:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3824180C7A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=giYyA43I
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3824180C7A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:27:32 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bc1c8e8e73so3591205e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796984850; x=1797589650;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mIQeiUibyYX8Yy7le+rfkaDExpmkJsCrVE1sHPvuTO0=;
 b=giYyA43IGw8YGr3fx9bd21+CLWv/F8B/oy8okE2OALnWXo2+QDsAOuaXPsWZw6vjic
 2j3YkSRMK/ms725eMbJdNI3aGfALPSBd4fkHn+VHd0gI/hBnc99qoNdUcbZHtwylCnTs
 xZMOCqu2KbKg6ITvJwg83f20BFZ3fzJptoFKdmyXH8CxtdYMrWLTujIJPUfpdzA07yd8
 Ab3lxepI7xfdYYhH5YKLBZdC9CgyTEFLLdzYvecegO+OcLCshov//CiuPyot2wBvM3Y2
 EqXMJy43mOhuejqFp5gezqnpks5VKJkmfkQM1tZIX3f5F2sF8foILFKE08/xMdn/v2bZ
 OZ5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796984850; x=1797589650;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mIQeiUibyYX8Yy7le+rfkaDExpmkJsCrVE1sHPvuTO0=;
 b=0HBDN81+TUje2MTgPVzl6ENz8eyItNFflsgF7T7z6fN4M08lGkKteC+vHNZfyz+y1d
 72kmMDXKRs0i/j/KiPwqkclmcxdPAjQtu8L3zQxzY22QElidSU4fJY0DE2N+GEQjj4Xd
 BsemPJWHnjqF/BmvFbDq50qDvcfPIcFhZoWEqEjZcxx5YpPXvSt1R29cz8lPy2pmwpC5
 FvWVRtxGaibWMAJWKro8qUBH8SetDlQg6Plgyr0IOcheZ9iHQB3VWzIZ9FZoJNWiHHJq
 A3hACxhn5oiC+MZuaiHLVrsSkV1G4Fz4MWAFcfTQEUyOqPwMM+Lr/9MkM+9ZF3cnPnKh
 OpZw==
X-Forwarded-Encrypted: i=1;
 AL+hErEdpDoTwp8igvy2YnM+/L3wf/aWazxA1eX7e5zrmWO/GKr42Iys0tPGEvCTiuZ9rHpb8ztpi+o=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/strxUXDtAgM7QcFrU7jVzmDjqRN75cQikxosqjRFqoVh3RA1g
 EQx55LGQW9mwAMJrfnXIWHw/IibSEPzsd8KcslU7A0DRZStzyp52If0W6zN/MhvA09w=
X-Gm-Gg: AZFdTZfrmPTID46Ts483OJJmddp9iqQJ/BAIx9AinibyP+LlA75H7lJ2/0Xw6J/GGMn
 kpRlkvMqajJrqk9eeTYSSUlZFRoTsjgFodk5JJYctfu1bPRC2hKMXC85VjOU6eLXhUNm/ksZqro
 4iFhi1JeKgI8nZM2ZSds65tZfjRKHgH9ImR3xRBQjLT5x5FukFYy421RT8akr7SEPy010w4/BMQ
 Rg+Jap24Al/aENLo1PIrQy0cL9S/i5kIVpU6kGBKcn9fVH1msRC2JIYw1hAB0HvNIFitO9/ciZn
 sR68e+VUvHhmcZ/pAaKFNUQlg5/FFLWxjQB7qLuty9NvhfpgnARANUNm8ldKnFJxFZHXE957liq
 wb8Aif3r0qiDQnckxnnNeHqxHXqA68Q7zxY56qUNx4Pmc0CfYVyuEPx41A//Cm1IVMspLnWI+Dv
 BQiko8lVTjtBKNbbCqO+0WsLjCFt2r5DD8XPU8ClB7TSWqayIVQ2rSu/g0zf1YCciRa/RwkMaa3
 swehgFc6rtPLHlAeZcXESUamB7TGrk6mHw3/5jUmujji8Vs2q30IFG5pEjkhQWWS3QAJy4KsvJI
 eJrXdPX+SNqrPeW8hVnIl7aJv9uCn+7JHbXTHIcfcwbuzvAfNXFzWPoxQ4wnmHgW8ZgNFQKiBAy
 2WVMBgO8=
X-Received: by 2002:a05:600c:8519:b0:4bc:1a45:73ed with SMTP id
 5b1f17b1804b1-4bc27a543f3mr39549035e9.35.1796984850419; 
 Fri, 11 Dec 2026 02:27:30 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4960absm57358025e9.8.2026.12.11.02.27.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 02:27:30 -0800 (PST)
Message-ID: <ed9670f7-e7db-49c2-b6ec-39a949b2b740@baylibre.com>
Date: Fri, 11 Dec 2026 11:27:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] buildman: read the commit list without patman
To: Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
 <20261210-remove-patman-v1-2-d1be3b14b16d@baylibre.com>
 <0b346179-8a96-49a2-bdd7-0dcd7aec7dc5@cherry.de>
 <eb7864af-638f-4df4-a2a0-82e930ffd697@baylibre.com>
 <f30206bf-0a5e-44c4-b7b2-7fdb4ac8c222@cherry.de>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <f30206bf-0a5e-44c4-b7b2-7fdb4ac8c222@cherry.de>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le 11/12/2026 à 10:52, Quentin Schulz a écrit :
>
>
> On 12/11/26 9:13 AM, Guillaume La Roque wrote:
>> Hi Quentin,
>>
>> Thanks for review.
>>
>> Le 10/12/2026 à 21:58, Quentin Schulz a écrit :
>>> Hi Guillaume,
>>>
>>> On 12/10/26 2:40 PM, Guillaume La Roque wrote:
>>>> buildman only needs the hash and subject of each commit, but runs
>>>> patman's commit parser to get them. Ask git for '%H %s' instead, so
>>>> that buildman no longer needs tools/patman or patch-manager.
>>>>
>>>> Pass --no-show-signature to keep gpg output out of the list when
>>>> log.showSignature is set.
>>>>
>>>
>>> question: is there a scenario in which we *want* it?
>> If I understand correctly what we had before, no: the idea is just to
>> reproduce what patman did (it skipped the header where gpg lines are).
>>>
>>> Otherwise, simply add it to the default arguments in log_cmd? 
>>
>> That would also change the other log_cmd() callers (the commit counting
>> helpers in gitutil), so I would prefer to keep that for a separate 
>> patch.
>>
>
> That was the reason for my question. If no other log_cmd() need the 
> gpg output, then switch the default to specify it. You can add the 
> patch adding it to defaults before this one here to make it easier. 
> What do you think?

Agreed, I checked the callers and none of them needs it. It would also  
fix count_commits_in_range() and count_commits_in_branch(), which  
currently miscount when log.showSignature is set. I will do it in v2.


Regards,
Guillaume

