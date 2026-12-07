Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBC5606A321
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YeX0YVHV;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=WGxehFW7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 613CD40689;
	Mon,  7 Dec 2026 17:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h81By3SAj1sf; Mon,  7 Dec 2026 17:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 60EE940619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663426;
	b=DHvfafo/cO7z0yEyJ9pHdTwrkN7BFhiyK/byHa9hO4ex+TyuPatIlpkHX1ds29VwmXzT
	 FknhEUGlrqQZbcy0VRnZqoBrQlzlzN4V/6kraPCiBdz7OnjDDncmT51rnbOhVwOYW6iLd
	 bUbedd0l8ZIpNjqdY2INpIrm3Ox49z68/SHTjb9ivkLMO1S0762bkU8Qxn3uoJy8iCkii
	 rjxDhLKO4Bzmo1mjrI2zIIMc6eGgrUOwEMyN3J4vGypu6mfv3tXIaDIF6QJGS4T3f5vYj
	 SBiE53LSLfKCENI4cTCN8LSdwCRwdr9bQf/rqkw64yioA8K0oZaWGh65gDVdOelO1lA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=q2r/Qs2tIcEjBLVkWW3OYHqvKn0VfPs4M54DvQwOjuk=;
	b=NI2jSG7PpAZn9lOHdzs/hlBKtiEvDIlv5kdOOzi/882CEg+anLfJYXgKHjIMMo3ErCpG
	 DU9fwY6gUICUspxnl6cxJo1VrGoVSDU+cscPHQPNkndFPTssbQcdDjTk+TmpBsyOIwPaN
	 IOB9R46B8Rlcaw2hQplqEHM5xOG2M58bfqIeEatSL0ThLI2v8LWnpAlQVTCh69G3gCu7q
	 EjIewkme5kDGPwwd9QwmZp1ExdPGB0misVlpZHUJXWokl9OJ59TOiFj5xFkZSayqv20gw
	 jq1DcMc+1m/tUFhwq1C1OQ+mRgxkko0ZihekxBjiYjcPskG9lgf6VskksOZ00BADbvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663426;
	bh=q2r/Qs2tIcEjBLVkWW3OYHqvKn0VfPs4M54DvQwOjuk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YeX0YVHVZMqRsUbkc8P4d/cnXqCbsDK9sWj9e+U/inTazzEldNiE+TbbN9XEyndsw
	 uYdCWUlDq+lXyTIJ95QNawcDH3scNnDA3ZVFZhoUgDE/KeFNpYHGz6c9Yq8lp0Ricc
	 rhYfB1OvnJcN/ZV1bwW+UeehkjNSAwlWz9pJpHZ06CKbhZdi1NYnn5hFjQNmQEkAWT
	 Nld4S/NO7faOjcfQFJc3gQWKTIwmSgc60b6JrFLaTqs5PGsZ300Xq10VC2x4ZA/0gY
	 drR+ZwQXV4Xzj/Zfz0V9pfrx/aPRA3Jm9Yxfn/zjwKbGrUAssf/WMmqTtMbB98Ge+8
	 cU01hHpCcg0ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60EE940619;
	Mon,  7 Dec 2026 17:10:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3071525C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:59:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1688A400C1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:59:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id etZ76c4GZYrV for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:59:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F024740085
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b136; helo=mail-yx1-xb136.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=WGxehFW7
Received: from mail-yx1-xb136.google.com (mail-yx1-xb136.google.com
 [IPv6:2607:f8b0:4864:20::b136])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F024740085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:59:52 +0000 (UTC)
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67dae7d3f7dso3675262d50.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662791; x=1797267591;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q2r/Qs2tIcEjBLVkWW3OYHqvKn0VfPs4M54DvQwOjuk=;
 b=WGxehFW7E/KFRGqnN4LSKR8ka8eg6tTgcGVmbZAlRKlf2E7qxZD74dajmYkHkdkAWj
 i3oz/gaB5FnRs+stqfVJp9zk8JOZ01Ll5be4cL8xuyqFkpAWQ6364QRO8GQabNsnN5n2
 FWj0wgWJu5I3GwSC/n2SlvqIRP9/AY1/755a0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662791; x=1797267591;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q2r/Qs2tIcEjBLVkWW3OYHqvKn0VfPs4M54DvQwOjuk=;
 b=kzHNnVN2omxjc7IW7xLgNHNN9XKTQrtSpqhQKZmBCfHq6xI9wJessYg4VkPtfKsnom
 ixsHXBSVm+zuJHlf/GTO/PFerWnPMuARbvc8kXaGOjJGs0mYQ93wJ4l/zzUW6OLzqdhn
 SofP48f2pvBbvvpDfElZWXBqKlHOUIWgtieIi7WbVEdddT7rG+qo2tWSv6dIoRPufkAp
 ESzAfvlFEwcXxynNtyfQmYY3J2akaL8QtTJkqL5CJRI9E0gj9y4Es8zYxmjiUqmPXYrB
 LCeR8dvsWh61atDXCWC6HxtEGr5M1T990JLMw7++yqVQgwz+NEKDD0FVz2F4LRk2magi
 0WkA==
