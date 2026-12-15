Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F057F606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 12:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TV/W8Bp7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Cm0i26Cp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C82960B19;
	Tue, 15 Dec 2026 12:42:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IkQwrWR088bn; Tue, 15 Dec 2026 12:42:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F1C860AB8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797338554;
	b=W1iFUY6WrU+MsPWuXiSi1rgxzOm7aZglkcvzdeky4nTTI7pNOrq/qIxvBJ0sRAyKXnF0
	 cxbNl124CRaysU7fwx2BPerFbZAy6Q4TZEUBzaozO89iu/28Ar1bJt4qk7PXpYwnvaQ+S
	 tzZ/EzgUuuQgM/NXX7B8N/Uu6ZjfFbUc8H8T/Jn7+AIOuWsd+p+OhuRGf1H+nu5INvgdl
	 S33de7StPiP2bDfm5DN/GqSF7eb2yWbJ1oK7Kx3DG1eS/UkSMB8ValW5FMToTWs8iv7ZV
	 Y3Mfknh5APM22fk7rg3YMSzKjntr1Diojn9inA6eRoscyM1RNximGVkl1tLBD+hoqSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797338554;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WBzYvAbLRmgBzKuZ21fclHYQdMukNZN7Z0SYpo4Y+rg=;
	b=bKgFbRvh94Qy26gdok4PJrkHO5Egg/W0t8PYu8SmlDp684AtJWSE/IiSld0ifiKKiupy
	 1OSpMQHG+TXZ3BQmATBASdVZMCp1I4VmE56qkPJjyvj61g12ICvKhH08J0PlXHn3Y8TLZ
	 WmH40Z3JEpj3qagjpEQ/hHPbqTnIwN8xrv6tg4oTD9pqmcAiI5PXbkIGyB8b7yPAaZiJN
	 OZN8G/om/slIfhEfnqYp6/mAdY6mPNGB7Xk1kwRqjZ9T/oRTX8jc5aVcywnNWoqY8APjl
	 jTlQapPeJNnIYPA7k5kM84350EXnINl/bx631B4BBAYs9VmOB97nN3gf9xpDD3xt0Ww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Cm0i26Cp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797338554;
	bh=WBzYvAbLRmgBzKuZ21fclHYQdMukNZN7Z0SYpo4Y+rg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TV/W8Bp7y26ZgNQLVW3RniNDwzGK/2qJ0MSetyzM1fZReGftHvHNEfCboQcB+DgLG
	 XRKr3GKTqjmRll6wpa1nTCT5ipEckyaHsVxoCCb8IaPR3avYi7boHCpnbi3fP1mJa/
	 ZfBF/jQ9Wt2lNapjv5wb9l5OYomcDFWb8ZIupYar3bikYHf2iLb8lAaxoXk9prnKpE
	 elvKtPI/dzjRIa4lUZ2RLXPTzEwwh9lSqPNcduOO32iMpKAsH/yf8ZXu03o5NpA+0U
	 g9q4iGH2MERjToOvij1FB1xWi8HwYoYeEUeWX9tDwxMlFDyqFnOZI7lmhVDrRUQQ4g
	 +E8U4EEh9jKjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F1C860AB8;
	Tue, 15 Dec 2026 12:42:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D5101364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:42:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BB6EA60AB8
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:42:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tBfo0QlN8j0j for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 12:42:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A8733605B0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::633"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::633; helo=mail-ej1-x633.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Cm0i26Cp
Received: from mail-ej1-x633.google.com (mail-ej1-x633.google.com
 [IPv6:2a00:1450:4864:20::633])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A8733605B0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 12:42:31 +0000 (UTC)
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c55410acdb0so104201166b.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 04:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797338549; x=1797943349;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WBzYvAbLRmgBzKuZ21fclHYQdMukNZN7Z0SYpo4Y+rg=;
 b=Cm0i26Cpiqjep5UaaurA0O+iQciw7TXs77+eItswS70gRMSBQ9YKM8zPXDLt96Z0z0
 /kQpePEf/EnI5HBkUK1gcXP0rV2rXHRSdlIWRzHPKu/FkcbxxunD926azrRW0ybfIEqQ
 0C0z0pJt26qz5RcI1avQVfYJFzmAkEPBWip9r1JaRjn5aVDCfueDZHiLZGaa93cRWCHR
 wspJoHholnV+GmyQlvPasxnBZA+Z2TqgJKlHKnD1bS8saL4AH4DMotikyecdk9XN8kDi
 BNBRViEwAi/PI8cc+11WGz0dzMabMP0VplyeGcwJAyvnpxGYGu16l+E+LCNfVh7nRxOx
 S3gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797338549; x=1797943349;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WBzYvAbLRmgBzKuZ21fclHYQdMukNZN7Z0SYpo4Y+rg=;
 b=xehUxCv7PbsNQQxLB3PkeiahudsOUc8xhmZwpXeXriqMrrPh2d5sfHeim52LsMOArd
 RfMI3lFRjJoM+kcoIuuMg2GD6LyMOfKIcqkqXAm1VGlA00NNmh0n4adBwjXMCTO/Anej
 q7yHj6RcDGkSOoHra+pezkomzFWPZKNRtHXTJkluPyFdeAM2ue3wjL5Jp7yMkx6kTwfv
 5QS/Q6OXr8bFO4EKSdAzyJcCfGHCW3tNuKdPuF0NxeFfvyzIPsvbK8cfkCZxLqJdk8/8
 OmvrKJDHKq8SKzvSOk2PA5WUdR8wz2BIJA8SKeoIsuUTjHOMVF6U548WDADIcTdFVteJ
 mNkA==
