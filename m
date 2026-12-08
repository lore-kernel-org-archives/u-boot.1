Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC7D606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wSHTFXSJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7Y9LKei
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6447840A9B;
	Wed,  9 Dec 2026 02:17:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bAS4zbuRAGkN; Wed,  9 Dec 2026 02:17:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F63940A92
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782676;
	b=kpw/njIjTAxiV6H6uSLlq6WnYD75fCfYz6SGxDpmh+VeWT70Nn2QqiiNIvS2EBL/SGm/
	 K/pnHr1Ygrey0d1+I6VApMYedB108c7qNEg+HyZXvWkiLMZz3PkN5hM0LpIqUqbFKDgyW
	 c3O1YPxEDCqC2QvvGmbHDi9jyd75Kgo47TU7J5h87aeaGQOAdQH4BPFZHoB+Aa623nq6U
	 0uox9UGlXEb6SC1FasLcgezrdTZToP4s3vK2jT4nLnJmncUrhZDbkGlaqboNZdZvv9AKj
	 37n6vm4iVa/NvvbLmuHypETSSPs/P0GJ6FjwGBPDtNBz1n4D8ciyCTOf57wGC4qD5jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QJMyeHx4q5+gtQsBc4xL1mUASi1cGyV51m63fSHuOhA=;
	b=ls53L0d5xAUgIqKQTS/NOxYr3oav80bV9w0rhgQHcQ+yKPmfmDq3r+ZFQU5ROqFYpNfe
	 j4/G1+fPC5UQXuLqbwHlBX86dPZQb/qQY0HzLALZ8aIMjOT+gdf9RbtKfXVbNZXjNEk5U
	 wTtgpHXGTKLGEHqst8AgK0X7zzpV629EE9XABc+68ElZ968TJ5OqCAYefHTWVi/UIkc7W
	 tvNfV5rcegCkbNnLxa8Gr26nxpTcbXTzZ1KbvYr1nsFRGq5JwbAZrFb/bzUd9xRtXRGih
	 ym5ypagD39NoouX/LoEORWR9PVvo25UXEKMOQ/I8zNcJYiDiNHslJCVa6vdfwXu2P8w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782676;
	bh=QJMyeHx4q5+gtQsBc4xL1mUASi1cGyV51m63fSHuOhA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wSHTFXSJvUthFsxt51GxetYhOUp/lGO5L83z5BmNcn9FiYK/DPP91atZx4Wd08JEX
	 cC5BPQ2QjUrNtnWrukSnZotlxN8x/scK577tTJ4oiGU3KycW7gemCAcz0yVUrPI+sy
	 HfVaM6mXeflnMDQdBFHna3OtltXxOzzErAyf9TOIvSyoMfzqEPrjYT50hs44WyvWeX
	 D04oMxJSRLvWJcGUHHbQ2UIPGDXB2sh5d4Uo9ZemX+Wv+DhfVv6azvoIlqdQxqjhRC
	 Ull6IRJlu/2miCIoJhUY5Nz8p154AFoFq++fALhDHCd9cNfCiBvn7w54Sa7GZGBciG
	 23hbEPk73QfLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F63940A92;
	Wed,  9 Dec 2026 02:17:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 359F4325
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:44:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1BFB7402DE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:44:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DDreOOA-bqey for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 18:44:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 41C9C4007E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12f; helo=mail-yx1-xb12f.google.com;
 envelope-from=ok563595@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Q7Y9LKei
