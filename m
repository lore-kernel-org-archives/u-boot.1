Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FA1606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 03:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hLPNqPVJ;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=PAFm53xB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA10840B76;
	Thu, 10 Dec 2026 03:53:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pK4eb1xXS1Fd; Thu, 10 Dec 2026 03:53:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1926140B6F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796874825;
	b=MkSnnneKsK7tEi95rL3oM8erQdxcvmanqE8OI8axd01jcYacZRRasLAfKVViTlXFknxT
	 OLkp0cNZi58DYXJG0iqosm+WMT3SW8Dj1SwaVqwcE4Gcgea9wIqUTNHpn9joMaXTPNU6B
	 0s2s9y0GTrjZBFCH/LOs2LRhx3F7Vjh1zgYQuMVfSqM9ZidWtLVFxQTI9aqIWMnEeMTzP
	 EQYYrZRC4/9cyqcODe/xCRlqlczcj5UchjHSaDoc5GCta4+FrYZmfWKa9YIzsiFldQHsl
	 Cjt9rcrJpbAPWOdtuHeUFlAAsxuhK791T2s6wX3bCt8IXHMy8Lg37SvHnEfhGpa/Udw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796874825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nRRXM9IHOO25Qmx5OcKGjDwVRQ0aUFtQGTrVqF4WaK0=;
	b=bdpj2iCkpQr3vITMYcgPjRDNDaYvFw27pPwknIikXCmfpzS7uFfX8L5Ovtb7XERhrh2D
	 YmbvobIiFpxW0PIcdpGOtu0l++wj95PciJK42e2Ef22ClUQqMbvb6lFqTe5BI/WjDypCA
	 Km87zt6KayP5JNIHIXWn3XFWvUIqF5ipdqPkVP9WQ+lcIa+gRQXP1GHI50hs7Lkn8g4wb
	 bUkFeVDJWA5e8D9h7na2dIpqMuTwj426fUpgLr9s1otx1P3YbqIALyv0hi2yfDn6jxpBe
	 GX4u+3d1Pe1ZDqOBygA09tReu+IVMlG91EKsYcmEjwu9Ku7BFTD48Vk8SI1ykYWWhXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796874825;
	bh=nRRXM9IHOO25Qmx5OcKGjDwVRQ0aUFtQGTrVqF4WaK0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hLPNqPVJapo3rEEGl3jD7xCqd6TdT7tSxwW0pGN7btaTWDpczGwdRUPYsdUPeFtfN
	 7Ox4ebfZkjUIl7JRza7z6jgmGGmB59YJJaUYn3ltgMQLuKXBfWAn0uOEH+rWGGcEqt
	 qwPVI/jt4Gqm6ofJyqpu68RC25eXJCAs8wVPGGNswWHoSPgQV4N1qBJscGdjrKYKn5
	 U9orAlxEcXKWjlzFCg1k6HRUlRbOFh+VHeZOOwCTI8n3DlIuAZ9N6HBJVPgvCHWaTH
	 zUV2hNRRGuj5kVAyuSWMZ53TlHaTvk//2FxmG30kFCG2zfgmlRZkNIDXxyy9/K7h+h
	 Cfz8Z30qlo3xg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1926140B6F;
	Thu, 10 Dec 2026 03:53:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 743EB762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:53:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 59CA1814B3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:53:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Y_hwI-DOlab for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 03:53:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 69399812C3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=PAFm53xB
