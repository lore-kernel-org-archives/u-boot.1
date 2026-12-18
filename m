Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051F8606A31D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 01:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hqmWDv04;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pIXTO3Pc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F14360B7C;
	Fri, 18 Dec 2026 01:03:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id exu4R6no-Vgb; Fri, 18 Dec 2026 01:03:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9101460706
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797555783;
	b=f4vxNZnowrosrAlqNIQVDzg5LgNkFv2650mTh1sKlWM5MRF2Qxizcs+RSy6WDWQ93mRH
	 PmP4uCOIuTf8ymjyfkr1z72h1G1mbOx2NkWCUxyiOesedYZrH2dGT0TjhM9q2znQDIDt+
	 xmCTi8vNoAJDL3Jx0XScYu9HGvxxY0mh5gWKNkHN1H48el6OC63LSgQ/uJiVJjqslDv5p
	 EtHdh6YBn1pXIxdIo4dOPD/Qw7yhQ7J8QbT8f42xqDKt4coPMWNfP+llncTidoQKz8qjv
	 Mdnpx+0XjROPtWJTiBvnGhUS0sUOka+VL19FsDwPJcWAT22H2gQqZdoo6OXdzNPHR3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797555783;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rUkzQOc7ederEBKa/wA5f4N+GUm24VG1CGSUbYJs75g=;
	b=I3WdW9R05ECGKPS/HuiTSOeHtHdQA2k55kZlZsCNCyy5dyWlBBVZFPrcg9nXTJ49Bsfp
	 fQT0dMNBKvLcOfLuqKA3fA75m2lSw65NRmjEfGanYKJE7YKrMvbzaDXZS90ms2pZA/PJ6
	 TN37/GPPwXqDDF4LRfjkdUKewQf72jl4BgSFhxugPbxC55VtZtu8BGnRoNRbqcfVxmvrs
	 9Yo8eqi2x15dDnDDvnUM7H6ybZmCn+N/VcBRBiy4XjzYiyJ5kkNKiqbJbvGyAOXtsPYon
	 0SbyxwXlk1rKhEY7nW7WbSYP1B6CKvF/aqvOwoSe+Yam/GDK9UCfAbW8Ng05lc8p81Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pIXTO3Pc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797555783;
	bh=rUkzQOc7ederEBKa/wA5f4N+GUm24VG1CGSUbYJs75g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hqmWDv04Io3eTWoz5z3Z6mz1cwCAMNnn5T5cq0S3i9zC0ozuhl1beLa2+8BMbvAdd
	 1vmppA4TZIPKmXPATFacrJZ2/XU3ZO9Ci4sOTtnYZXhC9FFPbu/asxIkpHWDXgELL8
	 0LiDKH/8qN1c/KwUK5ljv9jbR/uY2UMX9kwwVxMyQNCu2TjBb2eGeQlTvyY0knJm5x
	 VU2qebuLQ+DNvX8+uM+rs2/1brMkLuGMsY0EcC3XSnX4J7iZS/uVGVvfgDutvt+y67
	 H14fcYOvN5Yg7L2jJTcVMKQF577CIExbJYY6aml+tncVvINX+92pJHn+HNV9XbiiTL
	 VoSFFmySepbLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9101460706;
	Fri, 18 Dec 2026 01:03:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B85C52A8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 590C860706
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lQpt7slzyg2J for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 01:03:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A216A606FF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=pIXTO3Pc
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A216A606FF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:00 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-71b47eede22so1167315eaf.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797555779; x=1798160579;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rUkzQOc7ederEBKa/wA5f4N+GUm24VG1CGSUbYJs75g=;
 b=pIXTO3PcjhY6Rb9NR51Si9ECHyi1OSUIUN7weP1NB1SIyJPNU7xEjdPKfdA19s92U/
 fkHUzQpKLwprr8hobc3hW54TJn5msyMau62dg/dX9bBZp6trnnWh6cfvH+qD1H2RXQ3v
 bcU7F/PF1wpFgYRpd5kzp9n4EnfqEOZCDyGEQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797555779; x=1798160579;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rUkzQOc7ederEBKa/wA5f4N+GUm24VG1CGSUbYJs75g=;
 b=aAgQzFwdy/kCvw8cO6Y57n7ULbURqFmQ16qSkV14GFnS22VP1WgFwwHTr+rau2kwkC
 vVtLlpuuVDEDPVnvAYLpZLYX+4+YF3V7Qyc0tMEj+v8d/O2F5hd/ZSsC80CoThqSWcLI
 DCcKEtxrSYlq0mHFs/7GhbYeObcL1pM9DQyj4GOALNXv622/VssDdnRnw+JFnyTl2uY7
 5BCqUn/jA2CyDyVf8vmLsm/vOeIU1CgYMg8tJTpdOTCdwkQHXCeKjCxWJ4TqtlTB4gqG
 HG8S2bnX7GfuEZcjr29ob83J7ShOxmhssuKs85moxtw8vlssPUQBthFgJ01uJ5JcAGcH
 iqRA==
