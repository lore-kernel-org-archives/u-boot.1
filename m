Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D32606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 00:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rzo216Lo;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=fstJnHAi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A74286B0F;
	Thu,  3 Dec 2026 00:29:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ADcNmDY7mYvk; Thu,  3 Dec 2026 00:29:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6FCAB868D4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796257792;
	b=VUe3zJdoAsrU43sxukreD93MokNvKaLqqkXgJrBc0zZHE3q4VTVvm+bZD92Ag0PIpEek
	 z4IVV/qCiMfIaKZKmcdrp2Vf08q/pRMSJTXirlH2NZ06i5v/7WYFeP9DLnnijynHtCLw2
	 mm80/5x5yvrxe7H0GgmaOPi5opb4EBQv21+3TXUR2AWtU2nBuA45kFLiYc/U0seX2Z7Nw
	 4sHahlIiFBQ7a7cCz/tswks9om7S1imo9on80biw6PR8iA/DUIluzGIr3TMuyyzSArgJi
	 RGIoaX0a32ylMP+QwxRKaOhsK4s3SpmGfX57s0EhDGu+u24Vz2jlPyabrhbtxTjsT/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796257792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qnmoSXZ+0L3HbSl8VmnWHpiYFx1gMsEDccjK5VV677Q=;
	b=MM21ty5+EisJ8mkQrYeUmwJpZp3I0Ter2joBnCYt9ouYpBjS4aj9D0l4a+my8oxRxX/a
	 uYSPc7ipGlrJyg+O+UiL3VgFtrGTaoKjckqLcwpi50Rl/kg94UABFYlqqbJThi7tSHLA9
	 tcMkLt1GhW2VwOuoEAa1kGVTKmUDoZRyVdEc/ugOWuv3zdkpidYSXwnX/gEndk3+i4kdc
	 2TGnQ/j9mvQYzAgRXuROn8kPlZ9nns3onoFWQoERlqQb3egCsU+guMcK2u3hztty+Ln9m
	 5VM55MffImbBC+vkKcsd0VqghSx4WASZYRqTXEs/UJqoXGosnIO0YZllxFhujVGxcQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796257792;
	bh=qnmoSXZ+0L3HbSl8VmnWHpiYFx1gMsEDccjK5VV677Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rzo216LoOo9o2HUA/5eK8NUvE/mIkBH+VOArSbKnYaIKFLI2td7EEugxCvqLYMbF5
	 4dGMxJlBBmR3/GRabcnvY2edVrJL0HDszEXmTx9T/qPRl5SCCpLCtzpPW4jrq6ZNlk
	 IOxsw+hBk2cFJU4mBfmDo9auD4nJIIOrAWCW3XRp6i8i5t3ToyQwqyUQzMobiSt/B3
	 7qU0R+ykCsZ9RnulgPJAU3wTjSJm064zqXlao2lYFRciM/MRpP0jlN+BiJXCjjsSaX
	 B2Zp6FFfsUnSkdNyv4zArnwBLxyxPUUju2GkwctCSl3UEG9SLcFCIQRKsu5K6nl7j/
	 UuNyLM50I7EJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FCAB868D4;
	Thu,  3 Dec 2026 00:29:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D22EB158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:29:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2B9F403DD
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:29:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fy2tqoejw1J6 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 00:29:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B8BB4400BB
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b129; helo=mail-yx1-xb129.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=fstJnHAi
Received: from mail-yx1-xb129.google.com (mail-yx1-xb129.google.com
 [IPv6:2607:f8b0:4864:20::b129])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B8BB4400BB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 00:29:49 +0000 (UTC)
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-679aeeddc6bso13707244d50.2
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 16:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796257788; x=1796862588;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qnmoSXZ+0L3HbSl8VmnWHpiYFx1gMsEDccjK5VV677Q=;
 b=fstJnHAiRoFntE9p92KJSo6VPOMytzi1aqtvGFt4tETlG8Xps+HCQErg99Ien7WP18
 RWB8sGgxO96Cwmz7YJ5fFZ/Wk+J06Yp9Yl+kwDd2VLB4BS9FSUhsz8SSFpS6zcCetJ3s
 u3+xOkhE+zmj7Ae8avcmzl7Zotr/nR2sCXoQqJNOuy5p2MzlKycGnRT+h+8bL/63u5Tq
 aBJ79I+1Oec5nA595pANfDaDspYxV548eERZmUqedp2+kmzItrHGOHi1gvNMTugzpltj
 FFXpfOayyYPhTIfGu2ibaO7nGPUWE745CYjKAPtN2HUUaOQNElJNJlpIY++lM+DA2SIp
 BLOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257788; x=1796862588;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qnmoSXZ+0L3HbSl8VmnWHpiYFx1gMsEDccjK5VV677Q=;
 b=wReTTOZaoTEhQ88L6sq9dj8y9G5Vcv6tGdFow8K7kV07zx1Nxax6Zv7McntrpPeTw9
 bD5rOd42H8uYCMmUzznn1SDFo+OVdoRvJGtWaeC6hyTge1OcsIQ14RLAxP0wHoiZcAsU
 4eRvTB/oFlmBTIMglKiEhYODcd2qe/oO12ekB+ty/5ZOeXndJWikaM5/Puo/NatCKDCU
 iJj+wldc3XkMBNwF2RZ8TimLar0wa0fcwdTdvoFPagSKbFRTmJB6RYpWHzbQasceTRuA
 dQMJDdq7XkDlCr+e+vHH/Jrzca/gmKqqYEJTKrj2Vk2bgSH0tp8mMyQxo5X1CPr8sX6T
 cBNw==
