Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47868606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YJtaCiys;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AVG6nypL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0FED60AA4;
	Thu, 10 Dec 2026 15:09:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DxObN_Scxjw2; Thu, 10 Dec 2026 15:09:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A298560A58
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915383;
	b=pcptWTnxZE4CpwCgmG5Y9EDBf0qaVMoa7ReroX0wROp5VcFWwlm7FWcoCft1kuLNFf/h
	 dAqEI8sFGpHhQL+46S6hnNfXSwBZTpBM99zz6Fh2HU/pTWDKpRNwTjummiKA+mrAjQBoM
	 ulQaKJ2YKrxQCkwdiUJPB6jokBTCyoM8JwCNIGvFncy3u8fSSoZqOC/YW2RI82jgWSWbW
	 mFlXZUniEK5eJSKxRsKOuvRDBT/dGpQtVbRGjakJOSH5WfE46gmK+b23Hg//D7F9dRWdI
	 k27Ejj7TYMp4QcmV7fBs2aumVbbkGTZpt77R1tuACBphB/jCwSJXHJFDUU9ucQqlyPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915383;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fRt1RhxNkhv7dDNM2a4tYMhI8/OD2bxaZ93BCqb7zU0=;
	b=lNyienEGJ8eN8jOJNISgj1Yiiz+EWNJ7NOQ000pL0eZvf0TL2A28H4eFXzfVuq+KorVX
	 YvEbWGG4L4V10Bu8qj71+RqUY5YliynsbpekOZJM4B7lGuorcLX6lDTQzoGQqaH6MuXWO
	 PnVU49z28gYZNDAM6KTbCaBLzrdzmP5POMCG8rG4obLhtux+V2DMXxZrVdCFTVvtMTE7O
	 GE2ZQl4rfVaNfibc7olNcxK3iBhLwbguNpeiqX3+qr6P1sMDs1kG7IkXPmayfNAeUmHwD
	 iqXKySQ4JRZBTKnFJ3j8cPFH5vThlZDabnDwaWUExgdjtt0LjNnOtz0j36Xwv6BJtEQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AVG6nypL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796915383;
	bh=fRt1RhxNkhv7dDNM2a4tYMhI8/OD2bxaZ93BCqb7zU0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YJtaCiysYN9qCmHM2RmelP0r6YflUPUDZb5LwuWglt0/7DzlAIk6LLSwDfkOVNumx
	 fi04HGP0lqIO3rUkz99PGEZ1Lf8i8wQ/bgI18bcgfGjLDYZ69ZTmztZbCzUKk+yDIq
	 2TjZdHit8KK/s4jTQ6cHoaxae8VZY4s5aHq69ADG6u8Vq0sqrdRJz1T19EQ4EGc2vE
	 MHR7jtOS2GqSAwyTwZN2hCF1QIEoQ5dbqZNDLJQaqjSNK+SbFauUYQ9jKl3MqaU/1E
	 qwgW+itH6OVev3SdGXRQTqne6EILVm8mvqXaLV5G3CYE7jHM2XZAQRrPV5D3K8MF5c
	 QRsKQH+kEh7Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A298560A58;
	Thu, 10 Dec 2026 15:09:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA549426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CBC0660A58
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GzTWWThwdjvm for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:09:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9711C605D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=AVG6nypL
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9711C605D2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:09:39 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so18778645e9.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 07:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796915378; x=1797520178;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fRt1RhxNkhv7dDNM2a4tYMhI8/OD2bxaZ93BCqb7zU0=;
 b=AVG6nypLABR7iONbBBW7gBjhr3jdhKcuQiWm+U41XIuFSau53lEBfZmXt5usUm50UC
 hWspfwLeTbOLNyiNa7F4gDDmUFvhiZcO/qJnrhkDc9CVIAE9WILKU2wavtcsnYfSprif
 g49YpOUM64JUJfEguxzcr6IleIWvccmJG7Jq9SKyDdqaAIQyS48AYi4bbvjIVVos3LG2
 bUAd2pb3DIh0heMHXWFfGAS/oTpepAKRCy65sB0h4fmODbFJ+0UzhrP1LOAexEoM6f/J
 KEZvrrSVei+sPhv2VixZTyZWwnCCCqzpsC+TY9VPhx6rISpU9nr5wjGcytqTSTr8+d+k
 bxXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915378; x=1797520178;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fRt1RhxNkhv7dDNM2a4tYMhI8/OD2bxaZ93BCqb7zU0=;
 b=UqAph19BrKk1as8ukg7O1EDcSj5dpFpi/oAADkZt9rUMfdCb2L4gj1+Z2ped9/YsNw
 CTSNdx216OrxShtWGTaiVDTEaPwRLsVg063KKuVUd4np1IkNxpGimWpjpQNWwWSYaCwB
 MTJCZsu6Oj3sFdRtNjmn/VRaksNqRWpMzLTKqY9HKtJ3NeIl9rgWdUr5whyw/iAa8Oj2
 CszXKqKo+baSM7MHIAieJw+4leVBb26Kwuv2BDXEceReARHHJr1xNwUckozYsiHNVOJD
 LxXDsOus/paLTEVCFQM66rNHKwWN2PgZ1Yk4F0Xo1Qq0cPxww3dXjwoiob1pYlE73HGL
 0m0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFnu5q5M27CWYErM5aZrK5zCdavEPBj0IvOD4HGsR8oKaphgNoOyUZIojlNo46gj1oVERrjhXk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/e1Y3CIvG9nxZXnDtOKEN9YIJYqL/VwRz1JTef/Yu6tljJ3zDd
 Wagsm8cKywEJDQU1zZVNUA3EbdpoDicimthfHmHnQpBIqseiuF/BSS2CPwL1HkuPrm/eTdtpun5
 ag8Dd
