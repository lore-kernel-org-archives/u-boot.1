Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B52606A332
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wzDWMpaI;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=XUg8gCNn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8620640EA9;
	Fri,  4 Dec 2026 18:30:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5peDQPQmDYqB; Fri,  4 Dec 2026 18:30:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B8EE340EB2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796409003;
	b=WrKDNVBVE0c7GRGOAS2Q6N+XqUSiZNRo7dZMh8Vf0wgaHrQ4atLWbSRFHu9ZWGxajOCc
	 FIQRkV+NqqyY0qkmiMaqUVDE6WmCJVXwB+VPqGuEeeK/T5pG+HcEhzBBEpfzKmjYAxk45
	 2/004SjDVMPGpqvIhI95nXqgsBCf4qtBzy4bw4Zmxmm520MMbf271oseoLU4GLhOWvQ6Y
	 FQ7javy94RARC79p8HPz/jBdzHyr9EOjZ5Ry8aSvk1HV2XM/IlgV2cZd1DEuy2TDeOK7J
	 Sqdn59qDP9oZAyKi5JyTNXmaNJdn+xH70w3U8q/OX9v60AQz7rmxVx0Ka4CdKoAZopA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796409003;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zczhqPvJ1fKkmpgiExC5/WOU9ZgPYyKuCd8vam9TkXc=;
	b=R9/K0nJr33AbLn8EyR/NHM6GleA1kTCvj5+J2DqPlUWNHa0QjP+K3hFFF+tak3a8KTB1
	 DvECSrVlFNWPu8JF/YendsxG+7CEtpKHbZPO4jDL8I/cObR6iIFf5lvF+DSIgGBhdGwwa
	 Pkkjno8PNjNtebqMk/kIT3qg+Ws53PupMsFKwgwKt34isrInPHuguRfNv022EfQq/9zPX
	 c/yGnKugxdPEsddnFViZ0lRmBKAKLzbEUX1k12LZ7LuNdNerKFS6kHm43GvWElqtr/J0W
	 /Dh8f8+LI89D4hOUkbB32oHoX3SKbwl3yIS5ECbRAUxJy80PqdFPJuj+RWDe7q7QjQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796409003;
	bh=zczhqPvJ1fKkmpgiExC5/WOU9ZgPYyKuCd8vam9TkXc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wzDWMpaIbOv8CA9J47gFmbpZTfG3BeuttnS1uoIZXwSOUlPOz0bd5Z6lWDUEOhD+A
	 fX52Sw/Kg9Z11kM1FY7D7V8J3P1iOMf0umvm1eFs/kQtWXHg1CbYr0BNK1uTHhYQ0L
	 WoNhnbM9futSqsFfB7Xrhz2HCYlVZuUYFf6HbX+HDOlnajG1p2WR5l57ueOyGRXf1/
	 y9mPh/0Vw+CxJI+jYwLEl/n7HwrrlY54BeBVPMjQM4cboUbl8RPOH7jDuKEdP0E/Yi
	 pXXkwaBhGb1ya0wkVicEWIBMUmc8bF50JUn7jQrGu8lp6DJYPICCQBwh5+ZsObKAu3
	 K6h+IEYtdi0cw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B8EE340EB2;
	Fri,  4 Dec 2026 18:30:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B5A3BF4
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:30:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 006F8400AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:30:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fbONWwVuwj2S for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:29:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 93FF640068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:31::a"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:31::a;
 helo=mail-oo2-x0a.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=XUg8gCNn
