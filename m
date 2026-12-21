Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81E5606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 05:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p0iqJidD;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qUQM1Eyf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF3A540396;
	Tue, 22 Dec 2026 05:58:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eJH3hynFYZBZ; Tue, 22 Dec 2026 05:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD12B403AE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797919113;
	b=n4OOoqzxRTlQ2eoCYarsvYjGRQwDrgKa0K8RohLxFkPmgIltRpQxAUjw263DhCU4y3q/
	 0uabvUcuGrGx0npKyWGADq1ICElkmJkFc+yvxxsc4k1f0z/Ev4uQfnlKZaKtR7ovaMRbU
	 vBKM+ZGGRrRMa5Cdhiwf6E9lo2qOIIT5PoVb7PO6R8gLPyripPmY3CX/vJqq298iWEF30
	 I7u+nL5qThsj4vUR7R+tqSTQoxLBEhj/bZuXuo8d8IWytSIxYXzTH43WyolSIt03LWlCN
	 wTRiv9/2s7Togacgm1lrWzbXrUXvf8xw10KJkYOnbxXzxNq3FZlNuM17uynEbak41jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797919113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VHIsEPsX6o6qodyVTDua6MsprzH1TCBsWb1O9wUlpwA=;
	b=qewHQXxwNq2Wza/R57AED45GUc7YJhxIBmuSy4fQnGYQ9LlCdpTN/PhHKFtiuIutpmMp
	 UMJQelPwmNs0qbRAITxf1zXJwbbAC+/xMZB++5IKOLVUQZ/9LIZwEgXze0CQJGXYz9UWq
	 3X+E/j6ZI7NfKmvlC05coDe9snuVA/9sjmT+KJfS56CpboC+U2fb/W+xXVautCnBZG4e2
	 YJ5a4gZ6TWa1s5cF04K0Ofuj+cQJOxYALQ94bgbSIIljMWynZFWftV34sHXfKUT/x4Paw
	 n1wqL9ZtX3s8z1HOeZiGmsJ0UKULoWVHsXxhQ1J4e+b3rmbuZOlaboWEbj6AcRXlA6A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qUQM1Eyf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797919113;
	bh=VHIsEPsX6o6qodyVTDua6MsprzH1TCBsWb1O9wUlpwA=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p0iqJidDtBo/OjbvjPj27l+JsotSuhhweTEseX6f5pM6QdKWN3N6PNIO+P2D3NB+9
	 0KmUDUd0kaIhOUEcKhZ8+cgt9wOKPYql+BhZ/SDRV8eD7VgDroH/BARrn3hfGTVHOr
	 VVLdfhkC2Za6nMb710Yte7X31bSsC0m/o6Ghmkyy4CzzLBLf+lV/2zThEVEQIQCMyQ
	 8QVOueVjFIhmKm/YrObMJgJz4ysDQkcTznY+e1AE4Ed9if2bdNYT2t907rGxFRMrYi
	 sz/hPkyXtrgkhlcY26YvNXerXSU1gWd1HGmsAnS4FlBgkm40M8pNnGJT+Q4RvyryOV
	 1SXXHT5je+GNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD12B403AE;
	Tue, 22 Dec 2026 05:58:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B96253DB
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:40:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9F7C140519
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:40:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7RCDiqiniH0C for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 21:40:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 88E8A4050C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.9.206.169
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.9.206.169;
 helo=mail-05.mail-europe.com; envelope-from=petr.hodina@protonmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=protonmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=protonmail.com header.i=@protonmail.com
 header.a=rsa-sha256 header.s=protonmail3 header.b=qUQM1Eyf
Received: from mail-05.mail-europe.com (mail-05.mail-europe.com [85.9.206.169])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 88E8A4050C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797889207; x=1798148407;
 bh=VHIsEPsX6o6qodyVTDua6MsprzH1TCBsWb1O9wUlpwA=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=qUQM1EyfiX0VmX29ZOhb7uMLoa3Ai2CVrYP3JgGtkVV3r4uOGD7y4uMz8hSzE9SHf
 LH8Jqhv/1/+2UW8Tibte5D9Pl7IJoXQ9vDQGJu/9I24Cx7soSu7mhzY4tY/EiF61Dl
 EvTgqN4pK8uCiQCryXI+p8fTUZtauZ+Xt7jW31l6gLnUHwDrTUjRjL4V9d+0oGLD6A
 SntKKM2maCLqxLZlUbZDyRXbUK0ST4LCtNHSraxhzYO9zP+EVCTfjki6sJnDOc0LGq
 XdvuMSo3RFsJqJNiL5E4YssfJLzkb7qOzYxeVW3RamX3XJ4zIvRbp6HpxLfPCUBHJd
 wXJAdGXzUF5Mg==
