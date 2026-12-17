Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC9E606A331
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=luKdy71J;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=cwlpL/sQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDD996063A;
	Thu, 17 Dec 2026 20:07:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bJDQrY1zRPH9; Thu, 17 Dec 2026 20:07:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D520460FA7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538078;
	b=M1TpDnMpelRCyuauBT7XDkqbYiMuCrwoHI/AxMq96IjNokvw0ZyQMqM9KmS3J5U0r4vV
	 DIzj601zgDq/3/7wfPP3NCK5uzpEf4h/SUaNG8xJ0xhS4xyo7YocmAVrdSlR1OcBAfvOg
	 FSE/iwxL0QTMJs7pEx6VcBoDWjUuTaeKJYgCrM7cdiTE+GV8M0XvGmmFZ20Nyo0B7znsa
	 NqYC5tbkU5dqfkR1/MSZxHV/w+K0NPUBgO7aMKocD/I9OaHmZfvOVZjynCbmmKBYHtKzG
	 c0ZRdVf/vsZ9DF6U0KLLWhZneWrjHoQJ1A1HLs3bxRqS+7A9FbcUME6tncF9yqXLS1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=JZAzGtg49q/EcTcSkkueeYEHRg8mTSpFV7NimINctoo=;
	b=kDUMhT62YbB8E+90CBvkwLtKtUjIw6GIK13UKVYxaUYJXj16JlI/edOhjhvzlowjBDbU
	 /hsWRPhTUuZgH24e0qa25nGlemFcUSqRL9RQVpDNCD5kAlxK1lxknVOYbKurUBexLf+cw
	 IRQIX+wSvcEvpG/AEAFWlYEfAXXXmgGCsM3qZap9wUkEeirN1OwY7qjdF8zAIlaH1Rdne
	 OfcjUhNHG2Qdsme1cvaj9OlzZ/w05axjLY9kMIpDwuds+F+Js6Ixmmvu7AlPaRTgC3PQX
	 i6Eb4I7t61qprhM68vDy0Endto+xftJF2jdZ3MdErlcEcToXm2SkPgw/m+Y9Y8MMXHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538078;
	bh=JZAzGtg49q/EcTcSkkueeYEHRg8mTSpFV7NimINctoo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=luKdy71Jdg/XLv1zGdj6wv2EDKqKOZ6/+FZoKlsv7tC4G+l0e4wXF8nIR/tAHXnOR
	 OZO4ZanjfBU5EPq/LmDmrMgt6SsJ7n00KProJLWAOHFopM+2ZzUTKCjY4XMN1IeDz5
	 h6U9UOGXLekdLUb8pDUnVowFq63xD0S6JnKWRo+ifUL8pVcLDSLHidSnU8qZG6IPK9
	 RB29v3reDv7rJVsMsvwtrLBHo6btLAY7+KAZ1FKHbFpWBvaOUgM0KzgVdPpDwntKfa
	 sHBUzs8ZpaEWLresS6/eeeGkFPGPiLN2cNzjMh8/1OQVdYZD73tji1bgx6ULvB48LO
	 2naxCy9oPzaPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D520460FA7;
	Thu, 17 Dec 2026 20:07:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4EC1F111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4BA3F402A4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CofI6MGKFfKh for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A1B4F40284
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=cwlpL/sQ
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A1B4F40284
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:52 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-6d290b10a35so504499eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538071; x=1798142871;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JZAzGtg49q/EcTcSkkueeYEHRg8mTSpFV7NimINctoo=;
 b=cwlpL/sQUbycaklT82wKbtetzP0UgfyuxyqKDIH5A4eKJFPTwpNZrvbxtQYyx7J/0a
 Ii7iu57QN6TR1Ptd/wI4VxZDdeLEgIAZvK5GoRNYqUfKm1/sijanFd4Hi1+vRbv05O9W
 tU/BTavGbKE+QUNdlx52QrvAIKJAp+cVGkgMc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538071; x=1798142871;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JZAzGtg49q/EcTcSkkueeYEHRg8mTSpFV7NimINctoo=;
 b=2McuEEC0cAXwF5qYANh7czA6iHEWyLtLV79bA7owzUDdadTvHfkNhNyBWh4oCPXes3
 Q2n+uA9ygOixSpXU/YU3TNcSifJ45ykJ7YbDqL9aYWePB0XyRI4jr+Qru4cJsHDTT95T
 LkxBD0yGjYC0uwlcMTGFw5BbgJudcoAPU9qD137E3p/WcUdHw1wJfbqE3A2cY7JsL17c
 ZH6VgCjx8FiuvlPtAldv6P70QxlNC976RdtaJbPxTZyoZK+vWZVjt7uNbqympYB+edw6
 xRCXzr5g7X50OIoEjDsW/lwXQdgSJcIAHohWkv3ePPiZFBisM0Y3FS9EZQnIrl1l1etQ
 8JvA==
