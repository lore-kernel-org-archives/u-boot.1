Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23AD1606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 18:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zT0/Gk3T;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=G+QxrCSG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91CFC40E16;
	Tue, 15 Dec 2026 18:37:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8K6QWpH2813L; Tue, 15 Dec 2026 18:37:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B2F0540E0D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797359870;
	b=pSvQvHLisVZEbBaS4J3Yf7rQxEBnNbe2SAJJpUu2U/8xC9KOMdupjiM4b8QwASNxzHoO
	 uwCFRm2un0j+ySXc4hpF528ScP7VPn5F3gBYjAmE7ypy/Ky1XDkwHdC2vREXSkdf+WNri
	 6hme0DezAOQ8GUL7MCxkCFpzJPnaBk1y2G5gmUGVx+n3luhnx6J1quGhd17MRWIwje1BW
	 4BcgSz8kXNsmmEyzTiJ5kLN4B5hk42hBGQgndY/7o6vTVKmB3nX/6WRzh3YKHX2wJg8fr
	 a9KRK1yapbBPRfo8pqZBQ5pSJk/Do9Vc+SuIadEzjx3YzIF1yE68vw23ZepVIaqKpqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359870;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/zBPvprqxEBTgcCqX08dlDW7qhnwTRQsKvBcP9Ug8jg=;
	b=R43o9/QTK9867PXQZZLQ77kVE+b3suOKPUmeB/agFgRhLvjDhu694lBAt9nxsQVRfr65
	 Ws5Y/35tr/UenYq2fo3Fu1Y36wdaEwt4QNDIe31SIiaaa4A/mhrw+gQ2Li4XWAqgTgSbd
	 tMWtvG7yb7f0ZZ2t2763avvb3ZZ0cN3pabDBUDo3oeNpYQbm9qz3xOpWu7uVU9svDZaZn
	 wekp8i3u1KrCTia2eZ7/pYfDVMCioA+ZLzuylXJz7LhjtkuukqjdfPmzofebcOu1iwaI9
	 KHhh66RxIxLzaWOb2yuKkSximk4LIfYnLG5zr68dLX4UqwdS+DvYom72jDJJPFQ2tSA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=G+QxrCSG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797359870;
	bh=/zBPvprqxEBTgcCqX08dlDW7qhnwTRQsKvBcP9Ug8jg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zT0/Gk3TeoZ3mAC3fvrC2ll2sV43WIfPqJ7cZx82YQDVhZZHhi/RaHGvjZZ/Zw0NX
	 Yrw52RgNytEcRQYweTBQbIg6EHgYsDrrrPxmJxdb0sXvKaN2mSJekW1Z3IhE9vTPpc
	 S28F8VA86tNtEnrKi3yZ1NSQWRopKQqOB02KhLnsRXflaeMQiXeZT1VODBilbjO2OP
	 5Q1mXyDehSJ4zxw2k2h/+gRqAgmln1jy1vFTWxVXe4W5P3PNfVDG2ajB+FmKj89VBv
	 nWJMrR0GcJMUwSGtLyVdBb4SRtlMXoRXER1EQSdkeaXBAD1dh4F2VH7WXxzcqIyq1G
	 j2w+rbnc0tNHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B2F0540E0D;
	Tue, 15 Dec 2026 18:37:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 436E44AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:37:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1547E40E0D
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:37:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4a9uJnhWDnxO for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 18:37:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 484B540BC5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:32::8"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:32::8;
 helo=mail-oi2-x08.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=G+QxrCSG
