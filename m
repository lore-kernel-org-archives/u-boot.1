Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448D5606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 23:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aRV+ky87;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=iWSaltEb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 132F180D86;
	Thu, 24 Dec 2026 23:37:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dFNrF7BKKNDr; Thu, 24 Dec 2026 23:37:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 385AC80CDA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798155467;
	b=CpdDBS4rdPs8KWm3HyUZ0QMM6lvraKwda9EEJ5hWqOqJMpSanvGS7g50EUAolAX7l3Tv
	 hKdnhbqgUghpkU+eE7iSeXmtFbwTI69h5zNN1+K0x4mAbAwebnyC/8fCZcntwIkyzSEoU
	 6f/6u/GowsLmfLlcAi7b8zwKES72znmXF3nQa9ToCmze8mytQ2EMsN/A2udHv4G7Jva4d
	 9oXmTgcVqhza0hGJE42fbWgoeDYDW2KAQvrTrL1zJs5CPWeA0zLyEKhOvTHyN7sy4Fugk
	 BLdzqIZgntENgX0VeXQq3cLI+YHBDCqe/h3bl0PgqXuNZe8wfjiW7cZx1wseVgCu2cw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798155467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=2h5EfDJyk9fZI1MMtmYGWodjLkk6lUC8no5/WnfMisE=;
	b=EAbUxhG/dGrJ2pYAO08zMt1q45UZs2HUrmYyd8gg7mBZsvQDqlK2+V+d3UL4gl8bD/1m
	 0YbFmvgpyEhP6tn9GrE9lxr2Z2lEX5DbGE5r3yPDSYHgcftqdhv4Of61mPL6fkQ8s/oip
	 0d5NsZKBTcUtdavUtfNqaE1UV54xfGZO2TIsIDLnOFmLVWC0ji2zZ89CujprRDyodAgUb
	 h9M8/HX5WZdMGhwnz1e6k0oA9OyBXZQFTlXRIaEzDxIiFgxHStIIXpBCsAO1Yrs6uNX69
	 4IrEgZnX3BmCYyN1SyiG1xUkgbzKuDZ8do8ml2cjSgsaF/kqpUD/LYy6p7e4rFpKNdA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798155467;
	bh=2h5EfDJyk9fZI1MMtmYGWodjLkk6lUC8no5/WnfMisE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aRV+ky87a790G7NqUuO575wNcvjPp/Bi9SpbBGrjoMSWB9oY/ZxLMY7iD3hMZAT4H
	 QOZT2gvXtbTVkz8buhVT0eNgEDmrXYq92Mci6gDF90bWCq829K0qYiilKai2oplLNO
	 kuUV4hIXvB/+ic6YaNgviASvMr392/Zqa3A+VbuVgDDta4jQe4NJwV5NXpaSiU5M06
	 9h14hiHZjF25144RMyHfkNrlnhyPbk+dtXCKMKOUIwpUg47tHIiHt/K8+JPYqQySu2
	 +/H8TNjeKXbFVaEX2q5sI8fNPD6eILdzyp1isou5I9cWlLt22hgCz9Q/7EqpbJIvpO
	 GvdY4Sp+egxcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 385AC80CDA;
	Thu, 24 Dec 2026 23:37:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 70F04389
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4B68960A42
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LGuFIwBV4lzd for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 23:37:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5920B608BB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=iWSaltEb
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5920B608BB
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:43 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-8665dbe1d36so2009265a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 15:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798155463; x=1798760263;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2h5EfDJyk9fZI1MMtmYGWodjLkk6lUC8no5/WnfMisE=;
 b=iWSaltEb93j+BcD0l7dlydsHDMOruD0amRv9+jsdnYbqj0roFa3DJg8l9QVbAOk2Cm
 gej3SwRRflPd5f/O+f40+m9E5c2LeWASukLB43iTlWDE3liAoLZgQjPnPyE/A3ltj3i4
 s3OyruZQjN80oMgLECuhM3DMHhETnkgG0ulPI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155463; x=1798760263;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2h5EfDJyk9fZI1MMtmYGWodjLkk6lUC8no5/WnfMisE=;
 b=VzcjDxTqyCIPEEokNxritW3H+UWjyUy13FyIaC49q4ufqTX1mchbAa3/cwAZltGziY
 N8yz5oxyRjRACa3Ayg5C/WTFIUgYQufdatffX/yMGQTpN5c5yFcEtsCJqTpNpydJpig8
 yGzLXL1noh0u99YAsQ7BOI7/nsBecsLlLY35UZyQTdbcSr6O7uP2IVpsc7Uf/mNH0PzL
 /PTEsoRDzGfV8txrnCvGZploj4faxdenzdDJaG+b6p73OsIVVYt0bxRgSS7H4PJzfIRF
 dQsucK/ejorFTex8Y2lSaM4gVtfKWc0Aoj4zrGclILYtR5P88dZ2Yvnxlvj3OpuSgZmp
 zqeA==
