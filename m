Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A03D606A32F
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FxmpUWGs;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZB+uLoMW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4BC0F60AFD;
	Tue,  8 Dec 2026 20:19:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PvBJQNc32odn; Tue,  8 Dec 2026 20:19:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A497360AB2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761163;
	b=OfZ15QgC5NzjVdAFAGXrSYSKYum3vuS8T4xOuxGKWreCBgGbZMQMeg1kJ6VElMuXAYAB
	 YDuluyJS3i3eA6ttEiryrdzDFc+uOjF3fo9dFeSKZNYXoA1KZNJ15QH60ZS0RDEkRVHN8
	 xJA0pRj3GvK2XueJdaP68Vh0uf+qt8t5SCGOtaGuAEzUhpi/Z/v/RlujMRVsrUXcUfQwI
	 4wloiiYtLXxXeYdGCjOoVJ/kvsMi9fm4U/iHQemSwS4X4cPvJiyboSgQDOyjzYkDMD1o5
	 ZEB96rCUGJ74RMkT7n9a0irS2xKoaGRGfZmHC9EA2NwKwmLCewcX30VTDXHCl/Q62oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761163;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TXU1tQrb8gQlRsbCKToeyR8KFObs3Ewx5fzeuy87+Mc=;
	b=PybCIMnaNN8j0DdH6He7EK4tVw08lR36VMqPIr9GijI0S1NHUfCRLQItKUcSoHkeeiZF
	 bFSanvUdWmFE05/KB0B3gNDt1N9u8ulamenI5612NX6KLS4tISWUX8P+VtxtqI/VZfbF3
	 efYImOc5OOUZJI7suU0XaM9M7yhFLE1pc7UKyInhjkFIOLKe0czgv1z+nAH1jw+Tn09pL
	 94uNrBN4Cty+g090BnbCC5mdtHzj1DcFKzodvCjvbvX7m9wMdHS0VM4oluEyM0dbvyghs
	 xd1zTU30bKZ1IbcZhhLrTChlxcbo2GALFYQ+4Og1Oxk/m+y+rfgzTeJ0RsTZ36RgjXQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZB+uLoMW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761163;
	bh=TXU1tQrb8gQlRsbCKToeyR8KFObs3Ewx5fzeuy87+Mc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FxmpUWGsxEET4vE4iAwUlPXQi0FePJhol8SuBGsHIn1BIHfjwuIDWjzOe+vyqaJNd
	 CRE+KtnNNFvDrTbrCWg92rDofiONT3bKRmNc+/21A564Jdm+Y4/n6qjB3EFZkaoCPz
	 T7U8U3JC6jPCZCw4xrjxi7aVQyq/7zsC1NobHJDNmbsHB4gNbQLaLraWvwa6CszNxw
	 u4Z8TbUIrtf8gDQDFCmoZgjdnwrjdbDzFczzkpKuJ3WCkJtjELIF5e1q2OMmkW0r8R
	 whWTRvCL1kqBt+5KpjuPuDIQsJrF4alerhGjn7HN/8ZTevZRiQF0e7efH6+/7cXRsu
	 fQ4jeOQMqRYsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A497360AB2;
	Tue,  8 Dec 2026 20:19:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DC251C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3FFA160AAD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zA-4xoZPbWGX for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5A5B8606EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ZB+uLoMW
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5A5B8606EA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso1675185e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761149; x=1797365949;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TXU1tQrb8gQlRsbCKToeyR8KFObs3Ewx5fzeuy87+Mc=;
 b=ZB+uLoMW1L2j70IrLupIopywIUdrKl/3i4QMDTUV39D2+BiUlXryBgJRAd1OkEoA5K
 ffrv+oSPUn8fkWNsTVpFqEYkoetXAQUAK4Pipq+yEpfKUa/PAHPTYgyUQrY9tnfRhfFU
 RwU7RSdwthDm9Eqifx1yqgKa37tRvkKHsrHQc4HFhuMNuMjzouTvNnVd1tubBzQ6pEo8
 ykKVZgolqj5criGLBE3o1GGZ5sIlMIXUzLB1TgM26iNbOA7GAcVWHI/EPJ46TudE/oLN
 AdWuIG/mpbaHEJjE6OwWGKJVZ5zmGpSznbBrcS9A34XsEWx4lViDMsdfNXWeS5OSfjGJ
 +8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761149; x=1797365949;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TXU1tQrb8gQlRsbCKToeyR8KFObs3Ewx5fzeuy87+Mc=;
 b=lvmWh0mVwfO78g+SVxnOC2imG67WPHBPzX4yMA41ov2qDYD54o9fiwcaSbevlMWd6M
 Ail51yaAa0YIiEg4jZONbgzryT5mYbV28SR0pq3c1upWj6IBQDmMA55THJbUUsYEtNZH
 HhxnhrUR8ucQNy2CNXiAYx9KmsjaBgRcC9vyAsiyjsMymfTamnjaFh2tOwG0t2S7xkt1
 NCbEmZAs6OncRF6eS8reA/Atn70H+R0ydRYRKW48QFizVSgpR3CwDftt8MzP0B0xv2D4
 0IMIW38VPpD1ya725UVmLmkqJRBIb48gGnEQfZwtwpWHlAac4wM4T7NGhFTK70N9n6td
 XCQA==
