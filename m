Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9FC606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yXVcg38c;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=q2lZstar
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 385C0605D5;
	Mon, 21 Dec 2026 21:19:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FsNUCR9oCs0p; Mon, 21 Dec 2026 21:19:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D7F0605EE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797887948;
	b=DUg5xPlOuuW2t8b0zS1E32WvIvZYtUZOzjwIKKlAFFvVP6p/Hba+Qu+d8CNSD07S7wEw
	 KhcD4STLXGlDFBhksmtaNQJPUhn3UNrZV9zCjd2eGjTeqiL9F6rNU25eUgaD/BD8I0KJG
	 AOaCw5AuWasJS/x5xr79cDnlRLizUS/m2TO368A2PQAZoT2bK4Z3KUJscwDvCAJEdSRQF
	 yKpT09xEEy0dmehh40VjTl58mr5T5kMd5pPS2680iGkdz5OW1J8jqnwiTaOKG0JOfqiBl
	 9JEs5dZVPcpu1sjMfD0nkwG7AYAzqvFiNfMxK5I/XKviZ9OrXCu3NtQw0FcekBn1Q/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797887948;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bp2tujpV/gL5YJMhMOBmvL5C9k4uq19W8OfSW2cscqg=;
	b=nsd9yW69qK2dOvdwJAujP4GLc+M8eYfPDkhurP08IyyGwP6IwSYg16E+2VsKSmxkKA9S
	 FOeVeID1/1+cPt2emKDWgGrBKQac2cnbmUfiNa4VIJwxJHoUcfJ85a9jMQyMo/6na9guY
	 fZqWsjVHmiSlpCLTbX8Vk4760vG8jDfNzP7cmQUM66C5pkeFKHejRxV22oBT47Z6MAa/T
	 3yzjSeLvjQOZNimPYSO9XYfKjNVXYmXR5YC8aT5q3KHYk9xZDKD15cp9Wog30VpXD3NHh
	 KqrY9fkihagGrTFnzYMz+BjqCL+SKNklqxNkRyXWLebv2qqvW6Vq2kgb9znd8at8fAw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797887948;
	bh=bp2tujpV/gL5YJMhMOBmvL5C9k4uq19W8OfSW2cscqg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yXVcg38cw53WWMjCq2gH8ZzvnrOhsjnRAQX75cc5fG1FCGXeZgpHgitqPM4U7NH42
	 b8chUhiLcqW5T0UgiLJ1YteEqQ3qYXcv1rq2Pm20NrVrPvO6otzVfgnoELHBo5EluH
	 rhetq5ebBYQMfrnkvlPfXlYtL7J80FYV4MsCJqxGRqcC7oO7RFRfZkxnMAf8woOgRr
	 xDvf5/JUJ/oPrvThAtlPdZWLLhTNEQG6wXI8KD8FOXH6jfSNyeIIkokNOKvbe/acAR
	 X/xxSrb5Ub4BWWOOsTsWqltTP8pwsn7b+9OyILgDdlpq2157IiRRdcJlJNdyFTExlo
	 GX745I2Y5R5ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D7F0605EE;
	Mon, 21 Dec 2026 21:19:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FFB09DF
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:19:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8DED480ADE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PHw8mFrp-CUe for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 21:19:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 00AEB80AB5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=q2lZstar
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 00AEB80AB5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:18:59 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-70059e4dab6so107210eaf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797887939; x=1798492739;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bp2tujpV/gL5YJMhMOBmvL5C9k4uq19W8OfSW2cscqg=;
 b=q2lZstar1VYFGkjom7mIW/voQG0LgToRGo3XzqBBOENTrwLTEFvPoCHAFZvcakBwH7
 aYJjKP4/AbIQPX3qtUcGrkDPxzODVYUMF9ABsTHDuYGlNOdhFPYwIe8XSjVN94EGVGgz
 xKYuxmnk8QQ48KX2PC8lIPOrWCOvPRNduB/vA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797887939; x=1798492739;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bp2tujpV/gL5YJMhMOBmvL5C9k4uq19W8OfSW2cscqg=;
 b=SzpU7wtOVdNonZGLwWpWZcjobkgeovb26DNwYtAQbyq0fcg0I+vKo+AyvIkN+O8qb7
 b2fBke5bZRRQzVLbFHUkkq6hYsMnSewoBlOGZH80uNE33tWETji6/0ysKIxfPKolEWr/
 gKuS4sFHIkYrEdee6n186cqGyBfw0x6xrOTxCaqt1E50Nzclnkmg1TPmsK6q8VtPFQbJ
 TaSD21+9hUNVJ+w1ikU+P/y6CApC6Xyemkx7Lm771UFmVSXwkmZAlDVRQe8Ze9rKYZTu
 OzMyUc8/WJPddDyLSE8f+3/ooppqfxGfmyjKLcci7Hha8VO5pXuc1I0tf0zWWzl2Bvri
 Cr1g==
