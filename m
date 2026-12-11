Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDED8606A680
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 06:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zssx5UMk;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=gfrx19FR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A1D29406E1;
	Fri, 11 Dec 2026 06:26:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k8qAgMyenXqr; Fri, 11 Dec 2026 06:26:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 04A8340B05
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796970371;
	b=h2jxG606yRxpQTjDOAGnwnSGNRQV4+FthwY31xI8FZx0d/p3lROYN3Kc6/tFhHGTKZcn
	 zIK2E8Z4Ui8+NUhOmE8gmis0Mdh2kiX8tgl/p/2mEKPy2xThkFmVAEozCQazcz/z/otx2
	 mWPs+vNBnfJXdEXIZsfuGsF3I7CEMiBhppY6tQ/FHbbQV2nno+EdUpqS3jp5A6K8n62/L
	 LNRZCj9ob4to7re+raO+4KqatZCYrf95Au7HURV47uDtHrkdM5LRxhZ670tPgYDWemBQB
	 /iROVLHs2gZyxgFOXKW9zuZtK0qre5rOz3g5Lt2f+g5Qk1C0DzjU7UqlrJPM9D8kT+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lw66SVGZsMnBjiOxPEAupErlSKvUD5GX8YEoTEOH0Yc=;
	b=TpnTM6k0fc0HWsx8E2qGekhYg+AYsFlOYLKDidNPkejQIbrWT5Mo2mngkQbwiyTzW5vl
	 kAhuuLlZvzoVUbWk4EsIxcryMbRhDYe6jh/7gHYo3RPzMfJ8eT4dstKcBPG+DSV9CBeYv
	 QL0rWG/IndroVhzvD/oXSXZ5m9xPGypI2HK/3UwAP8CT72BbMe7gJX2fYv1DNpmFmeoT8
	 I2qiOAs5KpT6ituOBbAvzzPlzr0tr6mnkGkb8VVKVvXhY34d+w0BDsSpGZXqzBDFHnhmR
	 7iWq/ScCDLhTY/NwekXFHleM14/7WUPSCqymQQLmqf+nMFjm41d6cR5YdPz+7lF8FNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=gfrx19FR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796970371;
	bh=lw66SVGZsMnBjiOxPEAupErlSKvUD5GX8YEoTEOH0Yc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zssx5UMkkdHvtALjAV3yZSw2QVEhIflwHnQOYXyrT1nQa+qo3YIGKXUoI7W8ynW3/
	 MEem8GnaYcbGBaxswAWRPKBH6bg1Sk2C0vx3Vxubqc7ly4uRs7adtCJvJrhcC8QrAL
	 FoAQpexp805A2YRCM7rnZv72tfdhPZyn1dCWHGwBh9PwAJy4HXwzkHe7vnMqd/Wrm7
	 1Iw/JfQmxbUekJuhARp6wpSfCbs7D3dbuIOba6PhQuCu2tB3Q71Ps7136cMfNIqFbW
	 ppEby75VMYbaDvrZMvCQq8N2XNwGaTTPEEusn6WEpwuFWzeAaG9eLpINy5KcNID2wK
	 kPqPVuDnrO8IA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04A8340B05;
	Fri, 11 Dec 2026 06:26:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 29616325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:26:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1B9BB40B0E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:26:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A6UADhMbWiOu for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 06:26:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1C70A40B06
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62f; helo=mail-pl1-x62f.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=gfrx19FR
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com
 [IPv6:2607:f8b0:4864:20::62f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1C70A40B06
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 06:26:06 +0000 (UTC)
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so2920235ad.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 22:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796970366; x=1797575166;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lw66SVGZsMnBjiOxPEAupErlSKvUD5GX8YEoTEOH0Yc=;
 b=gfrx19FR5w7uBKOc9rJoGWX8pPW3r97LDQQrZ/gTD+8uCHkn85PpRErqXgg3cxUwGQ
 zQXKH0vnXsC/rxrBe6aOsgNK9552eoi1Mjl+4VGZnw1urFfYPP+ie+rj66HmHThrLwJi
 Fn9Sr9Kw9jVtDT+EsDaKxNTfE+2ya288dJPc4Mu8E/4xG0qSwEJUV0ee8XWWXpzlufmr
 8Mt2QQblNJngNVD9iPe5UD1aaUY2eqECKZ+ydKzNbtuhlU63+/GqbxfnB/ULC0Qv1K4P
 wLkf9pr0zdisudXkMZwouvcqwPcNPwPEMbeI/rkSvZsLuF9TcqbrV53SdIhRUoNKivRn
 y1sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796970366; x=1797575166;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lw66SVGZsMnBjiOxPEAupErlSKvUD5GX8YEoTEOH0Yc=;
 b=Gu/fIFwtUfk8pee5ARib1EoVDIrkwDtduNBs4CIx1jSr5zyl5OiTkE4Dplj2md1NaL
 ReIRufDv+/jHvrnJN7k/BH6tFFN74TgNGSfOUeiBjqiEqC8pzRQegCtrmLE8KBjdfftX
 pPj034MVopFxOFv/1H1QA4og+yI39l66/WQ+1XBFKDnTeHk/IZjGk7pDhDue7adSWi6O
 SHq8922QyOyVfhqty7nlOkGQr5EzsgMgl9XuokmWtBU+4RK8YHPKvidPffAlvQaHNGhQ
 0lnO9fIEuKxNSuOpW2EVNyDzKTjF45DeIJwXURRnOileBzUh0hj1wTzH5bDzhz4WIxr+
 FTSA==
X-Forwarded-Encrypted: i=1;
 AL+hErGsZ3hTbjM+5Rbhz/17t6v3Xg+NtTPLxUhkt2WclxkVsK9ulZlEVN4I9f88Z6tW1K4ctIMoReQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9vIiozzKrqAu1+BRsopG8V8dSq0D14CM671ZHTKt7pflI9wOoL
 mU4z3o4i5Xt7/EDuk7+fGb1dGVwYYFKAlJrijDA5RcsyKOJXiH7R1NqXTpXYNh1yyUU=
X-Gm-Gg: AZFdTZe0pC7TKr+6DU53MjdCWiO3gohOz67fFlm+ekytr6LVyeE6kwNfVuuW4h+fMrc
 /RmYWwZ3BRauGrPws08z+grPrxFSKEFLLQHiw41028i/FFvsRS+0btGSzsW15l05kPwN6hAJQ9D
 uGKqpLAa6ZwC9UfNgAO0MW2qPeo7wllwbkU5ukjIynrv8YeMHO7b2gmESvdAzu1qVddZHRX3XKF
 1A3Wqkp8Ur4Ry9IKztjlwTN0k7YtPzgd4/o9Y6ozS45qlcp1V1bjCJ7Kti9aa1bWjVd2XrKRuS9
 IB4W3if51nMAXnwUni6i9xEvcLDqDCMvk/tNJltQ9/mbb+hkjpbhgFk+Yu6M7OVTxChFbvJ4AoK
 l20eXxrNWyK3I3IzJFGkzdQjeL/SR1hwCViJ9G0jKWcchD7yLNjzMwZB/PDgPxxSw/sKsPtk4/M
 DA/2Hs57FvOKTWNpSxo0pkwRY8VZ0Pihlqvi/JfU7XIOipC5X9HP2GhryVTaOVDXKKwP8yFaR+P
 EdCjKGq70iU6IpsbJ+tUDprEnTcZ7Wm6hWJbKpiKyjS6rQ5cpGdlkc7S92oVBf9pRhE6mDfEWgh
 CHPPglEVg4QNlxeIffKHPHwD/zLZ0f5qCyCW8q+OItJ1DG4=
X-Received: by 2002:a17:903:2d2:b0:2f3:e984:8a12 with SMTP id
 d9443c01a7336-2f47ba131f0mr16391255ad.47.1796970366266; 
 Thu, 10 Dec 2026 22:26:06 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.187])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a9524sm8960005ad.56.2026.12.10.22.26.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 22:26:05 -0800 (PST)
