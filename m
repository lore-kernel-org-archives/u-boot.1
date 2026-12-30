Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D1D606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 01:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ECOQS6lG;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=NdOqTFTA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3094660661;
	Wed, 30 Dec 2026 01:10:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zJb6-zVlChFx; Wed, 30 Dec 2026 01:10:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7878560680
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798593006;
	b=GWKFQf0mp06XM1q7I4+YjPl2AJcEBNwl/aUMx5fSoFC+LCj+hrAWbyyff5E1ueITdN3A
	 poMnyWtjwft8DXaxow/f/P1REdI0Pqu8M+5tjPqWYowjYIj7JW5GUOVEGqXAE8EOTzE8m
	 wlBfgdoMnSmriqS+BrpatLv5K+Xsodsjbya0ntFdxL+T2Au4rqi/SvT1TMUqrtUwFsG6q
	 0vq4YzKx12wSGtM1SjdzYuoECszHDRnAXhx4pD0KXBUEYqOE9PZwHvIpDkVawyjNkkPPh
	 Noc3tS4sNHA+KHkffPl9yYYlSUqlP1WYEJyBDR1xFZUxj/rIzwC/bF+X+v5Mh+1cNGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798593006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=PWdTU5me42DKpS9syUVERt5G349EP5mPYkfz+EvusHw=;
	b=JHkTtG+PhQ9YRHbRqylwBHClIOdKBGn8P7qY24K+5gDi1HBTN0GmhdDI4YjV2H6vzgU/
	 04i5xT9916oGuuAjvoJRjre+MPaqwXJwmE+8sYPoJju2r+c2cbd5hAK19RJ18+/E593ox
	 9/GANTCeXNVF8EcV53Ke4MCB0cf8SwAEYtyTf1Zq08LbfoMJXXpCG/FpscvWejP3Jsrlr
	 j15ot3PdU0uwXxHtMvNELZtgD7rRY/p2BQIRasd9o8vlhHMFv8Vks/VFx8bmSqxWVeNHt
	 bWFSvlW3jn8O0phr2d4UzVFy7be1hBJF2X1r/V0Nwa0QxrCOm3xhFu1fXvHlAxGEjuQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798593006;
	bh=PWdTU5me42DKpS9syUVERt5G349EP5mPYkfz+EvusHw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ECOQS6lGrEoBitIlqr9UfEiD3ewStGAqkuHVc+HRMpueNj150UQaH2bnuutDIWwFF
	 i5/jkapuYPy+JUaKm6C3g/wy94YbhwK/VBKqLvgatiM6U5zpbQ77FEyNMV7uP1xn+3
	 o64b+XCqvqO3o+kMCCcgqZFr8xn/ek9K9mPiBkGA9Qe0JFXHBX7UfL4OwzafTnMC4R
	 Jy4gJP2M7F+LPDbb4jKJLlpheR3BQwrj9xDIxII4UUha/4T6R6NaEd/f3UCBDgohQo
	 gNANKBEz/F4IbJp/3bFocevVQyBCGHQlcvZVmWkzWYwkZfAvekFzi+pgoOoJCaNkEH
	 uX17hWWDiheDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7878560680;
	Wed, 30 Dec 2026 01:10:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 474C4D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 386BC80863
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8HMcvTYU3LQX for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 01:10:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 78E6B80835
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=NdOqTFTA
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 78E6B80835
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:02 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-75badb9eb2eso277526eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798593001; x=1799197801;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PWdTU5me42DKpS9syUVERt5G349EP5mPYkfz+EvusHw=;
 b=NdOqTFTAc33NjfbIoqkCY+rHmsmUh400D7OwkUQ09mku0XFLOfYz1yuMAoIIX+A1ku
 moCl1somypMTaxeB/s7wkpk2efBv3VXpFIwZ86uKsdS2vn5A3Opc8Z0YORuO9k20EfXQ
 hpzPBXur2vHNwIQI9++/O5BDpdpR5Xcq9YJVs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593001; x=1799197801;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PWdTU5me42DKpS9syUVERt5G349EP5mPYkfz+EvusHw=;
 b=b0vsVT27I+d4eR/HbpFB/c+K64RjnIrpxz8DFqRyJ0rOiqc0NbPEjKflmtREJVuaw1
 Aaky/6z+vlTM6mTX/q/8xWAxf1yLgAOLqQI0OkTnLBHtyLr7/k0zX0Q1L/k/vE4Bu08Z
 LsjA1b5o1Kp4JBIl3ug+WEMq0p7iQ79vdzp5EsEhJc86vSMRhl+lOrc0oKFA3uiu4B6s
 m8l6RTJ0cmGKq82yR6RqI9D1Ectr2fju5DvxGUEl29XORQJ7TNMKr6HXdTqlQsVGMxsv
 EUhxtHEw29SCETl1Ku7IYSjUIRaQHVOxfoCWZY7LdrZHVKJvauv/f4oMooN2dndnouvy
 HIyw==
