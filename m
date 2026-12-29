Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB6C606A687
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Df+B/+Gt;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=JwE+zqSD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2F9480B56;
	Tue, 29 Dec 2026 20:19:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cSRRkMnRMToM; Tue, 29 Dec 2026 20:19:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E3004808AE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575542;
	b=ot8eLXtdk2GpSeqSgOBLHN8Y5JiHpxL5OjTpUCZGa+KlyLayDlsXbUyvCZsRMlcDL8h5
	 X+OxcwAId00d0TKv3M7BfSm87v0+J46ypmzIamx/TNNWkKGLzsRTC54e18SpN2oosEhfP
	 JZ5Ti1YoxuG4Dlj/CEJSdbTfRaIiwDiLIGkBA63Hdq65OIzBtYEI82d0Sk3g23oCktTzx
	 JJFxIUKD/RXilEHVuNSUGd+eoUCZPs9KIZUWVbN3/alr0ZKoWWGsPkjgHs9T5o/E1AWAE
	 QysJZi0M/g3spHlKTnV3dF7uomCzJgsMN2mtjYfSreTRUZswREqJdILrMpOSQLRzC5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575542;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2BpeV75KWaWT4WmqmbKajqupOkSKh6t/hmcbGBgWmX4=;
	b=Gw5Tx3hAJ9+J1eAPbKGMUmQ6EjF6Z85XDICDpeqNByrZ4vjuoasc6+sFiLIPz1rTDFtL
	 fZCAhBzoPJIwY9KYp4mQ90gME+ezJ2tW/foEmiOKpQNCyzVEOS6rOAr3bLC8FhM5Qgce1
	 5pDMxzD9EjlTmsJXLvHHrSesOvJJDxjp1m0kStCLrg0QojhYVvkbrKE968niYy3PhBGeT
	 CePFFujuEomhNjhjYWhL766QSb0wuJdtlOMbLVr5RhIfvE5Xf1sZirtLj3Ywf69W8LuVY
	 YAePq66TY89j9UvGOZykuluVbwwBEYL+WvVOxZ0kZc4NHzCuVcNKrH6UXRaELACIwbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575542;
	bh=2BpeV75KWaWT4WmqmbKajqupOkSKh6t/hmcbGBgWmX4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Df+B/+GtIOpB2zk//Tad67K+yRJ1tWMK8RCRD1rabef2/lK51W/Pdapr8LA1WU/Y8
	 6pfSOfC/dFowlIb4QKPOyMZakg82iN01VbHSEhPp+ELjM/TyA/cfYbvizEmXApmubU
	 0sITKI9zn7QpdqlW1C8PwxbL5nIiWV73qvwPyRQ3SX8KN8ZbVLEc7+FTZjnA9IRHMY
	 rUuM5TtAEQhqD9NzkA/92eT3VmuGrZPqtA/36NtJrDB1pQjljvEqfPQtA9v+pMpEQG
	 Wduh2pL0jasc/x6E0RF5JXJV4tIDvFX9NLconl0HE+oR/uPuk46Nd0PLxKmBfxqEeD
	 xYxlrjvn/H8wQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E3004808AE;
	Tue, 29 Dec 2026 20:19:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BE8543
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:19:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3A04B606A2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:19:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0mW827xQGS0S for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:19:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4CD3A60681
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1132; helo=mail-yw1-x1132.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=JwE+zqSD
Received: from mail-yw1-x1132.google.com (mail-yw1-x1132.google.com
 [IPv6:2607:f8b0:4864:20::1132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4CD3A60681
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:18:59 +0000 (UTC)
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b7d6fd7eb6so53410727b3.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575539; x=1799180339;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2BpeV75KWaWT4WmqmbKajqupOkSKh6t/hmcbGBgWmX4=;
 b=JwE+zqSDfN474dM1TMpuJHEC5K9zsfwOcQY5DxLY5q2/9+QOHouA/cgCzKGC9zkD0O
 9Mt9LR7QY4n3oKOPDpFL2eymT+NiJxpaIYXILFVyd6dN88NVz2IVspMrlk8ZoqpU5HGC
 tL1KOXi5IPe2/1/nqTkZKaIUeYvgkfgaro7Bo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575539; x=1799180339;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2BpeV75KWaWT4WmqmbKajqupOkSKh6t/hmcbGBgWmX4=;
 b=HCFAGFSq98Ea7kesVgEg9rNAwq0erwEODMMh24E2gXzOBIxiPpnssxY7ZSjrW81FeR
 87vo402HA7hxBtMt1gqIgiJs1AbsL2M4N/er/TibhYI/MDaxBWZK8FcYHyxjyyIidCAP
 8ISr/UMoYY1vAVT+JI2kQl+D/RdZfQddKLmPl40eDjKCZDlq0pjUGKjhLZbrAWAxSKvA
 qujrDix+4NvNG1p5Mhmkgxo736ZOwmsm7bl9+vZnxnts/uyXUe5j+itsS+iJ6Sc45rL+
 zkRc1EIvkcNFn+yNH00JFCG91h7oW2+rGKkCdNkJ0zenaFL+vXNTEwx3xF2g6KgDRZ//
 a0zg==
X-Gm-Message-State: AB4q+uH2ymUvCVtLh7jQ8rsme1mQ086NCFmwaao/PYVtijF2jVOZwiZ/
 VLeUSxh804t55jvG1SHnO/aZRV62c+gwQgpZGJ0+mtEZHXbj6mpkLHPszpCRsZjisu9IgJ+941z
 gI2kaIHU4MGe4fi+A3qyX3PRDXWGL69oywoBAFF6a98qR1jiCJfewKg77UA==
X-Gm-Gg: AZFdTZcNXzqcsVU0tu/jfKzrwpPDnubqhPwntR5LKwcBfs6u11nDBb9yGWpugGqdUGG
 dBGmrhHEXZ83kB4w/j1y5dv3lGixKTa/mYEY3oitunt+LK/nsciBgFasptTE4bhtuYxg21f3bJO
 4NURI6w28vjAAR9Job50ST0+CEMdmGCVUAxQPM1BczTWu/izBaD5FnO2u04zS0aThXk6HeXKP/r
 4LRQjgcaHYVBlWK58FqfxP0uyqt0tKFJGqKJTEIKbUsx6M7x52kJO47mfhACeDAqm98DTnN5ZBI
 v1Sa1ZzQIGhnq4YVbKfPfYSY1hW1/z2hLp+mdK0iRZ1o+TeufR5iBcErTDTAOGrXnVX0Cw6kYqy
 fE/k9u4Tmat6lTMga2MC6i3R8BBF5GFsMKZD0ILbERMjfQCDR2LDU/tpHLiE9kZNQiPXOkQcfHU
 JelCWTJunxJ0Y=
X-Received: by 2002:a05:690e:4010:b0:682:165f:ce03 with SMTP id
 956f58d0204a3-682165fd053mr6576734d50.149.1798575539032; Tue, 29 Dec 2026
 12:18:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-3-dario.binacchi@amarulasolutions.com>
 <CAOMZO5D3OqC8VMUJ3Nr8vYx_w4_DXDqvKFYNGvz9j6_CNUwChQ@mail.gmail.com>
In-Reply-To: <CAOMZO5D3OqC8VMUJ3Nr8vYx_w4_DXDqvKFYNGvz9j6_CNUwChQ@mail.gmail.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Tue, 29 Dec 2026 21:18:47 +0100
X-Gm-Features: Aa3M54r8pDkKhTIqjOGq06nnzXFdV6g3kFbz3k_7pblRrtWNnGhCv7RLnvZaiM0
Message-ID: <CABGWkvp8D-s8C8synpatFsgSBo9u6VXqueT2KpmvQhvq-OZLJg@mail.gmail.com>
Subject: Re: [PATCH v4 2/6] clk: clk-uclass: fix parent reference counting in
 clk_set_parent()
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>, 
 Maksim Kiselev <bigunclemax@gmail.com>,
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

Hi Fabio

On Mon, Dec 28, 2026 at 7:20=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
> <dario.binacchi@amarulasolutions.com> wrote:
>
> > +       /* The clock no longer keeps its old parent running */
> > +       if (clk->enable_count && old_parent)
> > +               clk_disable(old_parent);
>
> Is clk->enable_count reliable when clk is a consumer clock handle?
>
> Shouldn't we retrieve the private clock and use its enable count
> instead?
>
> This also applies to the existing check before enabling the new
> parent.

No, it is not. In v5 a consumer handle is only passed to its provider,
which calls back with the registered clock, and the accounting is done
there. Reading the count of the private clock in both calls would
account for the parents twice. This is the new patch 2/7, "clk:
clk-uclass: fix clk_set_parent() on consumer clock handles".

>
> Could you please add sandbox tests covering successful and failed
> reparenting of both enabled and disabled clocks, verifying the
> reference counts of the old and new parents?

Added in v5, also through consumer handles.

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