X-Gm-Message-State: APuU4Z8XzlLPVjJ16cXPWaEF4OPVYPJMYFurrkTKJg+k3RPtsLmwOm3Y
 FAMszo9Jd4l04Ykkdy8Qoh4SONOkjONk+ZlWQ7rCc/qtN6MAHerrE5pHxzcBV+1tdGs=
X-Gm-Gg: AZFdTZdV1Tnt9Kjw96lpIHg+cpPVE4/na0+xOUGZLYuqmpo+RZ2FRjN8T7TfUlm15zv
 aRyOjoJXkIUa/gOAIs1YdQQI8M7bWkacwrXKK4EmVXBAvSDtRHQolM49iaXCyZdlqX3InlDZsOH
 NI6IbAS7SZBFFc5JR4VCLb/4paQ4COeun+f0n/DbVPTcW+vS7D9ZYCF4+Yl629Lf/CNmTsSHtrv
 RPmGq9YYA7tFN6mPkOIxhWJLPu5R/PRHTahjmpyVY4Kk6ddCQ8Tho97lfy3P1GsYsHYlDEHhkOm
 slsBEK5ApvHAYM0f3NFlSZdbuGhN87ykvd7VZpYMElN3Y1l9iH9XxsP/P7xIQp+oPJ5S3g24cRJ
 fVZgE2+xZ81s69JVJC+mXYeWvK6TEkhlOsAzTvh2OGq74EJ+JxJEpdoO5JCKTN4fvhrSFXV1DJ7
 mN8oX0h1cwlsNx++3giJObCsoGLA4ZPJ7s3vVBvhSfWbPZK6S1RgOy2CSqY8V7gwI09kmG+ZRU0
 Vogcd5DLkKUHJehmIB990ZpC2YDAorOD8JhZEUiPF59l2E/4EBpGg6S+gnemXWxC0J+V7v+dBn9
 Ls5uoAdMlhe36TWFj3nbKlGEhcJtgOsTlO+438pV1YgZ7a//NEsV
X-Received: by 2002:a05:600c:8518:b0:4bb:7033:de79 with SMTP id
 5b1f17b1804b1-4bc0ed59464mr9627425e9.35.1796761149259; 
 Tue, 08 Dec 2026 12:19:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 09/13] riscv: spacemit: k1: Adjust SPL stack and
 malloc configuration
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>, 
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 u-boot-spacemit@groups.io, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-10-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-10-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114179.720960.15044089152596532200.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=1685;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=sdrJ/s/ZkcAf6QVbrgZrvshaqjGAF6hMfqRB8HVGs/I=;
 b=fKhSzbyVHR3uXit/vAnTcknyfsjsKhX3lnCu4GXvsIJiAyKf6J1Rk9zxOe46QmU1bGw5s7Vdd
 Y9E7NAQp1xZC+hA9ss7b5vMf3BEW1dQMmtSf+7StT6oCvmLMJUwyk9+
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anand,

> Move the configured initial stack pointer from 0x01000000 to
> 0x01200000 and set the SPL relocated-stack simple malloc
> allocation size to 2 MiB.
> 
> Trying to boot from MMC2
> Transfer data timeout
> spl: mmc init failed with error: -110
> Error: -110
> SPL: Unsupported Boot Device!
> Trying to boot from MMC1
> alloc space exhausted ptr 100380 limit 100000
> Aligned buffer alloc failed
> spl: could not find mmc device 0. error: -19
> Error: -19
> 
> This updates the early boot memory configuration to accommodate
> SPL stack and dynamic allocation requirements.
> 
> Cc: Dave Klotz <DaveWK225@protonmail.com>
> Cc: Eric Chung <eric.chung@riscstar.com>
> Cc: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
> Cc: E Shattow <e@freeshell.de>
> Cc: Yixun Lan <dlan@kernel.org>
> Signed-off-by: Anand Moon <linux.amoon@gmail.com>
> ---
>  configs/spacemit_k1_defconfig | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/configs/spacemit_k1_defconfig b/configs/spacemit_k1_defconfig
> index 0f6e9284259a..a6d0ba6153ce 100644
> --- a/configs/spacemit_k1_defconfig
> +++ b/configs/spacemit_k1_defconfig
> @@ -3,7 +3,8 @@ CONFIG_SYS_MALLOC_LEN=0x1000000
>  CONFIG_SYS_MALLOC_F_LEN=0x10000
>  CONFIG_NR_DRAM_BANKS=2
>  CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
> -CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x1000000
> +CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x1200000
> +CONFIG_SPL_STACK_R_MALLOC_SIMPLE_LEN=0x200000

"make savedefconfig" puts this line further down, with the other SPL
options. Could you regenerate the defconfig with it?

Thanks
Guillaume

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
