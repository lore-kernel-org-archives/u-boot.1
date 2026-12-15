Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5199B606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 19:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Pp+u3/AZ;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=nfIOPXvT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 274E260AD4;
	Tue, 15 Dec 2026 19:01:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6zR-AqOJ2IT3; Tue, 15 Dec 2026 19:01:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8A79860D99
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797361312;
	b=L0x2qbjNEDecxHQPp7/6eZC45eZn+rDK5E2H/w+J8fmJih8LoT/gT4TiYPP2t2dWjeDt
	 RNfi+rG1MHoJKzhoLaapvSXJU/FTUDVYebJWWHZyO/QtIpnE3IMSznT6lNsPEqoRYUjtZ
	 48C/wmrGV6fTNaPb/UOe+I364pxcLXnqIyzdqmp18rX9RslvbVqvMsw3nQ43K+Kq24fp5
	 O4jXoiO5hqPjUAPPoQYmHA43Zbb9O7TftJoSv/R/pILy925axQWcmfWEnfltl95LEIdS+
	 dgAYdLydgBrAXuJbELRxYeSX8I/j58dZFJHjhlnyFIAgE8vS1NAWe/UiTUqOb5tvEhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797361312;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=lpAp9aZYvxJ4WOCwMakxJ1tE4YVM0JK9r92OyO1iMQ8=;
	b=SvuBPKIMtTBmdGmS33rh8jYqOacIpkrvSsEmdfocXZlOqjBcZjh6fnSdSQ51svV31tjm
	 9HrbXV/hhe1eAQKZYHi9Zz4+Uzl8IkJu2ZP6S86UflOi7ZlO22xIEDEcZs5AwPB9WGWTY
	 QVM+2HKmLF6lFvKSk7JpS5Wy74/CvkgYn/nRQapLvLo/llRw7NCvXinFONYZ2JvtrhL1o
	 MYDfKhK9m16ZHzzsHrFa1BKtsbhCxuOyokUHzqbQDhrf4KXdmy01ZMAOWUCdAuiVYE1ai
	 31vJ2k94MBHYJ8LeZriqpYB9cTf3rYZtpLDyOZMnSqKrv/ppCgFmLLT+K5Xj5g7lA/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797361312;
	bh=lpAp9aZYvxJ4WOCwMakxJ1tE4YVM0JK9r92OyO1iMQ8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pp+u3/AZSSpaPXDL9m50CvFVIwhQRoQhLgfNPwlWgfjcp/2v4xAZB1rDdx5B9ezkU
	 xEv1y5zJpDpiGrJJbzLfW3W4k8Vf/RpAUDQypPvum5zp9szYNAeDhfSTDSpY1Eo5Qi
	 YL7n9MN0/YdvFcgCLBOUb/el95NKOdheqqVoqKDWYzcEGBLJlLRtD8Luqi4m0dRDmR
	 zTcj5UKGW37TVuKDGyBezNFoIJWC8HZcsF9sUR9qJw+5jIp0uKjI6LrlmZRy3cPkVc
	 Tk2XBJC2h7bVcCUs4AUtyVYjiwKXoNBdDqe0Tbh8wmmU/bKFcLLVrr1AEBpRve9PVd
	 bKjd+++Y6Cvlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A79860D99;
	Tue, 15 Dec 2026 19:01:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 207B94AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 064A940D56
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pQuopE87-F4s for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 19:01:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5979740D51
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=nfIOPXvT
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5979740D51
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 19:01:49 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-48ed0b68895so740735fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 11:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797361308; x=1797966108;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lpAp9aZYvxJ4WOCwMakxJ1tE4YVM0JK9r92OyO1iMQ8=;
 b=nfIOPXvTe/ttgJQKgq4kChacnFHKaE7VuN3/waYCaRdpvaZtOrb1wbIr0UJWjgKvJu
 Zp8/z1TkERVr3OKrQQJ4S+SSlrhsOkuTv4xy+SY92MkHx4OqqOQAjqR/TGESDHxSDvsB
 wdvVU3f9WqMDFKy25jlpLlHRAfWU5AO3/71kQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361308; x=1797966108;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lpAp9aZYvxJ4WOCwMakxJ1tE4YVM0JK9r92OyO1iMQ8=;
 b=2rlfAHp2ge/zEsydkO4Rp/nLWhZUmJZS8gKU6cUuaQ/L+jFuMmeyzh59fyS7ZDIEQj
 fQ+abr4m6Ikd6xerQ8qY5OdCsO5Raow4zAwZXcG7OI/7nSxqnVSbp0JvchbgxhcpiLQx
 tYvioiPtcD+Vxlz/RURUKX3S84ht0kRpQxz9pjOGEcB/UzpXY/7M7I1r0/gQf4RiOG1z
 EoCLt8bA0qZbWyViViDOHwOZjDShltSN9IM08T1SaxF+gz4wsYHJIVN3naFII/sF8H+c
 eQfJKswNKgXon5e6OTANLd56fpZfuGE2kfXlOre2V5ZsK0/d5NJRcPOkKjm86aJ/fTfI
 KLjA==
