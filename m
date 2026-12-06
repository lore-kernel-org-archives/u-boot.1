Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A36606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 07:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kW2GQSLV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaQt2GoB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF9A980F5E;
	Sun,  6 Dec 2026 07:15:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q90BIHRWW5qq; Sun,  6 Dec 2026 07:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 521D680F61
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796541331;
	b=lERDZ50uSqYwE5D3pdR4e7Zo/dE7MimwWmOBCgpTtirQKmEylys8uYGXQiUy+mXgZgd8
	 e+qqkeFZszB/HYLW39B+y7wqQ9k9fT+EadwQd784W56FBdFuFLUTYshSQWQO8XMG+goiJ
	 l4YMHeuv27FdMvBNqd3RgxVOklVoTkEcxqFgN0xhXIRmgItqWp4tkGmHl3gqEHDeRxxoT
	 o5nD3+cQVASHeV2DoNxg1Kja1JyTOY0HruPMR8sqyonqCoVVaKHu9jznutAl1ivZLiGQ9
	 bUcFjJOb9lPJGDnoW+E3HuBsolEKB6v+Jklo7TSQrFokyniLntbvYV6wFUJgv7+hMQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YCoLWsPfn27Q5UxkQRBMwGz5uCxfrO4E4c/PWnq7ytg=;
	b=tgskPzahnkMZWODrGc/WASES1VMv7oyRB5b3JjnvlHtXa38Kr4GOlcrww2x7Wbuxxpzn
	 my7j82A60HTV30HhfEXPU0xWcD3lJ1bSB3JGX9MgfMTqtbHEZ+N0w8btf7a/MBodpc48a
	 j6logMYtgl7x9e5iy/GrY0wi7iaA0mVhUGCMBHMSJnvUzKORCs4wKm4QJPPz9UTyzwtEg
	 cLrV0kHGP8qq1Id8sbmhjJq6PS5g+SXofLGs8Vq35mtW/QuSYZA6azxLVoRwiuVBc0ER1
	 UTTCfkwanyC+6Nes2tipGj7L+Fb0cvbhoy2RFQlgUkO2oFKupNWMQfr4cQNfj6PgVWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796541331;
	bh=YCoLWsPfn27Q5UxkQRBMwGz5uCxfrO4E4c/PWnq7ytg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kW2GQSLViu3XHMRQAZgYjIMatmWJEYpxCWy2QMFCZmLEp6fSJKEudU4FhWCbbr3Ug
	 QE11/L3NL/xzyNTho8As4yD8EdC0TxdbE72hx9dKy3M9/ys5M/S8UO3YkcLGMVwBjU
	 G6uEd6xqlQaEOGxpDDM11QYgUHez9nYmO75+REBsG3jkyxXyaOgil/koFrH0jKQrNG
	 cZZVHjvQHPxhaeM30M0at2RNG+fd4gVX9p82SiMuuTcGIddSg2yCuIqrvcCyYpRuDr
	 prmwNz53wKr+YEffHAC4o6oRpKJluFXFjNV7TH5tngQd6GzIcpqIbfqqm/HObDj0ty
	 25BW7JXlNgvYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 521D680F61;
	Sun,  6 Dec 2026 07:15:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 004CC76B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 07:15:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E618560619
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 07:15:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 791TvzdSLj9r for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 07:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D8F3960612
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OaQt2GoB
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D8F3960612
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 07:15:28 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so17673125e9.3
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 23:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796541327; x=1797146127;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YCoLWsPfn27Q5UxkQRBMwGz5uCxfrO4E4c/PWnq7ytg=;
 b=OaQt2GoBeCNd5pGcjkkBwfjf2Qf/q0COFjVkH8EbRTjpHXT5Z3DGV6yFR72d0QKE8u
 KcJ5lp4iGM2hTY6ttnlfQwnZ7lIpPva+YEwjKARFAoVIK8xZzpDSZDblEenyXgJ0e3k1
 CNAonomJgecRraBq6Vecp8TGItWt4m5s1ALBpvgS7PkSszNtF/h39vOA9zBOdqfxNlOy
 jQqAxEnGu8CiIYsoa/Ljz8bzSwZvDczJtI5QJAOuWk1ujlE3G2Eb+sYcJY0sXZGlfOL2
 uHEFt7Dvc3Zzi1CQz5SsE8/it4OYu0KQDdsW/NxMQXKnZ9gjLxYJDkPZMokPBJOb6W36
 /qmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796541327; x=1797146127;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YCoLWsPfn27Q5UxkQRBMwGz5uCxfrO4E4c/PWnq7ytg=;
 b=KnOsM4CExbh/MyRmT1y202f0o8X0Kcac+IEv9O3VTrClmnpOuOVM2lLn8GuJUpvDRz
 Aca0oyO7Yw6oDpMToTarTXQurRfjWSzhNqrQs9nk4cnlUMPOCyRV/6PduEd3I6UMw8Ra
 7xTKNPpJ1FtcGhzq+E26yu3lMxchHr9pJJ9fx7IDulgd5l+E7fVKIsndSRYRb7EIqqsk
 7BSrHWCcmnqhQ6x+wXbwZmisNZApRuc+frbUR/IoS53R5YkbYZkzw+q4PdnVw0uNWUyz
 Z1K50e9Z06fbgi89jgHM9mXxAznJRAODvHQ0BdJTNvtVuIBCVyRwkiqxdqABElTbg1EQ
 ZkNg==
