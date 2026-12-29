Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D94606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F8wxfte2;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rPf57JP7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3877840500;
	Tue, 29 Dec 2026 20:25:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eYAG8V96mwTg; Tue, 29 Dec 2026 20:25:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 78EE2404DC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575901;
	b=ngwD0Pc4m5FyMnDKzGqgZicbXFQoUo2fTFGZfaTlkxMsgKmmWMcQ0n2SQSJmLjxal2Uh
	 pcvJuipfpn1x/dqKWzXz9NGL6sOUFUkIjEymSBCnndXMrbMwFfQp0OJ29uIwUADC7dVUx
	 yt+u8//xqhQQBVKzLiY4IH8fqR4GxK8yWEjMSx6dcj+/VAGTUaR3Q9m8Qsjb/fLR65/P+
	 qJ/qAOeNjb4MxjBU4B3J2EcTKYKT7zFqHwq0NmT2yrQH7F5AP0x1IlFyEQpgTMCstDzJw
	 mnwN6cjY5wvhzHcHyerdR2Acb9g/7yfRCBeJ0PU33S1V8VqXNyHXdtGfJeBLp6uIwGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=U04pcjXiEPZfNtDqJ3RED8xZROphhvo6Mr9EuDJbkic=;
	b=KSgAg7WOIglpfrBPfcSESMo4SBOaiDuhHn+lihYMMvDxxxrvUCyARB0j0NXPEAXWbn5h
	 N3/VLtHsMqV7A04aLRmvV2pEMUlAVD1t2tgUEpQLSZ0d6Vc7AncwKSFE+BABFAFK5gdzL
	 I/L/H9JvPQ9Gq2xKRGQ+1A5OqGZ5u5lnI9WLYlgoQJbKJa3eFys7jmuaTVC8SPfRPlKej
	 OOexzT4+83mtxcQOM+D4mLQ9ARSjANISOEc5Aodu9wIKVZ42BzPXpiiHmgdQIaVt5y/4j
	 Rk08im5QyEbz1znRTbvrTIsdodoEbBLOEHOJ0omVg30QNSJU4d4DD8ld5fpqnscCNOg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575901;
	bh=U04pcjXiEPZfNtDqJ3RED8xZROphhvo6Mr9EuDJbkic=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F8wxfte2kHTgqx6PcHCFm76r0obZ1VdEOL6HzVRi5/mbszhC6mnEvTTEd1szQFo2W
	 AlRdw+LmMPOmPRIcPRObRodNhqazDy+PCgNk66M3qZYPZe+OEGd7UPjKzRj5bAXgUb
	 HRcMwOwF8DK9ZTRiNZqsFMykST8/xK/NPdcut5okz92uvtlIXdZw+OiatKUnHLtmSQ
	 lCE9L2wHmPMzIBe3pzUF7LTDy8EPUrT72tuClwORwejU7csjDPae7rOyuC8iPUT1jK
	 BAMIoNWfw9e5f1l2Di90y/8Q94eRNFD6CjoXgjkqlrhQbIDgjkl2EsKItrdeIShoow
	 iiaDvjsUt11hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 78EE2404DC;
	Tue, 29 Dec 2026 20:25:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C617743
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:25:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB69C401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:25:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ESurIkqwx_T for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:25:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org BCACD40127
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b132; helo=mail-yx1-xb132.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=rPf57JP7
Received: from mail-yx1-xb132.google.com (mail-yx1-xb132.google.com
 [IPv6:2607:f8b0:4864:20::b132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BCACD40127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:24:59 +0000 (UTC)
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-68254272790so2458351d50.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575898; x=1799180698;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U04pcjXiEPZfNtDqJ3RED8xZROphhvo6Mr9EuDJbkic=;
 b=rPf57JP7B4ObvUV0DxRg8JSBxSQ9kf13MVmNFHxWyMUvKJkktQ1njhzGF0cdXsX0cC
 ERbWG3bw1S+9FoDmHQwTik+kIGaXxe3MWghF9l+Xn7ozheVJEvffQW3GlLP6IsH+Bgts
 pzOgbQbE05tmVf6j+nkCB6gg8sPURPb58cFig=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575898; x=1799180698;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U04pcjXiEPZfNtDqJ3RED8xZROphhvo6Mr9EuDJbkic=;
 b=vnWCWpC8SbMKQBRTYHCuMgorO/ENC5I0V1SumMAC7Sx3urZlCEBrk61BtcD4uymNWO
 g5qT3N230538AeD4/1AxrXOQf8BZXlq86nRKCaXvj9ANnhGHmh+x+3UygQIIfyY/Wqfm
 iKL6Nn29ZiORV+jjb/G35Xhgq37ZzCivIvzwNbPIg2z9kkedX2wZLNMULqPvmbaROFnT
 AGsUDp9cZxVOyx25l/vgJTCmcw2N2Kcen3CUyVBO71jo9petrbgmpWPzNmOdDC3NXasF
 O6td5u3mXBIoDCFRcin+AP+uuzeTD10CSBKPFUkxDyAwdIpMfKcTwiag70ZO/0TNk60+
 tpdA==
X-Gm-Message-State: AB4q+uE1D6n+xfZ6h0JpI3eue2hb6ynIsc1oGl5h66+rxpTeTltwkBTj
 uz6SoUUf98+8T/gA1b1VjcfQLiMfnsflb9T8/2ZVrw4z5EE7QWgOAGOqZnC59gqq6Z0xnEkdzkC
 Odf8l30w37lOVEDk8FsLQ2vTjovuFSHYQKkJ6qYKZ0w==
X-Gm-Gg: AZFdTZc4F9yoIAFLRWw3C2+pa4ohnS6kWKqVMkaid3aj3S96jKqYr8l5WfewUB1ksVD
 dJRsN8Bppy1n3U3g9NtSX/I9MmjJjHfga+VE9J8P3LbdD0A1Z9S4ltZlSquudsVC65ckDjpiiyY
 VoPJ/+K35oO/h1COi6zBDLNZ8PJMGfEc9+p5X2i7CqD4Pew6LDSmhCXkef4n1k866HZuGJdBPAU
 L3uNL0HZoPwuM02R9BrWpn38EQXynr/OGkai+ovlMEnVnI8GNYhCV+gv3bYnvAor3s7iBXiiDNl
 yECI/SQcCdofsDDgmPwM0T439HIL0O75/rTLWtJT7ZjW9retmntS0w0MHetunRGF06xq9mLiXYJ
 pyZ2SppGh3dYLwLk3CdFk18Ev+B0nkcybpp4Sr2LPslk2DMGhpRJFppTgtOQhj6qjNkPbIwoR9m
 0Jsf/nXSDL6gHKMfGYxxfgl1L0SV8tLfk8
X-Received: by 2002:a05:690e:138a:b0:682:711e:2875 with SMTP id
 956f58d0204a3-682711e31afmr1038699d50.69.1798575898521; Tue, 29 Dec 2026
 12:24:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-6-dario.binacchi@amarulasolutions.com>
 <CAOMZO5B4PcCPJTMAu_MX2BW0tcQVC+vzm2eqWRUxXjchMY00Tg@mail.gmail.com>
In-Reply-To: <CAOMZO5B4PcCPJTMAu_MX2BW0tcQVC+vzm2eqWRUxXjchMY00Tg@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 29 Dec 2026 21:24:47 +0100
X-Gm-Features: Aa3M54pO9_CXlJ3K9oetJYDWncvoAOJXsZ7wrLsKWRoxXZFm2yrl5sS_rHJpNkw
Message-ID: <CABGWkvrHaJndXMhT7e03J8O-Lgyy9=oe5f04uN_-5F2pgWuq0A@mail.gmail.com>
Subject: Re: [PATCH v4 5/6] clk: imx8mn: add video clocks support
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Mon, Dec 28, 2026 at 7:31=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> On Mon, Dec 7, 2026 at 1:54=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > From: Michael Trimarchi <michael@amarulasolutions.com>
> >
> > Add clocks support for the video subsystem.
>
> The display-related clocks are excluded from SPL, but the video PLL
> clocks are registered unconditionally.
>
> Do we need to register the video PLL clocks in SPL?
>
> I am asking because of the SPL size constraints on i.MX8MN.

No, they are not needed there. In v5 they are registered only in U-Boot pro=
per.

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
