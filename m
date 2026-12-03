Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362F3606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 21:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f8gSkQp/;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=PuDSvKUs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CA87405B3;
	Thu,  3 Dec 2026 21:34:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ics6-XaEBkRQ; Thu,  3 Dec 2026 21:34:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F22B4055E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796333679;
	b=S0hjqKmMyuhUJgbqWF/mveVrOy6pDSLcCdBR1uLrkzM3FriK4wRmy5k/RAwLhAGz4RUI
	 NR/aSXbwVLJUodYJzeY3WfMGxzOK+FTEbGku4K1lfzTPUbCJbFJTMmfyeF73uT2pxtIbS
	 7utFBrR3YjF5WSPzxFSrClxarnfc8UHnns7k5h9maMpj60jzaNmXgDE7qXhr9lJ+42Cjg
	 OHHZheOw9Iffi0ss7tC2N5Y+7Bi4iqZvLNXiMJb1RvIHpaOit/LIpVCgh3epaGKfPGuFx
	 kViXu29e9LJ0TSmD4INQA4r8LvSrEK/YJmWhdegXPIEsBhlcAeuhDlnkrSmH0pcDR5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796333679;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rX3kSrdpCGLzHy6sYwKEZp6CAXZhVLZk3ormI5lq1Cc=;
	b=Gw6QFqlCMbG0h1pwkaR4QoPyBF84AphwWWsaWvi8fQuyLZYf0n5y+KSCgvqno458aBZZ
	 ZEPK9oH0mUreURhl0WqRwHPuuGLRRC60C+xVXsvc00DbAx/jIBzEUupGfQrSGyL1x/vcY
	 W9JBPEFiOLg2RYjd+WBhGuzuKuNGnYITn8jfoFgRXmEelWXUci79v46NdGOjJwECrNLYv
	 zimeIat8QndUBnHe8lDEwgf33WeTY4DcaK7B+p3YdK5ezR3h1hE2RMRkOKRyf2xbgvR16
	 3OEsz3nxsdRIN7jo2pEm8lRlMAQawHne9lYCSUAkyvvaMtxtufD/6mzB+2okpRCME6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796333679;
	bh=rX3kSrdpCGLzHy6sYwKEZp6CAXZhVLZk3ormI5lq1Cc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f8gSkQp/gTMfDqHgnsvBEAbgahyPDFGMzmLiHFRJKFEyg3w0R2dG4xSrdYFiLrRl2
	 xCWdh5LCqFTHB2EVcjKP3+tsVx6AhofxRaqSMKKdnSBq9XB5QwVtP2/lw5yxqGWR/z
	 a9FkULBrusayCoQDqIvrd2mSJtj+RuGiCS9fdFttlDvYjxx2r4LxZBGEbtN61X/eiT
	 xrc/2Jo6KmQvBq7wBM3yi3JeCYalfCJkBKjr7cb0/QT3Em8xaOxfYkeJu0uyAU2+O9
	 ovIqmfrYxZK20xXdLzvXl0FxByZvwK94PJrDniuFlv69cOY9yH3pCibMBZEKjY7WVb
	 CU0quZZbfpMEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F22B4055E;
	Thu,  3 Dec 2026 21:34:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5575A39B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C05F85466
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s9fBufN44Idw for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 21:34:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D03C854DC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=PuDSvKUs
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5D03C854DC
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 21:34:35 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-863bc454a85so218121a34.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 13:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796333674; x=1796938474;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rX3kSrdpCGLzHy6sYwKEZp6CAXZhVLZk3ormI5lq1Cc=;
 b=PuDSvKUsq3gpee45zKVLBkQVejmrtum7zA/PCI3lwdMwflizZrOKOC9Hxloh0U/ce1
 SLFYjooTYLgsEF4YthH5RUIaW658RXgcKGxBz0EaNUUWpIpftO8ZNnknroo5vT7Jh+Ju
 GDxZAwKndLwELExzgSkECSc9Cgu0/+kZnFxl0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333674; x=1796938474;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rX3kSrdpCGLzHy6sYwKEZp6CAXZhVLZk3ormI5lq1Cc=;
 b=fP70PLkLcdPN8ZUNlaYfvWo2fOMinPHBPc4UU883tUadqQBSgAM9VsQorFVXgNfvzq
 b1ppJ5t2clikEyZN5X9OU1wkhZpdRAUgEl/X4663pUPwrEt2Oold6GGFs0Ae20ZBvfOr
 3NNbdIDOcngMO+sKUTdY8SEFVhDIniElDrrTs+j4JC3aklKtVRuGcdoM0y6cdbenw/xl
 SEoE7wtZhjrF+loZP/hBjZEYuBjVx/vgnfN0nuik4EYtz79+9f99EaiGhAwqcunm303+
 H7E9skQQdypugD4S3VwKZyBlecb/LPw88NM3KwU4gl6wXAqPXx571I7E06iy7nijpUhS
 dRFQ==
