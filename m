Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADC4606A329
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YMv9y7IF;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ahS4pGnU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B8B160770;
	Mon, 30 Nov 2026 17:38:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BcriCd7FBnns; Mon, 30 Nov 2026 17:38:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F094260766
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796060289;
	b=JJXWwz5+N6uZrASTud1w13TR8xBLQGlwpJfuy0n+MYP9H+t/X3BPcDr6iTcRzVotccO6
	 IVtyhvI0w1tbBNDw0bocMOJwK7eLP1gRiBHijy6e0zOxNp5nnv6YRTyQFOpQY5ogo+pvD
	 fRXnW0qvL/szVcz5WfplK2L2MX6DD0roelMYu6f6PLdJY5kVS5UspnJEBBZCnw9MSaH1C
	 2pzO6GXR+igL2LL7ve+t49D9PiiR5aSgtN0fhL2Q8b9tWxgqpcVNDQ1mYfacTMk2pQmdC
	 3/UElpEnc9J6xoU6d4QCZQ6q5Od+ASnRLiuCp3l2q7jDmje9i67Q2JMslBYATN4n7qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796060289;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=K2wqL47tNxO5UXM74DPFiEZ3NA8l0wNn5pKMIVwNzws=;
	b=QHg1dNj7yPfE556X24kWktDcpXU8mnrsXE3Dwf5ZS27vPrQ/ZLpEySLtXLWnr1c8I5Yg
	 JhNdTuOb6L9WW7kmSq0oFjcY2btV72CqE7fH6OKE7ym4+a4z50I4OV1mNhIlg2pkgPO7u
	 iH3mhqCBgOWqRLzxqR2sdTtm0ZnFKL2fIprAE37aYmjPFGhmymi7KIFlUdTCaVbKQAv9m
	 LqQIWY6yMeQ/Ur7c2yJ6YWTQgabEuvHR8TQL+crpyRlE+G40iL6wygwK3CB0EAPK6UUpM
	 JeyjoziO7h1mEUcTZLsQS6T4t4ebPYBtpPGM5UY/2GPsoSif7dPaR4ngEIFlyK/hpug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796060289;
	bh=K2wqL47tNxO5UXM74DPFiEZ3NA8l0wNn5pKMIVwNzws=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YMv9y7IFUJwLeVfHmml7fv0PdgroPU/XwlH0dEldDk+B9+zRFlGuhW6fPqcz81t6p
	 6UvyCLdBLK2rfXnQPGmnAQws9MzVn759ZMhqHBdyyspbncCYIXjFnQvk1C9Vhd+AjE
	 0lohb98Hl2pYFpYgtG48+SQAxbUyyGthmEutFXq4JqC5drCHn7NVTy1xesGdCJTf+K
	 zVGQXKI6qguYyfGnhsxEl/0oC9JQG6b6+jq2GWYAhNpwwdGc4iLmeWW8YlDRJrB8gp
	 ozSA6QRzQ9mIEMYDPRllCKYDc5u24Vd2qxN6gVoF2sKGHItRj7tqY/EU0C1+RelGHI
	 9aQj40+tGhRSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F094260766;
	Mon, 30 Nov 2026 17:38:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 76564712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:38:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 566AC80E2D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:38:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AVDWxIkGijub for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:38:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D554C80E17
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=ahS4pGnU
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D554C80E17
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:37:58 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71ad099391dso5075012eaf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796060278; x=1796665078;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K2wqL47tNxO5UXM74DPFiEZ3NA8l0wNn5pKMIVwNzws=;
 b=ahS4pGnUxpuWnpzrZTGxRMtwN/P1pqEutOAN1YnRGQLf+ZcxDLrySsKabacjMCV3Hl
 j72LfZSQ6BiQXqCdno8ai/DJeMk7P5qGH1WWogIa5GRbUDrBcn6Dbv481KpuBXPo8wbE
 ADqWeNLMWwGvRES8jTC7mioovFOpnhdadUA9w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060278; x=1796665078;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=K2wqL47tNxO5UXM74DPFiEZ3NA8l0wNn5pKMIVwNzws=;
 b=XoEmlXj0b/5Z63GKZmjMAx6QGt7CbmyE/A0hv3gmegoi/TilhERl48cAPKfoNBllZB
 DFENKD84dgur+jMZtvPqZspVZOPgngRgCxAJGkdS+nt1gP0WJEcKoK1dpSzSBEiWwpNg
 fQyVkhGyBSBhyHGkUatHMjuAYGBvspQ4gJKeoL+Sm9XpOCSV3OIaNyMlgOR2rTfHyPwd
 fC446VFaw51b+ZQam5kw85fKBe9NuCEGwGQSakAbO/NKBuFRZq1RUzJ2HBd8xQqg7RU0
 MVJZiYZIKFcdtkVYZWuini1aq2VYGYRcB0U7lcptS1Nj837PBI0dZQ8vexA02+g3AOq8
 I/RQ==
