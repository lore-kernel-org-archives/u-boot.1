Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC45606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 01:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wRNqB3Rj;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=m8IP/z96
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 83E6E81E47;
	Sat, 12 Dec 2026 01:00:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b2luBUkoJ_uq; Sat, 12 Dec 2026 01:00:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E37608168C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797037257;
	b=iqTRasB0Z8wFzn5TX4pBGzolwQ4347qn5fLNadLNW3U7ISPrmYWp5gMnKPjFQHFe0O04
	 7BbYgMKgGmYNtRzG3B1IGcqfZVmKN5tTm5StMw7FLZ1mGDIvvrYWeL9Bng4P49F1zxKbc
	 dmNYLuxMCEaXTKxuTr2gJlXp6K532T+DN3cAMXQ543PXy4+UJzT/dL6NCcGdenCWw8Ark
	 LFkIo/UOBVKbes8RNkR+0/OsmztWbxVXNEKuHPe9qHnuGb++mGl4oj8c4b9adY1ClQPye
	 45/MzLyqWdt3OOhs9+euktSxMrHcfUkI9cX6atryCuLOeNZNAnXroysylH33K6bh7dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797037257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HRTr3JDT3fTIqjy2Dsw6wGG6rHkT844WjVz+8AZlJNQ=;
	b=SssghlZNgg3ATHz/g4k7gCLupaEXWwRICRC8Iuwtqw79EVb6lp4QY5Xs17uZhYHAqf9Y
	 r5aVyCYkJifBvbgeZAt/GvtEmaRG3Hh65wfzd8ZUKJfNdbluf+iTrzQ0QW6bt6cDw2u4+
	 BByA1LzB1O6MUCSmtJwmF1n8M1IsChb/d7wR3rUeQUKtW9QXk+CZxyCz9yxrmqwU5oR/5
	 CD32enpyrb6YNb+CPHTqhztZkk2xXdlzB6uKQiYhwOlNcFB8PyPuztkwkTgq9nb7AriUB
	 6jrQEv0Boe4aqD71Zu+j8MG3yzytHYnDLzTJRoG73UYfdpHp3T64qlR5kcVKvNQhZoQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="m8IP/z96";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797037257;
	bh=HRTr3JDT3fTIqjy2Dsw6wGG6rHkT844WjVz+8AZlJNQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wRNqB3RjWDK4AZLxQLOUrNALuUYTYKOEri61GKyDbMV7pkPc6aoW3h2etZRXa5iAc
	 4Dm+y+gc6QO7kyOwEZUbHzRXmlQC5tVUcQkQUz+k0NQzT7tpbjDUvf2FKcbFP2YuJK
	 lGihrf7Vgq9m++7Q8DikI9MFS5jMtt5PTsOuGWjxW+s1+V6sWoJg4BsuMI2J512WmH
	 hWD25QmsA1k9SK9qaEwvGb78Ke6044aGHoXrya3rCJNUjuEDgjKf1V1uimaQeq2497
	 nJVroGFID24ibutZSu5xdZSbMfFIiyaowgahk+38g6kRRI0w4pEJEIUvmnXxhT8t7m
	 2lAbZQFFcWy3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E37608168C;
	Sat, 12 Dec 2026 01:00:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 25944F3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:00:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 174FA80F74
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:00:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DKdCdxA5oxyx for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 01:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71D548168C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=m8IP/z96
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 71D548168C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:00:51 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-48e2d5a69c4so680861fac.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797037250; x=1797642050;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HRTr3JDT3fTIqjy2Dsw6wGG6rHkT844WjVz+8AZlJNQ=;
 b=m8IP/z96axamMlK6BNfBSLPD9PAsbXNSEYwq9t8rFeyY+MZfnH6U1X/TSsfkI5RC14
 yN3ffKRNX1lDy01/+qj/ZPeWGjPZblPWd4CYS/ADejgwNovOL19W8Rp6Fhf/8Wy6gpcE
 x0rtYYXcld7QFZGS/28b10cJQjgfATtqgoBD4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797037250; x=1797642050;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HRTr3JDT3fTIqjy2Dsw6wGG6rHkT844WjVz+8AZlJNQ=;
 b=VesEVbs+sJSdeoJ0Ntd8OmkV4QDkQ0iIcb58pZw/CUFEt/+mmZA12VBlwJP0zpPcYj
 ZC3hQInnHn2dkqSq12epFFI/CCg2kfSBqPMbPEBFEEw7/qPO6i16I5nsiSTNuULPPMWW
 5I47E6Ze/SS5+vrAAxmSes0CmbYuf7idd+jZo3+oXhYn9T7o3LDLDV5rLlsa9F6UfKIL
 HXQ4k65sPMtAO2i2x/Lqfcjrrv7FhtxNjkddcGOzyrGuddBdyjKJ6Ddo13F7IHJQniur
 YEoBp7SsmgoPAGhPef8F5ncS78WLWHb6e9GnH4h5Fx/9QI9NnlcZIx4OhyBkBrtUjNLT
 yfgA==
