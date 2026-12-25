Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3E4606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 15:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q7nszzb8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQv8Nl/P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CF51402DE;
	Sat, 26 Dec 2026 15:23:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EXu7ku48-IrQ; Sat, 26 Dec 2026 15:23:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BFC97406BF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298590;
	b=i9d3x9Ri323pDOCrKuBr+0hPvPrKGmdQeL+Bb4dWiH+MLLRaE0yfIfZUfAi7IhBJVsfM
	 L0JxuCI/8Yd9RaUNbwThvrl9N4jVYH1LnBkIDoYGAKHol5ModppHNavmJP4P90/geMeA9
	 ZQpXTfbMmLbZROva0G6R44tNPi4/8QZ4SOvclpvZECC6K1yD/dA33zYUC9xtHVJkHF/ft
	 /Bou/zDo6vCvvchbUWZdOmO5CcrTusRxXZtNkj99gvyzSYPKvfg5Z+uStkg9XnTy+bDtv
	 28Wafjz7CC0El3ke9DCRHpNTBnuINBsOizFR/3cidr+9+WDw6S9WtQY5GVetrKMoeng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298590;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=heOAk6tyZRZRQdbJl5dSpk9UHury0Yaz4PKrBDQvhb0=;
	b=EnLdPiN8GV+acKk/4MebK9h0KK6wUS+haSlzkj3Pfh1kTMYSxTVdHjlzPcIToVQF2Q2G
	 k5u7WGmMzDdAyO90hVZ7x1lmL+lBFqBq2EH5td++hSu+ptmDjpBHpL5wcgdX6c983p/Ek
	 v2VErA9bNzPxBNslJ23M/HJBh5a/8lqujmjw6kOYJLRvmQOEOnf4TbOwJCPoLpZCcZXSR
	 kcQWOFuDudx8tYnsgpF9I3frgWKWNEUuDz5J5Nk3wVG7+bMevwMdS7Vy0BgiGnZC7wLua
	 IQ+5iYRfQkRO0whN8nHOZhAxLTnDYXroMYwD6tIttk+FFILNof/x1HPnZX1gb3oQ9sQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798298590;
	bh=heOAk6tyZRZRQdbJl5dSpk9UHury0Yaz4PKrBDQvhb0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q7nszzb8uwnr/MQDvhV0GAXvoAso0pKmJny2vFNqHlrC2348wblm74MEYJQ9Fh5Dn
	 uwYmw/jIOG0tcTh9HdY6sfQrL1KVzROBNwB20Gpdkrv9kYx3QbWtGkumNgXB/TDN6P
	 0LMcJR4/M8EH4th6r9LgaquED51DH1T2rZXr51YziLTGJH91VnaSDiubeekaY0X51J
	 f+ipLiB8TrDdCBaCouNZNMlnWKrn96+Mc3DRDh8xbG8rp8oZbAr1L1BWkGGX4FBi2h
	 +/FK1m5tBf2RHSBybNLh2uZB1IAaUFul6lm6GSvPI3VSAeMvQTYFDe7ANHYw2pokBJ
	 DPBCEw8b8czkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BFC97406BF;
	Sat, 26 Dec 2026 15:23:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 48C843A4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 21:08:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 44F2A6062C
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 21:08:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tfK9ecLmgTUq for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 21:08:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF356605EE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b129; helo=mail-yx1-xb129.google.com;
 envelope-from=guptarud@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=KQv8Nl/P
