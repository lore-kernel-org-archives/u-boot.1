Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CFA606A32F
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 00:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FSQ6WkXA;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vEv3RdWf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20CB9866BF;
	Fri,  4 Dec 2026 00:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ifglxwtaP4vE; Fri,  4 Dec 2026 00:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5BDE28662A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796345946;
	b=VhCrXS+o8pHeZ2hcnFp70tVQ9MelG6PIoUsrpvDgXD0DbXCv9qlrSKk77GEvFbiWyDBe
	 OIxskkiLX3tZ5s3AYBijaxYOTfxS/nY2p/Gv8dbo/UnsI9pgImbB2kNNm2/dUluSmBmq2
	 7RYW6W6g+Xgd7bvDtd6UPUiufvdSpA7ASZqr0u/ZXrVTuAQFxiDJtLCGxZYo8hxhiuMZj
	 fZ/gNGLD5O0QGYmhiA3Aizx5XlbeUJUN7+NviM63fdUcTFBsgcIKwm6rtbas+pI7vvoh9
	 upiwBb6uc8+WiBbcx3l0oPpf6yiyojl6WHLSxBetz8qVz3NVTwDGSuBner67A17ijAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796345946;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bbCl1RumhgvP/6i1hiC0AxjoBMb0PDnDUuMkvYA9Yoc=;
	b=YgavjCQ4KvCmWm3Nx3sEcPte3sKZLdiOW9GieKwcJ/OhI+vorgzhc1D/fpNkZwl20d8N
	 2F51Izy+7Zpr7M8bohIxg47pM95sriemnkaAy45KikOuMtTCb+LEBkPql6g9XZFAceyQW
	 ZiTsjFfD13mETAUgTQzB3UhPlQpN4ROhrT1gkz+LGjCHn3mC+JvUlcvRzLbOoLNq4czBI
	 U96BcXAch6DvjfwMJpiZuzWSQpcf0NrcEYmfGOd3vzcPjVdVsVmsFwufoe9+Z3eoWgWSK
	 DGscJfCWQO2SQKxUT4XYG1shqgPnx6yRqvmgrVETYjOzfxpU+yZ/OhCVuDIG/z4DdhQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vEv3RdWf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796345946;
	bh=bbCl1RumhgvP/6i1hiC0AxjoBMb0PDnDUuMkvYA9Yoc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FSQ6WkXA41zqTsszM7UQRbGucqydoHJrXC+UmsngkpNOCfsMt5EQqqdxgNBnm44j3
	 1G+QgmLOm7ws7wogY+Cc3CxNi082273IjKzmaPv2Qg/lM9TDB+s996Qph/8NMVMEJ0
	 8X2L9LyGILJ8YmeenG0NRt2JYUg1U0/VWJ61g9O46vpgSD5xVbQdLQyS2O1Q9YtAZ9
	 LI3iOf5PBr9B48UnKYGlFuqPCQx00ueel0idUnwAu4b76NaE0pYj79wkhglxppOU9R
	 9FyYjA60tyljd9yIH5O0zsAb5XXlBDtGGW74ulk5m7v+JU8eKgJxYyPyec+JqwzHbA
	 Qb6P9Nz6f5oOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BDE28662A;
	Fri,  4 Dec 2026 00:59:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D2C62FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:14:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B02885F6A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:14:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Ku_eoliaQ-u for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 22:14:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4A56585F62
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1035"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1035; helo=mail-pj1-x1035.google.com;
 envelope-from=richard.henderson@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=vEv3RdWf
