Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CA1606A684
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 13:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=05yz4IVk;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=D2DpB4vS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63F09605D3;
	Wed,  9 Dec 2026 13:55:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tkNXNTDCvaIx; Wed,  9 Dec 2026 13:55:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 616D2605F3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796824540;
	b=qS/Le1axLVVw3R3z2vth9ADdma3BK+9dnHRaMChf021N2Bb9H4plcIKVTf/OQ5Oqj4Eg
	 z5gHtT/nY3nymmiv9jecQdSjzIFd1f5m4VXMcMkSQRrAGOaybL+bOY9thGKLNJ99HOOKw
	 /9AyD94hCBKjqQB2UtSfi9cVqIYXZ2rXP2WB6j8jpChEuOAWv44CO6W9jab0x0p6hz2/L
	 TOiHhEjxISv0cDlFpFz8Q7ejfVxDpek+TKIqmp6o5Wzvukjp/wkKpuslyT8oFeSY2F0U3
	 wI3sHsunLegaablcXwNep0f6HzMq9T04d3PyM21IiQfENuFjEXE9np6n4cSLfL5AHbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796824540;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Virus-Scanned:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jxpxJmva9fNIbMEfPiXN9l1rpjuV8aUojER3PLeu+OM=;
	b=qPaB0xQPv0Y5WM0ou2S+ozlnjdubWUVceSTbnnxwJzdeK28CAodh54ObznOUwYSnyHq/
	 PsxzbjVxWrLDOVGuIY7g5AyjrOczVTcP5tZ+GulRVvm2q1+qFg/RHCbpSCwPqUg+9eGCc
	 8I7TYwxXep9tvUp9mEZcVMm+tfrf3WFzfK1biThKb1JPl8dmyWU5OehjiboUtBfYvu7pf
	 hExpQgTDgpFZ1dMeE7YVMtjHJw5oQl6e8HTXDDV+UVd9bKNovBB13U+0XbCGAAS4vSexj
	 TunrqigbWKJd63hpWdzyeyUHuvM0w3KoEe6Mh9/nZ5s4GiW0HVB6pnQe1wZiVKNGMZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796824540;
	bh=jxpxJmva9fNIbMEfPiXN9l1rpjuV8aUojER3PLeu+OM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=05yz4IVkujtWzRuVTn7ehJsfD0zj2xX8VqueBvX0P3kCTUzjgr2rs9EF5c5twZydy
	 JSVKaWV8FHmN0t8fEXd2sz7ORpCfnRu6f6hCbn7KfrF9lE8RKQr4doyj28YUJsBrrE
	 RbvyI9M9WT5hPllCJXL/V1Ju0VxHM79Gp1AlcgfiFXPbpOhLwcXbeS78vDPCuaNHXC
	 jv5qxcdxwzsEbkcLGfKwjjnJn6Vx2CpwO3h8HVx70tcmUkxfnG+BT+T8cJXiSb5Cy5
	 lcvGh19qbcZoAo9kzviOIUUWfpdQSqMtf0ndcz5MsOD17ZqjreO46euvPYsPNOoyFq
	 dU16eufJXSQrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 616D2605F3;
	Wed,  9 Dec 2026 13:55:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B2634DD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:55:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6C76E40103
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:55:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uukuxTCDA3P6 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 13:55:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1FE9C40076
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=188.40.3.216
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=188.40.3.216;
 helo=www537.your-server.de; envelope-from=nora.schiffer@ew.tq-group.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ew.tq-group.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com
 header.a=rsa-sha256 header.s=default2602 header.b=D2DpB4vS
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1FE9C40076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 13:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ew.tq-group.com; s=default2602; h=MIME-Version:Content-Transfer-Encoding:
 Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
 :Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
 bh=jxpxJmva9fNIbMEfPiXN9l1rpjuV8aUojER3PLeu+OM=; b=D2DpB4vS2VjQ3p1nOCFGanfS+A
 FbJs0KXnahwHMNKenX3HR90MiLzuZKA11DUmmz6HMyyziR24DqieD6H9kHDjrJcrSH5U5Mfqs595S
 Y9YLL5KEdVhcVLFiI6RrUArqK2Ew6tliDc4KY0Nu/KgQANrOWRA5CvpYfsJ1lDhvdwKPQgLfNP11a
 RO3LOtczslHd0Zd1Ec+LLY7XjBpM+249ux0YRnMguCSVgPd4DME8hIt46OpJaWfBTC8Hamzu+swEB
 ECCyzhuxWXQO0Ilda1pDyXkfag+zm3uE4owKJnvFAthwCUZRFSFcZumPhrPtdlpU9KTfN4LH+NKet
 urQW7j1A==;
