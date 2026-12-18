Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE5F606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QDhoIkCX;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HfHJb4kf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84042411E5;
	Fri, 18 Dec 2026 21:56:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c_--C3u57MOx; Fri, 18 Dec 2026 21:56:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BE67A411D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631016;
	b=thhouOR7sm5pJiVp3o+wHqf8RNJUBdJkRZQbOPnNB8D2rN5cLU/FECypnQvm1QC2ZRIQ
	 qgj4Qcs1W7v8YQK0jKQbfgPJmTuNE/hZXi47O1/lW3fy9sY71+xS/fQrWp3rmAMWD0YiY
	 CWtFgczputMMPrF17RbsgkYDCDVxzAEEhox4opb79Pgz9FqYSKldBvAWB41dGD0l/simf
	 dyF5ELD2D9q70vcAOX/0yg/QnsOhNcJ67YEYNvT9MM0N44Jhe4M9EgJP9HeznryTvVZXz
	 lN2bAvNdJnu1wZozo1nriedc+t5rlWI5eQ15ojDNCxB2m9uhvwlJa7OuLzC+Lp0mPCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631016;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=n5fzLL5BUSBdAOxdH4+svEQf1Olr8AVTwQLrdM9nCTs=;
	b=ZcfMIDnp2TQS6Q1LTSFIBlXLzcwRcoLC+F/yXoYd3WxNzX8pRyJfZ3pqpmGzNWnVYkFG
	 AmLDs287dsy2v5jMsnBmfqq8fgbOPoS4jtC3V4NwaPKfd0VQrBLr3IvlHxlGorcauzJuN
	 RnqrQTEcwQl9T7ax+kQdjftVRufvuf0ZADqshMWHfXQDAbcZQYQ8191wfs+/vTDcnz2vl
	 q8ecGFMNFZ3xDwalvzv1UOXSclUTETEZst+zgiQBj+43svRGOmRpBlwW8B7I0RQxJXMoU
	 /VoxqI94rPjXPn9SBnnMd1zskdAmA1zFxcYMbQa9o/ZMeTsUjMcZ6u4ErTQX9gI65kA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631016;
	bh=n5fzLL5BUSBdAOxdH4+svEQf1Olr8AVTwQLrdM9nCTs=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QDhoIkCXhCMCVO+16wfuPMKhIdTzxmZQRwp2jgq+nlZd35+0zzz6UGpVGtkQ+ZZ0w
	 5dRWpNHiTfcu67qc4NBpjlcIgWC6ZwspbPwFG162T11ybdyKzajyqz9lOcXjLiNaPS
	 YqDv7DYkOxfa555iiLa5Ghj0X4CJClO0aMmXvgUUPWyaTcuoJlPnbkrC65Lj++8dDm
	 XP41/6ZA0CvtZaTEQ4QXEVpYjzaIiDONw6tsDoUCLo1i/SQNznsoHYPh2ihyXD/XVs
	 XWpFs5WdTeFmLU3z6lFPd0T5x1xrjcomfLY4DbOn7ZFPpzr02BnOhBpV0g4m9FnE+y
	 AF2ObOGbdF/Aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE67A411D7;
	Fri, 18 Dec 2026 21:56:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8263E9DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7403982735
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VMSrn3tYOGTt for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C9FF88274F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=HfHJb4kf
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C9FF88274F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:41 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-8663b9e669fso915947a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797631000; x=1798235800;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n5fzLL5BUSBdAOxdH4+svEQf1Olr8AVTwQLrdM9nCTs=;
 b=HfHJb4kfDbAnNpY1Ug0q05MOXTInXjaZyfxK4NLOztjv79rphGm+kDeR/fixCZZmVC
 T7y2ZyeXSle4bTGpTjhfz6Mci5VliLYnD6Ls3cNgB1bPl+G9erKwv3OgeWo0tUJUhTX0
 SuOF5+neq58PiFQ6AE815Y6fmfRAIEz4zZiNc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797631000; x=1798235800;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n5fzLL5BUSBdAOxdH4+svEQf1Olr8AVTwQLrdM9nCTs=;
 b=pdBA5xjMipkWeZmqLzsf6+hKrwyICBVMBEy2KTp3W9H3AQaKeyI1yxhDSILEdbCwow
 ZBOmz8DFD9XlfH+EmG4junqECSP1tVEG71PlA2xcd/Va+B1UYD/93HupXH1m2UNx4dsf
 DrDsoUSHHhpfKLiLcisis20Hz8RZZACoyDDrwzoF+zw51l9GyQ/HQVyTGCphTkJmkiav
 HNYamDve4ckoDK/ysNsIeJU/ccJaeywhs5sdskFxmZz+OKrrZj6k9Au/PdpNKor7sUKv
 n6W3m+BRCyj7GP8toNjqNt1QpxsF6gtxEUPyecWDAt6AT1Se1YCjGvqebsKrlFjtVCWa
 9VLw==
