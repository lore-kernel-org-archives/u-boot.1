Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B1E606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LiLzR30E;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=JxNjdBMj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 85CB083CDA;
	Fri,  4 Dec 2026 18:30:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AJDHdcA5M9PQ; Fri,  4 Dec 2026 18:30:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CF65A83CDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796409002;
	b=aqtRpuVoWbc2XaJD0KEwVYFGDIHuudu8ZHATcionwEe/WXzgGv82ZN//RcucyQR/dLXR
	 X/4T5NRgyQL4n7h3jculewtlUZ21OXnlvQeJuWd9+kTq1YfPzVnyO/7oADYLY5a0aT2hL
	 8cunOxh68DsPJZbOGBWIMkNs7jyoB2xhUcsRE2ivsOYH5XPoCsACOlubHE7myNoXsXgjQ
	 MMs8aoVVLMzEs3EQXt/DHGm3c6nyu7qxLiuGKE/HyV0DvByoUEIGxyM9JWdRl1TZ65qiE
	 lYqTYDBnhumt83yhFHnk4/RbioKPB3Vn9vycgw3EbVAQx9bA/UBFXWXEevYzK0EDe1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796409002;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Pzbobmw5wE9ki3nQPJnv52ieBATdKj/QreFyektdeuw=;
	b=JY2EznwaGdDdLafEiF7HZxDCd89Y7tMmFbVJmHdd8TBPqWk6UW5sCsPJfZNQZaQAGx7K
	 xHwRVZM2yKitg8/O3aikq9B+eJ6Rd3m5llhP0bUts9rIrBOEVtdDqYL4Lzus0VQnPgCbJ
	 EV8bO6QG0VTrP1gMIU968keCSjDYu3RllfKa+REweKlgxEY0DYfDnHJZ6l2tZ5FzcF1Io
	 7EmmQ1xBIJdjSjrF0MEadAmQ9JnWCLzB5YmVDC9nmW9FHhz3QYRtyjD/skFcDyoVO9Bs5
	 k01ix9GTNstD/5zxIVo5ROeqDgEY5qVD9t9w5cDalGfrveL+qjYzbJ74xowweu1dVxg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796409002;
	bh=Pzbobmw5wE9ki3nQPJnv52ieBATdKj/QreFyektdeuw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LiLzR30EGS0oLjzvtY7cOcel2H3mPmCf/ACBWEbjCcrba6FNRCggWq0X3dFbPGyj3
	 sLnN/q5VUVzjXSrPM7tCQYDv7xGZoondaE16zH3zme8E53PdiprLol6Bc7If86o8t7
	 rGDkSayf+XSzIgE3XJazg1ROIBannAZDRROpdN8wo2VN5AzA53+9bpg8Iyg8+QHr8T
	 nckUdXJpaFO8Ug939RK1TzIAusZxOESgYIngjWWcmHsadeZTLFty0rGifXm2rVjbAA
	 gzXGflpgrfD8Co0K/aG+yBevwCqsH3F4BH0tR4gFFGnXluntiKDQ6rxKTpajFVggA+
	 rxlWjz0E6964w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF65A83CDD;
	Fri,  4 Dec 2026 18:30:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D1D549BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:30:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C4333610B9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:30:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LL5KO3ityvCw for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:30:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 29D4C610BA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=JxNjdBMj
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 29D4C610BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:29:59 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-844a8bf7e25so786653a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796408999; x=1797013799;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Pzbobmw5wE9ki3nQPJnv52ieBATdKj/QreFyektdeuw=;
 b=JxNjdBMj+WhPo7fYsfdfkgdvgB5z5M1RV0fCuwL/CFfmfPAoe033xuhf9+1LTcCU/4
 +MmgkGviY0j1eMMgdvQ12r22LvxVyiUg8wUZAW+dc+sHiGcHvymi8184C4gB7MAiOsCV
 mvCoC/s4FUyB8rRk4czOi4n0KfiaQ41i65r2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408999; x=1797013799;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Pzbobmw5wE9ki3nQPJnv52ieBATdKj/QreFyektdeuw=;
 b=N8T7V0ClsHQGls9fkFDO9CDuQ18/nURbN9a3ByonZdibyXbKwOlnv85cRGp1RBQxBQ
 ssR70jdFk0SCZv10VUDq1y0z5krYurkHcay1gg6bJNC/oL0G6qIhcFt8Q/FgfMCzvGuv
 5wzU+O3BllJfrxa0lb69oTkPkWv88IwFco66VB4sn95Cx0+OVe0DbWd4V9hZETiGGMei
 RhoduW13s6yi3K4CMwkqoPmQW7oJZFQz87L1daZ7GqusSGR1S/LYQQF10yGO+TFj6n+s
 zEjEmkwL4jNXG1sL2OOoSc9g7TOZzrUi6hS92SckbpBbmg0lkuWIatPHQe4MuJoPb9OJ
 JZww==
