Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A86606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vfqj3beR;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZxQKCnhs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE252810C8;
	Tue,  8 Dec 2026 20:19:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fNs_32SG8KVK; Tue,  8 Dec 2026 20:19:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC4D7810BB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761167;
	b=XfrelUQ5tex1YxIYl7Vpyf5qjLql9/VYJs6Re4KxhcmaJ0WZ8SfK1avhVQG23Jmo+Byj
	 ZCbqXOagDkZZ99EXLV570yRrTx5VUEVvMNvyEuV8JzfaSQe0oxm1wM5eobHMDNjnauI+V
	 9gaUeZbZWFI6dpK8Jmw8TDj4gmn4sTIAmstCPAkILEUEHhDq+dMW9r1P1fr/q2ZkoCOI8
	 n/oV923TX0cOK5mbjTUGbIoHUAxxYKpxakV1f+ojF5PnsKUs4e8ZuwYaIT0nLmOcOTwEd
	 wYHHpxlHU6pZw24ns+JIo8Ib6YSUoMq8qrv62oawKYgs0z0CiddG5gnklURVRQGKaRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761167;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=P7yy6heJOxRceiNsvu1BhsGSOVR3vnqLLWmj7Q7qn3k=;
	b=oAuYvkowrseCS5D658MJRBL851aQ7dyigwb8P/IPuAcQqcxPqJ1+2cNiyTQM39HilqHA
	 +koIV+8gW5Zm4SsiyFEmjJTmF7hrltVlgihTFvk9Ky1cpSQxcBsnPuY0aw84P4xTqTQCx
	 X3+pqyFNQuz6HqgDXVFRJtDF7t/r+dKAjqlupSIJTTfYJ8dAAwZqqLvT0A1EUkV2cHXq8
	 9gAcpmibyKEc1O1lYImGFEnAXSCfoyPjRgkCOzCq19hQn/151y35jVj18fY7Hh4mHH0Ps
	 /xQKf4qcIVbnhcONk3UxyA6hnOLyIVPDNk5jn9LIcknRuPKwVjXmxlWEw6jzqqUR9wA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZxQKCnhs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761167;
	bh=P7yy6heJOxRceiNsvu1BhsGSOVR3vnqLLWmj7Q7qn3k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vfqj3beRJYfOyIP4n+/BF1QsHWEM8IbIVUAXwQbwVAdr3NYRktkn/1aJXAzWXRDle
	 zwIQ2F1+B66it5+EvBbMpFEsi4YRRVNYEcvm05bqLERpMZZhc/olx/jnHnyzN704YQ
	 VUV7NINZ3VHUe859DEyfCoCoh90PSs+6y8Jh5GBuFO7dHMQ8bPoKGdRFoOqzA2yR0S
	 Ja4cuoVbINyCB9ivbE/EJrqnFWyukrAMc2v2M+utI77J/3Vbn/vCJJ01kms3EZP8C6
	 YLJVusAvgW8P5t6ikzD3dbLqa3rwsjqzJ1nL5izR+jX4SY6Ny6Tn6Vz8iyig7kOFLB
	 Lp1bED0KxaSew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC4D7810BB;
	Tue,  8 Dec 2026 20:19:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id ED8E51C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D36BC810BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q9fm7kTqm9MJ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0B2DC810A0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ZxQKCnhs
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0B2DC810A0
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:12 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso1216205e9.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761151; x=1797365951;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=P7yy6heJOxRceiNsvu1BhsGSOVR3vnqLLWmj7Q7qn3k=;
 b=ZxQKCnhsaIlKyrK35xnfsnzVPkO+JU8/t7ZHP4/yJJmiIn33xHjS79/NLJhCvz5ySi
 ul/Uj9jhW/k31eskdWPi7yPU2zYvlyZuGXQv7VCmV6uHcWnxYFxINqTc30Wx6byZ5FDl
 IE9ScpV6ejarQe5rvbyIAo/FtzYwTsaWdv/10iAd386HY6+R6zI/ADXTxqJFWCmpgmNb
 nAav4hO554waMlDl/TjRVatloAVbSwDcLI2Jo12UJIXS6ZbSYrhXldQFdT/ySR2p86jp
 nSD78xgbZGZF/EvrayP53VULii13vmHROxc997++Ja44pU6ILXZIseJzGGmpyY1CQPvJ
 lHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761151; x=1797365951;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=P7yy6heJOxRceiNsvu1BhsGSOVR3vnqLLWmj7Q7qn3k=;
 b=eWvHeDkdK0ffsk11Nlg7frq0FFinWK9OBnPYyA2syI1jb1OxfbU/15XwWdMXmWr7Sz
 OzD4u3z97A+A3FzBN4r7auOL2d1P6VnvI7T76jTS40iprPuIF2hvipyirnPkQm1DjkB8
 4ghIz4igfvOocM08DjCeAO4ZJYm7GePvaDYVOHGGIWKoEYlLEUslgNGZrH+a71iynfs4
 9Kvt7oG+ZjHv/254egEHcbCElcjGG6rZZmoXQjVTkGtT/zHRY2WC6DE12RweKJlRuJA7
 /jL8mFbbwTgnh8hjmGHYja2Vyd41kofySfO+c9kZSYvqaaez+Gw2kn2WeXQSOvdEuwnk
 8j2Q==