Received: from mail-yx1-xb129.google.com (mail-yx1-xb129.google.com
 [IPv6:2607:f8b0:4864:20::b129])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AF356605EE
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 21:08:49 +0000 (UTC)
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-681ed1a6cf0so3421182d50.0
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 13:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798232928; x=1798837728;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=heOAk6tyZRZRQdbJl5dSpk9UHury0Yaz4PKrBDQvhb0=;
 b=KQv8Nl/PtvMaJsZVZdesY67gKsnlWHP5kDOUw4fKf4YUtypiPBwgcKX9et6pLHDOYj
 wTZapGCk3DVZB1q+5uMQEbQ7S2/eHeAtm+W/Yd+zbHfv+zOcAlATqywRLdyeG7KoAwQ4
 gC5mSc9EmpSVemVn9LbU3oyD4MDMrfXKPiojS26YffHVBYZLLf623yOLkV2EIfZ4Yvp2
 z8C0NQOMJkDz7SQFxci4PoPPVdx8AUFE/V2WVSCOTTBGMcMeqNscEte3/gC3/n1q3uzB
 m2hF0WK3+4tNp9hjxi9vkpDqFkNdoddHOubN9b+inGUvhB9yl3UXEhsTTQ5H3OBWeg14
 RAnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798232928; x=1798837728;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=heOAk6tyZRZRQdbJl5dSpk9UHury0Yaz4PKrBDQvhb0=;
 b=V5LyECDcY/qb9LkzNi6LE1ru/8oktxVyg4aHRghHwE49+alxJ4IOFzMmLB8Ib7mMGk
 AQmfo7ir1lQ2cBtjQNrNkmHHeeXFq+ynhw2681jv8uDCHuNiQYBS6nbVrd3wrwUPDM2Q
 Ivzhb6GUdVwC1sYhEDka/jHYd0Kkm/vkXW/YLnhEtzOch0iVAy2Y9UwcYlLa8bWrnryl
 eUyjT8wWFtGTR48wuijRc1aoKqguPaJMiTCMvUjcD9KFvki+nUqrl6OL4LESC2VyepNw
 kl+JPSnGLiQqihqvo+X4cMih0yW0O9zytd3ByXsyx0sI+q04nRRrI4oW++ZH9LCX0FQv
 eBkw==
X-Gm-Message-State: AB4q+uHjrRM6Vf1O8yTIaxBTy3W+7EfsDmlj42qMMLtPOxpWE7WbAaXp
 clUudb7z/Ble7TQT2a9mVID6D08JvaKj3kdZpQ30tX3q8c/dc2XhGuiv
X-Gm-Gg: AZFdTZceK5lym3Dl9svieqdj35MOG/Vo5apJNu92jYjwen8FUt6MRFxDplVyYqqfUbl
 otRcL/uMwZRGCu0BfIUP4HI/iNFlY17F3FIU7CtcNNYi9tkNNbzHnucpOEU3RmRmoQJTsbqXvHp
 GeL6sYSzwHHk0lBXlLuuPou8znFIafRLnwg5n/m/L4fuUeVPJC2b7idyCHogHeHmW92gRsN7cq+
 kwPVY1c4yEMNFkGFXyqqFsWUsU3KAoWRMYd/a6MrD8mA9ri67p5e2u0A3Ec0KZSVOaE2FjH56ls
 MYwFkUeJh0705kiaa6oxnQfigY7P7Wnw1YdnKhThUkAYdXn1LzgCbY3pSVa2W2inDvWbKvCO0LD
 HAqeBIGTz8BKyF47D4/fem7jWWQbDWMeB3gvNfUohOiWxlf0s78JIy6eMFEEFBHPsmpiI5UnzDP
 yqYxdXx6fSIB9hkgn7H0VztHKq9kDWAQOqlRgiBppyvbt9c2zuefj6rqprxN/d0/SNF/ZQX9PaR
 CDgaoAXwP3xCfaTdwv71jwpiEHtc8IXr+oFlLQmOiAzP1I27ERferGnM/waPp2/MqVLXf8Ktfrc
 dG/3JB2CaXUbhYcuB11KPyFNkAv4jw8WgopD+aK5l3SxyOLR9uduxg6L5IwkyqCsfPl5Au3/cEI
 5BX5EHpHANYhKoSC8i6WIgPN8N8xnEA==
X-Received: by 2002:a05:690e:4187:b0:681:f9b0:30b5 with SMTP id
 956f58d0204a3-6820ebe6412mr2609648d50.138.1798232928058; 
 Fri, 25 Dec 2026 13:08:48 -0800 (PST)