X-Gm-Message-State: APuU4Z9CJHb9Ws1gzX5EmQBpVABuIk0zV/HtyQ2QbImrEekMMqNG5rSh
 KPb7k+H0Dq1MuRuBUhkjrJk9xIOlysC9/inumGloYvHvuaYbYiEv+Z0VTRO2kDJZ01hPraNUOTh
 VFd6X/hbovL+w
X-Gm-Gg: AZFdTZdd++DBlZMTXNSIgCY3ppc8a3d1KbxusSwKxmZdhhd+lS+bLmlPoPESbHgTcWF
 pAylbq5KMeycbeUxPTTDud6z0kSJK66FvuVMvRYjJewzzf6hn51HQGFDX6PXF9C+Kx0e//9XN2Y
 M2oPpSZ9JUSHnhDNth+uLLSZ9kvAwvwvqMNcKnq5zyhB8QlCeULS+/wGly9/bjiV8yS+GERo8Cj
 1jwJa/fH1kfYhuu6QxaHn9xARZT1mIPQQvfXqnIwK2I/47Q0pTaNK8AcBw2f940GraL1Y0yB7az
 cz4NdPBboewrbzkX3aNBPHNGIexhcQ5wBJ+h9Vg+Bbcw2VRsyHsUKQoVFQXnCm9U6y2SGgQKfcr
 gt12y76kHPHcu1oa4lzi/t2wWsnsviCyJfXD3ylEGP7a48BXcDMGi0dEUp49jRBjwjCvv8J+r50
 fYdrja+FKpMVcZTqKzK3XyfPRnGXEoXMBr9GS6LYupH96l2wKwGY69JWJ3YaSwa+6boS5umocVH
 8tTo5pLTlmiLe389wlYhUBaABKcnLAK7rXTRDoMYiLlEHqqkXyQBNVWIWxgZpM1bic6IKVwOJi+
 HF18GJdLdZhcWJQBFPZ8Hp7P8S58owryS+DHKiaEJi0N/O3IGTEhwrtCmTtlCYzdFS6/MVn3g9l
 idyqWfIBQ1Ss7vrMK9CeMQiOrTMdxfQJkJVQ0PicjbiSWA5J8xX0e7SbvpvkjbnHI+O+h5QPDjn
 xzEyKRlaySSRCqbI0q41YDTdHpjj1/MJM=
X-Received: by 2002:a05:6820:822:b0:71b:7983:c1bc with SMTP id
 006d021491bc7-71bf1ac3581mr2634232eaf.10.1796408998965; 
 Fri, 04 Dec 2026 10:29:58 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef0cd34asm3129918eaf.3.2026.12.04.10.29.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:29:58 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
In-Reply-To: <xhkdbwlpp2qgs.fsf@mkorpers-koolstof.csb>
References: <xhkdbwlpp2qgs.fsf@mkorpers-koolstof.csb>
Subject: Re: [GIT PULL] Please pull u-boot-dfu-next-20261204 into next
Message-Id: <179640899828.2162521.17200561874089917372.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 12:29:58 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 13:13:55 +0100, Mattijs Korpershoek wrote:

> Please find the following PR for next:
> 
> Android:
> * tests: Fix partial disk image creation
> 
> Avb:
> * tests: Test the hex persistent value commands
> * tests: Test lock/unlock commands on sandbox
> * tests: Test preloaded partitions verification
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