Received: from mail-pg1-x52b.google.com (mail-pg1-x52b.google.com
 [IPv6:2607:f8b0:4864:20::52b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 69399812C3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 03:53:41 +0000 (UTC)
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cded697ba49so671038a12.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 19:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796874821; x=1797479621;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nRRXM9IHOO25Qmx5OcKGjDwVRQ0aUFtQGTrVqF4WaK0=;
 b=PAFm53xBCnrEyBklBCnL2B8iUseK2HjwOSwZYCkrHnJzvswuzKIb2cpHCOnpeCq9NJ
 P2di+nkrYBo6LZ4Pk3th0235QyN92D7U+fnOMBBeUR/vQz9JiLlGGGC+y4148pN0vIpQ
 IvjEbMrYqS6IxYlkd4g6DJSFAxXvN4HYbco0LACSXOQH408wCi8KPhhT27HH2Lvu+ldr
 uwoGkqXucZOOk1pjPuO/YYq1IqqANUK9It3bR3+Zb/t716gnSaot3WJSPuImXh1TgUdn
 VSpMgjvMN6GsqVt0wjY6seJ3nLxhhCxekjfT1sIY94Zajxlz48jJmgrc+FBVvoePGrVR
 /hLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796874821; x=1797479621;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nRRXM9IHOO25Qmx5OcKGjDwVRQ0aUFtQGTrVqF4WaK0=;
 b=hysDc/IQjqUehDY38COimmZJ+m9mESWd4qrngRPI+OFUQ4Gv3Vp1kHxH1xqTKBqCPL
 Pzab0zzW4HRXmqcspAC8VWFcG1appfxpyKxIGXSSd+UUnRrgHMxlfRaNIfljijXUFAMk
 oKpjfPNSULRH5NINfv1f6ig9NCHcG1xv0mJUxRIQv+5npSOfwrfcsm31Cq8yRtdfslvt
 r3ex/H7jWIbwtPprjp4wk29pWz0FAskA2xhLzWvn+TNcpLFaFphXow6hUqmurOUcCOn3
 +nqjAvJfHiQSIutMnSW+ingsOzBkon9oicJC14+WqI1oToZTeuZlRobqLg/X3ehlFpCA
 nucQ==
X-Gm-Message-State: AB4q+uHn5EWeyyvBz/haaD0s8upEMJ7+q53KueXtg6aArIqLoDV0hqA6
 bTALmnHeTwT6S7LDrtD6IXmMqpR9iPTGbi5iZ8nJQov0+aV6AxhhPoNHJsuSNPcXm48=
X-Gm-Gg: AZFdTZeUKmm71q6s/9etoScbC5Udj+MJ1HyPvkPypZC0irBmK8SFq2mjho/Oaw6F/Mg
 c7bbZsFs1w7eOajZBy5zvn7llb/nB1qJe09RmS8YVg50BQbsJmNJsSHVN63VV60IJEXDcQONJ0e
 KXA+S9VB4H7/Pm/5h+0HLxXzq9zCcOBCQ2jrh2Vr3VzGHRerWGnD8v4crbm06XRmk+/8eINX3Nl
 KbZOklhVKFEq2CtOz0AeWOnJst2deKYxhaq8NXAj4aFpxkYFaI77DioZUri8AVjdw5q4yVtLAsF
 ldE8uiA26ZUGK6iQMrD6Sm7vxJf/h6G9hgYvT6Rn/an/W/hmKOFnrnOhdn9MWWofxEZoyRkCvyN
 wBc7RgfzHoDmrLAISLjqnnLwV3ftjLHBqZXxbbyTnzPDYoSbo0QMTD+r0QdG4C2Qemu+zKvpHBG
 Ff40KlSO1luKGZ4VAYQQD1bwZhEct5hwrFRBFHQPeRCr0UhyICMIfpEHmVKnT/m/MAlS1pb3Msq
 jgvKceWIpHODtwbXRExDivtBoqxbtyCusHt+eVLRBVaJJEUVExmWHpLakdWskOESEYlptANIz7f
 3o8uHdsUV9v0lWmzzAeSEcvewV6ym9J7m+ZDi/pq/EngNw==
X-Received: by 2002:a17:90b:56cd:b0:3b7:e5f4:2321 with SMTP id
 98e67ed59e1d1-3b86f2f23b8mr4939690a91.19.1796874821299; 
 Wed, 09 Dec 2026 19:53:41 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.187])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8a055f9casm1211895a91.14.2026.12.09.19.53.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 19:53:40 -0800 (PST)
Date: Thu, 10 Dec 2026 11:53:34 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Charles Perry <charles.perry@microchip.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Rahul Pathak <rahul@summations.net>,
 Anup Patel <anup@brainfault.org>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Romain Caritey <romain.caritey@microchip.com>,
 Mame Maria Mbaye <MameMaria.Mbaye@microchip.com>,
 Tom Rini <trini@konsulko.com>, Rick Chen <rick@andestech.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 Michal Simek <michal.simek@amd.com>,
 Conor Dooley <conor@kernel.org>, Peng Fan <peng.fan@oss.nxp.com>,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/8] Add support for RPMI to U-Boot
Message-ID: <axoiPgxvuxQCyMUN@lliang-1876.localdomain>
References: <20261113-rpmi_v4-v5-0-6787318ad186@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261113-rpmi_v4-v5-0-6787318ad186@microchip.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 02:42:54PM -0500, Charles Perry wrote:
> Hello,
> 
> This series adds support for RISC-V Platform Management Interface (RPMI) to
> U-Boot. RPMI is an OS-agnostic protocol for communication between an
> Application Processor (AP) and a Platform Microcontroller (PuC) [1]. There
> are some similarities between RPMI and SCMI.
> 
> This patchset first adds an abstraction layer for the transport
> (UCLASS_RPMI), then adds two transport layer (SBI MPXY and shared memory)
> and finally adds one client (or service group in RPMI jargon): the clock
> service group.
> 
> This series also includes a sandbox mode for which the RPMI transport
> doesn't attach to a firmware but contains a simulation of a firmware. This
> reuses code from librpmi [2] to create the message responses.
> 
> From V3, this series also includes the "mpxy" command line tool created
> by Rahul [6].
> 
> Apart from the spec [1], this series reuses code from the Linux SBI MPXY
> driver [3], OpenSBI shared memory transport [4] and Linux RPMI clock driver
> [5].
> 
> This was tested on a PIC64-HPSC SoC which features an application cluster and a
> system controller with isolated address spaces, hence the need for RPMI. This
> series can also be tested with QEMU using the steps detailed in the following
> section.
> 

For the whole series,

Reviewed-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