Received: from mail-oi2-x08.google.com (mail-oi2-x08.google.com
 [IPv6:2607:f8b0:4864:32::8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 484B540BC5
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 18:37:47 +0000 (UTC)
Received: by mail-oi2-x08.google.com with SMTP id
 5614622812f47-4b94bb43008so121394b6e.0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 10:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797359866; x=1797964666;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/zBPvprqxEBTgcCqX08dlDW7qhnwTRQsKvBcP9Ug8jg=;
 b=G+QxrCSGWtwemqeKS2lgY4lOhtPx43Z4QxCfvzLZMVlXmNvKBjlgCNQt/5muIbljhz
 xiWdpcB15Wgy9I528Ib7A+76IN7cY95g2DBsG12GBNjPwGuWyzQMIqg1xmt5Xoc3mJ5Z
 tCA3DNGqKi/QaV+Bfj0Zv39Ul08cQYMV3/oA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797359866; x=1797964666;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/zBPvprqxEBTgcCqX08dlDW7qhnwTRQsKvBcP9Ug8jg=;
 b=hd210KTtC4K0XB+z2bJm+Z85KfrJDKakWvo09ShBaxQeP6dbO88a5ysIKy93m7LvOd
 NwUFbUoKaJ38t/LbG+rg+wU+TvY6EmB3hVvxE1XPmoN3kuwH19D9HJqT3jt18ibFJ2yH
 GsqlMFoRYBl2tuX3EvU+9lRMvKET+zW6P8UiO1gIpN5SxU3jVzXmlCy8babNtRb97q9J
 nQ89UAIuCsW1QEVmVowlU4hbUOgOztTfoOaCSn263X6JP6Jjk9lrMUbCLwdnCZWK8Fdu
 uG/zKsA9Ewo0jJlYTnPfdcb/dD0MxuqdkRrzWFqYsTnJ1USatVtc69d5ThjFcRMVF/69
 kcIQ==
X-Gm-Message-State: AB4q+uHWVcD2blNDobKpPR6gd95hA7b4afXNVDnirXkVndsHxINvzPlL
 FOwDyl76WtcYtSbYMO3nxnBdDDULmRvW+xDl+VHHXeb+tj6WPdpaCf9D3C/0jqeRKqzDpj2qdqh
 LcWT+a+zkFSJ332U=
X-Gm-Gg: AZFdTZeLO7UKt/qYqUzklX4WhjwbhIbsLjow3LlQoy010IEeEbTD+3/IWuDUUx7EqPl
 jw4nSJmpmkpzkNRQk0u4GoJcmv5E4a8zlzIe4WwTvSc8BqkVYefe3KkkE+pcsYYBFfCD4fdvA0h
 yyDVprkA78MwG9zKARJY8JM4NT7e6rHHYKTjMrYFG8cJiVCNDA1RuAA3p9U//C0cIPhqPaUxglf
 CrUBhGJ0LAG9V9+Kl0yTFO62WMcXBEvW1RUNRe7+QswKzs8mbgY3CMbOsL0xCyaWuZyLmHC5goI
 TqwCR4iFdcDuNa/SIg8T0CQV75T5i4pLdyRc4l1AqaXyJv52P1GZZaf4XRZasBABoEhFqunSoKY
 UqE9E8N1s2Ku2BVmMulbQnpJ7rLlrFhfoc+tLb/sGWXN/Yrj/YMA3M/3og7BVpJnLkvgaKXfCdQ
 8J3HRLEyYQrGOPfpy9lr6eeg+au4jajKk3hfjnCpg1eHmKL9GUwrfEU0/x/sxekzIIO6fM/oQF1
 P5Sv7WTXkdgHWNYx46DrfS/byphM7RzztG0FeDpWmHa7M9gsYDtFUUjOXoY7DD8RKC2zetDqjPL
 rgKiYIKt/bd78pkpZ/+08b4a23rmJAKf829WgqmzZu3NX2G3YaGUh4K42pZn55qP+sttUzfVBp1
 WDN1Ibu/7hieCXemYnKHtkEqUjjPCHm6agHNmZHHEOj2+8yoqNWC8m+REWDV8fZ6Q1p0IgsgLmR
 D/8ZPPL2a3g3mt3jtIr9+SoXEcLIoyGOQ=
X-Received: by 2002:a4a:e0c5:0:b0:71a:ef4a:8693 with SMTP id
 006d021491bc7-71dfa0ea744mr2008552eaf.21.1797359866685; 
 Tue, 15 Dec 2026 10:37:46 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa3ea9a8sm2451847eaf.14.2026.12.15.10.37.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:37:46 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: David Lechner <dlechner@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>
In-Reply-To: <20261215154239.2505221-1-dlechner@baylibre.com>
References: <20261215154239.2505221-1-dlechner@baylibre.com>
Subject: Re: [GIT PULL] Please pull binman-for-next-2026-12-15 into next
Message-Id: <179735986580.309757.14037450808716917987.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 12:37:45 -0600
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

On Tue, 15 Dec 2026 09:42:32 -0600, David Lechner wrote:

> The following changes since commit 42680af8d15bb49201b298ab5f62058051c13083:
> 
>   Merge tag 'xilinx-for-v2027.04-rc1' of https://git.u-boot-project.org/u-boot/custodians/u-boot-amd into next (2026-11-27 08:41:42 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-binman.git tags/binman-for-next-2026-12-15
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


