Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FD6606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 14:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cfKhBXWi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPvoexTZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EBEB6065D;
	Fri, 25 Dec 2026 14:30:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fBuT2t009kHh; Fri, 25 Dec 2026 14:30:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5A7A3605D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209046;
	b=L2+buclIpj7CEY/+KZaZwLnWDQZl75RxBVjqnFMWLIIA86bRPQkEdLWOJLI0XsHei7/R
	 jOG86Mulz7z3lkysgJVlDfi17AFfrPZz9Gr1ZZ5TzK5ROWFGoT4CvFlRDTRziYVjwg1v6
	 qfm+l0cjiLU1yMnJltyZQTdCYTtjqzmTjgxEc0MX+yjwaHcNYK+sZc/RfYVpoBVBCnpJk
	 9cS8wgAXs8vw+ygym2Hfia4PCJuZyBzenWDALXFtqEnqyZcZybQbtKK7Oktty2lsUG0xl
	 gKriqXrOn5P+7/ZSya9L3YL5h5dPT+BexIy0u1OKA3K+utcd2ZoZSon/ehPxgbbs5hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209046;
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
	bh=NeXfbYJCdAzuygegEtbeRoeXCH+IH5ETS9ItZNDDg0E=;
	b=giR/zTHEkNoEqeMm29Xihlyd1vaXdlunDNB2JN1MRCankjDdF9sw1aWoikMqY5h8LWqo
	 gv+zIz0VUVVoaUGbhX5GF8LRs4BBKzKdBpWgC7EOzN7anIml/qvLzN//QGBv3f3qJIzNJ
	 VpqkpuPSiufOHMHrQPpaM9zj29HinxcitslV2A/EXmNMqIwcu5zbqd+7/WxLRSwXKglgM
	 UX4e5semzRAF8unhcB1938thqOgsYKa2uavV95qtnSbhZxVv3sJYzjhzOkAWVtkwjIGF+
	 aP/+/z051fkBdlpzoYuBF1HuMMTs2SjC/NVkLj46jCTq1WFNH3SGUoajdU+bg+NY6Cw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798209046;
	bh=NeXfbYJCdAzuygegEtbeRoeXCH+IH5ETS9ItZNDDg0E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cfKhBXWiNqO5bArFqvOWrVHWmn3oNA9lIRffxEoEtaFf5oFf8X0su4Qncrzn4dYO8
	 lM/opTJx3xk1VlLH4c1v57ideUmRb4M13ERnXxSqvydmCCS+ZZKi/EUbXk/K11NAdT
	 Aiz51U03RV0kVX7qz4OBkq9rRGdHq7MfhsuiN4OyZCgnQs/+e+8+Ep7BhJ4HHbmmlW
	 aUnwQpZEVn9zr6J52DrplAoRGF1FHIqf6npD0SPCkbOsnn7XftJOCbJBoaXDCnDhdK
	 Wtsj7m9MHEi3G97422HdpM+dUC4thmk4CpKIAWi1vptnfUq29BbqZOVenBVvzxUXVo
	 zwLIBrum1J9SQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A7A3605D6;
	Fri, 25 Dec 2026 14:30:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BAA1D2F5
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 06:09:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B7A8A40AA6
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 06:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vT-b_5unqXGb for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 06:09:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B2C9040743
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b132; helo=mail-yx1-xb132.google.com;
 envelope-from=guptarud@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IPvoexTZ