Received: from sslproxy08.your-server.de ([78.47.166.52])
 by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96.2) (envelope-from <nora.schiffer@ew.tq-group.com>)
 id 1xbI8r-000Np3-1o; Wed, 09 Dec 2026 14:55:33 +0100
Received: from localhost ([127.0.0.1])
 by sslproxy08.your-server.de with esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.96) (envelope-from <nora.schiffer@ew.tq-group.com>)
 id 1xbI8r-000Ggy-2N; Wed, 09 Dec 2026 14:55:33 +0100
Message-ID: <2f820dd5647b1e20a3e7d0af5c90a66382130bc3.camel@ew.tq-group.com>
Subject: Re: [PATCH v3 2/7] regulator: anatop: add support for
 anatop-enable-bit
From: Nora Schiffer <nora.schiffer@ew.tq-group.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Stefano Babic <sbabic@nabladev.com>, Marek Vasut <marex@nabladev.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, Tom
 Rini <trini@konsulko.com>,  "NXP i.MX U-Boot Team"	 <uboot-imx@nxp.com>,
 u-boot@ew.tq-group.com, u-boot@lists.u-boot-project.org
Date: Wed, 09 Dec 2026 14:55:32 +0100
In-Reply-To: <CAOMZO5D+oGz=KGcqsOPFUqXb+NM0FSx_sY58-cVdrF3NyoQ5Gg@mail.gmail.com>
References: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
 <d2b13ad33afb19f47c9f25d039b0915d26172d6a.1795694935.git.nora.schiffer@ew.tq-group.com>
 <CAOMZO5D+oGz=KGcqsOPFUqXb+NM0FSx_sY58-cVdrF3NyoQ5Gg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Virus-Scanned: Clear (ClamAV 1.4.7/28206/Wed Dec  9 07:24:59 2026)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2026-12-05 at 19:08 -0300, Fabio Estevam wrote:
> Hi Nora,
>=20
> On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Nora Schiffer
> <nora.schiffer@ew.tq-group.com> wrote:
>=20
> > +static int anatop_set_enable(struct udevice *dev, bool enable)
> > +{
> > +       const struct anatop_regulator *anatop_reg =3D dev_get_plat(dev)=
;
> > +
> > +       dev_dbg(dev, "enable =3D %d\n", enable);
> > +
> > +       if (!anatop_reg->enable_mask)
> > +               return enable ? 0 : -ENOSYS;
> > +       return regmap_update_bits(anatop_reg->regmap, anatop_reg->contr=
ol_reg,
> > +                                 anatop_reg->enable_mask,
> > +                                 enable ? anatop_reg->enable_mask : 0)=
;
> > +}
>=20
> The i.MX7D MIPI and PCIe PHY domains both use vdd1p0d. With patches 6
> and 7 applied, if both domains are active, powering either one down
> clears this bit and cuts power to the other PHY. The power-domain
> reference count is per domain.
>=20
> Can ANATOP follow the enable-counting pattern in
> regulator_common_set_enable()? Update the hardware on the first enable
> and the last disable. When a disable leaves another user, return
> -EBUSY as the GPIO-backed regulator does. The regulator_disable()
> helper used in patch 6 already handles that return value.

Oh. Yes, I'll do this. I had somehow expected reference counting to be hand=
led
by regulator-uclass.


>=20
> >  static int anatop_regulator_probe(struct udevice *dev)
> > @@ -229,6 +263,12 @@ static int anatop_regulator_probe(struct udevice *=
dev)
> >         dev_read_u32(dev, "anatop-delay-bit-shift",
> >                      &anatop_reg->delay_bit_shift);
> >=20
> > +       ret =3D dev_read_u32(dev,
> > +                          "anatop-enable-bit",
> > +                          &val);
> > +       if (!ret)
> > +               anatop_reg->enable_mask =3D BIT(val);
>=20
> Please reject values of 32 or greater before calling BIT(val). The
> enable register is 32 bits wide, so the valid bit offsets are 0=E2=80=933=
1.

--=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
https://www.tq-group.com/
