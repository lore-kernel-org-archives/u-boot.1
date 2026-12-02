Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DF2606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 23:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oxzrpfbC;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fPVrMb+c
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F9ED8611E;
	Wed,  2 Dec 2026 23:44:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tOZIi-gFGb0E; Wed,  2 Dec 2026 23:44:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7273085EAE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796255050;
	b=BfOKd9SQNY+JHWrk4C6xZFDoux09nL/09Iluzs5UkhCniKBI5OPeu6mfcHIQ2io1oFFx
	 VS3LAn5UWwwUFK+9lIieVS24Vj80Fm7cXGbYnHHu1hZS+jO/L45gbGBkJF/VvrvFdyJWM
	 GnlALqM9NoUeoMOnH6tDpZ3NtGZkEhbHXe02ze2dpLkMbb2q3mmcwuwKT9EF5C3TK6j3D
	 /5XiGwWPT/jkJAyuyjywi3mMYR/sgBCS2ATiN2QnIh2Kw8eGMpg7+kecTSBx6DzeLlqMw
	 +UFWGCwf5vxHYlRVrc6OHESoqEQJrxV3qtmN2v0aRnq6iVjp1y/J3bxDl89y0blJCrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796255050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SUpAlfFp7ud0pwlOtq6QBWKFJhfp936NSL1N/3NVEok=;
	b=XhgAseTqnt0PZcC2YR0n3xKmwpyee7RffCyXwzKiCsou90a3bPeE+Xdsr/ZfHG/Rhuwh
	 nZeE+RmovQC5dvdD0YWnHMeaDhqZXSznjuLRJ6teQzcYSCGkeVbkaWGgrT8I/KGaP9hPj
	 g89ww28SIxC5niZVK2X8FU0PUNrwL62KHswGfF/8EFwmiQUrehSafkXft52gtGoB4rBsZ
	 fCjhiWG32VzbHSF+Eunx+li7vPxWbU2wO5GIoNHcdzeQOV53L+B7HKCY6wrGajy8765xb
	 usjqVddw4lAWdS7CnoTRmDhcI3NBq13RNqndv5Y7LH5Knawn6LFDeWFvGKDenEDA5NQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796255050;
	bh=SUpAlfFp7ud0pwlOtq6QBWKFJhfp936NSL1N/3NVEok=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oxzrpfbCE3AS7U1J9DmDsLSIFo/nPyaw2NPyZFtrmS3b0R42e6nesoY8uzxh69APC
	 aJMwNnxgkQi8Vzom9EHzeF0Xuy+FjJlJTnLlBmbhx9aV0VqFBrqqyw1GltVJcCaGxx
	 CyBOTeNyRLWuc820tRo1DunzG+aOZy5jePGyCrtKCyfl+PC52U2UOWtwUquLyWVz0q
	 fC/ay0p7vrpjEjUyLAWEFhBcWJ45UvcWeVr20HSPxLQzdXcfhmbuTu3V7+JqkUlmDZ
	 7crW3p9QuJyhIa0fFi59gpREmfKeI4tgkK4BfiRQDK+EyGc+K1cQuMOlYuzoixNTNF
	 +GIwFyyE6aH9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7273085EAE;
	Wed,  2 Dec 2026 23:44:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 50AE23DB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:44:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 372CE6F5DF
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:44:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v6uqGyDgZDt5 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 23:44:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CEAE6F4EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=fPVrMb+c
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7CEAE6F4EB
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 23:44:07 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-71ad1db7e31so267602eaf.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 15:44:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796255047; x=1796859847;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SUpAlfFp7ud0pwlOtq6QBWKFJhfp936NSL1N/3NVEok=;
 b=fPVrMb+cmild2eG2ylCDw9fwtnuVpJxWTydL9a74d5vH30HlHrUT+j4n7UulOOjWkK
 dmJ23ubeXU0cP8thldskv80fyIBsjVb0t/sdRkCxfuZrHZ5QF2H9rjNZsuq3+klOELiS
 4ZFHkr8mGH/mG8aHoQnzormnweh9MS1j4I8AdlKCU7rnSFmwtixWuFFwhw44jN2jF9mT
 YkjlV7sRb4zHEnr7mc+DrCUrPDN2HonajYlkfwcSqhEizzMJeLEdXp7abaDIRcrYNCU0
 tPUopsH+77vTpH0314bb5ldYbyiXe85QcwDPMJSw8SjKuuY+Li8Bg3jcju4dls5ZicmL
 ljPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255047; x=1796859847;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SUpAlfFp7ud0pwlOtq6QBWKFJhfp936NSL1N/3NVEok=;
 b=LDyLK7X8eMu30HmE55AhS+muJ0j0tIqaUZ5M+K+SZH/EX3W8EKfLC2OltIFJXvMy27
 NTvPlgZfd26EG0kYUvrNLBRO0NItFasOCMlmKkOvB0gDGeMnZn3y+KsgHEepkfb2WtgL
 7y8SAqNCzLzkDz3iHii25VWHH7147rbu7LCeCgft/YjRGKhZkt2N93Lx74ukxasu0/Mi
 briLA+8DeUQ5kKr/EuGXSshAaY+3FdyyJ7M7p+Kq7nu+HWGehd7bbhC16+OuvT8+7O9B
 59ELQ5cekhHw3XSjyz+flI42PlJ0GRyiALDTMilPHUgXEK2XCIHMlEYfBBAcj7ZxjE9K
 i82Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHHJWLydz6b1MMtw2eTZXS1j327ev1HssJnkGIVBIf6+44OEI2R9zBuwB9rjX5O480YGng0P64=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/Bd7r4HOgoI9R4aRrxfr2xVUHD3r3kBlg+M3wtgIn3XBo4KWsx
 T73RuRIvscQHj8hd/eB93u8rsvfX+D/WFrCzQkmY+uPphRvdOXjGsV0KrDjJWGp1iUBpvGgcwJv
 cdHOj
