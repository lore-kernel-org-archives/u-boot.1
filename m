Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C0C606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QfjPDvgm;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ntIOiC32
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F7D840C44;
	Wed, 23 Dec 2026 23:27:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mege8N1z1u6D; Wed, 23 Dec 2026 23:27:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E12E740C09
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798068430;
	b=fgbYzH+/mHOVDnKvRUZUyTnkwctQFdEyXiddhVBWjJRC7Y53gBqLDMua1F97tzkkvuEX
	 WKTabheM2pLGdspwG8FkNajzGstTJVnQTtkyD3+IDAL3um8DVjLudCJcdxikEv53DvyHc
	 OHLwCSfycu/MbrEybrfX6ZgDOopwOiqmERkU/ZEk870ACdW9cZnBa9pln7Jhh8YOVVwUw
	 zKvK5YoTnGbWHydCSBIamCU5est+LufxbAjgUxhZnsn9O2AWgMlHyeENTv4RCjHjJR57H
	 tm3gOk5MyxU5MGAw5k6jFJtx9Jykuzz+cGf+NGEm8ZBNOmkradmzf4aQROZ5bbVeD5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798068430;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SQebFFoQZdHJdC3h65l5a7X2F1LBN8nKFpRXeDu24W0=;
	b=ovJCN8QT0wVEvQ4nIZo6pqCSB5J4wz1w15+/kLP+4wg8NF60y2Iqqhw/zer8jwPZ9jYr
	 LqGS4zCbv/ZR3r9JwPrY8Mszpo7gX7tdya90MIt3AEZUx/qh/NhQx29RpeWSrtMHoPFZL
	 G8rABLA+KDk87SiYcrRxlveXkumTmV9rmdSt3KV1YaAStX7nu/ZNo+UPcGCb8adSRfLLR
	 HmenNllAAeNqoI1AiVTUJIxHrSkBpx2nzsptjwDq65VDft8O7Qsj2hfAWRGXb7uMCM/NJ
	 s2DrvjxRhFzMhxMvcSKOgjA8FZ0Yhqh653EmHS+aTRd8d5cF5oLs/xm4bPY3VDk3l5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798068430;
	bh=SQebFFoQZdHJdC3h65l5a7X2F1LBN8nKFpRXeDu24W0=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QfjPDvgmjb0kqkr9Qu08atc4lUGQr53emtI9s9BiDQJO9j3SIC7Vs00CEPiD9ccyg
	 EHQGeYGdrH9EqgNj9+rrNm1YQqmfkhhYXUrmFNfecZfwo/GvZtqLawuskSjZLVKtU5
	 NsinvtMrgU4CtjTFwbrJ2TK+TK9CHTajiEIiobqfW9HbrNnpj1hC0pHOLs966oy3eV
	 0oCIN+qa3q6QDc5qHIjzYmZbgWbOBlyuUfxSUwTOut/9aquq1B+5tCaLjlIQKb7lOr
	 jglg5E5Nade0QR3XH0MHtDxLAfve+0LDq6bZDvKXDHj0nvEcUgylSjn/CDdOQzEG8k
	 7decjAQx8XCAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E12E740C09;
	Wed, 23 Dec 2026 23:27:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 03A1C1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:27:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E9A7780E9B
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:27:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aKa5pRdUpUqM for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:27:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2534D80E95
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=ntIOiC32
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2534D80E95
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:27:01 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-70059e4dab6so1179105eaf.3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798068421; x=1798673221;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SQebFFoQZdHJdC3h65l5a7X2F1LBN8nKFpRXeDu24W0=;
 b=ntIOiC32NM5pXvgX8wXgK+VZt/B2wLODHiVvnrZ8ktomuv1Q4am2Fs+JxzaVjxMXkH
 aGRD6/LITTK80Gcm2yU75uAQSi3fU0qAiy9pSEDoR1j69KSwmz1Nrde2yvM3zizkJ2jr
 dFwzpcJVUIoyNAChn+w80sAF/wXnoY5T7orRw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798068421; x=1798673221;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SQebFFoQZdHJdC3h65l5a7X2F1LBN8nKFpRXeDu24W0=;
 b=r5YBCnwWtQF/kgGFd4TJ+jx6i+81CbjbhvnYqMBKmg1IJ1EpieKp2to4qnvQiWS29h
 I5HjJqCb7WECtyNMs5dmbp65ptQFTTITqfBwcIdzjGizn167sJgirzvQ8s+hQk+5MIzN
 c8imw8U4jFfwXTwQPP7+fSLbRfC5xg0xa+sAReDR/MPN20pXz6Qizr656LME9SFAb4I8
 cYakGjF4HZDe30FRmo+wA2FwzCw4P9gOT0/yWGh9x3KeUzckOYMqGHxaVJlMnFTxqA2x
 KLwY1dPLLG9Cr4ji5WuQxIWupE0sd6isYSPhAnh3dawCKaV2QUcVmDuo0dQLUdpxxQk5
 1spQ==
