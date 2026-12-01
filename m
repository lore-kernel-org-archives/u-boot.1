Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01A8606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 17:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bdiWTN7D;
	dkim=pass (2048-bit key, unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256 header.s=s2025 header.b=d/WHN9D5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB0C160A94;
	Tue,  1 Dec 2026 17:35:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rOj1cfcQ6Lpy; Tue,  1 Dec 2026 17:35:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D1C7960A74
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796146502;
	b=manx7sKGXZ5Bua2Bs37aVko55M20DD6W0Zotn3IzPWL+vQFS7dsUjSOz/TIThCBn/oIx
	 LXQ4gjcXl+5SamRSTLdit7pqHo85g3JvVG2fJs6AW7pcE0svDLc4Tmre8LosX649CQywv
	 UIp5WTQ07K0gVnEoeWHnhJ9gkA2DDbRvBRJillctHqXtpl6acYpIzvvHjj6aA+efq0cvH
	 8uwp4+HumreUUS/ACSHrqBKLquMiRu7Co+5vPlnrGlD81ZDhQjE6Q/zZPVne9zDmlMg/k
	 L/0sbzlFC4mVGRU+FgTFGpHXkMy8cF+J4iYKeueRTpGpY0pqgikvkxyOqJSDClbloGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796146502;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RjYNN6I74wrZtTQuTBv9h6IMI2Wbo/C3PkvK+IDX98E=;
	b=QmREYANEFUxmVr93VAGj5OFc6W+0BXlas5jBpRoRp1uP3Wv6ghhRZqJt2OP+RFBtC3dJ
	 aFblnt5qEz29lL1BSvwbXI4A+8nK6RSTwu0OhW64FtyjMJ+6ics7q5cMZOG+KOpEv+UZD
	 HGkdD77I6Bba1yflkre90lVlHMypMh2nHdPqNCbRxQmOnRLdRVDRhIjP0HueNKXOjdBiq
	 p6SjN03L9jzYdrYdvOiKl1KWssxVx2UiXM57zbCCntuuFUOEECeyHUcPHSISYCWdpgU7U
	 KMtgvdiULhSrtEdQE81CChWCczhGZSYzcWW+SijfLa0Y8c6U1QQyW9iF9Q8OJtqvC1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796146502;
	bh=RjYNN6I74wrZtTQuTBv9h6IMI2Wbo/C3PkvK+IDX98E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bdiWTN7DERCOjssAah4U4h4iGFX3p/M4t4U1thbwtP1RwcAuqFrR46SZdB6txdVIm
	 PjgGrN1foI9LvXVOLlX4B6tZATc/7IWrN2GK50fYe4PkYPIbi56t8C+R63VG1a/Hx1
	 bX7l2IyKH5TBOPivQTpql9kaxnwKAvH1LLOnigZoXH9UF89xQZDQiBZvUby45K+1wx
	 zAt61Ctalg+CvJBIJbLKTfHaabWEaymljIIzGEIn37DRoZxzCMw92iEkoovWOlR4UA
	 NlPHgyqD6PbYyDjEx54Vi2q8Av/tRsG5mUkzC7i34iVlPWAD6IXmJ36kwuLpxOU/+z
	 uzFopJpecvkAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1C7960A74;
	Tue,  1 Dec 2026 17:35:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 150D7A0F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 17:35:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EFC344038E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 17:35:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o-DolDNNtzeW for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 17:34:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3ADE240384
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:231:482b::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:231:482b::2;
 helo=freeshell.de; envelope-from=e@freeshell.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=freeshell.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=freeshell.de header.i=@freeshell.de header.a=rsa-sha256
 header.s=s2025 header.b=d/WHN9D5
Received: from freeshell.de (freeshell.de [IPv6:2a01:4f8:231:482b::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3ADE240384
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 17:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=freeshell.de;
 s=s2025; t=1796146475;
 bh=RjYNN6I74wrZtTQuTBv9h6IMI2Wbo/C3PkvK+IDX98E=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=d/WHN9D59yZR2odf0pcIzy++SQI3s9bE4kHWkm1M6OkM+uV2wISMtf+9ViU+RRlvs
 Yoqv+xzZBKS3ScvMm6U6aYb+X/M66OQUsPk5E9scLYI2ikZvAJdsQBdoYjXxfaLLsV
 ffNcJHKAJ06cU64ke535ZnK1cwYAf7S6iDSA9vKQpgM7vOZFOK1VvPcGC3oal6Wr0T
 6smB19QeZcPp1YM/nP7rNY3nvq1D1rWewCsr4yz31OcWgjWX/nBkCjsEoS3a/kB95q
 y5gcL8F5P9H2re7UsfY4Ji/Sf3g5NWDyZwLw+J0soQI8vu0qYbikqmMzAFwM6Z8xdB
 uXOUq3r3Ny06w==
Received: from [IPV6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc] (unknown
 [IPv6:2605:59ca:364f:d400:1b91:6b30:22c2:fffc])
 (Authenticated sender: e)
 by freeshell.de (Postfix) with ESMTPSA id 15024B221EA6;
 Tue,  1 Dec 2026 18:34:32 +0100 (CET)
Message-ID: <47d1f499-ada2-4aa2-ad8c-e2052b1e66e9@freeshell.de>
Date: Tue, 1 Dec 2026 09:34:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 8/9] doc: board: sophgo: milkv_duo: update documentation
To: Hiago De Franco <hfranco@baylibre.com>, u-boot@lists.u-boot-project.org,
 Yao Zi <me@ziyao.cc>
Cc: Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Kongyang Liu
 <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>,
 Andrei Lalaev <andrey.lalaev@gmail.com>,
 =?UTF-8?Q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
 <20261201-milkv-duo-spl-v2-8-23f9131f7b73@baylibre.com>
Content-Language: en-US
From: E Shattow <e@freeshell.de>
In-Reply-To: <20261201-milkv-duo-spl-v2-8-23f9131f7b73@baylibre.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hiago,

On 12/1/26 06:25, Hiago De Franco wrote:
> List the drivers already supported in mainline, fix the grammar of the
> sentence introducing them and add a blank line before the list to fix
> its indentation on https://docs.u-boot-project.org.
> 
> Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
> ---
>  doc/board/sophgo/milkv_duo.rst | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/doc/board/sophgo/milkv_duo.rst b/doc/board/sophgo/milkv_duo.rst
> index cb2ed1ad9879faf0bd80185be912cfc8ecb02de4..d99a945a61f8bd89666dc4a6ed2eb6c12522d7cb 100644
> --- a/doc/board/sophgo/milkv_duo.rst
> +++ b/doc/board/sophgo/milkv_duo.rst
> @@ -9,8 +9,11 @@ The CV1800B is a high-performance, low-power 1+1 64-bit RISC-V SoC from Sophgo.
>  
>  Mainline support
>  ----------------
> -The support for following drivers are already enabled:
> +Support for the following drivers is already enabled:
> +

Nit: Yes but this is not natural to say it like this.

Try instead, as "Support is already enabled for the following drivers:"

Either is correct.

>  1. ns16550 UART Driver.
> +2. Synopsys DesignWare MSHC Driver.
> +3. Synopsys DesignWare Ethernet Controller.
>  
>  Building
>  ~~~~~~~~
> 

-E
