Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B383E606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=s6hlx1t2;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Q3TZCnKU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 13EB1406BA;
	Tue,  8 Dec 2026 04:35:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 320juJNwg04e; Tue,  8 Dec 2026 04:35:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2BD2D40612
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704550;
	b=M7+6iuSkA9NSxC1GgYTCCQcWB6zzTUCNGlw6AKCM5tniZfCX2wVTcve5QdOc+Q7+sOT3
	 U3yOIy64Fg9p5Wqdqidl4LG6Lg1SfnFwy7auMI7raCL43lTPmMpFiW1NLfrajVvr+OkHr
	 FbY17QHqV1/TiBVIMmIeX58WrdyiXMVVYuVDWPO0EQk9yxcezX22nIGfmli0WPDVuNZPt
	 jUgaKaP1PAKSBB5brUkv1Lqu5tPdVYkE5U8zEikj6+OYLOBMAWk8obLd7Rs3vlu4dMiDN
	 komLxHK36mVQJRCkLclgYPSCUcgwdt+g+06CbzWp465VGbRmqNWMFKqyjnwItJaWpgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704550;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=K/ZwmCbvt6fCoMWaGcBX4X/sro77VHPY9Gr6+AClZOo=;
	b=swvU09izh3K3JILOMOKb+FMJsAB9y9bawkPt9YXAWXfIIm7M+qwV0osEhpFFymSycUa+
	 bDh9FM81Vq5Cq83BOddPxDj5wYckeApsvLhGqWV5JVZJDd1Qmk7oPpVbzd2ZL06Bugpjy
	 wvsM3Rnjp/dfcn4taW/qqJCFgrNis99OrQVkPkn/Ccm68dG5OQYExszEVcmcoLv/21a1e
	 Z7o+yl3MTtRcLXULfoQ4OMvB9qLARf00AjIF4a+NNi3dO9YwiOXmi3+al9cb4FJCAefbd
	 Rn0PvTSRBPXEPORznaMQop5/8y5NBNd+n8wdfrOpvitGlxUJkwknpNBE+txGCmPLBMA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Q3TZCnKU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704550;
	bh=K/ZwmCbvt6fCoMWaGcBX4X/sro77VHPY9Gr6+AClZOo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s6hlx1t2BzFVPZghUnydJkVwkqZIgQZ4TKmJSDeO3lPFm+lQBhRfOut2/cUyb8064
	 mZO5HV06CJeYn5RRJBH99XSTjHsz2tomolOpVEB721+gJZMrVFenp9v+JkO7TzH/Io
	 O591+bZycpRbls7K98UG9ikBHKT2WVrzbgXEkUwMhc6nh+EmBJiGHwK+ggHlJw+fJq
	 c3oWeIiaKtMB3sAl0ZJf5e4Fhy41u8PoUE4obaSsp2Nj4j+X4TZIchw7EjQpZsz3qW
	 i5OjaOPuTvaOOLZb5jHcsRHgRCn2Oyqf9zjrkoYMSth9GqsOMKAqtoDJX5bvqhWrs7
	 WCQgHLXxEROfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BD2D40612;
	Tue,  8 Dec 2026 04:35:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 33AD4372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:11:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 19B3F405F1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:11:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q00d7Jra2OmI for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 22:11:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2DA5640557
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Q3TZCnKU
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2DA5640557
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 22:11:07 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-4b190cdc9feso2410387b6e.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 14:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796681466; x=1797286266;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=K/ZwmCbvt6fCoMWaGcBX4X/sro77VHPY9Gr6+AClZOo=;
 b=Q3TZCnKUg5o82QCEz82AU9VsnGZubwYNT0ZEtr0p90xALIvM5xFld9l2aelzMq3tzq
 IoeOnVJfw7XOlAcsDQu5TMg+EsE4onvsl6qkJ5WASddaqAqo338NDl5yp6mLGuK9vF5V
 /u4ylAC5yJvT3/Em6Hc7569zNCid8ZvL5BO/6HhGErZMWHBD1ZmeCOLz2pgm+vMJBbUX
 AcbT0kMFrCuV5OEMKOvqB+taycqDouV7Ly/LatiQtMgxQZxDNy76BpAfYP0L/Zpc2h8h
 4PB/SrvtOcKT3tI7KeFEKCCTxS4wFNi8UQoELhYv/wpAhHrepbecf/C40aUiPqbmHSau
 zKJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796681466; x=1797286266;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K/ZwmCbvt6fCoMWaGcBX4X/sro77VHPY9Gr6+AClZOo=;
 b=SFg8JnMqO5pCXtD9JRjYUCbtLtDKC0YDJVkWZkFudtwj0DfaCMJfumZA7fhrggOnE8
 BEOrbF8drJOc2kiUS0g2SaMn4VvQvo96kY5V9hyy5mHXKLHLu80N02qTKdTNo2G/HVTI
 7RycQJzA1PliE0pn9CVPJXRipiPxQ48y4t89bOUOBSGKgWYh1x52ljsVGTm5b+b5ZKVg
 JAGZxq3qxKk1zSIfOAZT/QXrpc6Et6tWVjh2jEkVCb1Et8UzlxvqXZ4IYnS1/f/JghYP
 3iWIwJCqvFBn835sj2WdBoBr+MyU7mcnu+VNHaQVihzyPCFCP9W9XTj69B31/IBqjqyp
 bqSg==
