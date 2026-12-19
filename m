Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A6F606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KCCBUX6T;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=g9qsdk+D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E574960674;
	Sat, 19 Dec 2026 14:57:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Wl_nknzzUMU; Sat, 19 Dec 2026 14:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20E7A60662
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797692236;
	b=R+rlm5N35oNuQCGliqEl2HkUVY7azJht2/EW5blk70tCyPYFS2A6xnE2UWcphiaDMhXt
	 n0sNEj4uC+me4eiymO+2tGVp9PBCH7rs172I/gDROKhq5Um6idcvMoC81vN1igVptIM2j
	 GWkVnqVK0JT89s4xcc8t7meqQnVOvmPXYbccRMyvyQjoIB4l4gBccQrYbRRseXYEeZJ24
	 yGgupCiMlUnAM0QZ/gJuf7qJNg9mHlZlFlw/yo0RlMQYV9XkBlANRWnQ1//VkK4YXm1DE
	 JNoEQ0k8LQzaYazr9yFFJA+tgAfsXzCWKdJsT1MXldihAW4jo+7jxvkc7Fb206JpbIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692236;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ur9lbLRxrVN+pJgu6h88dUIbhhtCeghJAxXJoyRywXk=;
	b=X52/gRxXpNr0RWZuoeq7jn3RmExTde/iJ0d45upECU7TWXjvGB1VSDotbqmiwjIVcSkc
	 sm1mx3xYSxFfLRn8bxjHhOIfCUOfBinoWXckNDbv5qGWIhxEvExx/HwSgmzUbUcvfO4Wr
	 XlSbqVjvOEfQmzdR6jX/YNBanLrVmaQhhb8yuAiFyRNuQrQPpo52kcgmkzMzFh5wFhq/6
	 nxZDt3PYUiDuX3SHSp9OSUqMS/UqOMyxELrHWhnFbSF22iGSomFrOo0HoZSSU1Ai01D3h
	 vlbeMSg4YUqwGY7WqTe2d1oUJwcXe6msg6DnFmaobH+MM/IedQAZTazicP2Kad1hwhA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797692236;
	bh=ur9lbLRxrVN+pJgu6h88dUIbhhtCeghJAxXJoyRywXk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KCCBUX6T3uupuKdU2oO2mZZKdIxfpljpPhKyeLrE7IOy+2wHyIAlYKz92IbZDHf9X
	 32JF42bk2xeSwFZko9SUuLmWi4T715IrNRhC/GrIhkcLDQMC9T79GMIB07A4C8RR67
	 H49eDHUI9XqJrV2LtbpPE4nQhQ7Dwfme3njfFnx3VbDl47KCSWReSklcZSsMIwrlaC
	 gdMREdJ5MiksH5LWJxZaCpX8IXLGet2iUUZmN/bP4RIQG6vs9D5mCXz/9Tog4BZJvm
	 vG9+iEed7PYqG65XphbgUqjjRSTAq7uXoHejEhTPbuIuF+Lh/1A7L76jOh3kwR1gQi
	 lHyDtO2HDPFWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20E7A60662;
	Sat, 19 Dec 2026 14:57:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CA5D7E4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:46:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B0C108222D
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:46:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dEZVntUYshSM for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:46:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 958388222E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=claudiu.beznea@tuxon.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256
 header.s=google header.b=g9qsdk+D
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 958388222E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:46:11 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1849137f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tuxon.dev; s=google; t=1797691569; x=1798296369;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ur9lbLRxrVN+pJgu6h88dUIbhhtCeghJAxXJoyRywXk=;
 b=g9qsdk+DZYE5CyGq2LifROnpS4607Tu5qscfm80ZSFfBUdAxVjjVsRLHR3RO1UDtkI
 yohX/U4hv25WE+JZQCJl3LXtZogfkEK8FH1XDJjdOaz7eKpbd6PezhcmiFlN/L8o8a1A
 ejNW/45sc3eGIMyCWX8+qYWrvN985tXct3n9VfM7hpBnjjNNmsD8MY7UME7ZfS6UmOQd
 Alq9XsTZ4QvM8/wypOSVU9XnmuEa1jA8tsX8gh9Z9kTxxV/hR8s5QICGbWSuoMtG8KvL
 Y7xOaXm1xl0MFo1NG+pzaco7D5CdfdZCnszALnrnzqccy9CssDNv9QxMGeawRv3iEm3s
 i2yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691569; x=1798296369;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ur9lbLRxrVN+pJgu6h88dUIbhhtCeghJAxXJoyRywXk=;
 b=HVxICvYp38n3Tlz5DDJYjkVKiakGceJOGkoQY0UZ5qt4DXnJCDq7MVXuR9JK+1Um5z
 9UPyat71cdA/XXyKjdAlUYOI1lSuD5MYFlECnGTBbm0REFOxTJVkHF/ds4pWMaI5/aU3
 LRN+zlKhPOwLhfZVuZjryfSEGqNuZ+LsH1sstahxV1a6w7fi/Uns/RU26yvksICKl6ki
 4uV080sjJYGLyW9HISrahpeC7iTQrsfzDf9qKBK1AgUzbvpTTjykaBQUHPO/zgLpbmaS
 flO4lQrAn5rvzjynNHM1ioZxOyGaifymeQzoAQGwX4bzvb62z+wXMYoOsRNmgYst1mkB
 ieDA==