X-Gm-Message-State: AB4q+uEsWjZAELQhHwUbHJJIAC4Zbq98cBv3UViAPdZAAiuZ1BrdZCMi
 Ss9j7pha4C/6nz4ZMEkBKycvPiUKWSNbVOFZN3MCby4sDR/OxFl9mNgED3MkilSgdzc=
X-Gm-Gg: AZFdTZd3wCWJwG/5+5qMm9XnQkKk5RbJwWo27CpUpDMcMXXRZxFcls44YwLURp9WSxc
 g/vshHPslgKBXC/1BCMJ+baw/ZdnaksTGA1e6XiSFjU0yiFfKEFZbchmbSEYE3aUwTOSeRrHxz0
 A2rmNqJgKlnTByWCMSiqRO39c4DKHxCCbprfQm9XRJCSjePoMq94Tr+DN778fjo4Ox/4oiarhbg
 k5Cs8rkZcFtfjnfB3rDUihDiRAjkKpmT3UfNLGtET7NqaU4upYqUf7eVcYUcweNWdW1DjSr4Vta
 BbHOC9/PP5jGu1Y+rw+Y6z1w7OQZA7W6gikXmsHS3t7fEhNxfagmfSkL1hivBoienw/Lrssz1rV
 hv6UoSbe6WSoPoqnUa+perGQt2RjL/EeeP49KPJ+np2RVHDPXK2vQLGa7rDFnhzLQ7X0ufcQefM
 TuKuctxOWgYDaGNV6W2a/xkWIZ9HtthxBr1TdhuMcoVVPx7pcxZSqUr8twrdNYG0vbfIsv7trw2
 1zc7a7O/taxq9AKRw5g0O0FS0FTU9cWBCO9EQxfmQrWAmUAD9RgBT/wGyrqb/ZJBE7+vKXrxLUU
 w/7sOYeu+mTJsNUXTqG3AbpL2++FN1/rYqoaQdCmlZARC336PuXFzYeUJMJyDLmFchblm7GGiEj
 hCe6CMNkdClXzeHLDkNfB0e3dfZwkaDw4HyZ1LYX8SHiREzlayCFKljYm62JmEDNmca47/ENcRC
 /d/X+H9lza48/3SmrWe32IxRVLl/7RRw==
X-Received: by 2002:a05:6870:b0cc:b0:4ad:8124:9234 with SMTP id
 586e51a60fabf-508c44df430mr536023fac.52.1797361307918; 
 Tue, 15 Dec 2026 11:01:47 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc20f3e3sm2185443fac.14.2026.12.15.11.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:01:47 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>
Cc: Jaehoon Chung <jh80.chung@samsung.com>
In-Reply-To: <20261124192912.242000-1-alpernebiyasak@gmail.com>
References: <20261124192912.242000-1-alpernebiyasak@gmail.com>
Subject: Re: [PATCH] samsung: smdk5250: Add Alper as a maintainer for
 spring and snow
Message-Id: <179736130723.314944.11203149202069138315.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 13:01:47 -0600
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

On Tue, 24 Nov 2026 22:29:10 +0300, Alper Nebi Yasak wrote:

> The Exynos5250 "Spring" Chromebook is due to be removed if nobody picks
> up maintainership. I believe I have this board (an HP Chromebook 11 G1),
> but it's in uncertain condition and want to try my hand at getting it to
> work. I also have the "Snow" Chromebook (a Samsung Chromebook XE303C12)
> in working condition.
> 
> Add myself as a maintainer for both "Snow" and "Spring" boards. Drop
> Simon from maintainers per project decision.
> 
> [...]

Applied to u-boot/main, thanks!

[1/1] samsung: smdk5250: Add Alper as a maintainer for spring and snow
      commit: 683763a1c9355722bc570cc8bcfdbba5552712ca
-- 
Tom