X-Forwarded-Encrypted: i=1;
 AL+hErEuZ17O8O1EnT4w+Hst6jjsQPJ80VGgTk/dmoLby9nHL3jBDshYB+TZKBrjs5WnYvnKtLmc2CQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+V0qpotdZVtlX3Us/Po0cVOn19bE04UJ/ZasJ5Fh2fMVh8jLsB
 BKjgEMNKzTsqNV/IZG1mYeLEomprSzrt4Qns7ruHpz88Us6NYEKlbz0oN/7/ptn2Js4=
X-Gm-Gg: AZFdTZfTi/z6FNU1Kj4fy0Ww+PzI6q3iKSITOb4Sz501ppcdCyY9uLdIBaZiAC4FtDZ
 EhOheXBv8tYJ3ktobNOFLpeQnTXvymvXSNnzKL0cNCOwuNn9fcNHUl+ug5GfuclaqrYtsByhrr6
 pT2cdcX5N1OankGwk7T4My/k9WubsPNTqtQp3e9JxW8P3a3OiAdLW/JBPZE7Kg1h5ojB/3+Ziy8
 el2VxhMvUGKE8KiuGOM5V64g7BIZTNDsMYs7g6VzYNDxGfEncbEEBSLLur27craAOAQ7IAD3LJp
 tX2Z+cxFkkGIXeWvbq4gu2uBrCJa+bUgtQ98H+zzU8LB9eALWxk1+uP5JTyEch3AyBErvq+m5Ul
 8gAYolfkgSKcl6XCQwnP3Ye8RcsVgPuGfeAEGAJRjTBnBsh4Z0rnGcOzSqnKeWXeMulTu3Z4FGe
 nyL6XJO/bd2wmZVhBGilV3xKlmzFitfsgq+7PaaMRR7pocgp1uSYO1XA1/UAfa7dkCwTrGz+ni9
 N2UqaOdHgZG5tC2Llwx4+bseQqtfq+8OpD141NtuyomkrrCQq60iL0VSpIt+Vy2d3+0b4jgN6F0
 Sd4v/m0aBpmbJ3+I/cvQpg2I7+o+0auYGChCeFqIkIF3wLMeVeu8Mpfoi3BcCa2R440QiAv/pOK
 q+6LyNRI9z2Cb3k8T24Dkgfo=
X-Received: by 2002:a05:6808:11d0:b0:4f5:1cd4:d2be with SMTP id
 5614622812f47-57f20198158mr10601190b6e.0.1796681466201; 
 Mon, 07 Dec 2026 14:11:06 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:976e:cf51:d4bd:f446?
 ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f65febbsm8131277b6e.6.2026.12.07.14.11.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 14:11:04 -0800 (PST)
Message-ID: <8d27810c-c90e-4322-80f7-3d770c893758@baylibre.com>
Date: Mon, 7 Dec 2026 16:11:01 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/6] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Martin Herren <sputnik@on-the-web.ch>, Julien Masson <jmasson@baylibre.com>,
 =?UTF-8?Q?J=C3=B6rg_Sommer?= <joerg@jo-so.de>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Denis Mukhin <dmukhin@ford.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>
References: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261205-spl_ufs-v5-0-307188d68995@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 04:35:49 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 5:30 AM, Balaji Selvanathan wrote:
> On Lemans EVK, XBL hands over to U-Boot SPL, which loads the
> TFA-OPTEE-U-Boot FIT image from a UFS partition. SPL_UFS_SUPPORT
> currently only works on the RK3576 boards, which load U-Boot from a
> fixed sector.
> 
> This series renames SPL_UFS_SUPPORT to SPL_UFS, so the Makefiles can
> use CONFIG_$(PHASE_)UFS, and updates the RK3576 defconfigs and
> rk3576-u-boot.dtsi to match. It then builds the UFS/SCSI core in SPL
> whenever SPL_UFS is set, adds the Qualcomm UFS host controller and QMP
> PHY drivers for SPL, and lets the SPL UFS loader find U-Boot by
> partition name or number.
> 
For patches 1, 4, 5, 6:

Tested-by: David Lechner <dlechner@baylibre.com>

Tested partition number code path on MediaTek Genio 720 EVK with:

CONFIG_SCSI=y
CONFIG_UFS=y
CONFIG_UFS_MEDIATEK=y
CONFIG_SPL_LOAD_BLOCK=y
CONFIG_SPL_UFS=y
CONFIG_SPL_UFS_RAW_U_BOOT_DEVNUM=2
# CONFIG_SPL_UFS_RAW_U_BOOT_USE_SECTOR is not set
CONFIG_SPL_UFS_RAW_U_BOOT_USE_PARTITION=y
CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NAME=""
CONFIG_SPL_UFS_RAW_U_BOOT_PARTITION_NUM=1
CONFIG_SPL_PARTITIONS=y
CONFIG_SPL_PARTITION_GET_INFO=y
CONFIG_SPL_EFI_PARTITION=y

And and patches from [1].

[1] https://patch.msgid.link/20261120-mtk-genio-720-spl-ufs-v2-0-3ef93cb27dcc@baylibre.com