X-Forwarded-Encrypted: i=1;
 AL+hErFRI0TBh81ZAYDu3fysOtVFZU3CB9q+sDAOmwXEku/AT8gJ6SIjHMqklLV7AdEtBKsY5TMHW8Q=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGwkeo3LQR+hx7FQzBU6Ge4ibvcsORmsf/xCYgYi/IarZC3mj3x
 CP03Y25xCVPkUFQpOGzBc+TWDXxjcw1l6W7SjNsx72h2a4gpPdH/PXL5z34pKY7mTLo=
X-Gm-Gg: AZFdTZct6Jff7AySAQ2/zoMz4decqw3h7FCMG1mGsAdcMP0cbuNTt4E7Yx3l05GTU+W
 1IkT5vTyihEVGV3D/H5cXC0LXVAdvFRoR08k+Y8I7fcdw0l1sI3pNiLTeJJwjzxlK8tZUiGSjJX
 dM59pRGHdhkEkcZTZgwPx95ug3kdZ9xYiaAXgSA5iOooQ/QOtgvD4CLmsyn8MZ7IbofuppAHbMw
 XD+s7cLVywFpCYQk3SmUIjbPeysZ+cyrb+QxySyXfYceRiYapjJjQvrE7i3mWd8sVznSC4rNe9+
 rwIMXORVoEA4LqWTvpvMn/bo9hRB2R6OsvK0hm6EuGz3ndO3X7xpGgQpTru2pnPvrkkD432e6Hv
 g4Nv/2GntDFBGfoMjahv8XNGhQ4zaD2IX+uJ6N62NGHuYvd//hT2lSAdTQbGd4FGr6HeYEOAKdw
 v+rVYtq1TKofYXSVzJHxauNUbF/Gr8b4HanyFWyGPye//lyFVp29EO+lC6nFvUhSgxpldt6YApS
 tAeXzzUMUs5QRK8+OStxmfk5xmOXlLp92sjxIgT9VcOVbYsUyjtdj3K1CR08oZaV2zC5Ad910Lq
 063oh6fpqCSuRYU8ZPf36RvcKZwxLaOpuNYqIeZcNf+P2FdiSKpn4vwLOfp2+LBX+dIkF77e1wv
 Zf1A=
X-Received: by 2002:a05:6000:2601:b0:4e8:f317:f845 with SMTP id
 ffacd0b85a97d-4eee17f5840mr3274281f8f.23.1797691569261; 
 Sat, 19 Dec 2026 06:46:09 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e03e7sm4220832f8f.33.2026.12.19.06.46.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 06:46:08 -0800 (PST)
Message-ID: <59c63b89-259c-4bfe-94c3-7192b45a0975@tuxon.dev>
Date: Sat, 19 Dec 2026 16:46:06 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/15] mmc: atmel-sdhci: include arch specific clk.h
 only for AT91
