Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB19606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 04:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=x7DHhupC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sy/+MY/z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9BE3360670;
	Thu, 17 Dec 2026 04:22:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hAQSmbXanIDF; Thu, 17 Dec 2026 04:22:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF81160709
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797481329;
	b=AuGTWpsTAannkVzQGN3Hr8JIDuD36jeYZ/SruG37u4DlXKUfPr4RIkSrRTzh3APDGEL8
	 OXl6LlCzrRvYJw2a/K9Dj/F8IpIzniTQHz3BjnWMNL5YpmeUsdXiZk9HE8sDXIeDkwvR9
	 TSWMngsAYABj0UodnKv8uCKN/UhNH1m8mQwFqENVsMlr9jwNUgTNDizao5PIUP0jy/Wjg
	 mcpqwG2Ju6mA8u8VutlHppm4cHyNzf6za0TLFAiu+nRtgeUIOJRCC0JvIkTTcwRJB2D52
	 rl5wwkTph1B8L1gaU92wG3JH6kCdRCmEIPOecywjE9eYJZaVRCjfU471SyyevQDb7ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797481329;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=g+nK9x9Ig3Uvk9r9GizURL028SyPd1a3cSjReJ4vZQQ=;
	b=m+dZkbGnuOYC77rN5I3OVIlLphgGVFTiRRyB2H80TZIiEP7LKit7V97wm7PrEsUdovDf
	 hbxBWQ5Dl8SLarcCctIeF0jcwsgYiMDr95660gq/VPDjDqJy3C77MhCY/pblM8RADA9hW
	 c8xG/LPdL0Da/LaC1604x2PamevqHsIg6Tfifv4HleLqfoRrmdI7FcYFC1oDfMSXmkq9F
	 DKMag2HwRyQIAT7rKAtJLTGS2tqlS4I4yhr1PIEnDmxj4Wk8Ni4UNt3IeD6zuVEPybCfc
	 +I1bGE8TEEFnJ3BHQHZyt+1htl1zOttydSzCWdseGbjMQAiyYZjovVTtZGs/qOwOaxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797481329;
	bh=g+nK9x9Ig3Uvk9r9GizURL028SyPd1a3cSjReJ4vZQQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x7DHhupCC9Mo8XICDClJ7Rfdcj4lLPYqkdFx19hMHZ0sum2Q4A7kG8C73ZGBqssCH
	 QtzA4W16VkBpN2VdrprvLc0Re7mIBbtnH+Fd9JD03g2vrje2Eze9fGFEo//zpOnYwd
	 xRqGcma6XaH4+93lXCO3A9obSCmhFi3/OsJc8AJ6JCszXSIwzF8OmudHmCUOrH/iz4
	 ZACkLwYhzweaBd0v4CmIzgfIcKNseIT5hjDEeB0EkGp45+thGnWLyeS+HY/OreT7Lp
	 8jOY2y7Yar72qqNiSR/0qTCKAQbkyLWVEb0o35BVA/LZyeot7rSIPL5eB4YKlkPjog
	 z8Q9IoQ8eb7/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF81160709;
	Thu, 17 Dec 2026 04:22:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 17BC91BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:22:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 146B881F0B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5BkhuUjlnDzS for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 04:22:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 008D081ECF
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::92e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::92e; helo=mail-ua1-x92e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=sy/+MY/z
Received: from mail-ua1-x92e.google.com (mail-ua1-x92e.google.com
 [IPv6:2607:f8b0:4864:20::92e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 008D081ECF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:22:04 +0000 (UTC)
Received: by mail-ua1-x92e.google.com with SMTP id
 a1e0cc1a2514c-996eeadfbeaso143653241.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 20:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797481323; x=1798086123;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g+nK9x9Ig3Uvk9r9GizURL028SyPd1a3cSjReJ4vZQQ=;
 b=sy/+MY/zGUcYJyb7P5rKsIHHdkLVlPS0h90ja+33YRgk66LLpiZLC8vHSHr8VomFea
 moPx/CBaianXP1lSYF8tTPnlmob8mheDDvyWtWOcYv0vMypaK97sf407ZnZ+u+rlbNsL
 xLeTFJg+EZoiXXjOQXIirYrnxQ4YHXob6JL+dAIVEuDslVmfIALCkzOqw0ncJF3NRg/F
 D4/VAAilyZgOBRhAXkGwIafM1FDQ68cJcqXba4JfpWd9lEEsjJrRsliStEW6zHTcpyIL
 Nq/L++5u0GkhAuj6JQXU8CyfOVM75Pn7Jp/vbXU6XSHh2vZNUy0ypPUdgYWlpt4St53H
 /85w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797481323; x=1798086123;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g+nK9x9Ig3Uvk9r9GizURL028SyPd1a3cSjReJ4vZQQ=;
 b=ydiSHAfm0zxAUqts1czNbLAXxzFYLALVlSqoN9mDPw8fFJOIzsFK2/p1EW6JFXfwxF
 eU9/mZV2z9L9/mXRkkC2mzY5Aflpnuhge8+T2nGfTBqyNVChRDjeTc1UVwLhdEbcPnh3
 v0jy/Ql4JKpjsYx0w74wzsIrmvQIOS5RQ/N8iRINmtZJgHoAFfpUyhvHrDNdlmwe66GT
 41p/fuWX8PDdkM96+ft20wDO6Jq8YbcOlsDkewPF956u55+Q0xtx6ZDWuNxAMEVKjGJF
 Qvmzr/oBKwoX+2JaNf5ZOiFIXxyXhvdfGqH/gkiWHPlW6de8CLUzua85ZrTXXxLTX1jh
 bJ5Q==
X-Gm-Message-State: AB4q+uFASbeuTJ/ydZn5+SUYb1Su54iKofhR5iSuSB4H1fnK+7AXFYsd
 lDDd7i5YiTL5X3/CpiSDGznrLMXG3QGWEQToe199RKfi20xECMRHuy6D/AcyenT6O+biRHtrKes
 4bYR6jebbsTG87vSWb/Ubt0ewTJb+/pyVY7hVAt4=
X-Gm-Gg: AZFdTZd6pyqmEAH1k9mwY9bflDrP6HXgMCpw1V5dJUbuNI24BHifSQre5xO9gKXN3yz
 vmCvDX/yCMvEcuc0cQJAFJMWb1HG6E4YQXEe6Nern9x0+cYFyaeizimNfmBYYa4H+9Cnw4qY5Qm
 7BVx8pY6rhTw8lf1I8W2jXNkRc+fhMr4SbzH7qcFRn4Ykyc86up1KGmCGAXDUEo5ZToIqsX7WCb
 OEtcSfnniIVRf8D+F/o8gF4+M04SijvOePNxObRPQZ/P7Qy0h00/Sn5fN/t7XdWWw5NX3bWKk8+
 FwKgnv8yyUTeJW/5R8wQRwPAbi+LMIaE26C403KprppnCMMPg+aFJOCiKRQe2y7b36snJduoSBe
 ZkBuPcJadk4UAs3kp2P3AZCT/EAKcQhKNeYma3PHm/epyDitWNA2CJmGC8JFxe4eF5VPXexz9N6
 c2aiib7QP+/O67jU5vDUFifEKaoLVDeMLTqh0AvAkSqvO5mQ7s9f7IqiwE21btbTiiENFw2yKzk
 ghPUQV01X7E9HIBtYXoGBRZJsK8i7etj4Lpheu0pmGlWaN10Fy1
X-Received: by 2002:a05:6102:f8d:b0:7db:2005:4c17 with SMTP id
 ada2fe7eead31-7dd6c352406mr217039137.31.1797481323319; Wed, 16 Dec 2026
 20:22:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208035249.264075-1-dolphine1209@gmail.com>
 <CAJDWMwSDO2NxSTMiDOHAmcn36dxqTcQS=odPmn5O53UDUetKOg@mail.gmail.com>
In-Reply-To: <CAJDWMwSDO2NxSTMiDOHAmcn36dxqTcQS=odPmn5O53UDUetKOg@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 21:21:52 -0700
X-Gm-Features: Aa3M54phQyCsUSlvThMzUelkASwmuW477Ly6ty77bkVtDTrv1lgCqyYWBGTJM40
Message-ID: <CADvTj4rjD35i7BRSz49bpViKdcx=r2BkoT5FEU7cJFjv7HWPDQ@mail.gmail.com>
Subject: Re: [PATCH] mtd: rawnand: fix Toshiba 43 nm SLC detection on GoFlex
 Home
To: Shi Liang <dolphine1209@gmail.com>
Cc: u-boot@lists.u-boot-project.org, dario.binacchi@amarulasolutions.com, 
 michael@amarulasolutions.com, trini@konsulko.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 9:16=E2=80=AFPM Shi Liang <dolphine1209@gmail.com> =
wrote:
>
> Hi Tom,
>
> Please consider my patch withdrawn/superseded.
>
> James Hilliard=E2=80=99s patch to match the full ID of the TC58NVG1S3H ad=
dresses the issue more generally: https://patchwork.ozlabs.org/project/uboo=
t/patch/20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-999b3cac40cc@gmail.c=
om/.
>
> I physically confirmed that my GoFlex Home has a TC58NVG1S3ETA00 NAND chi=
p, with ID 98 da 90 15 76 14 03 00, and tested James=E2=80=99s patch on the=
 board. The unpatched build failed to load the NAND environment and read da=
ta; with James=E2=80=99s patch, both worked. I=E2=80=99ve posted the test r=
esults as a Tested-by on his patch.
>
> Since his change fixes my board, my patch is no longer needed for that fi=
x.

Is your patch potentially needed for getting correct timing settings?

>
> Thanks,
> Shi
>
> On Mon, Dec 7, 2026 at 10:52=E2=80=AFPM Shi Liang <dolphine1209@gmail.com=
> wrote:
>>
>> The Toshiba NAND on the Seagate GoFlex Home returns the ID
>> 98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first
>> five bytes and bypasses Toshiba's extended-ID decoder, which
>> previously selected a 64-byte OOB and a 1-bit ECC requirement per
>> 512 bytes. The five-byte match instead selects a 128-byte OOB and
>> an 8-bit ECC requirement per 512 bytes.
>>
>> Add an eight-byte entry before the TC58NVG1S3H entry to restore
>> the correct geometry and ECC requirement for the GoFlex Home chip.
>>
>> Fixes: 1dee9a4539b7 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
>> Signed-off-by: Shi Liang <dolphine1209@gmail.com>
>> ---
>>  drivers/mtd/nand/raw/nand_ids.c | 4 ++++
>>  1 file changed, 4 insertions(+)
>>
>> diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nand=
_ids.c
>> index 966972beca2..62ab77c0fdc 100644
>> --- a/drivers/mtd/nand/raw/nand_ids.c
>> +++ b/drivers/mtd/nand/raw/nand_ids.c
>> @@ -32,6 +32,10 @@ struct nand_flash_dev nand_flash_ids[] =3D {
>>                 { .id =3D {0x98, 0xd1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x0=
0} },
>>                   SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_=
512),
>>                   2 },
>> +       {"Toshiba 43nm SLC 2G 3.3V 8-bit",
>> +               { .id =3D {0x98, 0xda, 0x90, 0x15, 0x76, 0x14, 0x03, 0x0=
0} },
>> +                 SZ_2K, SZ_256, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_=
512),
>> +                 2 },
>>         {"TC58NVG1S3H 2G 3.3V 8-bit",
>>                 { .id =3D {0x98, 0xda, 0x90, 0x15, 0x76} },
>>                   SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, SZ=
_512),
>> --
>> 2.53.0
>>
