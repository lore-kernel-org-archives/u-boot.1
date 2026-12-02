Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EF6606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 00:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AV2hQtaX;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VEOYXoc+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEA96811DD;
	Wed,  2 Dec 2026 00:38:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pEJRk2su3fGi; Wed,  2 Dec 2026 00:38:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F3B2E81E61
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796171885;
	b=IyMJJDfq8sjn8SRkWzFiILYdAuMp/0gwA4TRQ8akZZAvDjVqaEM6mEBpK0257WGEE0RC
	 9TAeQ8Cd4wxHzqplclra6eCWVz7eLOCAGqdm1OsKOHy/xGssani8VB2e3b4UHg0X8prTF
	 kaEYpmAFZS5pzWYzq2I1qqBeN+MyfPDVJ+bvB6602XtKIg5y40byIdvW7XsaKapRhRrGf
	 4+UO12n2QtTEquz3MfbUizrKQYZI4ZE4mSI0OjStg4gLo4N6NSbEBCfgZhR+R9c3n3R+H
	 VGuUSgq/5hzr0VmohYfOAiGMWK0oTUlS9sASzSafNDSmzgknenUrQbrdR0HDp7LcvdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796171885;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RZak07hPy0qygNkudKTmUGAA+dYMRSj+K1N7zK3X8BM=;
	b=DpPSmNGlMo4UDQSa8Bk3GsRX+eFWY0RCNVzbDeYBq13waNkgfcQ+FCeBKvn4fUV71v6V
	 LQ8OvWV6MxCKUjNUlrnixC95vnfIwMRXuN90KXE765Ri3p0z5LGSxiLmH6LzeUipuvAUQ
	 UN1JMGoqNnyM9he4QRsjY2Vc2/pEASNEn0P5yHe3wcyMu4qED6xhm5IY5qckP6+8QsOoH
	 7u0NakEzvc0+FzQ4tTITjd7tsxAdXPyqL5gWIy7hcVcifP4LkpwTJb/SaYB3jcZigx4sr
	 VB3CQ1pW4SP6iudCP7E4nx1m65plY9MEStN6me3qvI5HlHS3Mzc2XXqiEab1gFQixZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796171885;
	bh=RZak07hPy0qygNkudKTmUGAA+dYMRSj+K1N7zK3X8BM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AV2hQtaXYC/U5iyEGysVBXFqRMvGcB8VVAcUOXzWhAiloKXFsGgnbjJTmg4wG3Pvh
	 8MtX6ObxgYucDD8Lrt1+h6jvFKEhWwwSq85RmmBKz7jDsDGaoWTUXMs2LlPteC9Nyh
	 VlI86bCp9YW479o2FMRsz+qvpz1UANhr/zLUhgV/56p4NyZwBVdHaEdYhk2TtxI15j
	 S8OODyP/24a08BlnOEIsd4ScN5aguk0zzUFgmgx36nOfHt31pLXg5vRwaPssgS7iN8
	 je9GLLq5snagJpZq8S/jNksbiOxz91qgLdIX5ov7RxI0wdz9yIfhB+qaEM4mHTXt48
	 2ZE5HDyhnxLbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F3B2E81E61;
	Wed,  2 Dec 2026 00:38:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 79B1AAFC
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 00:38:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6B25760730
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 00:38:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LlDSOwBniu8l for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 00:38:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9A59A60A79
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=VEOYXoc+
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9A59A60A79
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 00:38:01 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-85a5455bd3cso6775397a34.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 16:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796171880; x=1796776680;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RZak07hPy0qygNkudKTmUGAA+dYMRSj+K1N7zK3X8BM=;
 b=VEOYXoc+xtO/SYDCgEtMY38VBXHL+i0zUnYDaT+u6FgRHG4+VJWbaLLXY1xsCBB1Un
 npSfU6iz3pgnK4LP3K3vSyWGVXsYAuqcEKvqL6uJdZRZeWueOsvtZEc3QGbcrp5Caxu/
 8G/PdHjNJz405zlQAUIjR0QLWAx4sdkyGnEjF3uySR3q0Ti/iumHJgBWhizPz2VHb8i7
 4sW8zxugP4MWl2V3GUIB7gfhjjs6qpLfVP9OcByf+OqwnFLx2IYlBgaL0YbgohShs1Z/
 QW/g9yyEQ6iyvoxAcomemYlrVjfFrVmSvttlOlKdbyfLskVVJraQR2dTWQIMnZbXI/Sj
 rjHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796171880; x=1796776680;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RZak07hPy0qygNkudKTmUGAA+dYMRSj+K1N7zK3X8BM=;
 b=PUzP51SvW23e3bDy0aLHgYDVLNaLD/jIJPI0r0OsJDL61OohByVTsEJwNkOeBafZA7
 zXPRcT/IkXnhLcIqwFcGYAdyeU/cGEtL2zXwkLgfttUuAB0z54+LZMSZS6HjQhn5hZLE
 gwrEOGNLQ2E21xzazOQThlPS932xZrc2Kmmmku3txreP/q31mwu2VEURM6ZEZ9nAnvbY
 j+UOk+/glw+LUAi1Kj0kixJsb4dSz1E95p3mwjidxo8Po/FW6Dmi0/u4BY801OxhGkfJ
 QO8zqpsnxlIyYdY1BRY9433oj3cVqfDLejkCYuS50zISoitkF18f52wI3muW2sU9Pa8S
 U8tw==