Received: from mail-yx1-xb132.google.com (mail-yx1-xb132.google.com
 [IPv6:2607:f8b0:4864:20::b132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B2C9040743
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 06:09:43 +0000 (UTC)
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-681d7999c8aso2554106d50.2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 22:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798178982; x=1798783782;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NeXfbYJCdAzuygegEtbeRoeXCH+IH5ETS9ItZNDDg0E=;
 b=IPvoexTZYCODi84+MFfy+IMhCvxhaGW44jGDs1Wb++08rDAltpNLvHOiAlNd3Ugg5m
 quW1FRS16J9Yt6v0UvjR3igVfu1QRP6+bm9kMtna74oBsK9ZxqxOeV2QRaW+bG/F3spn
 RhNJjX2pCc7yB/CjQ3O+zqMAYIKMzxoIkcXKZlQITLWF4Sj8os1gU6+Tw65vl61BOK5Y
 WzS0XbY+1fj85n4idMqGDU7rIYmSreo694esC6apxThXCyIBpbVY20EH7PR8Wlpcu0ck
 R3nfYhAcfKkY0ApCTiqbHAZSq/M2udjRbMX5PnITKIGVipOjscZNok6AkyBVmFuASJ8o
 RYrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798178982; x=1798783782;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NeXfbYJCdAzuygegEtbeRoeXCH+IH5ETS9ItZNDDg0E=;
 b=gahIBGzw2zpznS/7vFngayxkhBbotAZREP+V+/UN94DYgFLZIO6MwUPWejdfOMoMr+
 hcs/S4Q2aJocmyQJoyXwju3mUnSEymRsFlovBPzUBMM4I+3CgYvDmeUodxq2151o/UjQ
 LSIk8T3ZCdOv3SAXiliPOn9BzxS1OkGOJOcY41D4sAIR9g5UIFBLJ1PHvPZu9z0Vtecw
 hxKJFXvCznTF4M2ejhhDge4ileA3/QFnrdWxIOq/9rw1ouAfj0sKw60u/kg6Qr7fV2MV
 Q08mGD9Hr4znbRQ05LpD1r1LQc5ClXqhOYpI4YucbYK830lSzf3CJWrBwzyZhujWbs5m
 wzIw==
X-Forwarded-Encrypted: i=1;
 AL+hErG5sIThYhrmJdDezLiMUkkQRdkkfsO7yz9GibIQuQsTXJwPga+5bbmCZyYHLX4e7ycrozojn+c=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uERPvBzax/xnIaKpd7kP9ciTJz44vl1xAx5zO8oleN62c/7k+2l
 Cq0YGq/GG5qeobL+z68Dyop/pKwO6zBvC81nMyhsqxjpl623WiO0cl4l
X-Gm-Gg: AZFdTZdo1lIb2aVRKZZ0WanoGUTQxJyNM5RAejqjjSmg0xZI4gXULVJFQUe1tJqBHLb
 eWn4mJSUCO6RsQAocFhp4jpdRUsm4SZbDr+v43laNP2HyVg+knTkhehL26HGE/NuUf6ERVUfLZI
 Ap2qVW8Vo4Xf7FhI8kM7d/ctEPyUny0YC5vX4+P1YNmFfHfbQzY6Dt8xVuwC3g3NIjkG5+9IA/Q
 ojBlXBSUU3a5imZabLkRb4kOMMbmjWvstk3maobnTqUNXvkViEgEHybmf+s6JMD6vdirg3tcqTJ
 mCShMLu53+LgExq8R/qIrzJa6LGk6XaSgnyWpdU9AExAk1RHnxkWrcGZ39m0wf9UytXjCBk9MEs
 ulQCNH3x3jA21h6+eF34hqWqh3o0FOB4iTJEJS1v0IJqMQmfe7dvmNkW+SHCDy6Dd9eBfrowxKo
 VFjFumFWdFPZzOl8VgqNAKtrUQfBgi3OPJpyOJjOQFgYIDI4Orz2Kxo/tQpvfZhulVBmwIT/2Jt
 EmNH7MZJp9SHbGYJeKEgFBhS6FWEqraYAlOzfXOBnVrmYQlA4ke7P1R0LgWnsDbV5JXWMrGHa7M
 qDmCqb+i/TbmKAP/m9pxn/s3QuZ3bvGUOFcvWcV7DTbZa1/7KVVlklXn+dK8PeiSu+XMBUUtff2
 gQRP+9tLdP04S7dAWQDj+BUUn0u5J
X-Received: by 2002:a05:690e:4187:b0:681:f9b0:30b5 with SMTP id
 956f58d0204a3-6820ebe6412mr2288047d50.138.1798178982316; 
 Thu, 24 Dec 2026 22:09:42 -0800 (PST)
Received: from [192.168.68.59] (104-12-136-65.lightspeed.irvnca.sbcglobal.net.
 [104.12.136.65]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681ee1bb648sm7129161d50.12.2026.12.24.22.09.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 22:09:42 -0800 (PST)
Message-ID: <0c47e0eb-528c-4874-a4c1-79bb6c6f11dd@gmail.com>
Date: Thu, 24 Dec 2026 22:09:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/9] pinephone-pro-rk3399: enable display and USB gadget
To: Petr Hodina <petr.hodina@protonmail.com>, u-boot@lists.u-boot-project.org
Cc: Peter Robinson <pbrobinson@gmail.com>, David Heidelberg <david@ixit.cz>,
 Ondrej Jirman <megi@xff.cz>, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>, Philipp Tomsich <philipp.tomsich@vrull.eu>,
 Kever Yang <kever.yang@rock-chips.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@denx.de>, Anatolij Gustschin <ag.dev.uboot@gmail.com>
References: <20261011-b4-pinephone-pro-defconfig-v2-0-6b7be35fbee7@protonmail.com>
Content-Language: en-US
From: Rudraksha Gupta <guptarud@gmail.com>
In-Reply-To: <20261011-b4-pinephone-pro-defconfig-v2-0-6b7be35fbee7@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 14:30:44 +0000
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/11/26 12:35, Petr Hodina wrote:
> Enable the MIPI-DSI panel and the USB gadget stack on the Pinephone
> Pro. Additionaly enable the buttons, DFU, mass storage and watchdog
> bits needed to drive it without a serial console. The volume keys depend on the
> separate "button: adc: implement get_code()" patch series. See:
>
> https://lore.kernel.org/all/20261010-b4-button-adc-get-code-v1-1-843d04f5dfd5@protonmail.com/T/#t
>
> The DSI/VOP display and the USB peripheral DTS are based on Ondrej
> Jirman's tree. Tested on a Pinephone Pro.
>
> See https://download.ixit.cz/ppro.jpeg
>
> For convenience the DFU targets the spinor so the initial sequence to
> flash the firmware needs to be done just once.
>
> '''
> rkdeveloptool db rk3399_loader_spinor_v1.15.114.bin
> rkdeveloptool wl 0 u-boot-rockchip-spi.bin
> rkdeveloptool rd
> '''

Hi Petr,


Sorry, I only just saw your series after I sent mine [1].  Will you 
continue this series?

[1] https://lore.kernel.org/u-boot/20261211-ppp-v1-0-5752d3cc0ed1@gmail.com/


Thanks,

Rudraksha