Received: from mail-oo2-x0a.google.com (mail-oo2-x0a.google.com
 [IPv6:2607:f8b0:4864:31::a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 93FF640068
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:29:59 +0000 (UTC)
Received: by mail-oo2-x0a.google.com with SMTP id
 006d021491bc7-6f9b24c99b6so339115eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796408998; x=1797013798;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zczhqPvJ1fKkmpgiExC5/WOU9ZgPYyKuCd8vam9TkXc=;
 b=XUg8gCNnEi+bt1ZtXjsJWwSSnt6nyGJxslZnH5z6cDKnEUSqdXEcUeBFB9UB+TaKCC
 LhkvDncmzhX6L+GSGuVJ9F4rErMHBROjhqaHF97VNShgqPBNVDl3g1zwE7pKgwKrzUml
 +JXvq2+lreNfZ9Vmm/0oTZ1SkkFC3aarbVUjY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408998; x=1797013798;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zczhqPvJ1fKkmpgiExC5/WOU9ZgPYyKuCd8vam9TkXc=;
 b=w6Gp29A0Zr6qDQoP3O4XiDNDh7EfGViQJnJTKwNW6Ei0kZAMiJ4DHAl9cSV1xtqyKo
 EBve+oOg6tlqBqFBmrhllDYe9KHGv+AjXNog44dhBSdLiv82/JbVTSOrKozP8e8hfwpv
 6wtdmjWXKWMa4dTl1k0pa9RlHJNJ1ahVZK8Q7Q3tvl628GgyTUmD/S448+/zmSxHIp6C
 VilZDavNcfCA1tdfTFRgFyX1tnWcX/bme5DxtSEnoUGj8+O0u3dntmhp1zN4/ZcVK1rs
 +GdZk30oTTOswBaCoOBPgWqxHjDWLeRPqgYeQDLGNLB2ev46L5DicIfZeAIBKtG3GCuD
 WbkA==
X-Gm-Message-State: APuU4Z9+IXX4WbkWN97ivX8BMNRGQknL8XuoIN5SElBRXwhw4rc9pa29
 +lyWUlV+YOeogHmVlB3FivbgygKk62PhJ+roIhvn6Nh+8VbfJTjpzsvL2bo7pRG/MANdKb50RwR
 I8fQEZPvTH7waBcg=
X-Gm-Gg: AZFdTZe5K0MR930sFL1nFWnM7oKKrH/tPwZeOnaT1YyPx/rXnyphX6rixVowo8FvC05
 wIiC3iwgLANDVLc48eDU3rpATjpIoSJC36HQY/4RXbxwHxbpoyiAOCj3/60G89QFfMSYrZaNWo3
 XC3IW5dnZO8mdkyIVC+QHeRumptS6RDGmHCgH0qjY42vV/WiNSBf0OOxqrbQFwVELPRy4AuIFZU
 JAGVxSn8rrr5AAd65jOOTp+WjzJx+ozO3MGN/w1bLYYRFyH+GUcjcXqd7c6cvvkUEuZx8tO8TZT
 mjat957a2aMat+pw24uR8dbxtZ+NvGG1YmIc6WY5zstyy+cOus9ul/FdNT57vmvuiHAXGcmB3Gw
 LCASljRWfbxliOL9uZuT/Z7aI6Jzs26MYuSyeqV/3NorFv9OnLkphYulUY+ICjE2CG82MBiN4Vc
 21baTYQXuinFslZkAbGsWmoecDz4k6T1KqDlXCLKpOT3SVeknsVHtUR49LA4UNtnK9azpAJPrX/
 WuFqeuSdOC2RWeBy2F7inBZGOIA97oKt1ZTC+7Bto0qqeueu7OS4zRwesaNUyLd5DMKGdSIq/du
 46p0x8jI/oaJqXmyVzcH+83DVXX31Cm9NOBfDd2IPeZHGRUmdo1Nkpo0Xos1K1yI85/ZKKl5HA9
 61vrnoYM2arZT8Bc2ghrCD8u8PDYsCCVbKLdRVhN2Fc2ViUM/klKt/9A8wk9nK8PUCXIrbvU3VL
 hINSSxEGzcYxB94yPCn2Njnyctr2EYwmtCjuNge2ewGykJv7uc7ec=
X-Received: by 2002:a05:6820:169e:b0:713:9556:56b with SMTP id
 006d021491bc7-71bf1ad6eb1mr2548639eaf.6.1796408998146; 
 Fri, 04 Dec 2026 10:29:58 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71bef0cd34asm3129918eaf.3.2026.12.04.10.29.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:29:57 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Joy Zou <joy.zou@nxp.com>, 
 Alice Guo <alice.guo@nxp.com>, Andrej Picej <andrej.picej@norik.com>, 
 Florijan Plohl <florijan.plohl@norik.com>, 
 Primoz Fiser <primoz.fiser@norik.com>, Ye Li <ye.li@nxp.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <Max.Merchel@ew.tq-group.com>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>
In-Reply-To: <20261204005843.398200-1-festevam@gmail.com>
References: <20261204005843.398200-1-festevam@gmail.com>
Subject: Re: [GIT PULL] Please pull u-boot-imx-next-20261203
Message-Id: <179640899661.2162521.2498794806910955014.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 12:29:56 -0600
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

On Thu, 3 Dec 2026 21:58:41 -0300, Fabio Estevam wrote:

> The following changes since commit b087acc3a35723739373fe074066cd17a95c123b:
> 
>   armv8: mmu: sync emergency page table attribute updates (2026-12-02 10:53:13 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-imx.git tags/u-boot-imx-next-20261203
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