X-Forwarded-Encrypted: i=1;
 AL+hErH/0qnWVvzT5ZN7j4nqb8xN4KmTeFnFRTJ4cjnNfbL2USyJh80q0P2uTCuHiVHQSoT8wVHRbWE=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+ZAADPsKArIVgdAQlKRPLiPO6vgUJYaJbHiv4+XaNGooof9qSU
 l7IuAvimJnP+WbotPZRyMwtOxgcL9vEdw2475OagC6y4T0gO+odVacMf
X-Gm-Gg: AZFdTZdA0f36KKjvhS8FPtrG8w4mSiRfJ95wIEyy3gVjFkJxOgMVA1MzbCl8l66Zz72
 7ICUbsGpJH+atUKwVKRlFy89VpIflUn0L399GfYGzq4MNv7/3ferKT3gn1fJQeIu1zGH+okstQ8
 4ZDa+8ePjLP7AJ96ZSa2huzRTHMVGGnpffESP8AEOl7xeXLLCbsxstUglmm20amGZ/Y0c3Ua0qb
 HMtWvgqH8uSBcMP9v8ZNREcJb7mhb6rcjGiaWMdpK15lVLVQACBNGJPnzfyyFHwlMjTFFQpsqKY
 VtWqqELaJMyPUHqExJShLP66FG7ZSPRQz59O1t/1aN35WGqT9wvkymFvfs6trBTll3zQw0hkcKm
 KxNjHm3oL2tkPsHqeug02+v6Yj1gbHfRtrWOU2VzlYshnhhHsHUxW2x6ZsTZO34GtS8NTCa29kU
 uA22RmmCmIbEno006vBZ1Vu8RNbUhaU4iVz3eOYZxik3x7lhhZXc79M9polF1EaP7nQL9pph8eI
 uh2XTNSjSWfPE2qtmwpLnqfu5cCNhQZvom64Av+yCITtb9lEgV3/DkvskGzkSu3RiV5dvzT5qaI
 ktDyGrMcIPBDm93jif12kp59AZYnzF6DyPQ=
X-Received: by 2002:a05:600c:840d:b0:4a1:fbd2:f689 with SMTP id
 5b1f17b1804b1-4bbeb8bc0f2mr166514265e9.7.1796541326685; 
 Sat, 05 Dec 2026 23:15:26 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea25cdc0sm188941585e9.4.2026.12.05.23.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 23:15:26 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut@mailbox.org>
Cc: Fabio Estevam <festevam@gmail.com>, Lukasz Majewski <lukma@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 5/8] usb: ehci-vf: enable the PHY clock through the
 clock driver
Date: Sun,  6 Dec 2026 08:15:25 +0100
Message-ID: <20261206071525.1884973-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2af8dfd6-a5e5-4957-a89e-540adcc12525@mailbox.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 10:50 PM, Marek Vasut wrote:
> Are these clock disabled somewhere in case of failure ?

No, they are not. I will add that in v3.

Thanks,
Mehmet