X-Gm-Message-State: AB4q+uEmFAZ/AIPskAYuV2SKGjjao2lDEOyoUXQKUWl0E29rlUiFGIwi
 2yeAll/O7N9YT3AKC5vyaSEQw9zUvn9bUpm7ZtfZtM+A6la4ytgbKMk8LQkbhp/XQZMgDG3Ydls
 pSayCjp6fRvBa
X-Gm-Gg: AZFdTZfwiYVF5Y8GpCPxvWgnZZtG/nCOV0D6imeHUbs8bMbZvxMn0lXsPCzpzgMaSa5
 V1e7JVOHdmphTlkUPiWIEHNePjmrL2qsp9EfrgJzxscEDuhjZ0Ojm2K4XkQN5cMXgbrkBBUrAkx
 ljBxwAzEq1njIKNaTf0gtJuC1dcKjhYQuFZSFDILjwSg06R5wHb3WeuvhCyi1qfSjfJYlaCkB+M
 l3m5h5hm+SVbaVQzsztOIL7XpYpR4lMOSLS4lTmfP6kNJcuuJfqm74wRrigjlodPSsbtm4nk2YS
 k8SiNkJFZAAMS+pjQJ8Ko6TedNNnrsF7MWNa0oElOkg+NVJmvPpehQuZ1WYCpDUb3gaWhuMbVzh
 vEiUCA4/qTa5RT4M1H5a65g0QkyPrEcsfiG9d4QRrA2H+bynyt4yT1EbM9f91IZyBvtNRUtSid0
 CTxwqfsdM9VszNbKaB461a2PXIlSaPhMlL4FCa455XlC+TdrZGwoDUVoGEwaunWVysW0xDo2Mzv
 FbXDxSo6yGnPOZrRgrCk6BrmspE552RJXO9BXQKQTiyhVd5TMa6s83nr6DPeQqyPoQVqrCJ+uXR
 VuFhr//JNzyy1pvWBYVViI0m39VTqGsozVBJDxA+t7KMw6tKy1+qv5hohrHBOdBsA2Sk6Xbvegk
 xEGne+TCelfTexOL4TTR9Bb8h5FXemknN5CZA5omdD9gMApacFLWGfTMF2iD5iOx9lBm7DfvbUo
 poshij+3mlBAkOuqD2H++2AytiDd6YYg==
X-Received: by 2002:a05:6870:31ae:b0:494:abea:ad80 with SMTP id
 586e51a60fabf-4fac4448191mr4018444fac.28.1797037250392; 
 Fri, 11 Dec 2026 17:00:50 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fadf54167dsm3548316fac.15.2026.12.11.17.00.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 17:00:49 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: padmarao.begari@amd.com
In-Reply-To: <20261211081312.24152-1-ilias.apalodimas@linaro.org>
References: <20261211081312.24152-1-ilias.apalodimas@linaro.org>
Subject: Re: Pull request for tpm-next-11122026
Message-Id: <179703724926.3398125.14432987968144860237.b4-ty@konsulko.com>
Date: Fri, 11 Dec 2026 19:00:49 -0600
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
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 10:13:12 +0200, Ilias Apalodimas wrote:

> Some TPM changes + a minor fwu update for the TPM tree.
> 
> The following changes since commit 1ee9117fd7025b47e53dbed378e7d583bc5710e8:
> 
>   Merge patch series "tqma6: add uuu config" (2026-12-10 10:58:20 -0600)
> 
> are available in the Git repository at:
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


