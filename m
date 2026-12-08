Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBEA606A32F
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L3+kgRZB;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DGcoTEmh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2926B60B23;
	Tue,  8 Dec 2026 20:19:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwgGRPqsZF-e; Tue,  8 Dec 2026 20:19:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6713F60ADE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761169;
	b=DwRV27dGwcfepb7XGhiCuviGJ7ocxUZW2jwXNdIpkjO2OCMqtoLzgMHayFPO0syVE25X
	 BzHxp13q6voDFdxY4+mguhVRJ1+tDOEU+zElj7z98cf+lwrTxAoG62eT3q31tneu/qwmD
	 MJ1H9jcL4ofAM735y7UzZXbdnUu7bNFtIQUaeJV3U9sN474WcAvKuFMHWpa8j9e08Yogf
	 O2n9CkBs7Y/au2Xcu6XBqQjbNQJXbHyVK5stMPLlL5fh0Sy9DfUFYcDr1BRV36fLqi7Oy
	 8lG/R14Knf5YD8M4kD8i5+DoeMEw9nIlzAo6NfEXSPlcXH9/83ygo9gGeroDvIYxuMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761169;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zPC2c86t58Nb5fZjLu9kpb+Uh+lb/hl4OCWphUx4LWI=;
	b=hQ1HaG7+jEEGoMrqGzwRESWfmNfaWPyRvTR6T5vaueJQS+ssiPs1fh4hB+uU5RUZ4Hks
	 zdZmNKyM34qxT4VzJuZcz+o4ECmqsPCdao9y/nlzRTCA6eRYdYlassaIgZCBZ2jUt0XCA
	 yqkAyFB01o9n5MqqU6Wmv+nl8CD88yON0xgytZT6fBXGEO6ayEg9qLxSZQDPAQpXKDWbM
	 b1kdgrGdmGeFjcskGdBBG49qDoA9YSfOEtEa8UqZt39OoSYk2GK0m/18XsQVoz80khggf
	 S9UmtP7Z27yikZIjg2mXS1SrS9w38xCo1cGGzOCjndQM0SU/zJcRaAeM+u+oOuQIUsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DGcoTEmh;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761169;
	bh=zPC2c86t58Nb5fZjLu9kpb+Uh+lb/hl4OCWphUx4LWI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L3+kgRZBguqWDV0WfxiOdj2AeLoHo4ndt8Cai50UbhV3rgFR4EgmGlleibwubIJ7P
	 cZepVx3FJ2Km9/Ferk5LPXxAFqxs23fEFS/qu0xnmPqnPZtd+Fpe6IdMg3DsWJTbbi
	 UcZ/S3pABlqfmErjebzGeEQpU2sXLtVRQVTal62FGJ6KDevkjqL+PgxZrmp5v4JEuh
	 ZE5z6Kujc63nGqvetMYkN+21kPHv4TUHqXqjlC6RDHEwib/1a+TRzDAqJl31LAm5V8
	 ykbNPMz1pWUCJh9lfwQ9tr9Tw1eA7EwfGfERbGx2e9LvvnhQRfKQA9KeoS6NC457CA
	 VpjfzNxqGJs/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6713F60ADE;
	Tue,  8 Dec 2026 20:19:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A92C37D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EE06D60ACE
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0SDK0jGcNgue for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0984E60AD2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=DGcoTEmh
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0984E60AD2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:13 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so1264405e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761151; x=1797365951;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zPC2c86t58Nb5fZjLu9kpb+Uh+lb/hl4OCWphUx4LWI=;
 b=DGcoTEmh1JKMG62fE59OD+Shj5MDD2plYtvhCt/5b6BZ/hOvPsLyZ8LxVnYClcukRP
 q6ThTjLj/bau1A1EEiocEK30egs5a4Xkx5a09mlFtIrZEUJ8jnGalye6chWcC3Qvt5nD
 KM/WE7e5oJmjrW67OIeufYZZbMh5A3vqu462b7AqXxGuqNBEjK8N853cRBefXnfvqc72
 IblNyj1G9wzk3vpJujP/IzL1oXgtjzGfjcEVUumJYlrRYwQ7JP/DmugQHLnD0a0j1bMY
 e1hrU7nUmZH2Fcm1wX8uoVa4BO6w44MXnRVbcfk7jb9OxByi5aWrhG1vNrIrmdmomNe6
 u9nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761151; x=1797365951;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zPC2c86t58Nb5fZjLu9kpb+Uh+lb/hl4OCWphUx4LWI=;
 b=aLuQTH+/lNabI9m77vs5M/RkGIDPt9CcwwwZYaHKt5XWjymZdSsm2nWDW/qfhznXN7
 4N5IPsjqoCVTlmBpSVKHRznNGpA/d1dD/zJs19ba7ygUB2xA33GfSfOZQkPo7H2nHXrF
 wYtSSoNu/Bpq1u8XffgAzXwNzaMkZRShhmUw9aLyeZ0jMBZmK2HPE1Bm78rwNakVYhmf
 ldRLJzlHUCTgDrCE+LN+YoaOfZhOY6Om585m+cSY2cgRV+XY/xEqL6htqRxBR9VFDd4l
 fGWGdIoF5Dg+j7qSp5gPp+aBSUNnTSXo4IqUYeEGruJPA5rMYRNPEJHcdYmAh3xkKNh+
 KZMw==
