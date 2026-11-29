Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1F0606A32A
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 09:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gnzl11HY;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=qR/aLw9d
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 311AE80C23;
	Sun, 29 Nov 2026 09:00:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RDn009d646KB; Sun, 29 Nov 2026 08:59:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58FA380C13
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795942799;
	b=GHvARTYm1HCtop4ANm6c6zso9V+i7YTS/EkTbTNR2nmfPaYocEJsomfGzgeSn4Rngthy
	 136vl0HTgDYFQTHJr/4nxtHh2dm1W2KBKB7vYI7pTdD7/6UgQf0tB/HNXyVNEt2rvoXQC
	 2xF+OQqpbXHhcbD6LlLtv1zwmRlX80Z6z8xBVOpC6IvFyHhSDqP/wCbYrlBlSaUaR9YZV
	 cT6QDjzhEBf+JgZnlKkWPuV2BUKHgvLgiqcDsMXgRsCjQ4FHQmp5yKv0fOFNzNHOg75bN
	 KzG2otuhUYo0q1ws3wZWtZyHLLGH9Rj66UiIQYWaoLfsFIhny+pWhN0zbrT0y4PYIBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795942799;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8kLhN8YXvrCz5ooKNXZqMTluY2KIXW+pe6ZNJCUsPNI=;
	b=HxzQcjNyECMTVbnVdLXRCG9SM95pmxH/yF8m3p6kfoiN2UjQEUW1vbsFs49BFapV5aA/
	 T3qy53EyK+mYBRbJijot9e6EwTg/XyeOq8c8ueWWJP3tGT86aiQk0A0KD7IQX295jrswR
	 P2J2n/Hha7krtDYOF/Xl7alsGPke+tpLZpGuyYPM5m4pCnYUPyMaVGv/Q0t4G9PR6ukw3
	 k/onJsW+ZRMB+VVCo5fprTgZXvBjzwZMfvl6J2MClFLKVr8+2Bsyiw6f+juggEn+hoLxz
	 uLMknmOyLtCqow7rQB14eNaRerNPFNBjLpOA7fENkpeTAEewfdPJ5AeW30+1fKQbGXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795942799;
	bh=8kLhN8YXvrCz5ooKNXZqMTluY2KIXW+pe6ZNJCUsPNI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gnzl11HYfKcBk1JhWWXC1G/FGwWfoz7MQ6M8hiq4FMAv3KlOx7r9sF5eSs+ap4KsH
	 ncILgsfTSLofUV+mtLX5OZuKfyu0kBRW2+sJ/ejXXvuaB0zEHyV8jhrJ/IuLea/jSX
	 he1O3M2QqzPZyXBwIvwd8I0IhiYehkrNSs+DTNlZkv33p+j12O8IkRWh3sqHjQgqlV
	 YoeZk3RLKSC0LGlGw+iEEKpPQQxiUG+9ldmg0iwzYJ8r7/MBSKacPeZLhCOlb00Yxm
	 quVBafaWmbick3W3ego3jsrX/p5vurqS3fEHME9oYUeI/O1Mk30j1ioD3OSD37tPG6
	 lXB8F3fmLLGrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58FA380C13;
	Sun, 29 Nov 2026 08:59:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 931813D9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 08:59:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 90A7D400BC
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 08:59:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WFu60g9EaoO2 for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 08:59:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 02E0E4007E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.151;
 helo=mout-p-101.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=qR/aLw9d
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 02E0E4007E
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 08:59:54 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jch1M08Mmz8vXk;
 Sun, 29 Nov 2026 09:59:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1795942791;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8kLhN8YXvrCz5ooKNXZqMTluY2KIXW+pe6ZNJCUsPNI=;
 b=qR/aLw9dKvgwdk1/alHPwQZHKfDDYYycFMA+nPXjGmLF+bQPzl1elqHjZT7+JBVSrgnGH2
 kBOayrJ1HaZ7cGG+BgwhGJFGFZ+pTUK2BXciZZJIwGgip20P1RoapIF5j7XoGr0vhzxX+s
 9RSQjfun6lj9Uig94J8LTeoqF6mVT/6nrcXxjmPzpMtfEaa1D7TOjiFgL7KmC5So9agsz0
 0oBTAF5oqJ4+hgrHvwcD9qOsOamnTJs3axp7R1KiHjo73pxK867Tqi2R9pIVzAkGNsfQ60
 jtustpedU6ZuiqRyd5Tc1PrryC+tjdnIHbpXfSeHZcZFXKO9Ujw6gULmExAoBw==
Message-ID: <cb25ed3b-6ba2-4bf8-9075-6247dd2a0d4b@mailbox.org>
Date: Sun, 29 Nov 2026 09:59:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/8] usb: ehci-vf: enable the PHY clock through the clock
 driver
To: Mehmet Fide <mehmet.fide@gmail.com>, Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
References: <20261129062820.3193769-1-mehmet.fide@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261129062820.3193769-1-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: ae57795f5cb41d29d2a
X-MBO-RS-META: jqazj67e3qg5rg5gr8j39p67cr73wuyr
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 7:28 AM, Mehmet Fide wrote:

Hello Mehmet,

>> Keep _nodev, but please document it.
> 
> Will do in v2: a comment at the call saying that the clock is in the
> PHY node and that no U-Boot driver binds to that node.
> 
>> Also, I take it that these patches are for v2027.04, correct ?
> 
> Yes, the series is based on next.

Understood. Thank you.

-- 
Best regards,
Marek Vasut