To: Eugen Hristev <ehristev@kernel.org>, Robert Marko <robert.marko@sartura.hr>
Cc: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 peng.fan@nxp.com, jh80.chung@samsung.com, tanmay.kathpalia@altera.com,
 jerome.forissier@arm.com, marek.vasut+usb@mailbox.org,
 u-boot@lists.u-boot-project.org, luka.perkov@sartura.hr
References: <20261211133730.975206-1-robert.marko@sartura.hr>
 <20261211133730.975206-8-robert.marko@sartura.hr>
 <2d1fac84-e07c-4656-8e3d-0a4542ceca3c@kernel.org>
 <CA+HBbNHH5tz3BNqc=oP6EkqHjzaTDM9+x3e1tV0OyBHL2f6yKw@mail.gmail.com>
 <CA+HBbNGxuU4_mvxJ1ipk9NqsOPyu_53x_v2XDC2SNNL_SU8onQ@mail.gmail.com>
 <b8fd850f-337e-4eff-a2d8-ed60bfef139c@kernel.org>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <b8fd850f-337e-4eff-a2d8-ed60bfef139c@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:57:14 +0000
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



On 12/17/26 11:32, Eugen Hristev wrote:
> On 12/15/26 13:12, Robert Marko wrote:
>> On Tue, Dec 15, 2026 at 11:43 AM Robert Marko<robert.marko@sartura.hr> wrote:
>>> On Mon, Dec 14, 2026 at 1:04 PM Eugen Hristev<ehristev@kernel.org> wrote:
>>>> On 12/11/26 15:36, Robert Marko wrote:
>>>>> Microchip LAN969x will not include any arch specific clk.h, so in order to
>>>>> support it only include <asm/arch/clk.h> when AT91 is selected.
>>>>>
>>>>> Signed-off-by: Robert Marko<robert.marko@sartura.hr>
>>>>> ---
>>>>>
>>>>> Changes in v2:
>>>>> - Patch unchanged.
>>>>>
>>>>>   drivers/mmc/atmel_sdhci.c | 2 ++
>>>>>   1 file changed, 2 insertions(+)
>>>>>
>>>>> diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
>>>>> index f3a030ffde5..2b6d64d1425 100644
>>>>> --- a/drivers/mmc/atmel_sdhci.c
>>>>> +++ b/drivers/mmc/atmel_sdhci.c
>>>>> @@ -8,7 +8,9 @@
>>>>>   #include <dm.h>
>>>>>   #include <malloc.h>
>>>>>   #include <sdhci.h>
>>>>> +#if IS_ENABLED(CONFIG_ARCH_AT91)
>>>> This is weird.
>>>> It is not recommended to include conditionally. The header should
>>>> include conditional stuff inside , if AT91 or otherwise.
>>>> if it's a dedicated at91 header it should maybe be under some a generic
>>>> header, or it is a generic header , in which case it must not be
>>>> included conditionally.
>>> It is an AT91-dedicated header that is currently shipped under the
>>> mach-at91 itself.
>>> If you look at it, it's not meant to be shipped as a generic header as
>>> it exports parts of
>>> mach clock symbols, or helpers that are used for non DM support for AT91.
>>>
>>> So, I am open for ideas that would allow compiling on non AT91 machs.
>> I guess we could ship an empty clk.h in mach-microchipsw but that
>> seems like a bit of a waste.
> That is one way yes.
> 
> Another way would be to get rid of the clk.h from this driver. clk.h
> inside mach apparently is a hardware/platform specific implementation
> that needs to be removed anyway.

That would be perfect in case it is not needed. But maybe there are boards w/o 
CONFIG_DM_MMC?

> The SDHCI driver should not need any
> platform specific, all mach specific should be derived from DT and
> specific clocks should adhere to clk framework (and/or including CCF -
> common clock framework).
> 
> I added Claudiu, maybe he has another opinion on this.

To me it looks that the header is needed for at91_get_periph_generated_clk() 
called under CONFIG_DM_MMC. If so, I would just do something like:

+#ifndef CONFIG_DM_MMC
#include <asm/arch/clk.h>
+#endif

Thank you,
Claudiu
