Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E701606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 01:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hJmaOzL7;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=lOgB/1k+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 554518060C;
	Wed, 30 Dec 2026 01:12:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4okDFsOYzHb; Wed, 30 Dec 2026 01:11:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A12578079E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798593119;
	b=VA17CI316JD1GigTesrEP5D90ubMBlJV+qP1NLYd6rNeM7tijHca34924VdoIpjFvy3h
	 FUTxXN5jYWANcJPyGlikXJaprub+PORujkxOf9KyzEB+TwCfWNobYuyHyG+Lvv9qYnjx0
	 LWbb8XOQtmwa2006oN6aqqSbqLoOVjdH1MGYmus+TnLT3h6WbcId7aLwnFrBtZ8RUM4Vz
	 4xD2ToSMvUvM4ZjnpJDaKmdXvbW+SME3qLfXtYtiM/nr8kwd4C5rxMR/PRZMqh01V9FRp
	 +dgb+t2AlMvo3GDGCnf0IPPi999ax1qkvlZ8fQwnCImTPQ3dANuApyi0uGDrEF9mKTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798593119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fkkx3ZOuGMpO/TWRKeGCJpKIarKW48iip61Ld0YGcuA=;
	b=iNlWOHxdmegoUPddH3LA7zE6h1Qkb91lJ0alkYYX4fu/Ly5nlWjtFEQKaMTomdIjV9Zw
	 jH/SYJivushwYDjRiwdeWUShWiPwecg65zHalkZ/EC00tls2LYpxx7lpMerAM4etnBJPu
	 +dHEZq0yWs5dk+NRPod4TilgyG3FO3ctZapQic3D2up2V9eQJpuODtO/mZli2qJVXQxft
	 GTk3obDu7Os26MlxCtELquozyhZ/n0VwMB+CCU0QFBQE8H4zUY/GOrcJe83MIVFdx4Vwc
	 D31h6qbpLc3yyTJcW5kH64lwi/ceXsrCeminAOjreQ0qsKgUuvW24haTgi9rc3gQyiw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="lOgB/1k+";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798593119;
	bh=fkkx3ZOuGMpO/TWRKeGCJpKIarKW48iip61Ld0YGcuA=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hJmaOzL7o0PvE+IQaurvMIQGQeye1E6oji8EYKbBoS1raBqgqlHI3fC+xDBJeMoaq
	 Z11ng0FWVLx1zhuHh+Mec+2NwuCe+gGTqeWB3yRezGNA3bOHZEw0LxWUhpCteQQj6n
	 Iqq5JY/zNLZN6XqYciSEDB1GNsM/yNhOFIo/MgxGmeiLPbileusFGKhUcO1F4VrFDh
	 Ffb6MhraiS/MsKp6e4T61LTtPyk5DTB7MlJiLDHlz5PbIa4vGRyUz8oF9u9XnUue7P
	 0Pw+WF0Z+ADb+B+1SpyQXVOGZi/EG2FYCfWQ3wiE6kneK+ZgWg1yV5MbsOLbJdoKwo
	 DVFXytBjfgv/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A12578079E;
	Wed, 30 Dec 2026 01:11:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2ECB83F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1D72280994
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Mdzh-VGL402 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 01:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1521C80880
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c29; helo=mail-oo1-xc29.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=lOgB/1k+
Received: from mail-oo1-xc29.google.com (mail-oo1-xc29.google.com
 [IPv6:2607:f8b0:4864:20::c29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1521C80880
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 01:10:08 +0000 (UTC)
Received: by mail-oo1-xc29.google.com with SMTP id
 006d021491bc7-722d0f567c5so3489249eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798593008; x=1799197808;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fkkx3ZOuGMpO/TWRKeGCJpKIarKW48iip61Ld0YGcuA=;
 b=lOgB/1k+e85g1KH0gsDvueF+vPNaH46rUMgNl6zk05t9z4rLSlV+RgDfkIM7GGf4YK
 TNIobnrOld5/LiH2KxMyg+xfeSUonx23KVmjlKR4bfHnc+EFvyrOpGdTSZ+yxEDeJ4ao
 3TC0O/xOOP6LvjHUpF82lRPJLvCW+qa0ujgmw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798593008; x=1799197808;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fkkx3ZOuGMpO/TWRKeGCJpKIarKW48iip61Ld0YGcuA=;
 b=IFfMMKI68D+9GPpqyFglhqh+98qNO8rypQTeESek8EfSRCkg59dKHewYfTRYVEUzWy
 gyqoThGn0OGMALHiIomdsyUL/YY/y4efJ77ZuGppN3WgB65UiJoCrHoyaBABBxKcx4L6
 4YY6nVWzqXomB0ljaL3fbzhTAD1hEcCaUWGAM54qhS0n61g3tqyBa9G27vQjj0vc1lN/
 gFi00aFIBDzz98yCmgwu9p75EKe2BcokHfCLhkck4V4URrfsLKowFyLfwJZiM4LbWQDC
 97zgBCapCSNFTNhqh/twp8I7+KpS+kbgLSbRJVoDRjVxiXgMnn3XsJ3pdrY2w0A4EL31
 re0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEPcMbLg2suB1kmgHFp9vQCuNJjQ/OTdh3CWE9tE6L9sXYBQM2dmJDbaS8tKv+a/qYLQaafjKs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFrEuWPMzeXsyl1KG1nxM02hjGGakx4PpKqRXz1I0wRQiRrG4/+
 D9FRuCHBr0ob09+sc22xWG93yLSYke2Bq5sUjIezc3WavG8bOCtjDGp12Jb37ME/irY=
X-Gm-Gg: AZFdTZdbEap6LXOV2uDoQMIyjaA73QNMt82iLXZET1GLx1lQWzTDFwmwxBTst7a9/FN
 5XVFwmeqUeyybgzOFIs5bFQztyUIXkwH8JVidWXS6+gWDmUBIhFknufplOiVLowdC8A05eA6MbV
 Kh/ionnnQxcuFYAZPSn/Emd1K0M8j9olwBq9XlKtj6nbFIxRSYerAqjwGNYGflWGbDgVcUvi4gl
 UeObH17F6/lotLJhtm3ChQnUh1hTTgPMl8svvoS01Z0H4lPLvf5X+6DybymDj9XHnv04CqGFl2i
 kVlzo+oep3iRTDHKw2sFtSeHtAskhuRhKTI4KNeT4RLSk/G9AP/Y5KsmYtmsFShHcDZY8+snG6J
 8QzWUJ2Mf7iNXsjTOUs68NRxEB5bl8WCSobR5W7S8jf88RPfZowCXwbcjscNJ4kx2x4bFb7YxAk
 q4zT7LadFkLr0DL8HmI56sfZ/Homzpy4TyobLjUiDNyvz7G4V17AjlXd8Ky33pd56SKW9MKLSO7
 1jRsvcvNg7EblpgSM2c3NK5T2a/7r9v+grfWzPLn3mFIiKwujA1vZNTzGQKXkkk6IPB+nyP2gpr
 v5Uwywuxj6tjoNRoxKtVjEAjJEn/YCivort8dUsJa8v1RR6EuvtUWpOemS48B0PX9shWqKlSOlv
 wDLZ+eIWpVDtQ4iSeiN4mcQPeaDcEE2UA6E68IdmPBR4nCpIby+EdsXdufDfX6Jvf2YT00vlIur
 vBu20wa/hIHbX/pSLYHxhQrXtjRqt5AbWyFGPZQ9Qr4cPYCtoW2Ho=
X-Received: by 2002:a05:6820:1502:b0:70e:1dd8:6695 with SMTP id
 006d021491bc7-73ac4b8e474mr18594155eaf.37.1798593007822; 
 Tue, 29 Dec 2026 17:10:07 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6735cd73sm25524839eaf.5.2026.12.29.17.10.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 17:10:07 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, Vignesh R <vigneshr@ti.com>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Christian Marangi <ansuelsmth@gmail.com>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>, 
 Zunyi Hu <roberhu001@163.com>, Mark Brown <broonie@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Raymond Mao <raymond.mao@riscstar.com>, Alexander Koch <akoch@initse.com>, 
 Yuho Choi <oss.patchbox@gmail.com>, Michal Simek <michal.simek@amd.com>, 
 Akshay Belsare <akshay.belsare@amd.com>, 
 Padmarao Begari <padmarao.begari@amd.com>, Peng Fan <peng.fan@nxp.com>, 
 Cooper Huang <cooper_huang@aspeedtech.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Boon Khai Ng <boon.khai.ng@altera.com>, Cole Munz <Munzzyy1@proton.me>, 
 u-boot@lists.u-boot-project.org, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
In-Reply-To: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
Subject: Re: [PATCH v7 0/9] mtd: spinand: sync with linux-7.4-rc6
Message-Id: <179859300552.4103156.8625851041519284867.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 19:10:05 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-Mailman-Approved-At: Wed, 30 Dec 2026 01:11:58 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 13:15:38 +0300, Mikhail Kshevetskiy wrote:

> This patch sync spinand & spi-mem code with linux-7.4-rc6. Here is a list of
> major changes:
>  * spi-mem: capabilities were added, so spi-mem or spinand drivers could check
>             spi-controller for support of specific features
>  * spinand: continuous mode improvements
>  * spinand: octal DTR support
>  * spinand: many flashes were supported
> 
> [...]

Applied to u-boot/next, thanks!

[1/9] spi: spi-mem: add spi-mem caps support
      commit: e57592cee3bacd5054ac309bcebea73ef7ca49de
[2/9] spi: spi-mem: Transform the read operation template
      commit: 0ea32fe2e1b7154cb0d7d573b9246e728ee9d0ec
[3/9] spi: spi-mem: Create a secondary read operation
      commit: a0452e0a41c6fa3738d2487bb02b7c57b950c41d
[4/9] spi: spi-mem: Add a no_cs_assertion capability
      commit: b5ac4a278384c31b834793ddf3aea0544c821725
[5/9] spi: spi-mem: sync code and behavior with linux
      commit: d2f5a9934b0786d816a18fdb8ce21ab0cb93e9ab
[6/9] spi: cadence-qspi: Prevent SPI NAND continuous reads
      commit: 0c20bd3c8f874bbcbcfff7f9a41bbc7e9b25a31c
[7/9] mtd: spinand: sync core code with linux-7.4-rc6 release
      commit: 94bef872866b1b891fc60a04cbf875742b117571
[8/9] mtd: spinand: switch flash to SSDR mode just before OS start
      commit: 83d2ae1b06a4fa40653d71768866369ce601e897
[9/9] mtd: spinand: update flash drivers to match linux-7.4-rc6 release
      commit: 7ee3f6ea057cc81a5e905888b279d33f87c22562
-- 
Tom