Date: Fri, 11 Dec 2026 14:26:01 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Conor Dooley <conor@kernel.org>
Cc: Jamie Gibbons <jamie.gibbons@microchip.com>,
 u-boot@lists.u-boot-project.org, Conor Dooley <conor.dooley@microchip.com>,
 Valentina Fernandez Alanis <valentina.fernandezalanis@microchip.com>,
 Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>,
 Yao Zi <me@ziyao.cc>
Subject: Re: [PATCH 4/6] riscv: cpu: mpfs: enable MPFS RNG support
Message-ID: <axuXeRDDlmPCKbz1@lliang-1876.localdomain>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
 <20261207102247.66878-5-jamie.gibbons@microchip.com>
 <20261208-unexposed-mammogram-c071aba1a0a7@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-unexposed-mammogram-c071aba1a0a7@spud>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:06:47PM +0000, Conor Dooley wrote:
> On Mon, Dec 07, 2026 at 10:22:45AM +0000, Jamie Gibbons wrote:
> > The hardware RNG is a SoC-level feature shared by MPFS devices, rather
> > than a board-specific option. Imply the MPFS RNG driver and driver-model
> > infrastructure from the common MPFS CPU Kconfig so that all MPFS
> > configurations enable support by default.
> > 
> > Keeping this in the CPU Kconfig avoids duplicating the settings across
> > individual MPFS defconfigs and ensures future MPFS boards inherit the
> > support automatically.
> > 
> > Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
> 
> > Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
> 
> This shouldn't be here btw.
> w/ it dropped
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Hi Conor,

Thanks for the heads-up.

Hi Jamie,

I have dropped it when applying the patch.
There's no need to resend it.

Best regards,
Leo
> 
> > ---
> >  arch/riscv/cpu/mpfs/Kconfig | 2 ++
> >  1 file changed, 2 insertions(+)
> > 
> > diff --git a/arch/riscv/cpu/mpfs/Kconfig b/arch/riscv/cpu/mpfs/Kconfig
> > index 8667ee6df64..2f1855019f3 100644
> > --- a/arch/riscv/cpu/mpfs/Kconfig
> > +++ b/arch/riscv/cpu/mpfs/Kconfig
> > @@ -33,3 +33,5 @@ config MICROCHIP_MPFS
> >  	imply MPFS_MBOX
> >  	imply MISC
> >  	imply MPFS_SYSCONTROLLER
> > +	imply DM_RNG
> > +	imply RNG_MPFS
> > -- 
> > 2.43.0
> > 


