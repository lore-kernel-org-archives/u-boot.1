Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6194A606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 22:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PK1zBQ74;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HGIBBbf2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEE1540596;
	Tue, 29 Dec 2026 22:16:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fiKu6rh526un; Tue, 29 Dec 2026 22:16:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EEB3E40547
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798582567;
	b=Wqkrju5n+vHU3WcVZ0wLJR56xJnqcNGRjbrBtbAi+B0mwex/4wooVu/MGTmjkIkjjIvZ
	 IaTRqSx/CChqxcZAHgcuibSbLs4SZ1faeg9puK5RxH1Atl/RPi0mIPPZoAiS6r5pcJFVw
	 48utLzxkKMlWyE2qd5q5AgsfJzTIFUJQzmy5gbQKAmKqQii+yKOiWIBrRJf5ZXL9mC9oi
	 Z11HjbNo97HC+rf0vm5bWsMTTiPAYhmcneXxCNVn2bJPKtlS4uQlm+nXcX/v2ZGCS5v+H
	 8cFBkCn84mes76cmkAv1apjkB7sg6o8VcCq5vcDGsozCzo+Zajfdpumnfx2ZDqibj5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798582567;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=vJ74t9B68Yv77JRanCcPfJ8he05viwvpToBWQO1pCnI=;
	b=hAKAbTXHoDLEyrMSYVQ66iHncY23QWgQrVemgltZhXhd/lwchs9H6KvZEOpiW4lbiqmu
	 SWFgqq69RDvYLFRFhvcEwjGyfukBgpHHiuxbX7o56SxxwzrbR9HwCpJfFUMM+luSpV7BZ
	 VnavpSxZbTfUJ5rOnN+3K4lMBI5mjyKBtQOhx/BIX2Hgo6DnvuflHUSJu1Lp9yacEHpHi
	 62l4fZZzajagmNG0zs8s7Hhvy7l6bChtyQWFNTQiDQrHDhkQkvfZvExL6Si99c6nsNHU+
	 +cKtl2v1Xbg7BO8N4xTongud5o6WpTzhqSzUzIu4ADDP+xCuJq85mrmRu38tXcivoNA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=HGIBBbf2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798582567;
	bh=vJ74t9B68Yv77JRanCcPfJ8he05viwvpToBWQO1pCnI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PK1zBQ747ggi5rsUiebXpuaa4dWNZ/TUUIQWMeEci59Spkr3BTQoVHHwbMF/x3LAm
	 pnVQitPWFNUJ9mxTsISJmqhj0iWKLxkMDojJJoPoy07F6xrypwEZg37Gu1tDvtcOxS
	 ZD3OYA/gunz+VtngwwcbUZxZAk8/S1XN/Bnd9n6kpoCq2LjSMTQaG+7fHhoVMtZaBq
	 2nW2V0lDfkq9LO/o8xGoR87cgzPxdbu/dEbotzVM3cU/uSojFhoPYMP6yiu+lFIMjM
	 Au35A8vbamedgYhogVNJewMx1YPh4pGIkCwlJHAE1/Nrrs+SA7x/2gaOAaX4WqLmpw
	 ymdNUnwk0aJjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EEB3E40547;
	Tue, 29 Dec 2026 22:16:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6D5B3E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:16:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D8FD540547
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:16:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YnRAzhJGRm6P for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:16:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EB90E40535
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22a; helo=mail-oi1-x22a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=HGIBBbf2
Received: from mail-oi1-x22a.google.com (mail-oi1-x22a.google.com
 [IPv6:2607:f8b0:4864:20::22a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB90E40535
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:16:03 +0000 (UTC)
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-5864cc3a8beso3998765b6e.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798582562; x=1799187362;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vJ74t9B68Yv77JRanCcPfJ8he05viwvpToBWQO1pCnI=;
 b=HGIBBbf2tMflSa78nT1uaOluDGr+Wc8abLFMXnICVjsCCFshZkJ/W5V8PozqL4BrKJ
 YsbWQkxJdFE4IImV/WsvbRJong++lMdnWt64hBntu4rP4728nLBuKgxdoIoERz9vwvtn
 24vdudF+LapJBhE905Prw0ZUOyHV6p1rfJpi0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798582562; x=1799187362;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vJ74t9B68Yv77JRanCcPfJ8he05viwvpToBWQO1pCnI=;
 b=jPJ5kLtAzs/oqO3aJX4FJZaXQMzYZM29I6cCFghk6ypMTS7uXrJNorwfJd0O3wfytW
 01Y39hDzLEQumaEyjFsg3O9xvCa7FVr1BtgVQGmfjNDRi12AUNzzcBqAnce0YooVJKJr
 VAkeI1cXMX1v/DgdHYogz63OTGU9R0jmJgZtosv5F0/VcoIvYCpirIk7qqTFqyTSdu7y
 iOn805/ZRqeu9WkE3ET8UOfQiU2/agqeppZKGrKM2ALi7QRTYzOojzWmy7H2DqrDKRYa
 0nL40mb08e4cC8Nfoz6TOdb3x+jJRTsijVY89SGBCebTM57Jyg3G+6aJfE+KGGy9ESnS
 g0mQ==
X-Gm-Message-State: AB4q+uERr07XOD0vaWJwHLYraL1YPiVGf8nCsu1bNjlYvHqwL5Y4V68B
 YrWzR+hfVY+XATVOdu5NvgZ9irGh2b8OFN70qOIwkiuGRap9kPjl0KJGRamlhgy+HGCXv553gNK
 ZjNmZe0BmIg==
X-Gm-Gg: AZFdTZeTzA1t5nN1fnuArhyRX//72nNURKwiR0/kw2rVmR3afOwww0oaTVilNvVr/+E
 s4kcaA1OU3nWdBD8Su9X6XrjDBv5rWStk3wNLF8DTBbbcDsG8JBAA5AJhmPEggHiDbY6nYvSayY
 6mWS0FyXPKj098kxIiAlMbvuExTpsxlmCx+jR1J/FX77Sb4jVDJxJD6NRv1+WPuY8ZX04fTnbi2
 sWvYfST3ANa3cg4cv5pwlJS4OUoB6CGY09JceGHD8aK+UNw7VzMF3R9djdGTITTJvJZqQg2R/lN
 jxZD5xqCk1bP//TIYxgHbYmo+xI53hLiaKY82pu0q8FheyWlhbLeVEr9q9pb1z2a8UCnYjJ/9x3
 od1oe3jgH20xx8WGm9RmpSb3HEgd64GgsoaDYoDrbBbf/6wFZi2AtV8yXzzlhbxfqE2+sSHsgAX
 MgMC/u0OGSKpjKw258O4dAfBYCx9Rg8KSjIen6M4sZxr4suhhNUwjT7fmnqkHbEVY+1BVzracNl
 xPQKMTMvrvGjdDzvfaLaML8Vb6g53MJbKwJWOkH9aKa6P1o84BhsXKIqUGvvc21BuXWxBUO/77b
 S08ub9/V62LqWVWHQLJ5FSqAIym+EC9+7bWF8uV0eqcf/MxSzqdqrX6YcFkbJGdKyzU5SGOktSo
 p8iW5by2ETAGDOpvyrCVIw+RFVdP4g5yOFPfzKpncTQQ812KctvQAmZbdc8IJSNRh8bM9FTr/eY
 tlUUFC9hOlZMqIQ5yexLYLmnBkCv/6juEEbJPRfXhla2lSbx5eUyA=
X-Received: by 2002:a05:6808:130a:b0:585:ffab:1cad with SMTP id
 5614622812f47-589a3345525mr27045264b6e.38.1798582562550; 
 Tue, 29 Dec 2026 14:16:02 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58565cad355sm22395466b6e.5.2026.12.29.14.16.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:16:02 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Matheus Barbosa <matheus.barbosa@toradex.com>, 
 Leonardo Costa <leonardo.costa@toradex.com>
In-Reply-To: <20261229192758.617096-1-festevam@gmail.com>
References: <20261229192758.617096-1-festevam@gmail.com>
Subject: Re: [GIT PULL] Please pull u-boot-imx-next-20261229
Message-Id: <179858256147.4053933.16158615932816168994.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 16:16:01 -0600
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

On Tue, 29 Dec 2026 16:27:57 -0300, Fabio Estevam wrote:

> The following changes since commit 76e22b74997a8346a8b63cb51d92fb73041d01a3:
> 
>   Merge tag 'net-next-20261224' of https://git.u-boot-project.org/u-boot/custodians/u-boot-net into next (2026-12-24 13:01:12 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-imx.git tags/u-boot-imx-next-20261229
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