X-Gm-Message-State: APuU4Z8izNgpPd5JEaAJ3VLo59v+hAtimCFCPljRFyR4WasSCVHt7dWC
 yxJz2bibxKf72sytw3PwfUszWWaumIY7k2Ct6wxr77CipFBCkpH9RH9xu6hpLTBsitsAMIH6YDK
 AEUvOkdgqWUZ/Y7fv+cLe1OfaJQuTO94opLibPzkzKw==
X-Gm-Gg: AZFdTZd2CMxfO6ZogotTveM+gYFcZKApJ0npo8sL+i4jxxhPiUzbXYHig0foCSJsu12
 TAXhODS4hTNeDdcKCq/tOyRXvY58xm6JtF6i9W/TXwKIzUux/pgVUiWuocVxEIzMmaMKmMjhE7Q
 0xm5j7ryWuwsEouV7llnmEiHNIBuuWhlcju13iTEwANl/nzL+bM0vZyDr67RUwkUGTdKk3aLEN9
 kwM0yNvdtO9UlLApOgv+cgJnxISx8xYncYEdx4oXhtU6j5Bo/nxAZxPBrC+So7+cNmpZpF99PrN
 K1WmURds3xWe2NTtXSuvf/Rw/jRRcdq1JjNbzRvhtOj+taAkIrGTipuqvZSHTluQNDAlexGvnZN
 85Nehobo4G9hmWm3G+M6d5718xVi81TripTf/pb0mL4Q8fmcXaeMjgK0V37lVzJ/1dyxAHVT/f4
 ygYfE98SzTmQNltmibDGCBt8WpcH5XINnoiTVq+0n/sdNfogyVBAN2RY3FjfTBaqJSKIae65RHu
 BeJyQ==
X-Received: by 2002:a17:907:3f19:b0:c51:e6ed:9e0c with SMTP id
 a640c23a62f3a-c55f3a7b916mr677272666b.12.1797338549096; Tue, 15 Dec 2026
 04:42:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-dockerfile-add-inkscape-v2-1-2fca034f9237@baylibre.com>
 <5e250989-a214-4d13-9dd3-4dc13262a1fd@cherry.de>
In-Reply-To: <5e250989-a214-4d13-9dd3-4dc13262a1fd@cherry.de>
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 15 Dec 2026 13:42:51 +0100
X-Gm-Features: Aa3M54p3ozX8izY0o1pp83-Zf2unW4lED1fsQVV8jSnTxW0Zhzi4WXspgn8WdYs
Message-ID: <CAEHHSvagRNSu3_LsUUe-jYGT1SgVDktLQRNnwuURcduDmd5-tw@mail.gmail.com>
Subject: Re: [PATCH v2] CI: Dockerfile: Add librsvg2-bin
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, Yao Zi <me@ziyao.cc>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Le mar. 15 d=C3=A9c. 2026 =C3=A0 11:26, Quentin Schulz
<quentin.schulz@cherry.de> a =C3=A9crit :
>
> Hi Julien,
>
> On 12/15/26 10:58 AM, Julien Stephan wrote:
> > Upcoming documentation build fixes convert SVG images with
> > rsvg-convert, through the sphinxcontrib.rsvgconverter extension, for
> > the output formats not supporting SVG [1].
> >
> > Install librsvg2-bin, which provides rsvg-convert.
> >
> > Link: https://lore.kernel.org/all/16a47ab9-7334-42a1-b81e-9e8ad77908c9@=
cherry.de/ [1]
>
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
>
> > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> > ---
> > Upcoming documentation build fixes convert SVG images with
> > rsvg-convert, through the sphinxcontrib.rsvgconverter extension, for
> > the output formats not supporting SVG [1] (Suggested by Quentin).
> >
> > Install librsvg2-bin, which provides rsvg-convert.
> >
> > This should be merged, and the CI image rebuilt, before the
> > documentation fixes.
> >
>
> It's only necessary if we actually build the PDF docs in CI, which I'm
> not sure we're doing at the moment (nor in your other patch series?).
>


Hi Quentin,
It is needed, make infodocs fails [1] with:

WARNING: RSVG converter command 'rsvg-convert' cannot be run. Check
the rsvg_converter_bin setting

[1]: https://git.u-boot-project.org/u-boot/custodians/u-boot-mediatek/-/job=
s/176747

Cheers
Julien

> Cheers,
> Quentin
