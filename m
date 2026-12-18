Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EDF606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wu5XLg4H;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=pXMHecVH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 019B5411D8;
	Fri, 18 Dec 2026 21:56:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nItYVzcJR3ku; Fri, 18 Dec 2026 21:56:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3F9CF411DF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631011;
	b=jYirwtHQYVXvuMtbIcDXqmVRIn99Z2mQc8TFnxgCPeTJFAdhONKZfhCf97WPm4ViuWAe
	 NyugffNmf/fNdVQtiucGHLg4yiw34hwppZtIjmNxGoyWOG5KPqQAZXP4tbdqgBbD+U79+
	 ux0WqJq95ouZd3hypM6SZpDG9wnGYJwzFh7n1iVIcsMHS7x7EYWq1O3lhbK0mHdknRhWI
	 aCftOegAL748gBjeNXepI+17Xwz6UzC2Y50YPz54iumIYdegHgfeXnqV9/DnrY833XzSM
	 bINiZ5UbIdxghHs79CWfqcUXBd4Rmt9bzuVNxCbPbE9AzuZenub/bWDulyM8nmkvGTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vcxHge7+U0iQaDrREvjawYL9XrWywRs/7YAtYH3nF/U=;
	b=WpXjC30WY6RYH1XvYljup3VLyt5JvRWsi60wV0/JoAW/FqYgqKcN93dnaXXYaLjbTenh
	 qxMCmlSeUUcjWkWr/JddXNdZSAeRYeErFn3dEEzW8+cYK9MUnbGpKvE7wVymVvIxLni1L
	 u/qE3F9jjYTAuIrlwvSpc79s2kvMUIFaavkiYxqGy3ETFHyWEP0GZ7+SBTM8aoIsPpmHx
	 DnRklB32EAW1v6GAbuffynfadM7kUVMJyfPBxcMJXfym3JeQNcg+nhD7o8ARWPfbZ96Qc
	 W8YDCezcEHpm4r96alZxP7DMaynWwoBS9+IWk7rI5C7JwXC3hz13DeMl80y575tp4sg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631011;
	bh=vcxHge7+U0iQaDrREvjawYL9XrWywRs/7YAtYH3nF/U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wu5XLg4H1ncb59C3LLESZw7VilLmzyKxwgihG51TdRx17h9nsjlD+YZ+L6NHAe7nn
	 eKgpmzwYl5rTFTnzNL6rA9vlCj7nYqCNzjBNJprN80CmhB+lLUosfoUQNp8YbMa9X3
	 5PfSMrR01ag9NOIa+hNYtWipWohREROpao5RL2W7WVqzVWoYmxfvJcgmMmFdNn8BgR
	 7eR2PLonDaDskIiIWDlP4vRbzF/e7YGeSUOQ5gDWm9+yAlm0pfPNQP3nnrg48XIjbe
	 SRkg8cPXSg8Ml6vx5oxxPVC7c+EVNPyC6tw8/r285cClN1Yd14jk6cEA2dJH80eAZv
	 HDjTJ+iU3ngog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F9CF411DF;
	Fri, 18 Dec 2026 21:56:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 655339DF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 464EE8223F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1WEvFmrUrIJg for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 723EE81E58
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2f; helo=mail-oa1-x2f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=pXMHecVH
Received: from mail-oa1-x2f.google.com (mail-oa1-x2f.google.com
 [IPv6:2001:4860:4864:20::2f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 723EE81E58
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:38 +0000 (UTC)
Received: by mail-oa1-x2f.google.com with SMTP id
 586e51a60fabf-4877837890fso1393171fac.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797630998; x=1798235798;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vcxHge7+U0iQaDrREvjawYL9XrWywRs/7YAtYH3nF/U=;
 b=pXMHecVHaBd8/4j2AML6/Aa/2PJ9vPiEG5fLhsfL2L0Z1WaAe6A92Qsxe3CC158qy1
 cNmy2o1FhQoRHYKBthAKwwe42tYYhGMRGRruf4AlOle1O0TIgfg0kXj67wK4O7h0WcQY
 vmvFwvalOYU6wY7Swg35rysw2XaOMSjfmAmCw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630998; x=1798235798;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vcxHge7+U0iQaDrREvjawYL9XrWywRs/7YAtYH3nF/U=;
 b=t2ZsMbQDLqLFZnvgsQh5IT2sFakJEguCDowkA7kzjMpDo+AH624BUov1CGzEMs/m7c
 z8WmVBDMfMgS63a63Xfc/C5dbi0SNZYMm4SzcNjAxedZSbK7AP41jYFnXsdWwVURxenf
 uGCxjPskv/GgoSo6JDRfh2Vl/n9dyvY/6czuzhWLromrxD5I5LkEBY593m7JfSs5XCD7
 GMZoIGlLPHwlqTqiSQIJwGpkTd3r4SlKczRiib6IscflcdyCEVTW1Hyl6ndSVBQQcpL9
 1jBT8RPdQsWJUbpVxHge5lIyGcaRAn8KL5QWdBkwwits64bO1UWRz6yckzEWXP9bEI8E
 B2wA==
X-Forwarded-Encrypted: i=1;
 AL+hErE4YD+55A5Jd2L+5zkIG1qg6CIkCM41yC+SEEKHc9FrVunPeld+ei+APsEs0qphiDuA1V0IjPk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGa9rN+pNXiBhH+gJdZUNtYc+zBSd/z3sb2h9FwoaLxI8/wUvzk
 jLnXFokGZaMBqetx9W823Hl21F6mgJGZ6ppmyvnn0QjEE2ErG1GfAaVbh+paTngvMHFt71HCJ9a
 dOPs4ctxH7WU/
X-Gm-Gg: AZFdTZedBjXooC5aBlHSJ2drHdtFALAvbPnQJLAZh4tdAif1aOm7TjERoDbYx3gn1B9
 h04Yj1MbLC/WcE8lleMHZipQnl4GV/HFtVr3G74VWtzXFIx4WT41eBIDWnqOZbXNDfo2LXskYl7
 MfjukE7u2+9ZP5WoqBedlr8c6DQG+T+7X4G5e6/3kk5N95eTJOhNRnySSE5F/26LGwFtC3spH39
 1MGFZ4q44YOnL7dBAsg4sFAs7JYEfCme2o9bESm4tknLwGLaZew29HlHNrwCYojbDc/E9fo2Bh9
 M6t/Qp0s3H+TbRSiB7wtCTUU0WvDuqGhmu8GtTSr3ZcxspgbvlTqMbJQDjnFhSHLS96B50hxqXz
 NRYGPuZnfluPmQZ70qgd/EvonQ3hv4CXtn1KP72ZDyA8EgilLBX3I1RE4larI4UGzPrWgTEpfW6
 v2D5PCT8xF71oZgsPoEjjKEmDj/HRoL2bRKucYwDv2buXAMZ0MjuHxk/VcH0q8ZDaP0qlvLEl1/
 NzS4xd/wWrN8GwT3qXC33dD1VQumADQD8Cdrg8I6AMijedIZqYxi2doq5TSigwsGy3rP+P7CCOW
 f7/CoPBbcOX/3LbFtc5ksHeVposO8FhLBzwg2F7+/SRJX7VoGxLGwMjFYENcjAy5phC8jh10ZTn
 xW5SKN8sJMx8OXn4qrHjw+wLRTjjD9TRSQvaSqp+MfL4Pwi00yJpR2flGloRtvD6dStU++Vu2gH
 9EL6Oz+mI1jyLmZWTpSo5fngUpMjBxTESY+FhKUnTUgyL3+GKIT3w=
X-Received: by 2002:a05:6871:4410:b0:494:9254:5b75 with SMTP id
 586e51a60fabf-50f1a879087mr2861995fac.27.1797630998035; 
 Fri, 18 Dec 2026 13:56:38 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:37 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Francis Laniel <francis.laniel@amarulasolutions.com>, 
 Anshul Dalal <anshuld@ti.com>, u-boot@lists.u-boot-project.org
In-Reply-To: <20261203223248.2332373-2-oss.patchbox@gmail.com>
References: <20261203223248.2332373-2-oss.patchbox@gmail.com>
Subject: Re: [PATCH] cli: hush_modern: fix use after free of argv in pipelines
Message-Id: <179763099693.1640626.8768574645944514224.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:36 -0600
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

On Thu, 03 Dec 2026 22:32:43 +0000, Yuho Choi wrote:

> run_pipe() frees argv_expanded after each command but does not clear
> it. In a pipeline such as "echo a | echo b", the next member then runs
> with the freed argv and frees it a second time, which corrupts the
> heap. Renesas R-Car boards use the modern parser, so typing a '|' at
> their prompt is enough to hit this.
> 
> Clear the pointer after freeing it, as the non-U-Boot path does.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] cli: hush_modern: fix use after free of argv in pipelines
      commit: 8d10cb21d390c7995c98409fa0e8989a28925e35
-- 
Tom