X-Forwarded-Encrypted: i=1;
 AL+hErFWSb43sr7ESK+VRAjCw1KFSYGakL9+Ow2DVK3LHBp+bGF7Sm4p42Huy2B4M5WH5QNSkYRklZw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9clTcIlOBjX5tuE7/ForMXsA3Ieu04m0PAUbCFCWucrd4yCOLn
 hMwAHHAqKzmvDm5kEO0RTvIyuj4tV7qvuL/L/WFPsGSte9PjZonEPr6Dcd/MdMLUFRo=
X-Gm-Gg: AZFdTZcO03e7D4USFCN04dIhMEVs6G/Jvekd++g7CBScy+uxz7gQ1aLWCm9gr/9cw0k
 R2zkLb3N9+5YGrGL4q30C8Bnbh41f7rr92YXZI8CDaIMOdR7CWku7NuOQbK+8GA0jWMlZsxIUmY
 X1dQtt0ySQ08L/LruovN7VigJqFuF8cITsjmqXrar0B12HAmnaQT7jDeZVxKEnPQbLAgXwwgfiP
 uiYt0OgIF5jKC/nq8F+ncvIu7w7HHLA6YDUlNogj+eRFB0Fm0/wtTBuQoxtb2VK2NCybOISapf/
 MybdebObkSQmW6pG6xh8FA3B4CWQztaVx1lGdAuSWnrHqx1ectobpvUjQG7Qzt9v270Kkk/qyJj
 DeGgipufIce7jfr8YDHpPOxkENRbVpVsMTnK24Cwuiwi7tEuLce65UADdIAjOHchb26hwcJiR3u
 oV/i3VTcpDwYMiuwyXQ+TLuI6WMWNXG+5frKGbiXauDTIuwGEjInM2g54Dus9YhAC5IgGgrbMp1
 qJOFC7CQ6NXPsY8fyHVP3kGwxtHXpi7QJJGKLGqFXwM+2F/RtsunO8euo+ZdBRuphLSLc1nmIgs
 YH0b8mxThSIMgixBWXNfBgx2/X/02rGseX6U+jiTwbe6VEO3UEEuQC5sZ2FmO5OqkH278ALK8KU
 =
X-Received: by 2002:a05:6808:244e:b0:539:a2c2:aba3 with SMTP id
 5614622812f47-57a0c395580mr40094119b6e.52.1796171880449; 
 Tue, 01 Dec 2026 16:38:00 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:7f4f:87d:32a2:1768?
 ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a347636b9sm29363544b6e.7.2026.12.01.16.37.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 16:37:58 -0800 (PST)