X-Gm-Message-State: AB4q+uFwpnK1oR9QiWaPvWayHOYfcWYiTFiY4lWuDAtuCyWCjDRhkdi6
 wf5jBKvAiG0g6YefikObbsk7QzFkeiEEUvtFKnZ7sp7DKLS0O7GlcTNGtTj8AwNtXuu/6IjxgOt
 bl8azRhCYow==
X-Gm-Gg: AZFdTZdkIMYZL1zeEJjradx4o17SYDSSv99aGmtKmGSke25+e3cub+ZIejDvnOav4+J
 Km+SawSfY0EWPzlBs9hCRtJP+t1HHIw2vesLGoU8us5wnO/bTu13yt5TpHZQ7EwtGpqsF0dprhP
 ILoxT2KRnCU4Ps0RyyByxyvtWpTJ6NsZBmR90fbpWYmn2Sy+D1lbQTSsvbzE9qUV0attsYuq2zc
 NNMpcqng/Q4y5LzXKIErk5bE3qmhVUgEbE1KQxKHn062LiLv0iUdzrXKahK9WcNenwJxCJbQD1h
 zVw5krf81w2d4y1FqqKlWpg2v7+uwBBvcGVRdpDGacyemCf3g0uc/gyKjB2gyocSlkxLC5OWgR6
 Yfy3qmsETiM1nHHbFgy8+4+OP2yEPJm3q/Nc/rPbLaRRZrBm02izFTBG+f3dM4SQ7J/PiCJS/Pm
 u6vZHg3N45nFCMlgohCceGtU5xgO84pe+01Hfk7BGWkAyxkcHGWKSlaUmHTl+Y5SmEggRnMoDEE
 11uv9169OPeLK+OdiS/j5SlHzTF8DFotrjz7zcOW2QK4v3Y4js4diJ5xr8jKGqfgM7jTSxNXC1r
 RYXrHOmh/6mmK36uQEga18oCKjZOEUN8qw9HCexTK18y10re9zqVjRn5/dsileOeq34kfr3UM1q
 6AtqFGwr6F11rZI8nJDhDIHBskSJqcTQ0M893CNqhwwldwxtbNdeVUl90NLUwXLGxYcgxjphW+j
 Iy70PATdeYTE7cj8dX5uH6mYCURLQVPAr1xPQnrfdfSafv/CoKYzQ=
X-Received: by 2002:a05:6808:1302:b0:57f:c90:bbbf with SMTP id
 5614622812f47-589a451eef4mr6089013b6e.34.1798068420813; 
 Wed, 23 Dec 2026 15:27:00 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-512097ae65asm13724289fac.6.2026.12.23.15.26.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:27:00 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
In-Reply-To: <20261208221824.624934-1-adrian.freihofer@siemens.com>
References: <20261208221824.624934-1-adrian.freihofer@siemens.com>
Subject: Re: [PATCH 1/2] ecdsa: fix crash when adding a public key with
 fdt_add_pubkey
Message-Id: <179806841988.1633274.9974960215800193978.b4-ty@konsulko.com>
Date: Wed, 23 Dec 2026 17:26:59 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 23:18:23 +0100, Adrian Freihofer wrote:

> fdt_add_pubkey sets up the image_sign_info without a checksum
> algorithm, because adding the public key to a devicetree does not
> require hashing. alloc_ctx() dereferences info->checksum
> unconditionally to allocate the hash buffer, so fdt_add_pubkey
> crashes with a segmentation fault for any ecdsa algorithm:
> 
>   $ fdt_add_pubkey -a sha256,ecdsa256 -k . -n key -r conf u-boot.dtb
>   Segmentation fault
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] ecdsa: fix crash when adding a public key with fdt_add_pubkey
      commit: 17dd61cec6bd18109a96f81531d1e0f2f2bc19c1
[2/2] tools: fdt_add_pubkey: set required_keynode to -1
      commit: eac0e4ad30535df4e81c1b4932cff9fbbc61434d
-- 
Tom


