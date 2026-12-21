Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F0E606A339
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JPxWQ93O;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=bnmiv54F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC4F380BDB;
	Mon, 21 Dec 2026 21:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id woP7HVeaEBtY; Mon, 21 Dec 2026 21:19:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 052FA80BDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797887950;
	b=UktBgBsjusj1um8cwW5CdmSeGrHyKRGbuetUtm+2b094YpkNRolUhNoJc7UhOqO7hgFW
	 fd5syrAyQWrYFGmBE5sx7mrMhKe13KYMlv8AQvhyrHlB+wkAavYQ+MHerrUE6ofj7XL2b
	 364UmoYIlRFg4yZoNliPVYFqMn3j5UBH+K09G34WO9F8vhBlaqijL3HKoL6bWVIHx3OAs
	 ZioPWgiTElUtA2l82sXVoL6wsF5ngmImcnlcx89s6oCXjVlWRTb/4APtbw8o5eyxnzeNA
	 xo7uEcVQ6qfIPA8Wp6RjIEouJlEEvwoQYBoXxCQcZZmH5E8zeOSGwBmTxjpM+NY+xtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797887950;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3PGCJuyegTlc0qk2v9USpBo+RWa81BfCJteXn9gZPz8=;
	b=MapE/K50FxUTAoQsSPH5szif+sBNBz87uTOOYsKY6E8AnGJg2HfY8dMzPMoRakyviPQq
	 mL7OYzbGOKDuFUOJnyAHLdwQlAfQUM439VGNOzGA/FWv//8GPD5nNS3nIIo9XHfOcnzJh
	 /Pm49i398ODcVtrWAceZ4/gpE075Akwv4bqBtMum+OU0POXBfOIlychwx2vhYVJkDFMJn
	 6rwSmfQ0RlkgtXuTv5k95He6rySJ61caNckbWTkOL/JtJDd+HasBFYK8oNxL5FEH5Uzlg
	 79xy94ZoZL/lsUygIFmbFc5RfNV7vtLj1uCLB6pY0cU1t0PA5/5vU5kza0iPL4E/peg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797887950;
	bh=3PGCJuyegTlc0qk2v9USpBo+RWa81BfCJteXn9gZPz8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JPxWQ93OZSVUCUopeM7zdYIqKOUgDhE/8nzjeEk4Z3FjdV1+PMDv4WIxmE5OBW0tj
	 WEr4eSUqjHXo8SijMEn5YvNkKg06HVMTj0dIL7+TzE7uiKa6S7k+3kxMWD0UGDda99
	 e31pdJqBCaBCTSXUlENrG9T1pC7cBWmo2nL85HWnoLTZ9eLHvqw7fdSU1WGYgwKekq
	 X24wx3fXTyAvBiW0oRnR1P/giReEAzCa5zhYuU0r6aoO3R0mmcdOmU1XzUGsEpTCQC
	 eJGkG/NhBG+uQ0C+VZk4UO+KOiIX+JM78AdPt6xu1pwqgisDJEq5PnA3fhyU2wVbqi
	 dcruGH6pCba+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 052FA80BDD;
	Mon, 21 Dec 2026 21:19:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 51D529DF
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:19:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 37D7C605EE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:19:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zhpkJu31bja5 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 21:19:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58093605D5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=bnmiv54F
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 58093605D5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:19:06 +0000 (UTC)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-5876ee16bb9so53433b6e.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797887946; x=1798492746;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3PGCJuyegTlc0qk2v9USpBo+RWa81BfCJteXn9gZPz8=;
 b=bnmiv54FZLaN8nJYhC6jr+TIBVXTZ0f6Gw7egXPa/YfaNH+PxE+YPFqEUL0gREwyLF
 LwFmPYwr5Z03HB5WO4z1zt3Nv+uE4BCLHAS5hYYkr+oaTTxNBcEcqrpLlOqslnLZkspL
 LwVbfPsSMj++LWUgdOsv2XcUnEYDMT4Bwshqs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797887946; x=1798492746;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3PGCJuyegTlc0qk2v9USpBo+RWa81BfCJteXn9gZPz8=;
 b=FwTqPJEpfwk/Yp2NTrX4EQXK8jCAS7KPqI2Zm/DfFPFvhJ5PslcLnlbdu/MKJDIUq6
 wV/32rCKqvr9daKf57mVH9J++vW29KpiGuN1jTh/m5ZcppIb3eqSrt6cPzaHmCCW3rMv
 hqyqOPghK5bM244zY8NCEODKZ5mmEudKcubGxK2vVm3JVYzkL2tH8Nqp3nwXKf+kHa2i
 TDCyef3iabyOfllv8jT5RxHJ/UV7RviiRqo3/8Tzr12zP5l71IfQGPqzNwVXVFXD6IF4
 Gdo6QCaIUTZGcum9QDXmzK3q4GU4GqsTlKuPe4xxNdbghx/7e+Mt1MjaRHoJAfIUrkJs
 3Snw==