Received: from [192.168.68.59] (104-12-136-65.lightspeed.irvnca.sbcglobal.net.
 [104.12.136.65]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681de0b55aasm8735954d50.1.2026.12.25.13.08.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 13:08:47 -0800 (PST)
Message-ID: <18d6a157-980b-4ef7-a461-7a2faa28b263@gmail.com>
Date: Fri, 25 Dec 2026 13:08:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/9] pinephone-pro-rk3399: enable display and USB gadget
To: phodina <petr.hodina@protonmail.com>
Cc: u-boot@lists.u-boot-project.org, Peter Robinson <pbrobinson@gmail.com>,
 David Heidelberg <david@ixit.cz>, Ondrej Jirman <megi@xff.cz>,
 Tom Rini <trini@konsulko.com>, Philipp Tomsich <philipp.tomsich@vrull.eu>,
 Kever Yang <kever.yang@rock-chips.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@denx.de>, Anatolij Gustschin
 <ag.dev.uboot@gmail.com>, Quentin Schulz <quentin.schulz@cherry.de>
References: <20261011-b4-pinephone-pro-defconfig-v2-0-6b7be35fbee7@protonmail.com>
 <0c47e0eb-528c-4874-a4c1-79bb6c6f11dd@gmail.com>
 <P4yIQ7ai4uhJm4x6aFhfs8wC69VssPTl_8fPDU8HEin-cPwi2HQqn_KjZVJgomE7io6lU1NC-LnGzrq3DbdzrQM11Iku35fFTu99HfhfMMg=@protonmail.com>
Content-Language: en-US
From: Rudraksha Gupta <guptarud@gmail.com>
In-Reply-To: <P4yIQ7ai4uhJm4x6aFhfs8wC69VssPTl_8fPDU8HEin-cPwi2HQqn_KjZVJgomE7io6lU1NC-LnGzrq3DbdzrQM11Iku35fFTu99HfhfMMg=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 26 Dec 2026 15:23:06 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>> Enable the MIPI-DSI panel and the USB gadget stack on the Pinephone
>>> Pro. Additionaly enable the buttons, DFU, mass storage and watchdog
>>> bits needed to drive it without a serial console. The volume keys depend on the
>>> separate "button: adc: implement get_code()" patch series. See:
>>>
>>> https://lore.kernel.org/all/20261010-b4-button-adc-get-code-v1-1-843d04f5dfd5@protonmail.com/T/#t
>>>
>>> The DSI/VOP display and the USB peripheral DTS are based on Ondrej
>>> Jirman's tree. Tested on a Pinephone Pro.
>>>
>>> See https://download.ixit.cz/ppro.jpeg
>>>
>>> For convenience the DFU targets the spinor so the initial sequence to
>>> flash the firmware needs to be done just once.
>>>
>>> '''
>>> rkdeveloptool db rk3399_loader_spinor_v1.15.114.bin
>>> rkdeveloptool wl 0 u-boot-rockchip-spi.bin
>>> rkdeveloptool rd
>>> '''
>> Hi Petr,
>>
>>
>> Sorry, I only just saw your series after I sent mine [1].  Will you
>> continue this series?
>>
>> [1] https://lore.kernel.org/u-boot/20261211-ppp-v1-0-5752d3cc0ed1@gmail.com/
>>
>>
>> Thanks,
>>
>> Rudraksha
>>
> Hi Rudraksha,
>
> Yes, I'm continuing the series. v2 [1] got review from Quentin and I'm
> reworking it into v3 now.
>
> The DSI/clk patches and the defconfig split are done and I plan to send v3
> by the end of the year.
>
> The USB peripheral DTS has to go through the Linux kernel first so that goes
> out separately also by the end of the year.
>
> Our DSI/clk/VOP patches overlap so it'd be best to have one set of them.
> Could you look at v3 when it's out and rebase on top or tell me what
> differs?
>
> I had also planned to add the button debounce, because navigation is flaky
> without it, and the MaskROM image, because I'd like to call it from the
> phonemenu later (once the expo series gets merged [2]). Since you already
> have both could you send them as a separate series?

Oh that's great news then! Would it be fine for you to take it over 
completely?

I think that would be the easiest thing for me. You can take my patches or
reimplement it, up to you.

Feel free to CC me in v3 and I can give my tested by.


Thanks!

Rudraksha

>
> I can test it on the phone and ack it.
>
> Petr
>
> [1] https://lore.kernel.org/u-boot/20261011-b4-pinephone-pro-defconfig-v2-0-6b7be35fbee7@protonmail.com/
> [2] https://lore.kernel.org/u-boot/20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com/