Date: Mon, 21 Dec 2026 21:40:01 +0000
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
From: phodina <petr.hodina@protonmail.com>
Cc: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>,
 u-boot@lists.u-boot-project.org, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Tom Rini <trini@konsulko.com>,
 Igor Belwon <igor.belwon@mentallysanemainliners.org>,
 Aelin Reidel <aelin@mainlining.org>, Luca Weiss <luca.weiss@fairphone.com>,
 Simon Glass <sjg@chromium.org>, Quentin Schulz <quentin.schulz@cherry.de>,
 David Heidelberg <david@ixit.cz>, Petr Pavlata <petr@acrux.cz>,
 David Lechner <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>,
 Johan Jonker <jbx6244@gmail.com>, Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Aristo Chen <aristo.chen@canonical.com>, Daniel Golle <daniel@makrotopia.org>,
 Casey Connolly <casey.connolly@linaro.org>
Subject: Re: [PATCH v2 0/4] video: make the alpha byte of 32-bit pixels
 configurable
Message-ID: <wVTLAgfz11ac4aNulsZJCTUANb0B5Nucw03Dtbtpd_6wBxV3wOihnez-g60lmGmooBbFkK3acVBXBiQqxHc_Kx3a-ivfxFiiar3i-a5xrIw=@protonmail.com>
In-Reply-To: <28579315-C9F0-4BCE-ACFF-6E95505FC91F@gmx.de>
References: <20261219-b4-simplefb-a8r8g8b8-v2-0-6d209b8ae432@protonmail.com>
 <28579315-C9F0-4BCE-ACFF-6E95505FC91F@gmx.de>
Feedback-ID: 23468634:user:proton
X-Pm-Message-ID: 33241b4716e6cfcdf408dcb475869cffae21bc1f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Tue, 22 Dec 2026 05:58:32 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 20th, 2026 at 8:52 PM, Heinrich Schuchardt <xypron.glpk=
@gmx.de> wrote:

> Am 19. Dezember 2026 13:49:04 MEZ schrieb Petr Hodina via B4 Relay <devnu=
ll+petr.hodina.protonmail.com@kernel.org>:
> >A simple-framebuffer node with format "a8r8g8b8" such as the one on the
> >Xiaomi Redmi Note 8 Pro (begonia) stays black as U-Boot leaves the alpha
> >byte zero and the display hardware blends the layer as fully transparent=
.
> >
> >Add CONFIG_VIDEO_ALPHA to set that byte. It defaults to 0 so affected
> >boards need to set it to 0xff.
>=20
> Why do we need a default of 0x00 and a configuration switch?
>=20
> Are there boards that would fail with 0xFF for alpha?
>=20
> Best regards
>=20
> Heinrich

This addresses the issue Simon Glass brought up during the review as it
modifies the existing format.


> This is also a behaviour change for any existing user that specifies
> a8r8g8b8 in a simplefb node - the alpha byte now gets 0xff rather than
> 0. Worth calling out, since on hardware where the simplefb window is
> composited with real alpha, previous versions would have rendered
> fully transparent.

Therefore the config option CONFIG_VIDEO_ALPHA keeps the original value
and devices such as the Xiaomi Poco F3 NFC (codename begonia) and others
set the 0xff value.

>=20
> >
> >Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
> >---
> >Changes in v2:
> >- Drop VIDEO_A8R8G8B8 and the simplefb.c change
> >- Add CONFIG_VIDEO_ALPHA, default 0, for console colours and bitmaps
> >- Fix TrueType text with a non-zero alpha byte
> >- Replace the comma-operator ternary in video_bmp.c
> >- Add tests for bitmaps and TrueType text on a 32bpp display
> >- Link to v1: https://patch.msgid.link/20261017-b4-simplefb-a8r8g8b8-v1-=
1-ce7e80682a5c@protonmail.com
> >
> >To: u-boot@lists.u-boot-project.org
> >Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>
> >Cc: Tom Rini <trini@konsulko.com>
> >Cc: Petr Hodina <petr.hodina@protonmail.com>
> >Cc: David Lechner <dlechner@baylibre.com>
> >Cc: Julien Stephan <jstephan@baylibre.com>
> >Cc: Johan Jonker <jbx6244@gmail.com>
> >Cc: Shahriyar Jalayeri <shahriyar@byteray.co.uk>
> >Cc: Aristo Chen <aristo.chen@canonical.com>
> >Cc: Daniel Golle <daniel@makrotopia.org>
> >Cc: Casey Connolly <casey.connolly@linaro.org>
> >
> >---
> >Petr Hodina (4):
> >      video: truetype: ignore the alpha byte of 32-bit colours
> >      video: make the alpha byte of 32-bit pixels configurable
> >      test: dm: video: check the alpha byte of bitmaps
> >      test: dm: video: check TrueType text on a 32bpp display
> >
> > configs/sandbox_defconfig        |   1 +
> > drivers/video/Kconfig            |  12 +++
> > drivers/video/console_truetype.c |  32 +++++--
> > drivers/video/video-uclass.c     |   4 +-
> > drivers/video/video_bmp.c        |  11 ++-
> > test/dm/video.c                  | 188 ++++++++++++++++++++++++++++++++=
+++++--
> > 6 files changed, 233 insertions(+), 15 deletions(-)
> >---
> >base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
> >change-id: 20261016-b4-simplefb-a8r8g8b8-2dc70be64fcb
> >
> >Best regards,
> >--
> >Petr Hodina <petr.hodina@protonmail.com>
> >
> >
>=20
> 
