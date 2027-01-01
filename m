Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E5C606A6B6
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 18:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uV2Y6NqJ;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=iF52uSu2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13D444074A;
	Fri,  1 Jan 2027 18:13:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hvVKzwJlpzfK; Fri,  1 Jan 2027 18:13:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 27570406BA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827226;
	b=XLQe11f+L5Au2KJA/YA4uaYj8EWWgqAo4ILZA8cgX/6rJVZ5qJtcVYJolekbwHxD8E2z
	 AYvmorFufhzVLT2/vZ9JHRaOig6ynLSQZ1ilHKKiYgJk0+FtjNWO1lSm8AQ7TWixorvOq
	 OJ/sV+G7/q7btx1XaAkeTl+RivcslZ2jetd6tA5NldVUp9w1zYdLlvqTg2A71O7Q5NDEi
	 5wTfzOvgjh2kkW/ulAx3RROBi3x6apF/6X2e5nTmPHqOAQ0OLSP8CM9TcNapJZnvxHrNL
	 8umHt37Q6jPe5kDxVb6ads6AiLouXtL0DpzT+LRgmP0Aig6zuGA3nZA/tf2X640n08w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827226;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=FvMTqA2oR6186EwavCAH5ClK7pqxkEzuU4VZVk6ln5k=;
	b=cOudD9OwAB2D/LQNdhyABPMCvn2KPT28+8Jwftclzr4QQ08/jqcjFC4Wvta+ZniqODRR
	 SEe6EoFo1Fa25swarGT+dD3Rap1Lf2WPKGujGQ9sOKmNoK3VRMD4O8ioEskqHznhXuKfV
	 V2TgqUaTIuKzLs4dbimT6TvML6EyVsAfjhY6QpS3aW9WOa4bc3hZ0rHUVtnU77lKCmr+H
	 KV41NFfztijXbUpkvQ3CNKWl2LGrV6o8yUl/tGPMnl7zH6tjibA5OOD9blsURta4PKdgK
	 7DDxPMiOfRhhLUCcqWf12QbDfWhXG68qbikLGpPeJzPExscUedy2ePn22hqfJ7gOMHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798827226;
	bh=FvMTqA2oR6186EwavCAH5ClK7pqxkEzuU4VZVk6ln5k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uV2Y6NqJ/pcuHVUB7cM3bv69XIhSLaYu2n97BbGN4Mj2HOtLwMHqvE2lBtybtPYxc
	 /SXHTmSyalOx6P5cG5ODV+ekUbmCuGQbeOGdAEiU1yxsYVRBgNAGduw/xx1+C8H9cd
	 tWaUmy5fvKkoos8iPILGB1uvqvV+hJVzbAbUpbLwzzBmydYaiYM8yf7qF8cszsRmVi
	 rmCLRh14ezKLn0T6iCIBMfFECyNAHdGVnrQZL76Q6wYmP0+cxzGVbP4gWoJ9TqzJz8
	 jfO9nFDWZDwqBsr9kic/hMjocx75UuYzZwa/GfNY0cWz0452zMLpjwVUmuiGmXLob9
	 a530jJ/4EErgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 27570406BA;
	Fri,  1 Jan 2027 18:13:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C59AD7
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5E0CA80C0B
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Tyn9vpfxq2x for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 18:13:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 73BD580C17
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=iF52uSu2
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 73BD580C17
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:13:42 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-865e37abe77so5824275a34.2
 for <u-boot@lists.u-boot-project.org>; Fri, 01 Jan 2027 10:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798827221; x=1799432021;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FvMTqA2oR6186EwavCAH5ClK7pqxkEzuU4VZVk6ln5k=;
 b=iF52uSu25Gjv9PM06Z1ITo1A8BDVlXDkT9LHf+e3Qr6J6H69etKwXdUnHNrEX8Yz3K
 2uLU/VC5Kx8W77ckk+kkijNiGlZGBlVvlglOxsjh8GBDb0S5DnU7QJNV6l9EtFhB+sOa
 CrqHoOMi2ZdVXnjdBwZdl7e4ODB6XDxiolokk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798827221; x=1799432021;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FvMTqA2oR6186EwavCAH5ClK7pqxkEzuU4VZVk6ln5k=;
 b=vWFoqlwXYlGckhitQonNdEFQRIbgWKAU/ZmGzONXlxsBNJntBVrficUZQ14nJyko5R
 rUaYoYv0HOoABjuOrV8PxMNn0O4zUVJjYHZc683Rqx16T9i50/z7hCbtiwV3CbLIlydN
 3YIsmXdZgftj/13arC7mn1ibnQuikpUiONtiureGa4eZgceDGzWqw2lVPH/uz+/4YFhW
 xtOFq0UisTB9fb8Niu03Ejxqocp8g6z1nrh6aq1GKQ+Vsfw55I9t5aDLmT3w3IIO2l6n
 wzoXkXLgf5YT7M6XjdLkMCjQOIAeU5+5MfiIWHhaHl59x0Ce3mwlvx3dL8knBZO9NdXt
 l6Ug==