X-Gm-Message-State: AB4q+uFrjAPV9mhbLd80/JA6pAqnKVe5LxtmcsIQtqcXFVGoXaVISVt6
 M2uWu7DD+y0kPnEMhxkei1XK2XmhnlkPnAtw+5y3+243YZ0RB50RVmFwITKWx5vNT0hHdg8zQDN
 D+Te+PS8e2HZeIsfR46J5fq/egkDc6dt4MZP//821CA==
X-Gm-Gg: AZFdTZcs89V4lUSnkq5q6cct91HCUEkVurPIKv42NNBaJxD6RlW7qyHwKoP1FYAuMR+
 QmGeVDMZqxRsEP94YIBuIycSFDMWsKS3wz9LYoSVQsPp+SpEkO2oWtcRqwyIh3oQju87d10fCw2
 5LcdoUyL/fs5s3RDiiOxDYKMUwvI5OvbdBsumwwJq82uZPkytqa2iBqJpZ4PGZJ5hXYD3spYNxL
 JYr16KYrPHgqOax5Vw557FTEGE6jhkxZwiaMV0vVcTL8wWwLBZDbW/y8oVTyXvTVm8oRVuMbv/v
 R9pyGQ+mnoQXgdQHI5OMU0k823/YcmV73EGcb2LcCZRATPYqLvr29yMovl9CoNWSF7ItvtlCL15
 gAJ/ACun7+MpF/pUC7phGRYQLlbGcA4skifpnZbakrDPjmRccyWBT1sw6CE3coSiGU1Wb3d+Yyd
 BJtq7bLvW6VMA=
X-Received: by 2002:a05:690e:4092:b0:67d:bff8:c405 with SMTP id
 956f58d0204a3-67f6a3bd171mr3712427d50.5.1796662791325; Mon, 07 Dec 2026
 08:59:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
 <CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com>
In-Reply-To: <CAOMZO5BPABGY6jWobGub4WBqCLc6KKJCX=kA0hzCFaAMK7DvHg@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Mon, 7 Dec 2026 17:59:40 +0100
X-Gm-Features: Aa3M54r8K8rXWwnfG0SFbTX8R_-MhIxlhLqByssUp-KauxQU8jpXR_8uOzzDIJU
Message-ID: <CABGWkvoTBP9OBjZA5d+XtAn=8=aanS+xH30FB_hhw8PG_Ghj8g@mail.gmail.com>
Subject: Re: [PATCH v3 00/26] Support display on the BSH SMM S2/PRO boards
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Heiko Schocher <hs@nabladev.com>, 
 linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
 simon.holesch@bshg.com, Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Valeriy.Yatsenko@bshg.com, Leonhard Hesse <leonhard.hesse@bshg.com>, 
 michael@amarulasolutions.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Brian Ruley <brian.ruley@gehealthcare.com>,
 David Lechner <dlechner@baylibre.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Joe Hershberger <joe.hershberger@ni.com>, Johan Jonker <jbx6244@gmail.com>, 
 Julien Stephan <jstephan@baylibre.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Maksim Kiselev <bigunclemax@gmail.com>,
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, 
 Minkyu Kang <mk7.kang@samsung.com>, "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Vinod Koul <vkoul@kernel.org>, 
 Ye Li <ye.li@nxp.com>, u-boot-amlogic@groups.io
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 07 Dec 2026 17:10:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Sun, Dec 6, 2026 at 1:58=E2=80=AFAM Fabio Estevam <festevam@gmail.com> w=
rote:
>
> Hi Dario,
>
> On Wed, Dec 2, 2026 at 7:27=E2=80=AFAM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > This series was created out of the need to support simple-framebuffer
> > for BSH boards SMM_S2 and SMM_S2PRO. To achieve this goal, it was
> > necessary to develop additional code and/or drivers for all the require=
d
> > components (i. e. clock, power domain, video, etc.).
> >
> > Compared to v2, the panel runs at 60 Hz, as in the changes submitted
> > for the Linux driver [1], and the DSIM bridge is set up as the Linux
> > driver does, so that Linux can take over the running display without
> > a modeset [2].
> >
> > Tested on the BSH SMM S2 PRO.
> >
> > [1] https://lore.kernel.org/r/20261202100443.565075-1-dario.binacchi@am=
arulasolutions.com
> > [2] https://lore.kernel.org/r/20261122153032.2782768-1-dario.binacchi@a=
marulasolutions.com
>
> Thanks for working on this.
>
> This series touches several independent subsystems and introduces
> significant changes to the common clock, PHY and video frameworks.
>
> Could you please split it into smaller, subsystem-specific series?
>
> In particular, it would be good to have the common clock framework
> changes, D-PHY changes and video framework changes reviewed separately
> by the respective subsystem maintainers.
>
> This would make the review process easier and allow independent fixes
> and improvements to be merged without having to wait for the entire
> display enablement series.
>
> Providing a branch with all the patches applied would also be helpful
> for integration
> testing.

I have split the series per subsystem and sent the v4 as five series
(clk, power domain, D-PHY, video and board).

A branch with all of them applied is available here:
https://github.com/passgat/u-boot/tree/imx8mn-bsh-smm-s2-display-v4

Thanks and regards,
Dario

--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
