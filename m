Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8112860A2614
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gic+bSh6;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bNzC85Cw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A27980724;
	Tue, 29 Dec 2026 20:23:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vRX9fzzGwtZp; Tue, 29 Dec 2026 20:23:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A297E80741
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575835;
	b=I3Cy8HTgpxMjjc3kLtwiuK6Rx2LhZ//+OtLIATM+pO44EcFVEMSqwiQcnqZmHRT50/x1
	 gnzDBEQdn6MTUCdYbRpCtZPjNEh+mb98rgwuHNXwuLuM67JjPomKRHVFhi45R23A6Wb9x
	 98raHZkdaHkJhAWRh3+D7IKx2Sd8EfZ0O2rZMBkW/SFQ+HmAC1BnDF51Q1kjT0Ethd7w+
	 M8PeekiB9QqrRE2hWYwERda1cP9kCHdQLNEnT92GeUn3q2rV9JJyYHX50j1L06FmoodEx
	 eNguh8SxEOx2jl18/TTo9i9h1OToVJ9znrSEgWEG2pzJN8rTPySjVO0aYeF4sTe7Hxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575835;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=I80PnJb8h+BfalUyEnP5wRGmn3xQ9RxwfNoeDsfjjlM=;
	b=MTMEjC4UId82k+s71WMmUtgnf0jhLo33R6Wz+7ctNd9dp9RgWN5qkAiGQSSPHMAxuGjQ
	 TC0UA2gdTZMlx86SR543BMuPQKVjhLpQ8bmvGak5ov9LtNVYzyGQxJMb4Fj6vtKG5JhJk
	 Wpsg5D3GDPsB1LieUTZ3+aBTcERD9QcT7h8x2xU8P1wg3lWh+wNtkYF+cDF31BFweVqXz
	 GqNCG23lJQOHvPHiNyuAcQVaZhsSvRagSMSfUajW0+DznYKQZAIZXhjUqHegApFjRjPke
	 MDmGDVlTNnGecSgNSb22m0kbeHrfjFTAas6j+92hbdjDRm4O8z1TdZda3IboEkRK6BQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575835;
	bh=I80PnJb8h+BfalUyEnP5wRGmn3xQ9RxwfNoeDsfjjlM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gic+bSh6pELEVv/A9kCwEs+FZ5e0QElM0FLAcjljwN3BXK6IG2mR1aIJAxdEjP3BV
	 gplucqgpbn1IIeFu4ULH69562S3KBdEAHxBKcN+1Ne2lzUPjVQfPFxT1WLpwScm7uE
	 xYz6v1PqxbuIqL5CHp4xWd5qrKs+3NQiFI3zqsG5GWh3QLSUBwdteU+tmAaRwLDLZb
	 OYq7fRTJhooASLb1n9AlWHiFyJ10Bz+Vdkiffc6YvAY+wlbu8r6yVowoWzryyAty8l
	 UHVyynFYwjSyjBFpKS4oxqcHNGDRdTqvaVBKDhxXwsdMJz5CP74EfEyymfzG5oClWJ
	 VptUtU/ys3fNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A297E80741;
	Tue, 29 Dec 2026 20:23:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C30FF3E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:23:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B4492401CD
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:23:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1-8YDxU8hjsQ for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:23:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A82D940127
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b135"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b135; helo=mail-yx1-xb135.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=bNzC85Cw
Received: from mail-yx1-xb135.google.com (mail-yx1-xb135.google.com
 [IPv6:2607:f8b0:4864:20::b135])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A82D940127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:23:53 +0000 (UTC)
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-681d866374cso6179595d50.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575832; x=1799180632;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=I80PnJb8h+BfalUyEnP5wRGmn3xQ9RxwfNoeDsfjjlM=;
 b=bNzC85CwOpEjy3cGrt2W18uYbU/LjG5uqLuWC+tNdfDAy24MG6oZ1bmle0n7/bdjxL
 8rNqcM2EbRh8Cs+ri9gMbX/j7u+tTy43mN5zjB7cW921vWgsuUqKQubkr3QMHtVPS2Y6
 WiOkDG3DAsjlfWcpyFRiMfhVS+SiwnDAxwNv8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575832; x=1799180632;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=I80PnJb8h+BfalUyEnP5wRGmn3xQ9RxwfNoeDsfjjlM=;
 b=lMkOJpFoxQCmIPZqIIiplGMctNDEAB16oUT8enhHrarwaFOfBLhElmsOCnmiC9KYNn
 prbyAtA2hcF8dS9qT0u3+7aqLlLme8gp3GbY9okyArGfPukT1SmDbH/nOc1PcN2rRqDQ
 eEvZuQ6N4Cvy8uVNnQwWP6NWGa18VVwLLeB6oRjUChk9TGU44pELqFNiRD9i3KUOqohs
 5J72MYTeGi+TiNCfDdCMRPi5URBYFVMmi+Qoj2X0VPpjBoyey0RYBTS16nLZ5U7KHZ8C
 PZZKQLpwNettyuo/+xKTiwY8dzYSkgVvrxMqmFEfDrxSXdcYSO5vQ2tuqoBl7/6EwO1b
 irZA==