X-Gm-Message-State: APuU4Z84Gxy9up+SXDysw2Y6IQrGvAV8fh25KNUoiTocguGeJkxQn7Wn
 VjQ0wr4K6t2ZYEdMY9mc+4dQcEjpIItXf11WqR54Jy/8YmfFYI/Wl7v0bEJBGm9OOTg=
X-Gm-Gg: AZFdTZfgt9ZCUlXvI+8ENCnzj5WPnSjr11Ruo6ZOQyGKfwZrdVRLpc9K1kZdjnmtCiN
 Xmvr+m59We+O/Kz0LSB4RnKfksSgG/2QL/mPFN4zu3wIJdkAGWBIkFVwMxCdsoet6EojD1xkISQ
 /63qpUxhU0losIilKEykcyCb7+aAZij+SiYZRnZ5tea4+Ke6jIixd9kzl/Wlkho8GLF/SLi2fiV
 ZBNKulsy3gyKuYlxlwK+OOJ1I/5FY98aYoAKkESOchRuepfjTOPcemICZW8argFU+mV0KviMobK
 pAQkApSSAWUH4gq8tu69Cem1ZSwmCROWnbp28vhy7hSiRZKPJslNqlnFVK6YbwEBhhJLdJVkRlv
 GJTBCO3TMwqZ+sO4pauhh016IndpxPwHSmsTDrPYWAwM/1nwEkqvJQtnbliVYjyYSaCZykrKAe5
 tdZhbgAQe8x+mthGkbP4jNvRz2V4xEhdCztDvV1S5VdeFBMrX/sGNaaWNoaaTj47lbz1lYiueK5
 wgQk953xBdF6tW3qUAy5LPyFb45s+cI+42I+CpVjJa2V0/BGNjHjD3531LoMChBxt/k6gETikUV
 aSAPb/bhcKtOMB0SlzCKxV4XWoZP1CXj410sOHa6ToA12erGpbk=
X-Received: by 2002:a05:600c:3f1a:b0:4bb:e377:77c1 with SMTP id
 5b1f17b1804b1-4bc0ecd64e5mr9869665e9.1.1796761151525; 
 Tue, 08 Dec 2026 12:19:11 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 12/13] riscv: spacemit: k1: Enable uncompressed
 multi-DTB FIT support in SPL
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>, 
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 u-boot-spacemit@groups.io, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-13-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-13-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114180.720960.1842910044917269360.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=723;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=mr090QpesYtBx6kFz1RXHdr74FHdFr4rZYErSNIwsn4=;
 b=R6rmxs29cqCV3uxRmUV4vUeisoLyWyhvmIFEC0Fr8+CQQXhst1YKTW3gkzvdr+e/HrCXd+Rpy
 sMpC/L78Q5WD5cFjkHC66e33cskeJ0WQZtl5ugXnATVQd8SIbwvXUoP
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:11 +0000, Anand Moon <linux.amoon@gmail.com> wrote:

Hi Anand,

>
> diff --git a/configs/spacemit_k1_defconfig b/configs/spacemit_k1_defconfig
> index 8e41384a3e19..5b1153fa63ff 100644
> --- a/configs/spacemit_k1_defconfig
> +++ b/configs/spacemit_k1_defconfig
> @@ -69,7 +69,10 @@ CONFIG_EFI_PARTITION=y
>  CONFIG_OF_UPSTREAM=y
>  CONFIG_DEVICE_TREE_INCLUDES="spacemit-k1-u-boot.dtsi"
>  CONFIG_OF_LIST="spacemit/k1-bananapi-f3 spacemit/k1-musepi-pro"
> +CONFIG_SPL_OF_LIST="spacemit/k1-bananapi-f3 spacemit/k1-musepi-pro"

SPL_OF_LIST defaults to OF_LIST, so this line can go (savedefconfig
drops it).


Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