X-Gm-Gg: AZFdTZdOCRUpI4u1Xyfd7ugC238hbd1EOTD1eLQ98nYyWGo96lVxXVl3NJYJ1QhMTBT
 TRlFbGWS3G+ztR5MBf3Nvo5L9uAzXgCJ23OhjqT4ZIOuuOr5vDeHql9YUXfLw0XRefqp9UvQrsK
 hdFHiu2Wui4/8b8KYd7e4+BjQM+Qi9c250Cw6dd7ZdVfGng4K9wyCo8Pbf2vXBKg4JKkUaPGbJX
 UwR9v2i7ozEIohmm4LcG5VI4BhDLKt8g1jGLBNr7HqzdRJ8w537G1MFF0e6cUYjhUF8XnxAYGc4
 1SrQRk4wjpHw+uvgZ/RXLPFU3EjeXR5WdhqTdyquJHbr4cBR/dhzp1RFT+rHmD9ko44X4jkUuJW
 vrRKx6aiqWGPzuAnscNYusmNOGHgqIzOJ/tahaTHMQgykTf+6lt2uieyeyWkUjfPxGvG6YGQ22W
 vhOYm0Ba0BXBwSS+79WBLLegqiYLILxoyJ1h/EQdkfINNpN+FUQfqqRTZtuhzSvulp09fxIlOS4
 s04Wo5WbPuOzmhZ8i92M+PkszJxMoLeBKJTAM4jXqLl6G07/DYjCIevvo2XwehXVeCMPZJsvJQd
 6k9oPzGkRgGHVA4Jq2GDJWMN4w78gtWamnJP/ikjAf+zlbeRcwLuRLS1FfMRRtWZyIytyl5+Urg
 xa17Z/cA=
X-Received: by 2002:a05:600c:1989:b0:4bb:e751:e04d with SMTP id
 5b1f17b1804b1-4bc0ed1bf00mr117671885e9.13.1796915377658; 
 Thu, 10 Dec 2026 07:09:37 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4b7508sm56011665e9.8.2026.12.10.07.09.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 07:09:37 -0800 (PST)
Message-ID: <1f85b57e-6de8-4180-9c11-fd5ba2cb1dce@baylibre.com>
Date: Thu, 10 Dec 2026 16:09:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] android: read into cache-aligned buffers only
To: =?UTF-8?Q?Jo=C3=A3o_Peixoto?= <jpeixoto@osyx.tech>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Julien Masson <jmasson@baylibre.com>, u-boot@lists.u-boot-project.org,
 Igor Opaniuk <igor.opaniuk@gmail.com>
Cc: Tom Rini <trini@konsulko.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Jan Kehren <jan.kehren@emteria.com>,
 =?UTF-8?Q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
References: <20261210-android-dma-align-v1-0-368fafc930fc@gmail.com>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261210-android-dma-align-v1-0-368fafc930fc@gmail.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Probably your patches are good, but Assisted-by is not a tag accepted in 
U-Boot.
Running scripts/checkpatch.pl on your patches should have shown you a 
warning/error
about this Assisted-by tag.

Please read the contribution doc: 
https://docs.u-boot.org/en/v2025.07/develop/process.html

Also, please do better settings in your Claude: your commit message is 
really too verbose.
Some comments in the code were not needed too.

I will be happy to do your review after that.

Thanks
Guillaume




Le 10/12/2026 à 11:03, João Peixoto a écrit :
> Two places in the Android boot path let a block driver do DMA into a
> buffer from malloc(). Such a buffer shares a cache line with the chunk
> header that malloc() keeps in front of it. On a system whose cache
> invalidation discards dirty lines, the header is lost during the
> transfer and the heap is corrupted.
>
> Patch 1 fixes the case that crashed every boot of Android from an SD
> card on a SpacemiT K3 board (RISC-V, cbo.inval). Patch 2 fixes the same
> pattern in the AVB block I/O helpers. It was found by reading the code
> and was not seen to fail on its own.
>
> Testing:
> - SpacemiT K3 CoM260 with a vendor tree based on v2026.07, since
>    mainline has no K3 support yet: a store access fault in free() at
>    every boot without the patches, and Android boots from the SD card
>    with both, in the form they take in that tree.
> - sandbox on v2027.01-rc4, before and after the series:
>    test_ut_dm_init_bootstd, the bootflow_android unit tests and
>    test/py/tests/test_android give 28 passed and 2 skipped, the two AVB
>    tests that do not run on sandbox.
> - khadas-vim3_android_ab_defconfig builds.
>
> Note on next: commit 5b15e8ad1484 ("bootstd: android: load and verify
> init_boot") moved the header reads into scan_image_part(), which has a
> single malloc(), so patch 1 conflicts there. The fix is the same one
> line, and I can send a version based on next if you prefer.
>
> An alternative to patch 2 is to make avb_malloc_() return cache-aligned
> memory. I kept the existing bounce path because it also covers buffers
> that other callers pass in.
>
> ---
> João Peixoto (2):
>        bootstd: android: read boot headers into cache-aligned buffers
>        avb: bounce buffers that are not aligned to ARCH_DMA_MINALIGN
>
>   boot/bootmeth_android.c | 10 ++++++++--
>   include/avb_verify.h    |  7 ++++++-
>   2 files changed, 14 insertions(+), 3 deletions(-)
> ---
> base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842
> change-id: 20261210-android-dma-align-4c8b19f28335
>
> Best regards,