X-Gm-Message-State: AB4q+uGaFmCjwbn07WOsS6lc3jPAq4z0y6kSVN1WBO4K66v8+BzWcUmr
 COv3oj0PAK3jfYc/rNgNhSWV2Y6bsAkG+yF1dZOB3Mxr3e1OYbuosIZKC3lqBMIeEyKkRdWovsk
 Iwu/2BB/wTxEsZtebdeNVV75Q2JItEL43pOjZ2IYqkQ==
X-Gm-Gg: AZFdTZds/dhOAVlb4Rb+6FZ3D9aqvJ6gPZW+NLC5h2WwwgCreOV/yV8QZTVX+4c5Szw
 522mpVWn8xaLA7zFs7mchLJ8wnjm1mxHWBFeSmJtjV7cPJgWizez4HYqAgXdTjdlJuIJhNzdj+z
 OgS76W7Z3EZ0AUP/2Z0IaxnrrAyNTsCp4rxAe/xR/QMSQROttryjHzcDuls4Arc7to5/lu2REXG
 SZXJri0Fwa2xuEeMi8I+XF/2NMXPzzr0JLf5/JWyZUnZcdsOsA63aZJVobzHhUtpw4RG+sRkuWk
 aN7BR5LREpTm1bmugv/1SWWMxFL+qNbv8hUyzpShNrDcCAqfrzHL64AgoWsrARkCbTT0yjP77nC
 TO1lRjXyzpFaQ8en+P68tndBr5fgRgQGZLk9V6pQvyHzlIEEFfs+vtVWQt9vdFDD+AFKhnfjK/H
 G1qTaqLCH/ZuM=
X-Received: by 2002:a05:690e:4195:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-68208a8dd56mr6631664d50.14.1798575832173; Tue, 29 Dec 2026
 12:23:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-5-dario.binacchi@amarulasolutions.com>
 <CAOMZO5Aw6bfFFOqXOfDDagb31ennRtReNBiaKoU3ddE7b=yYLg@mail.gmail.com>
In-Reply-To: <CAOMZO5Aw6bfFFOqXOfDDagb31ennRtReNBiaKoU3ddE7b=yYLg@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 29 Dec 2026 21:23:41 +0100
X-Gm-Features: Aa3M54oBxvOS9B0k0FabY-B6Gqs1Rga3oKe1XfqIhk4LCaQwK0KUDRPISN-Jqb0
Message-ID: <CABGWkvr-SELDzawe_-wBhEgRgZJJVZDQ5r9NZZrMsHG_qpH9JQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/6] clk: imx8mn: register the main_axi, noc and gic
 clocks as critical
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Mon, Dec 28, 2026 at 7:28=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> Hi Dario,
>
> On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
> >
> > From: Michael Trimarchi <michael@amarulasolutions.com>
> >
> > The main_axi, noc and gic clocks feed the system interconnect and the
> > interrupt controller, and must never be gated. Register them as
> > critical, as Linux does, so that their parent PLLs are kept running.
> > Their parents are not changed.
> >
> > Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> Are we guaranteed that the currently selected parents of these critical
> clocks have already been registered?
>
> For example, video_pll_out is only registered in the next patch.

Yes for all the parents but audio_pll1_out, audio_pll2_out, clk_ext2
and clk_ext4, which the driver does not register, and video_pll_out.
A clock selecting one of them is reported by clk_register() and has
no parent, as it already happens for the other composites.

>
> Also, since these three clocks are registered in SPL as well, could you
> please check the SPL size impact?

368 bytes on imx8mn_bsh_smm_s2pro_defconfig (u-boot-spl.bin from
103529 to 103897).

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
