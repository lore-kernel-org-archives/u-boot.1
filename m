Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88D2606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Uvypn+D5;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=LO86mKJ6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC96E4106A;
	Fri, 18 Dec 2026 16:57:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X2sxuJlEYUdQ; Fri, 18 Dec 2026 16:57:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC6ED41048
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797613076;
	b=imwl0z5UOdRVOOqnEztbH/PW4bKdZQPD2oyMLu/g82Grkatc+qdGcciqzp4kZtSIpNWj
	 QwFik5r/elJBcBmJfRDluNGcyVIWLVRbBu+AnCcBiprHsf4KgDkkfqIkJ+eASD4/h6+EG
	 mF58A6/hgklgr9ZTYaRMDLf7Cea8Qb4w82Dk0lmutBpJsOVm1cJw7TcOIL3HJnQZNKJob
	 YPf9hW7NpyCyAqErRr8RORaql061o6vGdpfIvsDX1r4dz/NHRykobCyB+srcVQHTSWGRp
	 ki0TlOSkbXNzwhPf1lFS1ZQ05JxQHvwWpTfzXcdEpS2rAqjbbr0yfJuWdtN65brmMEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797613076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=gbOFdfG5QmiYmJ6nErDc+IiWl08toYuOXHG4AohODCs=;
	b=LaXE4wQCMFweZId+nIeePryRCfthOErHg8bZSZIhykGh0J8XRZH+WgD/kmrcgDaSWZkj
	 aseTvr8hwjrNNhLeItbqUQcnQ4ZaOhLAToKPmFGRgVlReDxnsgGsdw59M0tYIjzuDRiSO
	 7A60d6m6gipUOOqVDrFyPSUO8mfILVfgeqVWA7I8sBEiLZKvQw9FXdhpq7Gk4irHKNJA0
	 f7/CwIjLiwIImncg6gSboFOojVqANyjYHYeTTw7CMRqa6sEwjTcR8a1MpC9F7kh4Ql7Yh
	 eaIhHaRPmy5B4/7WP1G2q5T6+M8S7KA5yt3tpwFTvohRlrCbVW5Tzsr5epvZn4NKi8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797613076;
	bh=gbOFdfG5QmiYmJ6nErDc+IiWl08toYuOXHG4AohODCs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uvypn+D5KKzLWGGHQzb+bVdmcsPSjz1eovzV+EFaXTe68CIDHrO7ZqYCFLTw9SKl6
	 RyoglvfiqKFEJ0gdJgUQZkOWTb2uQVPWv5ZpxFXsAA4JBqx77dMVGidPCE3XQTgnh+
	 3rZ+sqaapBuF0WBXxhBF3wzrO0igOFK/jMdAU/b7NasSMeTAPziDaqqk7MZO6fa7aK
	 tN+Nb8tJ/YmHQutCeQM0CQT6wO+UydfgLNTZr46FdzbVfp5od6Fn/X6EwYUmOim/8x
	 l6AGPnapFhfhN2NzlZvjTpHicdNfPCz0sjfvC+ZEua+Lne/UWE6b3IKTddIbX1re0O
	 ND62i1yZjhE4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC6ED41048;
	Fri, 18 Dec 2026 16:57:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D3A4DF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D1523822CB
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eaMV64MfXhEw for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 16:57:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F399D8223F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:30::b"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:30::b;
 helo=mail-oa2-x0b.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=LO86mKJ6