Message-ID: <354205ec-8dd8-4aab-b6cb-cc80adeff468@baylibre.com>
Date: Tue, 1 Dec 2026 18:37:56 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4 RESEND] binman: Add HSM signing support to pre-load
 entry type
To: Yan WANG <yan.wang@softathome.com>
Cc: "sjg@chromium.org" <sjg@chromium.org>,
 "alpernebiyasak@gmail.com" <alpernebiyasak@gmail.com>,
 "trini@konsulko.com" <trini@konsulko.com>,
 "alchark@flipper.net" <alchark@flipper.net>,
 "Paul HENRYS (EXT)" <paul.henrys_ext@softathome.com>,
 Philippe REYNES <philippe.reynes@softathome.com>,
 "marex@nabladev.com" <marex@nabladev.com>,
 "raymondmaoca@gmail.com" <raymondmaoca@gmail.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
References: <20261117095322.16813-1-yan.wang@softathome.com>
 <179616311327.3054856.12663532537975317174.b4-reply@b4>
 <MR0P264MB73893D74737596437291AECEE64D2@MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <MR0P264MB73893D74737596437291AECEE64D2@MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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


> On 2026-11-17 10:53 +0100, yan wang wrote:
>> The pre-load entry type currently only supports signing with a key
>> file on disk. This series lets it sign through a Hardware Security
>> Module (HSM) using PKCS#11, so that the private key never has to
>> leave the token.
> 
> I just noticed that we have another series that is adding signing support via an
> OpenSSL engine [1]. There is an engine for PKCS#11. Could we use that instead of
> adding PKCS#11 signing through pkcs11-tool?
> 
On 12/1/26 5:33 PM, Yan WANG wrote:
> Thanks for the pointer.

Please use text-only email to reply so it shows up on the mailing lists.
You can use git send-email or b4 if your regular email client can't do it.

Also, please don't top-post. Rather reply inline so there is context. And
trim anything that is no longer relevant.

> 
> Both series solve the same problem. After reviewing Lorenz's v2 carefully,
> I think they complement rather than replace each other, but the choice
> matters for long-term maintenance.

This sounds like an LLM talking...

> 
> The engine series is elegant: it reuses the existing openssl bintool and
> keeps the DTS interface minimal. For a straightforward RSA + PKCS#11 use
> case it works well.
> 
> However it has three issues I'd flag:
> 
>  1.
>     openssl dgst -engine is deprecated since OpenSSL 3.0. The test already
>     skips when libengine-pkcs11-openssl is not installed, which is a legacy
>     package. The forward-compatible path in OpenSSL 3.x is the provider API,
>     which works differently. Building new features on the engine path means
>     a future migration.

It can take a long time for people/build servers to migrate to the OpenSSL
3.0 before they can use the new providers, so we need to support engines for
a while longer. We already have fit,engine in U-Boot that uses this, so I
don't see this as a blocker.

>  2.
>     ECDSA is not covered. Our use case requires ecdsa256/384 support; the
>     engine series only checks RSAS[] for signature size.

Could you add support for that in a new patch once the other series is
accepted?

>  3.
>     PIN security: the pkcs11 engine retrieves the PIN from PKCS11_PIN or
>     from a pin-value= attribute embedded in the URI. Both are visible in
>     the process environment or the key-name DT property. Our series passes
>     the PIN exclusively via a dedicated environment variable
>     (BINMAN_PKCS11_PIN) to pkcs11-tool --pin env:VAR, so it never appears
>     on the command line or in the DTS.

fit,engine already has MKIMAGE_SIGN_PIN, so we should be able to make an
environment variable work for pkcs11 too.

> 
> 
> If the community prefers the OpenSSL path, I'd suggest targeting the
> provider API instead of the engine API — that would be a solid,
> future-proof foundation.
> 
> What is the maintainer's preference?
> 
> 

If you want to build the features you need on providers rather than engines,
that is fine with me. I would still want to just stick with OpenSSL though
in any case rather than trying to support two tools that can do the same
thing.