X-Forwarded-Encrypted: i=1;
 AL+hErGGCd/g8y+maim7KzLoS+0Biq/LO5WPi3TGZQqieBOgBt3/KLBMGmN0sOXvpf+l8Hbu2C+77/A=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEEy6wfoWvB/dxbSy3x1MgmW5NoMAVSA+7bUk90bDkWogC9GlFq
 Huh/lyASPJVezKOW0+MLEwK8AuGa+W7aJb6Bj7lwO6Vsk5sd6G5Z1rSlMsUN5zcfiNQ=
X-Gm-Gg: AZFdTZdi2/XYEb0pIkxxJdQ83Ju39pI+IUOna8K/RFKH4moXEx8FEjXRHmsqqYrJuIa
 gYA52BhU4pCobV19bqlUhiHXFcbLZHdATKDZ2aQJQfRYIgJC3OrTeD66+UQV5qqMSb93V7oDjZ5
 q8P01wFnjwF+UpAoBqPCDAHn+f9U0J6KjhyyL2MpYJtXFC0HShfC9RaBw2bWvWkpyBMmCJUGIL1
 Y8jY8ovlSuAH8p0sWVFrnNQps+Hz+Y6CQ6UMV3xx8i7K87luuCzGNgJ+Lzfnc1R3t0Vwsyi0iua
 tEM9cqCNQy6uAlvmbkF1bbZGBuwuOE5ACP7tRWH7Ef19GN3CXsKAakjgbuAtGoDXNAstrCtxgzl
 lo3FC7nZ0UruEnF4smRPlT6D2j1gvTO7hWqg78uYq5OhapBRkZdXfbFgY7JCpMJdAliItOQ3fm7
 sCMMuQkJGuXhxP6tODPdkZzE7mpe2XVsgPCM664cTDrSjNiT+XoXF2xIlu8yTi5BUAnukogSgYz
 dN+PB9CwPNj1bIVsMAdxWdAy1OXVJX8NdpC4Zie+5vdJIdKnk2nmXBCleL1wvUD9O1BCwayLrkQ
 mUIDeRz912gbVTK6tSnfXoEh+l4n9Z28GYPveZbbhtHIE2uNHo/pbpVymKyPLFGat3sQS1LCrRl
 Eqx6PUCVYVLi6RNi3sCc/RMC88B4OKBIzKQwWHCamu2VokAcLGx4Cwqz83QfqV0WI/Z7iMxOoro
 53jNvgg3uWHUZvXw+6dDCrHKiWf3SimUudpBlIKhiil7BttAacVKZgIJKm4aWUaHh+qb9XAMWX
X-Received: by 2002:a05:6820:1628:b0:71d:ff99:ba5 with SMTP id
 006d021491bc7-725db9c5fd2mr2761818eaf.16.1797555779386; 
 Thu, 17 Dec 2026 17:02:59 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bca08b7asm9135443fac.15.2026.12.17.17.02.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 17:02:58 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Nishanth Menon <nm@ti.com>, Robert Nelson <robertcnelson@gmail.com>, 
 Andrew Davis <afd@ti.com>, u-boot@lists.u-boot-project.org, 
 Francesco Valla <francesco@valla.it>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Vaishnav Achath <vaishnav.a@ti.com>, Jayesh Choudhary <j-choudhary@ti.com>, 
 Udit Kumar <u-kumar1@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Chintan Vankar <c-vankar@ti.com>
In-Reply-To: <20261124-am67a-j722s-unify-v1-0-19a83f16d38a@valla.it>
References: <20261124-am67a-j722s-unify-v1-0-19a83f16d38a@valla.it>
Subject: Re: [PATCH 0/2] Use k3-j722s-r5 also for the AM67A-based
 BeagleY-AI
Message-Id: <179755577799.1271981.1007863558825867233.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 19:02:57 -0600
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

On Tue, 24 Nov 2026 00:44:30 +0100, Francesco Valla wrote:

> The AM67A and the J722S are the same SoC with a different name for
> commercial / market segment reasons. Drop the AM67A-specific dtsi and
> use the J722S' instead for its only user, the BeagleY-AI.
> 
> The BeagleY-AI gains the following fixes / changes:
>   - DM2TIFS secure proxy threads fixed (22/23 -> 28/29)
>   - DMA setup in R5 SPL now goes through dm_tifs
>   - A53 clock raised to 1.4 GHz (the default for the K speed grade
>     silicon)
>   - HSM can be enabled in R5F
>   - Main clock is not set anymore (as it's set by the ROM code)
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] arm: dts: k3-am67a-r5-beagley-ai: Switch to k3-j722s-r5.dtsi
      commit: ecbc44106a9287d317abaedfae58aa90cac88aae
[2/2] arm: dts: k3-j722s-r5: Move DMA access configuration to generic dtsi
      commit: c2adabbeaaf3d5b1210232370ea1531710cc68d9
-- 
Tom


