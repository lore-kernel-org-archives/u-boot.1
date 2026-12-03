Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA9C606A695
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M4xAK9i3;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g68AcjJi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE086864DA;
	Thu,  3 Dec 2026 17:58:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cCXhFKI-W26u; Thu,  3 Dec 2026 17:58:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4335C864B7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796320680;
	b=se6Pv1lncz7pC0JXnrN3XMbJiDvfCwjlU5/50gCFdbn46ltLmJPvqUFLhpiBq3tse3E8
	 rO7GiTZCZOcxedt16CNK3jDatTb50f5EkWBAbKVAe1vaGKhWJjTJ+ElOQC2gDFz+z4RDq
	 BD9FDCO+9IO2HLY17rWZtRRZSp9m71OLEXnd19nNPtCXT9+bRap5B3CeEpmIwDVWS5Zbh
	 oHiJKomYsfM2hefhnp7NjFfeVBUmnth685s9wJZ2qeGozuDStkSWzJVBx+wDyqbXcW7Rs
	 xCOiNRrFMGmZIq+65aXiYA6T9FU525KS/U6TO3mix9O6uR2S7Dpz5mJclwpAjzoOB3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796320680;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=B/SglUua30dLrSxFC21s+SggYUs/aZhFQUXx83Y2bUw=;
	b=sqBKsVarsCOPFFHRIc5aAPgF3+P2hThab21RhiXY3BgGLvXk5Yd21d8VlvtQ4RnJMfHm
	 6Kwf5fRSnAk2NGRpDdX8kXXwrUVBp/OzoO02y8PCb2/sFzHYRTVS1pGIjH8Z4STFS6TZ8
	 RGndTWhtFA/QtmIewLduc+wW7bc8968lDFczbZG4y+xsimU9TjGIuCPuzPo+8tvfZOh6F
	 kLQsnNZpeg92iPfXV2BtIv6XoUx1rrszIFTegRYPI1PqVzdT5zjUPi8mX7jAwYI5wFNhI
	 yTHZUhCVP+4iT8dxSM4Oq3QvxYkSnydYYrqK+zkCJXbtDwYGoYCHFZkzHIXUgYuf1Bw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g68AcjJi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796320680;
	bh=B/SglUua30dLrSxFC21s+SggYUs/aZhFQUXx83Y2bUw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M4xAK9i3uS7ka2kh6KN0jtI/L7og3Xd8LGoWqkXGszGWPFGTuq4i+61crbiO5PDi8
	 C0DAGbymvESzXONNF4S1s/Y39li7AP2jxElWG5YQ7ux8SMhtEefIV1fjNgW3rfF805
	 oqi+HNs1PfzB+FXcobkhQHtVubjOxxanN/XZYhjPso8VdNQmFsmvxaD4DF98O8gqL2
	 urBLkS353OT41DI8VTRmw+IcWNcV/+LNzJFVs4QtOcFGC7d0iZfRmFM+wWS1DoyD2S
	 lXBat+sQziPUPsva0S/wNSM8Lbv8zmJlo86b9vlovLRj/Xxi9p/x+PLKo7Ibvy+2er
	 8CZfaAGElItfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4335C864B7;
	Thu,  3 Dec 2026 17:58:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E29C3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:57:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E8597864B7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:57:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OWislzjF9dh1 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 644D586495
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=g68AcjJi
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 644D586495
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:57:56 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so412775e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796320674; x=1796925474;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=B/SglUua30dLrSxFC21s+SggYUs/aZhFQUXx83Y2bUw=;
 b=g68AcjJi0+CUQEKpycXQutcnRa29+d07a3HKlLg7Yo4h6Um+LL/pNDX/VLxKgHW0hF
 7W1RKQ28yPgQT6WByKHzZhX0jO8hwWIlWTBYYrNHS9dbvviM+JFdNzqW7tGYVzp/akjk
 SULUzrE2HNtuTC8Yxa1ZzAHscv3VsmtE+en5klHAWL2enT5trG3eLKxMgGyQ83HDKHBe
 QU2pTptNMQc5aJuXFjqn2F9tha4bpcJ313a21dPRkJUoligPERYms9mwNp2ednB1Kxh5
 WhXQoCBl/krijzsWGH4B3eILLip+0JvUxI4LU0CDk+iV4WY319Z7v6Ne01j5PAMV/DRo
 bQzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796320674; x=1796925474;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=B/SglUua30dLrSxFC21s+SggYUs/aZhFQUXx83Y2bUw=;
 b=BKSFaQUEFS+KpT2xW4U0yWf63zPU4Vdl0O41bUXzshcjTDnFVPwA3jN3OXFF4yrkiM
 +tAvgbexFQM4HGUGvGENtOI5Jd95EGe3cljKu8xfPVgYD9Nr7HHoXWAeCQsXdbfzanv5
 1zQib+DACLXIlBrKJ6KiUdD7eHmmNtzba5+cgo+/OhIEMxbW8fqognhxYxnhMb24NdaD
 fGeODL5QbcBN1RRvx3VguHuvQBDG2qI6tErEuQ0oPA0DsLmFWFBsyYw0ZBgE46UDqzDy
 iW6fXYoxW3TUMGL9inlif9qIYbWWDeCdiL9pzbml+wrntKp0nzrqSJ53jo/lMaowI0Xv
 NtHA==
