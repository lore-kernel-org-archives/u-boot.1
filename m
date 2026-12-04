Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B246606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 22:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pUK6p9CY;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=TcUvNY5L
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA89D40DA5;
	Fri,  4 Dec 2026 22:19:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N-CIXFba5uQ9; Fri,  4 Dec 2026 22:19:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2461940DDE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796422759;
	b=Cl5kGiSBsrv7m8mSxNEawbJUmqyiZw9fotSg/H5V2vHtw3ARamTILKfs3UHnrHqxl9T5
	 G2U2dSi9mNIe+crMzsVnfaZ7Vqb8kjqJlo74teVlaFcYsGDF5Z8B6r8TjphXxXRl+Li8H
	 904+Tl93NiDaC9thxUJ7r6utARD0Bq9YT9WAtvxn0wGUeMBgfjOppBEYTtYlCfUPbC+vC
	 +v6JljoLXc8INZkZST8alvgBfWa3eHE60cgUpr7GCeQgfNxCkj8OEMieo2JeU8rL5kwfi
	 xtklFcWX1BNDjVC/kT7JJXH6Vd85t/nxMXTTY8DZSV+qOfpA1EIiUKgL6w4VoF6L78A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=elQkPywx9WUQsQZTvA3OFczQFIGBZTqXnd8D+co4MNA=;
	b=Uvgu3ZItTFjbu2chb3uZXQVV/snVSqrnsaGOXev15rxl08D56+OBV4I6pqQqcI33kNZj
	 ueyVoIUYcio3jj/R9+8ou5NQIU/GPI0tdqahV6r6j9HLevTTf4w2nU8wvjKwv0DidGgb/
	 wt1EyT4hjy8NNeVJxyOzkIlLz5iXTjZqDlcCl5zE4THeQQ7zqfb3HP0UL/KLC7WcKvyN4
	 yTKdG4bTuAc+Gh3wbilK+3FDs8/sgCciFRQFB1Nv6ZBykhI+QbtfCrw5iRbFVyz3mb2sA
	 Cn6HRgpT5QtGo+PaRt1HheWcJASUBir6FRqRpGYz3JB33fWCo3Soa5sglhoffk5j5aw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796422759;
	bh=elQkPywx9WUQsQZTvA3OFczQFIGBZTqXnd8D+co4MNA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pUK6p9CY0ne/esufS27+vCaMRYC/gaSpu+216rv6QUt1rZAGviUhPV6PbCQ70zEdY
	 wPTSWsP0DpPiHBt6AqsMbm/7kwCu8SXV9nlZmagB2ebFc07JJ5lb4oQmKW9so5v06e
	 eu7rufMsbexNlUt1bQP8a3cwYVbduyFvBw+bicSEylFRKGdOSfZi/OKTPCCAPZmRi6
	 j712IxxuEa5BBmkLW6R+XNfTCMu2diyjlN13wPNvEbjoaoPflAjE0HhC7d5PL9aepl
	 /VvQrlw5z4Sm6s5staszF4qpIj2jn3VP50bZdxQrz4/eg7qddowySoPo2Ff3xeiAl0
	 QPvCVzdFwO/JA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2461940DDE;
	Fri,  4 Dec 2026 22:19:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C1754158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BF7A483C00
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ELTUx1nOqchS for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 22:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE82083BFF
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::35; helo=mail-oa1-x35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=TcUvNY5L
Received: from mail-oa1-x35.google.com (mail-oa1-x35.google.com
 [IPv6:2001:4860:4864:20::35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CE82083BFF
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 22:19:13 +0000 (UTC)
Received: by mail-oa1-x35.google.com with SMTP id
 586e51a60fabf-4adf4431ca0so421079fac.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 14:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796422752; x=1797027552;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=elQkPywx9WUQsQZTvA3OFczQFIGBZTqXnd8D+co4MNA=;
 b=TcUvNY5L7uRJ9mcNBMeSxYxYmOz9jt47N3g1Z74KKsgzwYwe4tNratVuQJbeXqCioM
 dUzk3CPKSlcPoRx0QfJa5ZCWMumhlmYEYzlUgHqEFPxizuHhKeg2Xskvwo7Fq7xm2v9V
 O7jwEY47JGUHGdSijmE0Fs8AXDIYthEo2DMyk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796422752; x=1797027552;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=elQkPywx9WUQsQZTvA3OFczQFIGBZTqXnd8D+co4MNA=;
 b=ftyVpK3/8dOpaUbZsx3nxAQLmiP9KuF5PBstYBJ3UwgdQi9GRL0LcUIJPpG5SetXOG
 jX0jafWkX3rt30uWJxwkQIEY91cDnCUjkBBAjvCiSrcRoyNAPdnwMJNMCjZ4Ijo1sqtx
 7rOoN5ImU/8dsNoZBs1V8cYmSj82sjHCl+4DYvTN1jmat2T+5kbh+A1glFWYoF3deU/j
 xCSrAItbNXHKg7Lz11nFcCdL+OgPge5fkeiKA+pBFK/XjhPIi1UAe2lhn+FPObDc0oRZ
 UIlA07LHiMilCOG1erCXJANCvy+sVybDNeDACmr9tUQRyAcEtvZxgVLv44lp7JYPlZuR
 RmSA==
X-Gm-Message-State: AB4q+uFgx5i5EGqcfdcf3oGo/PezK14KM6LuIGoPJbK86qn+gj6ZelZH
 50CChvEosEyJbt5pNSpPxxHLwfZ4e9Ny087Vc9NIdi0M+I9xBhf9d83I0/jyN7/NWhuS4aKvDRN
 hkt8L39lWMNx0
X-Gm-Gg: AZFdTZfXoxogNmaMhk/Y7EfXD5glveIBaVal1mUrWS4L0B82LFZQcqSXWFq+RxR4H6F
 1YbZiK9lAOcwgOTxuaemlJDyww1nnjrkxG5cgDB9ciLFFgITbQ3vA70PjUYzhzPCN9o2JebRvnZ
 opY9G/twMgBwvkOS3jQ8xPcvK2kIX8seVsvqE1CyfBIY5XJ5tXH3ilsnoZGP5DFIRstKk0pftpy
 yxcOK+c29LpSPL1NGKAcVa1cfjqrwCCnihJaBZdAJiE5jzpoaRhJQy7S1o7Z2lky7hlD/vS3dJd
 3fIQzxVJULj3RAgIbJmE1tA07GYFZl8ZbSTtM08X3GPBn2Z26V86yKb5hh13OFIyA2ZxIJvfH73
 ldhHwHHEQZrHsPVcb6MBp58ScQu4CMXl4t4/FJXIgR/L9FITWXTpixJNYtgc6M+picrjdP1Yvhh
 YdkKR7I30qtFuLARAo6CFvxUjef2j/58l5b1i7KFVUlFD3h8iFNFbzYQaGcfIevfsmJC2tegpne
 lZr6dMbF3d4tWiGFXfpfpjFoPnYkT22eyKH+G3X3UvRLftjgsRPSO/YH2vaTF2LWjfCoupaExlc
 Qz18YX1mm20EfmZtnJbwSLVEsWvLyh7DUcdwxnxK99Pt/MBFfcifg2cJ8rVA1Bm+R4SikPDyJtf
 zG10zSz7Z0rmcfiwU4630FY3hAJh5BqIJkEbyyBqe3AVyw/ntPl8k0BYXOzO26qn/rLb3Cfg35m
 1wXMNGe2cKDJQ1qE6MChsWDMgcr0Mc/aCzqIjDm8vBh2QNgpsP19s=
X-Received: by 2002:a05:6870:b93:b0:4ad:91bf:17ce with SMTP id
 586e51a60fabf-4e3d7bc48dbmr2968553fac.48.1796422752576; 
 Fri, 04 Dec 2026 14:19:12 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3c0c702dcsm2344048fac.13.2026.12.04.14.19.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 14:19:12 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Janne Grunau <j@jannau.net>, Mark Kettenis <kettenis@openbsd.org>
In-Reply-To: <20261116173729.3488020-1-marek.vasut+renesas@mailbox.org>
References: <20261116173729.3488020-1-marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] iommu: Constify driver ops
Message-Id: <179642275142.2436782.8061080174616066102.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 16:19:11 -0600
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

On Mon, 16 Nov 2026 18:37:24 +0100, Marek Vasut wrote:

> Set the ops structure as static const. The structure is not accessible
> from outside of this driver and is not going to be modified at runtime.
> 
> 

Applied to u-boot/next, thanks!

[1/1] iommu: Constify driver ops
      commit: 537d8216de69b57debe1f7db310b58a017d289e2
-- 
Tom