Received: from mail-pj1-x1035.google.com (mail-pj1-x1035.google.com
 [IPv6:2607:f8b0:4864:20::1035])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4A56585F62
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 22:14:35 +0000 (UTC)
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b54096b2d0so219019a91.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 14:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796336075; x=1796940875;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bbCl1RumhgvP/6i1hiC0AxjoBMb0PDnDUuMkvYA9Yoc=;
 b=vEv3RdWf1KTh+g4vAAYDoccelmi9ysowA9THJ/oK4vK3F4+K6ZKFi/oc1v90c9w4zY
 H5QdwsgmfR10pn6KRV7E6nKCe0IwHuQpNHzb831j6PmOb/Uj6LLAHFZVdkms+xVexLDh
 OJmIFXreDV/Rqh/bMNSbJR8LTdvJgtXPZ4pE1imSbGHYAxkYFO6u1T19yzSokQR09pER
 VJCq85VTPu6byu63eUqMYdtxc4x08UUVBtgsRYIcEAoVGHG8+FWiZYmM5N/cjXcb4OhR
 suYfMSqZ/IZaonpVcMWkSGvTVhAqSr60bQHP77flWtaZMcsWlbQLRAyA2ThLuVZVF2Cr
 kKGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796336075; x=1796940875;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bbCl1RumhgvP/6i1hiC0AxjoBMb0PDnDUuMkvYA9Yoc=;
 b=qz15DOdXSv/CGop6/v6e4keJfuQfU6yB6Bk846Uvo/w8NoZhg12INBSGm7XIH7prdu
 vC+r5Mkpqkuxdptdr1k/Ev5ySy5JbbKHjzQOh8Z9cSQfsZ2PzXcrmpHMLrKNdzVYhmL0
 wDjo/97hDZGFOORW70BlOjmGanYErKBnLn+Lat1H3PLLuvrT8qUEbCrxC0IEaLN/XHVi
 D47BOU/QQ+D9y2fbNplgPwx8/7OMqavMbEdrSZQ3ijY8JwdTU12HgUGrrmywmnomf5ZE
 PqYxGb7PTwqrNrsQaHTbUzp1+CkeLsD62Ht3Cqy3PAHWrgBV39jyVXZH66eTP9bHfFg8
 qrCg==
X-Forwarded-Encrypted: i=1;
 AL+hErGxSqC0si9yCUtJxAb6wMIghMw/VnjjPw2llFmlSfUPGAYS+MocaWJCil1d1eVr9IMsbocArvo=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8pVTaRcP1GX8EXZt7ETM+oCNNbeqnSOMWekVQO8t14WP/gTs8F
 rZsPJb23gOWk/TNOHScdCA9WY26VowR1Clegt58QCXUsin0r7vbMtbOpdWITwK+i8uI=
X-Gm-Gg: AZFdTZe3RKp8r7miNqfkpcZF9aqbxy2WITxQ/5sukogABCLNJM0hFatGbwGYs8kWyQs
 Gz/jpzQEkVuXy5ltrRXzTOxCEL80zH8ZrliewmgWILEaCtOPpI1Q6GqBRSTCi2KeN7DuDMmifk1
 sQFlvQVPBndsGTs/Z8aZ+pVRyDP+AKseutUjj7CrbquHaRTLRxrOHBMKzv5VjQgo/naH2Nq415R
 fpFd/ysmTFgrJrkDJq5uEVHuBLcu7vnN2bFvaDo+n8gZBuAGhdL91WVZAdBhkBxPO7RWbu3i8aN
 Y8+wjgKXbI6JYhcwoPLWaOK7PMlQ/a2952fFRf87l/Y07QRcQR5hYHJ7zZXEdjIuByLnJv14+01
 WpEHkgH92hMinkSjoLB6Mu8K9OTxFvqzICfKQEzyRQejJWIKQRRZX8HGd23mxBWB81Xy7i3tm0V
 UJxlj2n4qjG+AILgBLv9TlRxrhfKewk3wq3MW3YipriwWtutyEuDwmpzwb4/pRU4Evm8YfyFRiN
 Nva8aQeG1I1NIJ0Kvw7MbkpEnvDbgzoqRYtUDo4NfXpFii57enojU38aqhcadzox7rbkfe4ASAi
 vfzs9MbmfjureaQCDIuUcgvV+P5ezCPv4V5qZ/RBG6jV4D/ilh/x3q2lIZ+4pWKM5WDI1g==
X-Received: by 2002:a17:90b:1b0d:b0:3b4:ab19:ae08 with SMTP id
 98e67ed59e1d1-3b4ab19af42mr37572751a91.57.1796336074761; 
 Thu, 03 Dec 2026 14:14:34 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm6119873a91.11.2026.12.03.14.14.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 14:14:34 -0800 (PST)