X-Gm-Message-State: APuU4Z+wMaNgPj0c/bD5HuPBSUSY1ghyMYzuElgnpTlSx0d1VNfGKIKZ
 Jr2MqYcSyz0xCgtxK1a7pUW9x31yTLqQ0G5N10XKWZ5b4iXtGKul0M2OL5Od2WXSBijaXJ0IJwX
 lX+N2qoxKcyVq
X-Gm-Gg: AZFdTZfJWIrYEJJQcS1LoOCDtV+smuVU620aSOthhgrOoh3P0anzXJ2NYFkHa/yygq0
 FX+aKyo97sC5V53fDTVfDBnUgPCd4XGkYfxBdRBtiwZuHYn4S3OerVrywrTC1rbAMhBIGKoF9ft
 XLxoUCBRKOIfLnQlt/Zvv5cwEKX83iPNvsbw+pdaNbhpdQoIeHLhhWGznvdJe6KdncqKUT5c13R
 Gw/gG62/9MK4jsb/EG+UvFV3BYu09jHURZA/bKZFCYDkKTE+y5EyFNoCjHzjByl+FFLuxYLB5hw
 sEC7AgrIOMWvY+n1vXLGse7iAcxO/0I/7KDXFnIJLICH6deiM9mk2MD+/fWY7UgAjCNc0nBrKFw
 653lXQvG1MhXuOT7tk0g5/GK7K3/M6kl54cKvBpyCZgoEWYs0XqPMYz3YZetU385uboM+tjQobn
 iC4/Hn1XK9uYsRC6DHb1hk9kVcyh1O3V8bnPst5G/AxAI8Sqp6SmHsf84v8I2TwwmaVSjkps1p3
 4D/Nw+LHeFRpsnDYh0PgbceHBOYJLZUmZ2zsAUPThqMb5ahuL/d/UcwKM+eLxfQzHFPPm/qhtHo
 GYWluGm6PLHq1eei4CMgb3DjlaqJTKwU8q5Ozra1k0I2OhWbnCKtBdLXS8b+NZgWAiNQ0dmpHio
 lFbvxgb0KWlYhddYm6iGSuTLCBkSCHK5WN9Uvhb7/3NHRjuw/ScHq/1NOSpJLw7QO0N2wVbjPni
 jcnq4N/Yn0phO5+iGCkB+23qzz38Y4rA==
X-Received: by 2002:a05:6808:4fe9:b0:573:f2e:2bee with SMTP id
 5614622812f47-57a0ac32afemr39975852b6e.37.1796060277764; 
 Mon, 30 Nov 2026 09:37:57 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a35655a5bsm25545519b6e.13.2026.11.30.09.37.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:37:57 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261130152341.138376-1-marek.vasut+renesas@mailbox.org>
References: <20261130152341.138376-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PULL] u-boot-sh/main
Message-Id: <179606027724.699483.10198590704615424104.b4-ty@konsulko.com>
Date: Mon, 30 Nov 2026 11:37:57 -0600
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 16:22:45 +0100, Marek Vasut wrote:

> Yet another new firmware v4.40 support, since it got validated,
> and a fix for ECC carveouts on X5H Ironhide.
> 
> The following changes since commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d:
> 
>   Azure: Move Qualcomm boards out of aarch64 catch all builds (2026-11-27 10:52:43 -0600)
> 
> are available in the Git repository at:
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