X-Gm-Message-State: AB4q+uGGLUFJ54Vy16PZshbonboIfEKyE65bygS4FyDgQBM4Vdh4xr12
 jJ0EAcnshN2RKL6bj9an/wHj8DcUDfRQQ2E4F3tQfBEglLpueP6RgUPdj3dR6qhTNsSqUs1K/3j
 aMo21PvfXVQ==
X-Gm-Gg: AZFdTZfmJQYjoZGn+kWgcATJp3r0Y3MTw20v47yu793Gu13BIlqBAK658doqEbtH+AM
 hLGCq62rzsivgVOW5FUVdgnmMBUY92Sw6J5/FIG3bGqwmafHWntStRfs7iu3VIwC2rFGjQFBebh
 3m/soPg7okq1fIs8xrOswm59RfVw5H/4flI9xJy4PORf+2ruae7/SGWS6Di3n8hjl4XzQbIA5T0
 jvzC41nerX2vAPg+N9doom9J332bC+pCVLc2FvIjzJ2GrgRxSA/LcPU09x6l4znADp0f7kvhihN
 UkCYTDwIlg6cyLmQp34NfKCVHQF/6REw8KH45mhiJcgo9HkrP5mIK+wdeY3KZ6+u2Qh3pNUSVG+
 IgR152KX2ZM6KxkBmx8QWDtwMz80u6oCDdtF/dEdnQd7R3MBlxugYgCeuwjvNfsvXCjfDLVDYhZ
 zF0LpTLcwHPwPhNWl8zvOsVB0BahvKAkDod20s3XPIfMrx9vC7fbdz6WRlBtGk6F2rO/HQpZTFD
 cIT5BhupAFeSQOG1lwyLpAfRvEvqDqm9TqBlsmKD2Rjy9sACsBepW+3dUFEu49b6oWLiY907CEq
 9mNsZ3gW52Ta+K8VKEpxaeSPeXKpjX9tQq4FgbQW5KF74OrTaqWyBKeScymiPUTJKD+AkTBphZA
 5L8FKGOF/B7I4rX6MXnpKsozlOf2WEf1NYKtKF6/ehYmRqE0uDDSwEgLBzjRNN2PV7oa75BzfVP
 dBHdJxuDnw8+OCdUS6q1PBtn9AQskDoMXHrE5fqn/sV5PF7bIg6sA=
X-Received: by 2002:a05:6830:2313:b0:866:62cf:2142 with SMTP id
 46e09a7af769-86683ff5fa4mr32414077a34.16.1798827221260; 
 Fri, 01 Jan 2027 10:13:41 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664cfffe76sm39335878a34.3.2027.01.01.10.13.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 10:13:40 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Marek Vasut <marek.vasut+usb@mailbox.org>
Cc: Brian Sune <briansune@gmail.com>
In-Reply-To: <20261231135551.239840-1-marek.vasut+usb@mailbox.org>
References: <20261231135551.239840-1-marek.vasut+usb@mailbox.org>
Subject: Re: [PULL] u-boot-usb/next
Message-Id: <179882722014.749545.2548211921898214852.b4-ty@konsulko.com>
Date: Fri, 01 Jan 2027 12:13:40 -0600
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

On Thu, 31 Dec 2026 14:55:35 +0100, Marek Vasut wrote:

> The following changes since commit cbc47ab79abe0ae08e19b32f02e17ad92cc9fffb:
> 
>   arm64: gic: follow the GIC-600 redistributor power-up sequence (2026-12-30 12:12:16 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-usb.git next
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