X-Gm-Message-State: APuU4Z/BQbjbTnFjX2DcJ8TolG1jbRkGBdM79AvFzsyeQsP7yObGDZHV
 4F/NBcsLYZL2XOJIIeyUS7R709kmlCrisS8L/SDBfJulUkNnd4HLMf8JHlyJ7MKp5Go=
X-Gm-Gg: AZFdTZccLFEnL1vksGqaFYeL0ghIyP/PbWaazvrrn7Gr1U8eEMKrobN7IfoUp4yqEh/
 YCWu5iI2WUsHT5RtXG3FKSO3Z89HtS6Ft7gX+b7vnMBumxKgk2NBUTwqx6bBfF+xeQOQhQap9E3
 6fUUd0tkFZl3VpWmxTepB6hO+Si8E94K2StM754oAvuRyscR4B13iuN7qgtPShUn2g/Pwcw/tVY
 CKY8YobZzMlZFVVnSvyX64qgjnj0rtvTHJUguCgfb9KMI44zVL6XvtzoOqcxZq9l+ctrqlaN1fv
 PfmihL1cIb+CoD0NpJBgHZ+Q0eJ0W6GOFbkExlR8KPJwl9GPmFTAORAbCY6p7/km798V69BVifu
 gYVRPK/ige/95bB7cyZLR9pGNs5k/w1qRmFGbh5vGSOrFAHnBGEigMHibofjqPUZi2zbjmHiGha
 HvtoPP/2PRXthuVMeKxnYIfp/G1SAFJfTDoHOErPmTZHRJa1VpRM0plvjUPHLoD4ZS/1b9bcbw2
 TJO5Kp4b+txVRYWU6BknKVHdxSCiCa2Rqytx3yfgIA3qeu8o0Lw4I7JCYaSiPA+dynOf6N+5pLl
 UueT2QWIDmNzvlXdeMOTOZuew0I98ur62QWYRpzfdMvoA/vcVdVq
X-Received: by 2002:a05:600c:3e0c:b0:4a1:813f:2a60 with SMTP id
 5b1f17b1804b1-4bc0ed141aamr9742055e9.11.1796761150678; 
 Tue, 08 Dec 2026 12:19:10 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 11/13] riscv: spacemit: k1: Enable GPIO, pinctrl and
 MMC UHS support
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>, 
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 u-boot-spacemit@groups.io, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-12-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-12-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114180.720960.7889882087816014257.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=787;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=I6J3VUJpK1k3GNbt4N6RI8Mqdr/cB3ZKMx9t+KAq+/A=;
 b=VnFnQrpvak+CbltPhmHI6BhxaHzCMSIBdBu5cp44LjLMMtTXfQWZ7pSS31DJDiKIKNxj2Gv0K
 8J/W2sWA4DrDtZXkz9jKRea5A3huLKweeyKSOxQ6Lz8QQGvTqEaYTLA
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:10 +0000, Anand Moon <linux.amoon@gmail.com> wrote:

Hi Anand,

>
> diff --git a/configs/spacemit_k1_defconfig b/configs/spacemit_k1_defconfig
> index a6d0ba6153ce..8e41384a3e19 100644
> --- a/configs/spacemit_k1_defconfig
> +++ b/configs/spacemit_k1_defconfig
> @@ -122,3 +122,10 @@ CONFIG_USB_DWC3_GENERIC=y
>  CONFIG_USB_STORAGE=y
>  CONFIG_USB_ONBOARD_HUB=y
>  CONFIG_SPL_LIB_RATIONAL=y
> +CONFIG_SPL_GPIO=y

These lines are appended at the end instead of following the Kconfig
order. "make savedefconfig" also drops CONFIG_SPL_DM_GPIO=y (default y)
and the existing CONFIG_SPACEMIT_GPIO=y and CONFIG_PINCTRL_SPACEMIT_K1=y,
which the new SPL options now select.


Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
