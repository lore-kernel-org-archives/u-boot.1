Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44944606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 23:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eZ9SLKmt;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=fAGJzZLk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 03CAB60703;
	Thu, 24 Dec 2026 23:37:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wrOXYhdPAigC; Thu, 24 Dec 2026 23:37:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 62D8A6065C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798155462;
	b=eTxxfkQDJ4/yS1VwfFmSdgOdtXK/V/LyaQw3a3pg01YCiZEWeuP3UXgmQ85kGiAte+VT
	 sJp5tf3Ega9mxwiIb6yU1SakaeOjlspwq3pfE9djvtEpCb9Rcl1klcfKMTQrW8urpVPr4
	 ZVMll9dK2+oUTLmZSI48KyRA4TP4dJI6BB4kqdv6oongNM9PsbwPTcia+dFAfNN1Gv9tU
	 W9MPCRjvpDwRrkDJYYyX8TFEBzA9DwQAUwDwNOugNOOaNHgGUEFZ/KehRh+XoQ6tsIFAY
	 ooypajnvvAmXtpiTkw+4U6Ka6YR3B4tFTKAhjbu/h7qN0x6JuE2X+1RYFGKvo3/47Ig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798155462;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=LUJB4AzJ8mySISa99u+kph47i29CuFT1upJnP7zisXY=;
	b=T25G1ldbgUudviEhIzoU2O/DXqIFDyNCc8nPixpmrXn5K07ZJ8Vm7at8LA3kkASkwW4n
	 gi15505VAUi02dUjRlZj0EdMPVJvZ8hssZKFDBPl6zIoF4Dr1NYvEiE7q8ypNXFNUWkKc
	 qdNpRx+5WgK7iMofoG6x3rLvv3ShhKCcXTeewrQc0kcmFe4gUAMRZ7qUwpzCl/h64IUAz
	 wfLfLpRPMd46uBqvBgaknHsT/4mMpk7dWs5kNKv0gpa+12AP+2ED6efpD80OLi8EEQTQQ
	 PX59mTEWJA5VaQhjz28nZD1MF/QIj5dDXnr5csW0jx1WuK8e46AEKhQIg9sYP3S3X2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798155462;
	bh=LUJB4AzJ8mySISa99u+kph47i29CuFT1upJnP7zisXY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eZ9SLKmt3mK8nIwHu/wQtAtPIHQeP2w58c/tanw4N8iWXjnyY06mfHxLi6ldKWvH4
	 EJQMgfozSqqtl8dtJ83nYBVeEhYdR2TEewfD2p6JlloEQtIt8FwMK4Mba9kY1lwryI
	 SNxU2MpxkngH66cecxYUWIzq4lHxaSTzZePST+3hyGOGMSTyetbKzg1Oyu0kA3tAwN
	 d+P2VEVs1uwkhfda8TkMNKRBXDjF8uT9+iEk69TihfZofdCChGkRIIhkfn3vu5rZ/F
	 rBnV/y89+Kf7m1/Lc7wWZ+QiZ1oRdJpW6k5CFI7y5w7nymqOkhI6mMDdWcjgrgKYWC
	 f8OJWUZS7UbpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62D8A6065C;
	Thu, 24 Dec 2026 23:37:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 89CC422B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 70411406A1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cr0KxPBG2wHF for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 23:37:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 797F940692
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22c; helo=mail-oi1-x22c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=fAGJzZLk
Received: from mail-oi1-x22c.google.com (mail-oi1-x22c.google.com
 [IPv6:2607:f8b0:4864:20::22c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 797F940692
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 23:37:39 +0000 (UTC)
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-5863053fbfdso1928127b6e.1
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 15:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798155459; x=1798760259;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LUJB4AzJ8mySISa99u+kph47i29CuFT1upJnP7zisXY=;
 b=fAGJzZLk5dm3r0YeDVgAWxsMA2mV73KO1Puqg7tZerPdrixSdx1yQSw+XllvqhaQ6R
 4i8L2nwP6zAfZL58Ae+gmsbx1LC+QujQZni8HI3O0P1NTR/mPVVpUnmG0Uw1DqwvJCYe
 2MtdquFrizXkpokDfKyI3lRzIpwTDfyAD1KLA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155459; x=1798760259;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LUJB4AzJ8mySISa99u+kph47i29CuFT1upJnP7zisXY=;
 b=A0jM69CdXOd75yiw5JwP3tq3XSdV/tTHzGvT2NP7Cz7O37X+g93Nh4K0/Lbc+uq6nU
 tdJGxfqwWrhYmNWdTo67dFgIijw5jkN+vDa+ZGE127ix36VV3qEVFrp/TpgnMbdc89Z5
 YK7gfNgqNz+Mu8sAhxkJEfCvpqb3Nh2A1buY+oy50TRYriETwW3twJKFWxIBxkpJc7XJ
 rSwvxaMZKxk9CrZHHdiWHyQzjWDYIz0lKjO6kl0HVfI9MMIfSoRD7MTkDkAuEq0IGZpy
 WaYtjAXI+YU0dsqrZME8OS4ezYLzxBHug30Ud3+lQf9pMtfqHxlwmLVjpuv2CN0yhkU+
 DeiQ==
X-Gm-Message-State: AB4q+uG3wU5PbudOGvqlubQKCZu9aZg1Xxr0/lFH659TVGLm9P72tFxD
 kntFWWdUiQBUZ3eszZIZOn6BxnG/drsgWyxavj0Sn4w0KkopadhfSiDHeM3ieIfFkpD50Eut6fc
 lPgaXSbABfg==
X-Gm-Gg: AZFdTZc9ZokIDmcWj66XcuwjEd5HpqmHJ4iJcdIsaK8pvNIP6xId1y1FMGa63LmHii9
 PmPXt1aA6prvitz30V8S7V+Jbl3nJ50okRHlZVky4W6cq1v+/quWufXSpj9yGqMnOr5dhGNh0R+
 lLTMZxSwpSKTRkCJPJOZXuGmF32e2qKYFeSrfsjYgDc2v9MbhUoB9aUC6N7zyZCWlIIOKl55FpB
 SLsG1EY3Pp0usBQoXKTwGxYtxoG2OdxJ2Anmy/o6nr6cO3rSPngMFz4LhKMLJ3BSAoJ6oqT2f2G
 xiNURBQvu9CcNGCfl0+r2ByWJJSXiYNWHg1Sx5zy3VT3doXTSI7HeRlMtbKIe70rmLWZ6IvGOP1
 dTsIkIfzyPIZR15+YOAgQJYfRuxliyMnaRkFG3msHqY99egolPvEprigkspThU63QgnG+ZcAdrb
 cW6fIBITWmf+W+vpeVREYfJawqANFg32FirnHfwUK2QcmOiJqkuW761Yc1YvhR4PuaZfBF8F2+s
 VtIbFEVR4vfji7oiHSI/MyTjktNAAgQBTkpCiM/Xeec38rexRJDY9T9SzhuEljwbtDYFYFQcffy
 h7GXqLl51AP/iESQAKweGot1zDe7/RhR2rqWhZlgnCDQTs6aeh3DbMwBmBg9gjF1tJaWxUgx4yU
 H2jHRxAyhSItK686b7QsWIrDPueceT39JrmskLOlwAm+PYdwUIMnQTlJHFACEQoNRTtKoVeGrrt
 EJmoV6u/pORKxi5SZBtMoTxyzf/iS0W8DJRVTXNjYKRRzET8lzz5w=
X-Received: by 2002:a05:6808:f05:b0:587:8a9:4656 with SMTP id
 5614622812f47-5899d3b1e3amr8942420b6e.40.1798155459031; 
 Thu, 24 Dec 2026 15:37:39 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-51b31a3c9acsm7247460fac.3.2026.12.24.15.37.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:37:38 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: u-boot@lists.u-boot-project.org, nd@arm.com
In-Reply-To: <8b8d4264-9ba0-4110-b324-e919082e5284@arm.com>
References: <8b8d4264-9ba0-4110-b324-e919082e5284@arm.com>
Subject: Re: [GIT PULL] Please pull net-next-20261224 into next
Message-Id: <179815545798.2163902.8130489053117442629.b4-ty@konsulko.com>
Date: Thu, 24 Dec 2026 17:37:37 -0600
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

On Thu, 24 Dec 2026 13:30:39 +0100, Jerome Forissier wrote:

> The following changes since commit 6851b31c76c8ba6ff148f59bf53ce1642ef95987:
> 
>   Merge patch series "Avoid 64-bit divisions that need __udivdi3() or __umoddi3()" (2026-12-15 13:20:55 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-net tags/net-next-20261224
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