X-Gm-Message-State: AB4q+uEY4IY0S1OIycV7lb2pVXx8jjM4MdUIEr9jmJnh0X1gPFOjOvGU
 f0rfvzRfL5o6JZ1eaAGAAJoXtvmb+usNKMBHLGsUwUdf/M8qjSBUX6kLjm4rOg7xcqWsGE1kwAL
 rDvz4Ses/nSZw
X-Gm-Gg: AZFdTZeeMjo05L3AFtE4H8vEkUxoezBn6yuWI6lZGyFHvX0EZ2jEz3DG8bIve273H/1
 DgDw1aHEW/sn9MmglRfpc1Zl2rslJhRJfYj88GyUIpOaefA7qhITa2VtUE7Zh86ErdvKhoCEkhB
 eodmsVAbZQrVkTx4JBs9wPQYr0VgIuW+I5S/6G5KK+QBb/SwHgXYNmarZ9wXMv7hOk857BQ26nF
 AKgT2OlgdIIDhy0grHleySBpfw0ckAvP/1QWfr0KDDE2K+/oAPc41Bf9UpKSOARo0ec2xlqCZku
 9Ec7BgKLP2OTLd0BJiYQgpUkvateH0G4/cNyKuXcCOLh6aLLgVCwRx2pJ1PX/RaY2QbjMUi3cIJ
 UgBPJc9yxLKVON2rf6ZiMcVhUJjtUFiqG0N0xbWYQcNkm84hioRVL4/TIZK7ejfsARrlYUyNIyx
 3IiDma2UWzxQr+kX5TwukqvSKJJzWmaToeBYixJmYpTFqcmNrhGwG/j5K26e0qW9APvEbE57aNy
 xUY9rTBqgzpAevuavZWgTm+44epXoOM+7XwIqoEPXmrK71JEsOk/HoMdjwloZXh6qRYU6Sk+tzL
 VuZm8ev9vcxAJwr0NZF1q8IXiSsfIO6Lg+3jH3ks7MJHQ+ufKk4WfJCmBgZUo89U+lc6u3nH30T
 xn5wgqB0CsQ5oBfoxee+oI6bcyc5GvbjtH+gjwmVrccM95xxMWoxeuDLF7brpGWYDb0bAd0crKr
 4oTM2r2oJUs/sDuP88uKrW3i+CWKxlNq3I5mjkEJYv/OoC3TzdMAs=
X-Received: by 2002:a05:6808:3c47:b0:575:39f9:df77 with SMTP id
 5614622812f47-5854354bd6bmr16074b6e.55.1797631000407; 
 Fri, 18 Dec 2026 13:56:40 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:40 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Benedikt Lang <ben.lang@hexdev.de>
In-Reply-To: <20261201-ahci-sparse-ports-v1-1-7d0a17412b57@hexdev.de>
References: <20261201-ahci-sparse-ports-v1-1-7d0a17412b57@hexdev.de>
Subject: Re: [PATCH] ahci: handle non-contiguous implemented ports
Message-Id: <179763099959.1640626.16693336617065049206.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:39 -0600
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

On Tue, 01 Dec 2026 11:36:50 +0100, Benedikt Lang wrote:

> An implemented port can be skipped during SCSI scanning if its
> physical port index is outside the range derived from CAP.NP.
> 
> This issue was found on a device where only SATA port 1 is
> implemented, with an SSD containing the operating system
> connected to it. CAP.NP reports 0, which means one supported
> port. The existing loop only checks port 0 and misses port 1.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] ahci: handle non-contiguous implemented ports
      commit: 66cc5b5bccdf566d656fdab4090bf065df7f9e0d
-- 
Tom