X-Gm-Message-State: AB4q+uH9qElBo38SMExtlPwVv4O6uIhjVHKu8cMuphmyjYeIZL6C0L7V
 +S03jV04H0wVQVP+dXqDNmm1b2H5PQNDM3KtkImQfYp3ee7W1L2lQ+i7zkql7Xl2qXI=
X-Gm-Gg: AZFdTZftLglgmA6Pt/d7QnUHpxkDBKFQ0TIN1czy6ZS9jeuq8HgWt/V8yXZ/8bkVaoa
 3M36hg+GlDhTm0/IoDupX7mOT3qXzpAFNDmu9wTDKLO1oWOGKwKvjUpPfOUDhQfjiJiMB6s24RE
 uVndXGndjlW0c7MxQZTP0Q79AA04DLBkQl1zIrD6nUhbKX5CKwK2vBNFJ37rWFtHk+mQI+JvGy6
 BH9mXYx+jfcoPLjyLmUHdiWOtgLuk2dgU+a2rl2Ezirei6ub3JTtw+P/zT7jZzGt+dUIXMAbr+I
 EwmOwDyDiGLqE3Zxdb5MFlG+AJ5gr1qYU+SFkg3IEz8b4y8PYhcvhbYXfzhVU4Y7A8MQwIYnHzi
 D6oheAAkye2YyKjtxlNqYqP+QP3uwQaD+5NDPIJE5XJarYgp2094UBl1u6DLPEhoEibDhvspd+3
 UUk5/59qkbmShlvcEYbMbnYkrZNXDCHGimiVJKtLJNv0VA15oDGxpGrxGc4Ow45wh+0VbEPve62
 KIqm56uF08/qvp5DorDH51vf4ojZJYWelP0MII4Nbf6rwt/mXCWjpkYl8gc4dZQJP+qHCVHUTUK
 7Qyz4/XIrCUDakzpZFIRaxS8QgSuwC+PFfFwJGHrBLLyk2+bMkJu4GMDB9faVcSqR4L8f9OiUC+
 9TMai8FSMylh2GSQFk8E66c9cFE76BuKWokJtbtbsiJG5LEMyQ0m6LB9z01HaR98Iuq35S86LMN
 DzUJD5mrjKLlRk+rPuObZTIC3bUmOtuShnzXM2e3LVpDb0D6eyOmM=
X-Received: by 2002:a05:6830:4111:b0:862:bda5:b876 with SMTP id
 46e09a7af769-86683ff5877mr8768287a34.12.1798155462805; 
 Thu, 24 Dec 2026 15:37:42 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8665c53ca2bsm15385703a34.25.2026.12.24.15.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:37:42 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261224103916.2294972-1-bradley.morgan@linux.dev>
References: <20261224103916.2294972-1-bradley.morgan@linux.dev>
Subject: Re: [PULL] u-boot-ppc: PowerPC fix for main
Message-Id: <179815546232.2163974.3030083036234210203.b4-ty@konsulko.com>
Date: Thu, 24 Dec 2026 17:37:42 -0600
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 10:39:16 +0000, Bradley Morgan wrote:

> Please pull the following change for PowerPC.
> 
> The following changes since commit 496cb67596cf83a0c75a9ccf138c6fb4069c730f:
> 
>   Merge tag 'mmc-for-2027-01-rc4' of https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc (2026-12-08 11:55:32 -0600)
> 
> are available in the Git repository at:
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