X-Forwarded-Encrypted: i=1;
 AL+hErFdetASOmIDh0bViVAekp/5Z7OVYEHEPpHL9IyrB+J159YxDfhtG7nIyYiGL7wQ8j5qdCWmEm0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z84M01PYT6yBFsXPStyhPcK0JqmNnMV9IPu8M44pXsqExz1sil/
 J4J0dG96eVuCoH/rAsmmYglPwWjnlfKGJYNPMYJMQWLCZC33cRhrMWnb3K9UW5XiC7EI8DYgQ3F
 CKCDZ4lI6KRWYNf2QB2ouvDHyjney6hrPJ9qXLeco5w==
X-Gm-Gg: AZFdTZfgEmP1daXZmLHehaegCAH8JgURxL2kU5Tf8WIg3CGXDh1+z2srUgpKDaqpBES
 CR5XzQhTa2SI4CFeJQFrNBOtik0dwPB09LRKePDQ78WdIehg5Sm49dpg3okxvWGv6tjXecvVjrp
 yQyWYoZYrH9CtF2tJ/UH4I80YgmqxN6nhxTto6P7HLHIVvJaGYIysmmD0A2kCNCK+jrqFEADapI
 oaz6NPFfG2hvg0f9ATUHJ9fxyVAfWTLIfoyUVm1xqEumiQOim4u3bnwE6yTNOBgb7CAntV8Jfr0
 1rOtVzgOx+LKORz0/8rqLAKWhn3pTXnQBnNKmWLhEy3KV463SSwWbEn7H+rP01hIgqrCz/rnhxM
 JfyKpQDaUQpPbXjylkpvEidAcDcDjb7LxJUYGtr0Sh8whl2o+OnHsk7WJ0P4wyZtXmcTjm2pU61
 UusQgrdyVsTlhvfqb7G4CMNtEQ/A==
X-Received: by 2002:a05:690e:4393:b0:67d:f3eb:9e7c with SMTP id
 956f58d0204a3-67df42cdcf2mr10650971d50.3.1796257788202; Wed, 02 Dec 2026
 16:29:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261021-spi_fixes-v2-0-78af1e8c8c3e@oss.tenstorrent.com>
 <CAEev2e_EZa5JxAS_vD9qUBmp3r_U2y5sNgWDYUu98Zmd6pE4GQ@mail.gmail.com>
 <20261203000826.GZ3176972@bill-the-cat>
In-Reply-To: <20261203000826.GZ3176972@bill-the-cat>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Wed, 2 Dec 2026 18:29:37 -0600
X-Gm-Features: Aa3M54qmZIpURHeS-vij4Di4p45sq6f3PUBU8zk-IOklrdgPhEyNA0xeXYojUsk
Message-ID: <CAEev2e9XrWwqThZ-M4HgUkWJ_6KbveDMRVYpZM+fZUdh+2D9wA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] SPI/NOR Flash Fixes
To: Tom Rini <trini@konsulko.com>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org, 
 Vignesh R <vigneshr@ti.com>, Ssunk <ssunkkan@gmail.com>,
 Jeffrey Yu <jeyu@issi.com>, 
 Shiji Yang <yangshiji66@outlook.com>, Boon Khai Ng <boon.khai.ng@altera.com>, 
 Flaviu Nistor <flaviu.nistor@gmail.com>, Vincent Jardin <vjardin@free.fr>, 
 Quentin Schulz <quentin.schulz@cherry.de>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Patrice Chotard <patrice.chotard@foss.st.com>, 
 Johan Jonker <jbx6244@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Wed, Dec 2, 2026 at 6:08=E2=80=AFPM Tom Rini <trini@konsulko.com> wrote:
>
> On Tue, Dec 01, 2026 at 02:53:16PM -0600, Anirudh Srinivasan wrote:
> > Hi Tom,
> >
> > On Wed, Oct 21, 2026 at 8:37=E2=80=AFPM Anirudh Srinivasan
> > <asrinivasan@oss.tenstorrent.com> wrote:
> > >
> > > Adds a new Micron NOR Flash Device ID and a fix to the Designware SPI
> > > driver to not try dual/quad/octal modes.
> > >
> > > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> > > ---
> > > Changes in v2:
> > > - Change datasheet link to use Link: <url>
> > > - Update DESIGNWARE_SPI kconfig entry to pick SPI_MEM
> > > - Link to v1: https://patch.msgid.link/20260803-spi_fixes-v1-0-33f36e=
764104@oss.tenstorrent.com
> > >
> > > ---
> > > Anirudh Srinivasan (2):
> > >       mtd: spi-nor-ids: Add variant of mt25qu256a chip
> > >       spi: dw: Add supports_op function to reject unsupported transfe=
r modes
> > >
> > >  drivers/mtd/spi/spi-nor-ids.c |  2 ++
> > >  drivers/spi/Kconfig           |  1 +
> > >  drivers/spi/designware_spi.c  | 14 ++++++++++++++
> > >  3 files changed, 17 insertions(+)
> >
> > I was wondering if you could pick this series up. It's been sitting for=
 a while.
>
> Does this apply cleanly on the next branch? Thanks.

I sent out a v3 rebased on u-boot/next.

>
> --
> Tom
