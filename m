Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30BF606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 12:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e/Bu93uJ;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jwPEbsXh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 446AD8082F;
	Sat,  2 Jan 2027 12:57:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JUWdZX_JBjkZ; Sat,  2 Jan 2027 12:57:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8B19B8081B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798894640;
	b=U/gfzcnoy8X7sCC9zLw/iRh6ge1bt9uGR5CXVNyDUFBa65Wd6O4azfbsnQsKWZ4CHWJ9
	 FVTmjmexzq0xDuXTLi+0dMRe/nUMxzvt8+aV1dbExF1KjchWkasDlkI24xGSXzLf+c2sh
	 GsgxabNX84gjjLxxZbys2LSd+5qi3DVUq8ZfnL9CdTjKOsHrbRYSdxZlQPK5ikxQC+c6T
	 pTxAGrjAHYmkZJrDjgWoXHf+O07mLn51SE/4o2GIptjHIxdg9usBOngWguKMdo78w0myZ
	 fX7v58N+KNh0zkk2gtVrfG9GLsnUCGsgGTynO0u0SumM8AUb5CPZuhDixdzayFqEWHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798894640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VsyJN0TJ1ZTt8CVZvQGuq11uDXMkriY7GaW0Acode3g=;
	b=HOynwrGBqnogiXEzt2u99C1IHR3pwVM65BQt2nrukoWc2hhytq38qj1aUYtQIbOoqaQ9
	 7wTxmW9JrPZeG6OjXdsqEl3t/aDEL7rT8vlY9FT2KMhGMnEFqIX6xQ1anZXuT0XD+Hiye
	 la8KRsUBPZGIxlsBP+55aZzzz1BWJ4I7BKKrfdC9snstnUhkY0I/w1g/JQXLGK5CSF/CI
	 p+D85h0H1+iQQm+Xgdz6senab+g2hRaC4zTHBkkcDJsZIV9vzWhG46bK0ClBFO+pSN4W6
	 lRed3MSPETGXs3TZ7h1jC5IzbnsdJkX+ghUCdrUsvOMqzqgW+jnldlJ0SRaLQOewlPA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798894640;
	bh=VsyJN0TJ1ZTt8CVZvQGuq11uDXMkriY7GaW0Acode3g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e/Bu93uJS04SwtV3a15j+Js+at+FZQRnO13UWqPNZG5w+iGAo6e2iAjr84FZpiUib
	 ggYCiDb/NXYALc3RZrClZZ54WXuQVcKlkxulCOXdQxymk+zwC0vskSTuWJV9iDWFfu
	 3wG1fvJI9Qj9wGwKk5aaiHHCpaHMNhfuYBIv4DjSJwFwB0gbldZg2Wks32h6ED20zy
	 YQ46HfMwAkrtMhG6x7FvSUDRa4sDQCxOs5NQXa0Wa5VvNiv5izIiNAIPiTQEw+g9Bi
	 ppBUWdhLumTzyIutA6CpZFeZxqsc1C2dCR0Ppou82DbOVki1m36c7ZhioJW9gm7IoH
	 Im+H8kSpvTY1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8B19B8081B;
	Sat,  2 Jan 2027 12:57:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B733DC7
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 12:57:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6CC1D4008D
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 12:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mN7py2wxrTCz for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 12:57:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5028340073
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b129; helo=mail-yx1-xb129.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=jwPEbsXh
Received: from mail-yx1-xb129.google.com (mail-yx1-xb129.google.com
 [IPv6:2607:f8b0:4864:20::b129])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5028340073
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 12:57:17 +0000 (UTC)
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-68254bbaa18so3617121d50.1
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 04:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798894636; x=1799499436;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VsyJN0TJ1ZTt8CVZvQGuq11uDXMkriY7GaW0Acode3g=;
 b=jwPEbsXh5nbqNRG+DSdg90PyTeadlLYRyqWtVflyQBY2jFKbWq1NYMXg8Uk68shI85
 iucvmykbofp8JWBTHVAXUVO19lQTcIxJcSbwdz7Uu5HeyQeVXaESJPIQu7pJkAwIb15k
 U3FcBx8VNT9d9mDeJw26F0x6hPSJlbe9i6N6E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798894636; x=1799499436;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VsyJN0TJ1ZTt8CVZvQGuq11uDXMkriY7GaW0Acode3g=;
 b=k5GVmbUX22sqVfn9A0oIakyKEL3TjlsUNc+nUH5N0839ELp7fjfiFXMKPdPq8XkCv/
 RegT7lB7T8IjCkuV3NL4S4nZ1myffM1Q7HqwsSsEkFzUmCzH/bFFCKflkS0tGBuLgyPL
 YRfCooo1kGuxpoCYVLV89lL5w+mreX0fF7l2fwRkdhXvmUZxocK4QGL2lvlXnCe0wZDX
 /vYYblWMB51u3rg/2FKRHO2CS32f95XkMjucavPOnqwqLAKWzHgoKVELeQISEQe6Qlls
 /6ueSp4QamVco+19bLxPYy+6P2kzqYnLR25HwNS114o7d1SvBs6c0dQKEvTLAOahtPb+
 Plug==