Received: from mail-yx1-xb12f.google.com (mail-yx1-xb12f.google.com
 [IPv6:2607:f8b0:4864:20::b12f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 41C9C4007E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 18:44:24 +0000 (UTC)
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67dae7d3f7dso165440d50.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 10:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796755464; x=1797360264;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QJMyeHx4q5+gtQsBc4xL1mUASi1cGyV51m63fSHuOhA=;
 b=Q7Y9LKeiAJJ+eSmg7LM6H3TUMbjV7fbdfl1eZK12qYMITC50UrVRSYge/JLD7fA1Pw
 Hx0zpFt3csNT2f+Y1NtEja8/LXzJ2Z+0A+vHelgwWByrbdMizeWKfqznEEpT6i3tk8/L
 K1rA3delGtUT3CFbXtCQsme/GXZJ8C1cPsLrmLIpIbxuLWDlDwbO2LO9OO7QaoVQrdrX
 yNbNJ55Wl8AubzfPAh7pbudYrkrMsQjl4/LkuQxqM2wJv52vC4Oi65OB9nwfLHhJSJGg
 OP5G9NVktNwKUFZazbPm8zT3V8sDX04YN3It0Xh7RSFYEnP4GrojmBCiR+SsvUpalmPq
 z0HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755464; x=1797360264;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QJMyeHx4q5+gtQsBc4xL1mUASi1cGyV51m63fSHuOhA=;
 b=jn9Rl8ggHV7U8NbVf2F5WJaVUpwQNAXxRMkFbJ+9GBsq57T/DQWshnvs1pcreiDG5Y
 KLuk+HKozIEHlV85LmGUHFuqlr9XKzCL5ePoC5etlQNmUB0wmL/qyOFr6RabfEJTIyai
 hhH3tVxdTKFF4u7jIy0dqEgk7BCFc/Su9x+HBaL7HRCeOOUh7n6vu/5WIjPXrIt0CXTs
 Opp8UWYBw/JdQb8WVHMv74iibS+8Iulq0zqIp9JzM7+EaMrSXOd1S/7C1KLqkmUnBYM/
 nBHCl6B719VnLzXd9BX/7GplkKqEqdbb6wp5oYNYPe4MVbaw69HP+ZMNglgDOEy2KO8U
 6m/A==
X-Forwarded-Encrypted: i=1;
 AL+hErGI8b4v6XxDyxNbspIwP2Evg7yNlQ9PssfNLSI3E17FYhL5TEnsKRwG5Ze4iKZma9YVz9xZxsE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHk9DPXCSRwWChWpUR5TZ6o4Ic5nmvpD7Kj148P2xOXBn9TXyve
 bEnPbax+K/aP8/FK40vsx+dpOjXDpru5rgvolBzj0jtJIbWY0cIE9XBF+zhE8bu9ta6ZFttV7T9
 GiiPQEGinwdyyJiToKuHUce6ZB9R1M18=
X-Gm-Gg: AZFdTZeBjBMrq6nXNMfznO6xvJOPL7tK9Mj63cVBR4g4EFB/zoZKZeDNvkeYMreeLYh
 NW7W97G+AR37q3BNnzjmvgeJ6y2+Re0unp8M1wk21Qo58uokJN6Zbd9ZLf/8XS3SjuWorM6DfxF
 uPazRWAyJavojxa6LQKZrU9QdEKdBsKJ5Hig5Ez7klxbQfvLjqFvPSiqXMgXtmox+v03ijdWPht
 IX73ZueDGwcVxi9wcIttw0oBmQQlYVtBPXxud5h1tzdhudQN5RANCeX7haC355cY9ztN7Dq/G1e
 2sAlG7OpMDLzvtG4yfMTTC6xXmNbay+qF+f2tlEUiXFGhqakFLenD0wom0UgynELSaqYRvMhuxe
 GP3d4G8Wqc5/Gyxdnftwoe4jU4hdGz7MsYWlti8SDjALlWRz4qvwNTyjSMQ==
X-Received: by 2002:a05:690e:1247:b0:67e:c98e:f866 with SMTP id
 956f58d0204a3-67f6ec84abemr5317234d50.57.1796755463409; Tue, 08 Dec 2026
 10:44:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260814-pci-rockchip-perst-delay-v1-1-dde1904d9b87@gmail.com>
 <A559ED16-DCFA-40F0-87CC-36326040ACBA@gmail.com>
In-Reply-To: <A559ED16-DCFA-40F0-87CC-36326040ACBA@gmail.com>
From: =?UTF-8?B?0J7Qu9C10LMg0JrQvtC80LHQsNGA0L7Qsg==?= <ok563595@gmail.com>
Date: Wed, 9 Dec 2026 01:44:11 +0700
X-Gm-Features: Aa3M54p0Ugx1af7OXZb0O0zYFacz4_tygGceYy1i34-ptu067GwL6DVv58VlnNc
Message-ID: <CAOm9pzC0yXRYRJP1TCjmWFNXfswH7K8c+pPwo3RnfpdthueAow@mail.gmail.com>
Subject: Re: [PATCH] pci: pcie_dw_rockchip: add PCIe reset configuration delay
To: Niklas Hangeland <niklashjh@gmail.com>
Cc: Simon Glass <sjg@chromium.org>, u-boot@lists.u-boot-project.org, 
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>, Peng Fan <peng.fan@nxp.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:35 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Niklas,
> I see the same failure on the same board and drive, and this patch
> fixes it for me.

Thanks for testing the patch and providing the detailed LTSSM measurements!
> Tested-by: Niklas Hangeland <niklashjh@gmail.com>

Thanks for the Tested-by tag as well.

I'll take another look at Quentin's comments.

Cheers,
Oleg