X-Gm-Message-State: AB4q+uGIPo05pBZISd9FyDwQiKsNYulySXFIcdH+ujlpZZwQyWxd5/G1
 Wk9TTNZ8fzvGvSLovdADLkq8ynWXySC5gy82oyJ2kob/b1vGxvxm/yVQfYG9tjzsUOM=
X-Gm-Gg: AZFdTZdtvXhu6glB8X1gklKudrWZv4KyOvk5ogK04u82bJbD2CYkSQFRPbrH2gZc6Lz
 dtFvAW2Oh5efllibxqCZ9y3wNT+TTqn+j5k5bAO2vwkUXSkqr9XbF4CR4MM0nLZXLLbXkMabcfy
 TN6wzV61PYeUxryn5EKsKPEAv/GrWsrRKbVfeVl4OHNPB2Fv5p1mMR4M+MK7WtaoT7mwaY0WkLM
 ovGk0zRMsF7+zhygZ3wCUOp69vVBrXPJRgrAnICgj11n+D3dY5BROW2ISfkBXtu7nY/6d2G1CbN
 4FE3G6cHPT+m0QoCutvcLMN8FicdveHZUsfgLbRtRWA4FW+R4HmX7wjbK1cY8clVALMmH+unVrs
 I92IjDkHl2VNR0Hk0xtrFKWszSrk1F6kxWaDYz+9ubMVCsfkYifQ93YUcmfyhi21mq6q6GTWIB4
 5b2JxlfvpX26HJS925sl/x+D/jUR+io7aw7eWYRBRVd7sTLCHId4fn5YZPIPcFBgyGno4OmqN60
 atWHf0UFQcEV7GF7SsnfASMlAb1C3SHFVCEFQdLQkUeO6bPl3Xo8eV88j2DeDew3EDIVL3FbplW
 1EnSeWQQLa3BG4rrBGMVDaretpzTZY5Hh1YWO8A9bJ/M1S0Q+h189y98BTFyG6K6f9oy2y4Pftd
 vPtFZBE/gGcJxPO0Jcpem/u0iTmLCrXWIAVwPSyfLTJSGC+SRZhBOVoofcx98hvvFyEw2YvcMTB
 Ozu1TXZroCUGBJXpse0PtbDgzPesKQdSw2VzJQnpOTxtCkfAVl9LY=
X-Received: by 2002:a05:6820:c0d1:20b0:71b:d1a9:b0ac with SMTP id
 006d021491bc7-73ac40f9444mr12895687eaf.25.1798593001690; 
 Tue, 29 Dec 2026 17:10:01 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6735cd73sm25524839eaf.5.2026.12.29.17.10.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:10:01 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Julien Stephan <jstephan@baylibre.com>
Cc: Massimo Pegorer <massimo.pegorer+oss@gmail.com>, Yao Zi <me@ziyao.cc>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Greg Malysa <malysagreg@gmail.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261215-dockerfile-add-inkscape-v2-1-2fca034f9237@baylibre.com>
References: <20261215-dockerfile-add-inkscape-v2-1-2fca034f9237@baylibre.com>
Subject: Re: [PATCH v2] CI: Dockerfile: Add librsvg2-bin
Message-Id: <179859300038.4103156.2745134551270411639.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 19:10:00 -0600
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 10:58:40 +0100, Julien Stephan wrote:

> Upcoming documentation build fixes convert SVG images with
> rsvg-convert, through the sphinxcontrib.rsvgconverter extension, for
> the output formats not supporting SVG [1].
> 
> Install librsvg2-bin, which provides rsvg-convert.
> 
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] CI: Dockerfile: Add librsvg2-bin
      commit: 56618cd39780a4f338a65da275945b12687a3718
-- 
Tom