X-Gm-Message-State: APuU4Z/ZOXs45lYWq3GXNdkukuL82FHfYD9Vn/XbpHH3JF1BgzFWMHpQ
 BRAKyIX9BBNa8fC8kjeE3icjTQZojXhtwIaNG8Aj2ME1qa2T9ly6Uj2kSkJlB/KjtuE=
X-Gm-Gg: AZFdTZeu281eZvoftCSjfIFiA6RuqoGkUkCg/grfvSWRhVxQDZQSdFfvhy029Ml+z4s
 jMvv4SDHDiAcJzTvX3BJ5eCNtifrfrHKYwfPI06law+g7KwTpwFqG89LNah0U9lG/Lm68yIB13F
 PFWPrvS0drf7pFX8O04ToYuGl4tciEufxuvzJUkB5/OJr4yti6RBwtTS0com18ejvCG8bdeFkIk
 ImTu0KkCP7+/J2cUkTGSwMG0pSb3OnI3RgsfuIrIKjw372AL4Y/cRrux1M0bSchlRLQUwc+81xK
 03p8Ue/zVXtRQmQ+xHUBDacrUP9JicIzmjFWU9E83ChOQY7iIqigWQmKbAG7srQnNadPRam54cW
 vsuUu6Q+mT3EM316wtMjO4TBgMfXUxt0VHonk0AuEq/5C1C2QBnUCU2A4O5CYjsNY/SbOYwhpT5
 L4a6rPIHx6RUumrxnsNI4dkZagIDRp9fgsGGx5ylCHMz9sEtWS6To/93JyjNlc2B27XD7KcLANL
 Aqi2pE72fnemlEGDBWy34PKC6WXRM8gegPjXhSsHnxOW6hNg4feFx/W8/XlhnTatTmpRPfaovCF
 zlFZZvB5U/CraaeNUwHWWzoa4rXKFxhvtmWo4JjRkIwXuRA55aRTukNM1nOSQ4NHL7HKM2L61/S
 KpsRpfGjLMX1oB2xYKFfdtMrc7GY7q88AXPuodTc8dB+BDwEs3N8z5bVab+Rx6AAlOIAEPm7ojb
 UCYKRZA5C7wnf8sXDIEAHhmZirScF45Q==
X-Received: by 2002:a05:6830:923:b0:863:a0e2:399b with SMTP id
 46e09a7af769-863f89cfacfmr115402a34.8.1796333674716; 
 Thu, 03 Dec 2026 13:34:34 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8313e75sm176617a34.18.2026.12.03.13.34.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 13:34:34 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Beleswar Padhi <b-padhi@ti.com>, Paresh Bhagat <p-bhagat@ti.com>, 
 Udit Kumar <u-kumar1@ti.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Judith Mendez <jm@ti.com>
In-Reply-To: <20261113-remoteproc-v1-0-be4c313f577f@gmail.com>
References: <20261113-remoteproc-v1-0-be4c313f577f@gmail.com>
Subject: Re: [PATCH 0/2] arm: mack-k3: Kconfig: Hide remoteproc
 configuration options
Message-Id: <179633367359.1809369.16442177387205854686.b4-ty@konsulko.com>
Date: Thu, 03 Dec 2026 15:34:33 -0600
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 06:59:56 +0100, Massimo Pegorer wrote:

> Looking at the recent Marek's patch [1], I was wondering what the purpose of
> the K3_REMOTEPROC_XXX configuration options in the mach-k3 Kconfig file is.
> I came to [2] and related revisions. I figured out that they help to provide
> a default optimal remoteproc configuration based on SoC type. However, having
> them visible and selectable/unselectable to the user can lead to unexpected
> configurations, and cause confusion. Instead, if they are not visible, they
> do what is required (provide default optimal remoteproc configuration) with
> no side effects.
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] arm: mack-k3: Kconfig: Hide remoteproc configuration options
      commit: 5dcb1900d6e87a8978bae37fe2cd2a794eb1a89b
[2/2] arm: mack-k3: Kconfig: Keep SoC dependecies sorted and readable
      commit: 65ee5f73df73f35bd9f7f7e38162d51d6b528434
-- 
Tom