Message-ID: <02b7e4f4-e7aa-4b85-a8f6-aa168fc02533@linaro.org>
Date: Thu, 3 Dec 2026 14:14:32 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: Add RELR relocs
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: trini@konsulko.com, casey.connolly@linaro.org,
 u-boot@lists.u-boot-project.org
References: <20261125074122.1965495-1-ilias.apalodimas@linaro.org>
 <20261125074122.1965495-2-ilias.apalodimas@linaro.org>
 <d19f2102-4da4-4369-b4e4-f6be0fb92500@linaro.org>
 <CAC_iWjKAxtVvp6v_vbFobHXsa9EOjBxtSHRte00W3u2om3vwQA@mail.gmail.com>
 <CAC_iWj+TaD8pytZeUozox_ifzFKEyewW6o61tmJO2vPe=KF=og@mail.gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <CAC_iWj+TaD8pytZeUozox_ifzFKEyewW6o61tmJO2vPe=KF=og@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 00:59:05 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 12:51, Ilias Apalodimas wrote:
> On Thu, 26 Nov 2026 at 18:58, Ilias Apalodimas
> <ilias.apalodimas@linaro.org> wrote:
>>
>> Hi Richard,
>>
>> Thanks for taking the time!
>>
>> On Thu, 26 Nov 2026 at 18:35, Richard Henderson
>> <richard.henderson@linaro.org> wrote:
>>>
>>> On 11/24/26 23:41, Ilias Apalodimas wrote:
>>>>    ifneq ($(CONFIG_XPL_BUILD),y)
>>>> -# Check that only R_ARM_RELATIVE relocations are generated.
>>>> +# Check that only R_ARM_RELATIVE relocations are generated
>>>> +# unless we compile with RELR
>>>> +ifneq ($(CONFIG_RELR),y)
>>>>    INPUTS-y += checkarmreloc
>>>> +endif
>>>
>>> No, you should still run this.  If there are non-relative relocs they
>>> won't be packed.  You still want the build to fail if something goes wrong.
>>>
>>> Alternately, a different check that ensures *only* relr exists.
>>
>> Fair enough. Tbh I tried to preserve the logic but readelf -rW seemed
>> to produce unreadable output. At least not so readable as
>> '0000000e3c68  000000000403 R_AARCH64_RELATIV
>> ff531'.
>> OTOH I was lazy enough and I (wrongly?) assumed that this couldn't be
>> detected yet, so I mentioned it in the commit message.
> 
> Replying to myself here, but looking at the output again we can parse
> that only RELA & RELR are emitted.
> I'll fix it in v2

Yep.

>>> With RELR, the above pie_fix_loop *will* be empty, not may be.
>>> So why are you compiling it in at all?
>>
>> Is it always absent? Maybe I read this wrong but packed structs that
>> might end up being misaligned will still end up in rela.dyn.
> 
> So something (nasty) like the patch below
> 
> --- a/board/emulation/qemu-arm/qemu-arm.c
> +++ b/board/emulation/qemu-arm/qemu-arm.c
> @@ -102,6 +102,12 @@ static struct mm_region qemu_arm64_mem_map[] = {
> 
>   struct mm_region *mem_map = qemu_arm64_mem_map;
>   #endif
> +struct relr_test {
> +        u8 dummy;
> +        void *ptr;
> +} __packed;
> +
> +struct relr_test relr_test = { .dummy = 1, .ptr = qemu_arm64_mem_map };
> 
>   int board_late_init(void)
>   {
> @@ -109,6 +115,7 @@ int board_late_init(void)
>           * Make sure virtio bus is enumerated so that peripherals
>           * on the virtio bus can be discovered by their drivers
>           */
> +      printf("relr_test.ptr %p\n", relr_test.ptr);
>          virtio_init();
> 
> produces both rela & relr for me.
> 
> $~/work/u-boot-tpm>readelf -SW u-boot
> [...]
>    [ 9] .rela.dyn         RELA            000000000013f810 140810
> 000018 18   A  0   0  8
>    [10] .relr.dyn         RELR            000000000013f828 140828
> 000800 08   A  0   0  8

Granted.

OTOH, we're not attempting to handle generic third-party code, we're 
handling stuff in u-boot.  Which, without going too far out on a limb, 
shouldn't have misaligned pointers.  Thankfully, we get to catch any 
such mistake at build-time and fix it.


r~