X-Gm-Message-State: APuU4Z8fnDmBpyCkpyVAmSYOWYrLmXhaXPyUUPuMUCKkgJd2tQkJyiMx
 RjWZDSnvbMd0LCEzDinGJI02x9J8Qz6z0sdqcOK5bLtAjtu5A61h0a00nqbnilOiiTekjiSdrKi
 i0BkTUPw=
X-Gm-Gg: AZFdTZeiGG+P/M8YxmPNCxBT9yhVKuuTsMzUgbLAQjtXSH7bjb1CocprQ/tfWKgRLL8
 2D2zUhOvd/w+YJsW2k73LfeA8vPQ0Zq6U49rzB/pyq4CN3q6Bf1mWLCmgxYgsSM79UXxAgeoPsK
 3Jymso+l3pjNMzBM5cw8w3br3Rs4UzXIE8D2pMOXizdrE2gB1WaRsf/sz30yFeclj9jZE+u11LV
 K6Ls70xWmOVJWbtOX22kWtpuRgq49VMEuAoMypvdQT2OCH0HByk/3p4fpKkjpXXWIT81YqAOmwI
 FRN18Xm8PDIr1pDJ9O13lvrfg/VVWROIAqPVKfW6aiRb1Gzto4DJsc6tJQruQORWODsD7X64cwt
 508OTDLIVlIWKd3/Ytcx8E3JVPwxIdOPtWvW8YLZT8U1WmOf6Cn3Jc6vqEKuqMvM4/y4JuQy8Gr
 ElBFns+k8r6Q5ziQvcIiGS14irEHoKd4S2xGK7hoTn7aLPY3o/01Ccz5Orymjr3F8WfrxtZw3gm
 AANBBnlLNKA907zSCP1E1RVUnHkI06vPHsH991nxpmQRfedrhAeTJIS6MobD9T/7qYnCNe3wfrg
 7QsVRJjCRKp0bEJTbH0LOEVqmVGjdAwZOOpcSDQ+917Imj9Gxqc=
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bb88820e06mr883882445e9.26.1796320674633; 
 Thu, 03 Dec 2026 09:57:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906817ccsm785457675e9.5.2026.12.03.09.57.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:57:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/4] riscv: spacemit: k3: Extend SPL boot support
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, Guillaume La Roque <glaroque@baylibre.com>, 
 E Shattow <e@freeshell.de>
In-Reply-To: <20261203-k3-boot-dev-v1-0-d4170d0250ee@pigmoral.tech>
References: <20261203-k3-boot-dev-v1-0-d4170d0250ee@pigmoral.tech>
Date: Thu, 03 Dec 2026 18:57:51 +0100
Message-Id: <179632067171.1643638.10554801768340769873.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320673; l=494;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=7H+XND/Bjz5OWfLDzQpY4hFVHJARuyPFWoNHRpX0coA=;
 b=fkz7kvuvZ1SFZezMw4Tr1G/mwrnjAIop376OrbYkBSfbii6U2bQIaAX4NkXX0LZDKc021KYRP
 m7ezX4LHC10C5ZDCtv9xuk36YaUQJ/N7VhOoDW6GYq/usIgRHNqfJ96
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 20:44:52 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> riscv: spacemit: k3: Extend SPL boot support
> 
> This allows K3 SPL to select the next-stage loader according to the boot
> source recorded by the BootROM, replacing the hardcoded SPI NOR selection.
> Enable YMODEM loading so SPL can receive the next-stage FIT image over
> UART.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

-- 
Guillaume La Roque <glaroque@baylibre.com>
