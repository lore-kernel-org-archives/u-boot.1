Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03D4606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AHo91Sxm;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=V9Ua3M4b
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 888C740535;
	Mon, 30 Nov 2026 06:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sr3_oZ0udBDX; Mon, 30 Nov 2026 06:10:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D90CB40536
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019046;
	b=jH16VZbBMK9zDsDzUoIPgplHxgQRnicEtPcy6W1Moxl9GME4GJ7F2aJgIYYmzRd9wpNb
	 IMavWOM3Ygphl1rXCCwb+lTcN5gvVpiXSp9OHLMfpJ7y/OLP/devISJCwBEn9mud2NnDs
	 zAH0RVFEyCjub0e1/AzcCeuVUFdOnIu32H3h6zhL+zbKhFXHXurfehbRdCIT4tHaIpjRw
	 JX0kuESirN8pDJHJH/sWYk0piLiqJcsOrx/1FhmgXTd22c+StWYeLYsliXq7ngyl64+/e
	 kcXkaSHb9wz2wJpqHM230yeak4fyY9/0k+RsiMd59RCKB8MFEiuODamVRqYP28Fp5BA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fUQclQO1WNcl/5ZmV+TCAl1Gs7RyP0YB61pX0mcXzOg=;
	b=s+bDJomJ2+roer8gno2yOcgCeIEPMzTV9XURFjhfXRNcVtorUi6us0b3xET3CJNodxNv
	 JTEGCgThfoffXjOO8gtar8Feo+q0bT3Pm5edIxUt9tYKh1G/keEwBPzetwV1yDPYZiwsy
	 CyazE16UdzzlPAGgxEQPjXrL/6ZFDt0YfxardiRbLbJxkJAO+K3ICCmJrsybhZ/d1GB4b
	 O+sHz8lpSk3MbnF8UBNWVtfR5wnUzxQOFZrqKoL6v/G3nCGwV+fgJF8HjLN5NY3dELjMu
	 WEmPJ/kEgmAGGLo8MENizSwebhI+Q+MIKM/HlivgCzYgiCuV+1AwefVwIPVX9ixi3GQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796019046;
	bh=fUQclQO1WNcl/5ZmV+TCAl1Gs7RyP0YB61pX0mcXzOg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AHo91Sxmxn9qLY7ib6esCSJfh+EZGNnZg+7rdTDPNmCfXanmCO9TDLQ7mz6mJspre
	 wo3ipQmuQLviR5bR7WIHPP7zXG8i0/ljrE24zMnalVfcCk0/O1CeI7KwJAxmN+kuaE
	 fvZIcocpyH9r0v50kPlQxHksuqsyc1Ma9dQuurBoEe7IGyroK8bXtSt5uuItAETDDI
	 ipKg0lJiJBJ5WijDmgrZJNc9ZvYYsWt07fbpcggtlzmuJY5YrIOmlQFMd85FVYVR2G
	 Aw2QK8WeChjnJdNRSGofjU0Sr2U1MdCvUH1JQhnYUmpXC4Rqmxmz5/XiuuvpF7fTmj
	 ATYm4uFMbw+yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D90CB40536;
	Mon, 30 Nov 2026 06:10:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 32722D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:10:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1899F808D3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:10:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6-0k5I7U59cX for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 527F980AA1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=V9Ua3M4b
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 527F980AA1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:10:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9EEAB10CDCA; Mon, 30 Nov 2026 07:10:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796019036;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=fUQclQO1WNcl/5ZmV+TCAl1Gs7RyP0YB61pX0mcXzOg=;
 b=V9Ua3M4bn3e48tFl0+9BOYne4PCa35KE/eY67Twu1Ywxnnztz9zkVOsD5V5W/h1u+G2h63
 5OCubKsYTxl5CmNZek8hTAcjbqHPu/ukiDmN3u6e4uu7D4ulojer0cEGfi3CvBCr/EBqHV
 V06F4xczdKNJnoiz6q1CPCpr6w8sgWhQ+kYeTBEu4Wbcyj4GIYhsdialDUBKY1Q+FonzE0
 sNi34aDpMBmsEaRgcwBKZFDTr7PR4QXAGVQpYrKjvNMvAT5pv2DBOmh7IijPW/bykSJVD/
 pVlO026ZrCIytB/8XQp+VkyHNm0tI5oqq3obL1AmGQ0SI+z+LgDkG7QJ8wtJsQ==
Message-ID: <449b70b4-0ebc-9fb7-ad96-48fd519d3da7@nabladev.com>
Date: Mon, 30 Nov 2026 07:10:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH] i2c: mux: Inherit bus speed from parent when
 clock-frequency is missing
Content-Language: en-US
To: Michal Simek <michal.simek@amd.com>, u-boot@lists.u-boot-project.org,
 git@amd.com
Cc: Tom Rini <trini@konsulko.com>
References: <0e51dc507acacd4d4bd05c1ffe97f859c6e1f7f3.1795186947.git.michal.simek@amd.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <0e51dc507acacd4d4bd05c1ffe97f859c6e1f7f3.1795186947.git.michal.simek@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Michal,

On 20.11.26 16:02, Michal Simek wrote:
> Every i2c mux channel is a UCLASS_I2C device, so i2c_post_probe() reads
> clock-frequency from the channel node. Channel nodes usually do not
> describe it and the I2C_SPEED_STANDARD_RATE fallback is propagated via
> i2c_mux_bus_set_bus_speed() to the upstream controller. That silently
> lowers e.g. 400kHz configured on the controller to 100kHz as soon as
> any device behind the mux is probed.
> 
> Keep using clock-frequency when it is present on the channel node but
> otherwise take the speed from the upstream bus without reprogramming
> the controller. Add get_bus_speed() to the mux bus to report the speed
> of the upstream bus which also handles nested muxes.
> 
> Signed-off-by: Michal Simek <michal.simek@amd.com>
> ---
> 
>   drivers/i2c/i2c-uclass.c           | 27 ++++++++++++++++++++++-----
>   drivers/i2c/muxes/i2c-mux-uclass.c |  9 +++++++++
>   2 files changed, 31 insertions(+), 5 deletions(-)

Thanks!

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