X-Forwarded-Encrypted: i=1;
 AL+hErG/1dbY+YF88mgWby9HrGXgZyXMV6HB0qVoUHdklzdhxS4XNMYEvqIB4PezWPfaGlpJS+54Is8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFxYF/v6jnVBCXd7b+DbDogjiX5/hWM6wdv+EQ0i+yW/c1cQau0
 LrZHQvWEgjjmNmZjVXPsLBTO2WwvvxKEAnzcG8q7tvbOBh00vHxW0fT+TsV3nG22I0Q=
X-Gm-Gg: AZFdTZePJwAh79OL3OqeGn2fl4QBdKzyO5iaBdffgzqXlTBfYUSqyAG1mXCnI1+TAIN
 nSF0ueroXFcCmsPS8wMl2J26WSZDpYIvsHkUHH9Qy45Ln8f2BThfVJ6kbB2I0mHCKusqJ6BgaAT
 lTna6zHG634q3ytKmOHOavLbvc8vvV6wQ0Et8u2M+wJF/FCGmUQ2MJUd++ZLVOc2MT03yyvZ57i
 5yTPShWmFSqY2Ao9SqnBhKTAycOshra1f5kp/hMvEjGynDJpUdKTlndqFw00vNr77SFdP7YOQLm
 5XfHeRz1hHZY4cndR4SpYMohliiFnld6xdf76Wxcrcq/9TxR/OMQDvHV+oWdHxYcGl49bFjk9jZ
 VVsbQvn+bbct7nQOmFUeGlXQo/tt7OE7S0nRQC86B6gCCs44ICVUG0sFrcPW46K84Ut8gs6pXn6
 tsXTGGlyQhhzoMbPvKxtf70GELh40JcY0BP0iUMB6jO1cjPNqKTbLtD38JxPrAWDRzTWckgFyEB
 uaPc7+bC7/IVm3Zhwfwk/6HyftXpv8zIIjf+MUPGnhZx40wYvJegLnqbbwug86/LQqr0vpl3LdQ
 oXeEGH5FOfnk1KJ8m90LoiBg4H4ogJ/Z0hXRVZzXWy+chd0pqhT3S/HBp8N3ZmQB1yFHNVBfdjb
 IfWLCra1NuxwVRywHu2bNiouZYzWxoaZafLb8feWBVyXTdHVD01J3dqEX/jzKaIOCiaIa/9b3yB
 wujy2MRsSxSljGuS6cqb8lXOsGuo/sqfF5CIt1Hb7PvIbdaeZdNw4=
X-Received: by 2002:a05:6808:2389:b0:580:3512:e07f with SMTP id
 5614622812f47-585423c516dmr7357918b6e.21.1797887946046; 
 Mon, 21 Dec 2026 13:19:06 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad355sm5381525b6e.5.2026.12.21.13.19.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 13:19:05 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <39f2523a-a99a-41dd-ae52-d91fa6302501@canonical.com>
References: <39f2523a-a99a-41dd-ae52-d91fa6302501@canonical.com>
Subject: Re: Pull request efi-2027-01-rc6
Message-Id: <179788794508.1862979.1604968513101476142.b4-ty@konsulko.com>
Date: Mon, 21 Dec 2026 15:19:05 -0600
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 17:22:33 +0100, Heinrich Schuchardt wrote:

> The following changes since commit 901903cd41243df6d3c0a724cfe50d504e87ec3b:
> 
>    MAINTAINERS: Update Stefan Roese's email address (2026-12-18 10:16:44
> -0600)
> 
> are available in the Git repository at:
> 
>    https://git.u-boot-project.org/u-boot/custodians/u-boot-efi.git
> tags/efi-2027-01-rc6
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