X-Gm-Gg: AZFdTZfYCvw5HQjQe1KvFjZVH6wU+IMnmdUuAsawLExz270K9eNkKkvcUzv76SOAOgA
 99droAi3azacxq8TPfilDIXj2FpBxRSqGJoCEBiPz3JNMlUAmNaZEJB0aFkCct+Ud2HB3ikns6k
 kGPv4zgTNH4tsGhZyGb8AMtTygvSAjwPZrHuP5leQHJ6igiuEgYk0nx/AzUEYoTGW1NbVuH5TEC
 Ou3zSnRftILUDoUpmllnwIj3m1njzZou0dfK+pwRb0dmZf7UngluTZt19TIxM55g0fP5AqrAw1F
 U3rg9LDZom1qYFYlaKoqnDOtL0JwE789xfsvMyohF+PhzyMQkHeH8JmnqrsFzls6VoLa6/tChzM
 W0WRg+xIwm0TgJS+kqNzF6BroTqigbHuB3NAW5dlzm23eUmNViijqT/Aszi+6gQUnfeRLFPgG82
 YZaTR/jF/BvrVP6ZFoma1dYo7TlvOeRRp4AAuFx3pHJTQl6j1RssQQQhnFn+SMFolgQSpQayUTr
 gKVRgFCC05PVBCLkSBmrrPSA9wqzw5YQpXQI5lsgb8TlgCIkNm7RbLKCcCDnSVYdo+sDP250HVM
 EG9+hmSpfIaeNhGyl0nMXVxajf0GnYNv7OPbzvjaBeFTFZPThlhK/mrVdU/zNvqZCBFjbm40hoT
 hHw==
X-Received: by 2002:a05:6820:c446:10b0:71a:f235:d68e with SMTP id
 006d021491bc7-71bdf5f1207mr177928eaf.34.1796255046985; 
 Wed, 02 Dec 2026 15:44:06 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:9b38:c71b:5132:7e3d?
 ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c46sm29521397eaf.4.2026.12.02.15.44.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 15:44:06 -0800 (PST)
Message-ID: <1bba8113-299f-4c17-a74e-fc02d90ea48b@baylibre.com>
Date: Wed, 2 Dec 2026 17:44:05 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib: sparse: fix raw chunk bounce buffer size with large
 blocks
From: David Lechner <dlechner@baylibre.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org,
 Carlo Caione <ccaione@baylibre.com>
References: <20261117-sparse-bounce-buffer-size-v1-1-bb0c4f7eb99f@baylibre.com>
 <179569064498.2141121.9269220371335043325.b4-review@b4>
 <847b94eb-3a19-49b3-aaac-f072212a3feb@baylibre.com>
Content-Language: en-US
In-Reply-To: <847b94eb-3a19-49b3-aaac-f072212a3feb@baylibre.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 10:33 AM, David Lechner wrote:
> On 11/26/26 4:57 AM, Mattijs Korpershoek wrote:
>> Hi David,
>>
>> Thank you for the patch.
>>
>>> Limit the bounce buffer for raw chunks to 8 MiB instead of
>>> FASTBOOT_MAX_BLK_WRITE blocks. That is the same with 512-byte blocks,
>>> but 64 MiB with the 4 KiB blocks of UFS, which is too much to allocate
>>> with a small heap.
>>
>> Have you tried to increase CONFIG_SYS_MALLOC_LEN ? Or is that not
>> possible because the system that you are testing does not have that much
>> ram?
> 
> No, I didn't try that yet. It should be possible. I will follow up next week.
> 

OK, I tried it today and it works with bigger heap, so we can drop this
patch. Thanks for the suggestion.

>>
>>>
>>> Fixes: b1aade87ca1f ("lib: sparse: allocate FASTBOOT_MAX_BLK_WRITE instead of small number")
>>> Signed-off-by: David Lechner <dlechner@baylibre.com>
>>
>> b1aade87ca1f purposely did this change to improve flashing performance.
>> I'm a bit reluctant to pick this up without this being tested (see if it
>> causes flash time regressions or not).
>>
>> Did you benchmark anything with this change?
>> Or can you justify that this should not impact the performance on eMMC?
> 
> I just did the math rather than benchmark it. Assuming eMMC has 512 byte
> pages, SZ_8M / info->blksz = 8MiB / 512 = 16KiB = FASTBOOT_MAX_BLK_WRITE,
> so nothing changes there.
> 
>>
>> Thanks,
>> Mattijs
>>
> 