X-Gm-Message-State: AB4q+uFnYfw/NQf7Nrdqwo5iYvt8323/Yubhhm0YtIqY6rDWDwxMWjM2
 wEwD2UIjLXl2bBcrfeIT+7EEMMOMd/e6brgHiyclglNwmq+XFIXKX+u0IL7XkjWHemRV27/XNuW
 tmYW3wSA58KId
X-Gm-Gg: AZFdTZc7qdoR6TNBgI3NBzsNooyuxH3YgnBZGx1ZXkLDaFkCOdJPJTM/WpwDyiEXeT1
 E66RCINvt3YG57Ng+BxYzt5aFKuddFMIMbkc3YyKiKTr9V+UCbKVm0yyn9eAqq4S6cl65D0XXWT
 cC0304Rnr1Xn2AfCyl9dRHrbolIWqoadMNJ/7XM+K1zso8dU4Vj1Uu8/lnPlNRu3IzPHWCF8osL
 gv0yOULZZsc+elEc/K8Xf0rntDkRiZJHlWSqPFTBgUM6O+6vqfa0XME9chPAOAudVUOfRZpPzft
 gX9KgXC+S4HhP38xl0fjXiP1WlnboF8SiaNrNZUw46xm9h96MmmAzeUskY0s22T3E7L13lSqdzX
 CnZkfPJgB7VIVPw10LzZlj0C4yQY3WLSy8kwk6SwsVqoUMbCUedK8am2Nc3ZawYv1RzsFOJwwpm
 wcoPzUqXq39VV1stPTeUt4GWQr+dJQPow3ZBrsGK6nIrUEiTWpEhsW7z685C+E8G314M4f2Vhiu
 osxEVlPD6m6xITzjBJV1+ffHDfTNfSJZYZbPRPY7258OIQkpFYTaKMm3d5RaM1ApWiA6CMHFKtr
 Q6XsnuSBNPolUFaeQh3cSbwM/1cd5CaQzLBTV+gcNkhyb93xarC6d0QLh3YJZvAx15aOGzsbSZ0
 h2tEngkanzhEJVaJZtRAHHFI4/K5E69+2Fn+t7mmOcsp9jhq+0UVHvrDgE0nq1dnavgvvNAnSS/
 uQWqHaBiLeyxvFLnB9AcmpV7+U6a1pqsf3uCWdjm5pL4Emu0f4E5Q=
X-Received: by 2002:a05:6820:189b:b0:71b:3b7:f5c0 with SMTP id
 006d021491bc7-725da69d478mr2174390eaf.66.1797538071561; 
 Thu, 17 Dec 2026 12:07:51 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:51 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Aristo Chen <aristo.chen@canonical.com>
Cc: Daniel Golle <daniel@makrotopia.org>
In-Reply-To: <20261120131113.1044702-1-aristo.chen@canonical.com>
References: <20261115143134.25791-1-aristo.chen@canonical.com>
 <20261120131113.1044702-1-aristo.chen@canonical.com>
Subject: Re: [PATCH v2 0/2] boot: fit: bound the external data size on the
 imagemap storage path
Message-Id: <179753807098.1207756.17467274744838277003.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:50 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 13:11:06 +0000, Aristo Chen wrote:

> This series bounds a read that the FIT loader sizes from unsigned
> metadata on the imagemap storage path. It addresses Coverity CID 661899
> from the scan report in [1]. It is partial hardening rather than a
> complete fix; what it leaves open is described under patch 1.
> 
> fit_image_load_storage() in boot/image-fit.c reads an external-data
> sub-image from the storage device with a transfer sized from the FIT
> data-size property, and fit_image_load() only checks the image hash
> after that, in fit_image_select(). data-size is in the exc_prop[]
> exclusion list in boot/image-fit-sig.c, so it is not covered by the
> configuration signature and stays under the control of anyone able to
> modify the boot medium even when FIT_SIGNATURE is enabled. For an
> uncompressed image with a load address that the caller asks to have
> loaded (a ramdisk or a loadable, for example, but not the kernel, which
> bootm moves later) the read goes straight to that address, so an
> inflated value writes past the end of the image before the hash can
> reject it.
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] boot: fit: bound the external data size on the imagemap storage path
      commit: b19bd507fefa20fd6dd9224ae7463abdd1c5ba8a
[2/2] test: boot: imagemap: check the data-size bound on a direct read
      commit: 332f0241848e4f116821c49f640c5a12f2f982b0
-- 
Tom