Received: from mail-oa2-x0b.google.com (mail-oa2-x0b.google.com
 [IPv6:2607:f8b0:4864:30::b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F399D8223F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 16:57:51 +0000 (UTC)
Received: by mail-oa2-x0b.google.com with SMTP id
 586e51a60fabf-4511f6a63edso322982fac.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 08:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797613070; x=1798217870;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gbOFdfG5QmiYmJ6nErDc+IiWl08toYuOXHG4AohODCs=;
 b=LO86mKJ6Ri3UXnU9L2p0FhNpy11CMw7WwmPvxeoRvoM93JxqDGRbs4YwzF4Kn9zgoe
 UVI8IpaKYULiHvOj96X687gfNJG9x0gm4bbLSLiijEVa7gO6Hp/PRItLg9Ag1FbqIoDJ
 JZkz29/rGTMxmya7R7KpC8nMiDmHdsi6/NSLI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797613070; x=1798217870;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gbOFdfG5QmiYmJ6nErDc+IiWl08toYuOXHG4AohODCs=;
 b=dpDWVgTg+spuTgCCr+oP+KHs1bd8O8CRjQtCc1K2Eem8mn15bETQ+fCHGN/gzwNeMV
 IqbCVRz1j+5x8ua5op7a+KNCCHWU1JKNs2AyWrNg+ag0LSK8aRdn1QYdnfoERwGCTiKQ
 13mvWRGxvxHhwk2j3lzSaJAFSCv2S4YGpdI3k7lyZf++9TY3UfPSDnJumiJzIcddjVtU
 B+ggaH5wQX6sk76baKCKgtB/ikuwtCXHwQaerttimwAaa9+u+MagcJmBv56IjC5h7cSg
 WeWd2X3D8GZZrRYhDgWiIUuSsGhsrk/xEYe4y27CR2rSvwRNe+Vnm1I5ZcgOJm43TqSr
 qvUg==
X-Gm-Message-State: AB4q+uFeIAUNrxICeOSewOLw8Q3YrgfkKqOwm3G24pWGA/Nnch6iAoGT
 CRhtrqoTWzn5XD5qEng7glpEMM/cYe8Zt5v1vW9yjJfo8dUQi4OW8LqUMdltSoSenX9XF6pRPIb
 DUhtXaX6o1gGOjzw=
X-Gm-Gg: AZFdTZdYb3LnXr8EiK6Ds4vjA1cYskYQwmqdGkouluwf8GiumByq+BBaExaMNyqiTX9
 uEBe5GB4j9zJ5ASbmug3ZIezDy+3XjkE1f7QfLNxsH/ZQwBliXl3pVLbw/5jhwndqP7cQDomXc4
 7cBw8/j+KboXxBGoDBS1QyhA5F0EXP70uTa2/Nmx0blstAtvnACGhMpSeJdByfqPYeP9ptoTojQ
 xspsQEopIaJDpthUxTGdSbqXQWli7vV1bmPeL2suqVD9oWWVwFvhzXe2rXyT2VvZowGDEVdKPtu
 /5mid5NOTLiKrbF3PbRrvOmVw8VFDhesBAcq2sHS3Hn3rORxBPaLwgb2+abcjhqp625T6+ipN+6
 0It3uJKTjP2Y54YEmRKJMg4Vv58/l/4V/6T4Q08elZNAse/kZNYlHHUWtMWeqb3WOHUaFE+JabF
 GyMM1Uf5THe6dTbFqZDIUwycW071NB29LyqQHvYOAuQCHHiQmKc3roVXR1sHATk7YCeTvIy7zvi
 H5C5t8f8Y6uVItP+tK2dSoMX0TWdHSN/Oz34heAT3tifUCGNU15CI945EsMmXghJGluRynNZM4q
 Eo/3T90d2XBIbU4R3jpUxEAIi9lhxa14HtZ3kjtv3hNYtF5e1j9YOO5+eiswkW9Ref4bT3GCpbq
 vUvUiLyWq7jD2E+f/CLZhFZIIvM7ArWLO4keRDQhAVH3QbNW2CPJF9/5NXqSl7oQYQjiwR7CH9h
 D1V42ZFrLAHy+BjHOTLDrwzRnUWMK4g0m6UzvpMnf6gK6hGLWRkck=
X-Received: by 2002:a05:6808:152b:b0:4d6:90f3:74b4 with SMTP id
 5614622812f47-5827265e743mr3849839b6e.52.1797613070549; 
 Fri, 18 Dec 2026 08:57:50 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043e92dcasm9541590b6e.14.2026.12.18.08.57.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:57:50 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Yixun Lan <dlan@kernel.org>
Cc: u-boot@lists.u-boot-project.org, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, 
 Guodong Xu <guodong.xu@linux.dev>
In-Reply-To: <20261218212810-spacemit-uboot-7894120@kernel.org>
References: <20261218212810-spacemit-uboot-7894120@kernel.org>
Subject: Re: [GIT PULL] Please pull spacemit-main-20261218
Message-Id: <179761306977.1471591.4370188066961966594.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 10:57:49 -0600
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 22:41:33 +0800, Yixun Lan wrote:

>   Please pull from u-boot-spacemit into 'main', thanks.
> 
>   CI for this pull request is available here:
>     https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit/-/pipelines/2532
> 
> Yixun Lan
> 
> The following changes since commit 2b2a68fd2c84d9a75fa39025cb9168cf7f3def86:
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