X-Gm-Message-State: AB4q+uHq4N8wmyjo2fQxDE8Xdyih6QYW+GOuoxmMaXoJOYLAsc5hyibP
 eFDNRsq74jXSq47BSvfljg9tMjh5lm4iAp5ZlYQNOhUx6qOR3v5vprZldhybHlvrUXWeDuUXXpX
 f8uipT21ViXnc7bbnGRaQvbKhjh/lnsrcXECZr0otZQ==
X-Gm-Gg: AZFdTZehNmEQV0xX7jApm5NQp00Sclf8KrFyb+DZ2E/UqxZ1L4//zYJUX8I9VFnOFGc
 0RxIBiKd/R/EmSovKJIdeID2OJw7WWtzGj8Rd+/0e5koBhjl6ZHaFqoXA3CW+mK7T1zFGmdYEOh
 Lv0jfZCnphEMHu8lJbMEvFwjEeMOC/AcW9YEXrL79M+UcckNr/lCJ9rwnnM8WaQOWHTQnJaZa0d
 kiFzLj/Lwa8f3b0QayGZ9XhomHRP/zsFwRRUzntHDHf/6shDNtaydq2mB1+ekipGx2idkLuiIn/
 Dg69PePiMIFt/ytQ+zLxibbZlnQhxsyQGTtKH0Ft9jwxjbjFf256p+zxfz4BVBzzaNIKNBhivbJ
 HiVrx9JneiXtxlG4CVxQkRRPC9UTubaFGMnIX8v6MzlH5Yyw0Yg5P43z89Mdl1P2WlMs1+LRTPf
 RlE2LLGmvcgaPR
X-Received: by 2002:a05:690e:b82:b0:682:f9d:4562 with SMTP id
 956f58d0204a3-6820f9d563fmr10551585d50.34.1798894636567; Sat, 02 Jan 2027
 04:57:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-4-dario.binacchi@amarulasolutions.com>
 <CAOMZO5A7fJytUKB23xS=H6fbnuCbck7wV9LuDzdFeAv=AtBbZQ@mail.gmail.com>
In-Reply-To: <CAOMZO5A7fJytUKB23xS=H6fbnuCbck7wV9LuDzdFeAv=AtBbZQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Sat, 2 Jan 2027 13:57:05 +0100
X-Gm-Features: Aa3M54oXBO3P1lQugjNE1ElWkWyy5JoWoEAJa6AiiVHSXRNPdh212ISVFhR0uYU
Message-ID: <CABGWkvowadAqS7+NjyKdTgh683bqvbhD_BHaZeFWXVHdy9uHEg@mail.gmail.com>
Subject: Re: [PATCH v5 3/7] clk: clk-uclass: fix parent reference counting in
 clk_set_parent()
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, 
 Lukasz Majewski <lukma@nabladev.com>, Maksim Kiselev <bigunclemax@gmail.com>, 
 "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Wed, Dec 30, 2026 at 8:28=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> Hi Dario,
>
> On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
>
> >         ret =3D ops->set_parent(clk, parent);
> > +       if (!ret && CONFIG_IS_ENABLED(CLK_CCF))
> > +               ret =3D device_reparent(clk->dev, parent->dev);
> > +
> >         if (ret) {
> > -               clk_disable(parent);
> > +               if (clk->enable_count)
> > +                       clk_disable(parent);
> >                 return ret;
> >         }
>
> The existing code tolerates -ENOSYS from clk_enable(parent).
>
> Are we guaranteed that clk_disable(parent) does not release a
> reference that was never acquired when clk_enable(parent) returns
> -ENOSYS?

No, we are not. I will release the parent only if clk_enable() returned 0 i=
n v6.

Thanks and regards,
Dario

>
> Thanks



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