X-Forwarded-Encrypted: i=1;
 AL+hErHVuGxHs5zNI27/yFNnhk+2iXziw256OpAMitoTBue9IEjIYfb/sw8ckK4vI+ob3ffIrnsZRk8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG2m1Fn1pkjVG/0A0jufTpKxZgsz7j3TNDKPi6tUG6njavBj8SE
 VCY3I/XjyLFKw69H1GhuvPVDGXMAy9SrRfC5LPkrHt3YfnJiqiL4Ql+3x7nV2+WgCJw=
X-Gm-Gg: AZFdTZes69Nu4IbtwTrUJjauIvlzEBtozU/IqsKNY8f7znwU3HG2xGE5dEl+lfgRqRU
 MFazqcTIrQd7j1M13kATqIEdjrrBT7DoRiKdsavvroxhnNAGPpoSVPodCTZltFeA4qfr/jHWGdM
 JmnVaaV2V1UwWiNvz0IvZ6pd69qU5wNzSkoyRpKplH/bdPwe+ditdCzGFYkVqbp+C9a5NxCFb5+
 U4zwGaPfGXR1sOUu2/5ZJcSZsiczePQ4GDfiyJpZ+jtgA/KjF53j8lgOGSQ7kXFHwdb7dfqYDfv
 aRrWjylzZqvy+6Jb6m8mB2xd6Y4QOjTL6lGZSaP1paoe24j4Usq7bNPTbEplbPCUUNkQVya/RQa
 W9GyTNXAPbMKxYsXYammE2JivKjoSptn5VnKViE3/nidT04ATHNNpXt3YLQqd+PV3NSQOPnwNWr
 955MSOkH6cHA5a4CL+ZFsGjdqqiD873JlmusHDZndee4zMCOcB9Xyy/zDvDmwmy9AHxossjU3HX
 IV6b1dd1q1aNrbNRN7prEcKQHKEA9R8mXv+N5xnjCNZXRn/xb7knG49beXt2Wyux2eNOKoaiQzy
 phEsAyOZtfgJxi5fvV1K+UzVTRWfMLJh/vfl+6XPnOYhX3qKG4Zffu12JV716g4alXljOkJBdHO
 FLNGL7AXbGV7WoUyvsaH3gQ46sX9ktxSi6tSGGACDpdWzQ1MqeIt84T9bOILoBP7eDuxiAlTTVd
 OcM9ztkTwJsGiszp1K51ryxE+D6CCOpSRPi1HH4WE76pU3A4cLcyA=
X-Received: by 2002:a4a:dc04:0:b0:729:36a6:dfec with SMTP id
 006d021491bc7-72ec6f0e882mr4895710eaf.24.1797887938813; 
 Mon, 21 Dec 2026 13:18:58 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-866802b66b6sm296999a34.16.2026.12.21.13.18.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 13:18:58 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, u-boot@lists.u-boot-project.org
In-Reply-To: <2da5579c-921c-4e8b-9327-787535e545ec@linaro.org>
References: <2da5579c-921c-4e8b-9327-787535e545ec@linaro.org>
Subject: Re: [GIT PULL] Please pull u-boot-ufs-next-20261221
Message-Id: <179788793820.1862870.11698068724699134714.b4-ty@konsulko.com>
Date: Mon, 21 Dec 2026 15:18:58 -0600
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

On Mon, 21 Dec 2026 15:47:40 +0100, Neil Armstrong wrote:

> Here's a set of UFs changes, adding a new Spacemit controller,
> support for Multi-Circular Queue, loading partition-based U-Boot in SPL
> and a few fixes.
> 
> Thanks,
> Neil
> 
> The following changes since commit 6851b31c76c8ba6ff148f59bf53ce1642ef95987:
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


