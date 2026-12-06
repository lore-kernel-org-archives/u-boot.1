Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E87606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 15:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eP+fvrcF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUOV5UKy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C8AA540621;
	Sun,  6 Dec 2026 15:55:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QIzqp5UC9Xps; Sun,  6 Dec 2026 15:55:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D597406BD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796572527;
	b=AV/4KmDNgcjFM/CdnAQBW31IVCv1i84qtSwxxWyyXIPwlaRc/BEV0xVfjJNNhS0lDfv6
	 0JylW+STzKn4W0iUsnm/JLv0SSEWtt5ZZG9ysaTXDJ7AOVl2yUp7jOFJYgm+1ErAUm3IO
	 dx1tiMhb8pXFkEes4+7J+FM/oa4+SxMPKY/iLB70OhWtATcLEGbRjsqr7z9vvhu5BOqSX
	 CCDcrwYsRUmYITd38ueAJOrLzBNc4cKe6NsuNnkSBciqImDH4YyWp4+YK0wpH0FiLAo5J
	 xil92B1OQEzdtfbaAypV/Z6iS5ayQcFGTsTHia2fxiTXdBJ8AFYHZs/FOAY9GFYwoKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796572527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=f8rnEIjYHKybXTGaUHwIUD38oQlM9u3KNVLKSWRLSI4=;
	b=Ss1Cvo5wCQ3eEpZoOYcQY0cDRx7Ws5rGHmH26ryePE8ir7/t97By97RF02Bpft82IpO5
	 6NonprZMGSdyyiKJY93MKY9kzJPegq6ps3Ocr3RB8PDwGDsu6IVAEouwjMqqrQPylIQvl
	 cgUiQaHjrx4JCXR7ATcq8MjMAYFttr/9xL3H4WnvAH57dnsTkH9+1zZf/XpoiuFgtjoI0
	 BSRxLkZNuCGdVgD08KCbZQI+N+69ix/p7ouayfUNU4+peKJx6YUIFawXE0DP7T6tl95fb
	 SrvW0o6Yr9XNDv/vDZR5eVynozHC/6J6ORUhkHS9HYaD5ZDQKC92aBkuaGLPDxa734w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUOV5UKy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796572527;
	bh=f8rnEIjYHKybXTGaUHwIUD38oQlM9u3KNVLKSWRLSI4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eP+fvrcFk70p76O3v/AzSYG35/gRDGXatXSO30UJka1HbIcw5FwrSrP1HAqs8v+Ch
	 CWxPj9n87ewogNGhKRVc7V7VNiiXkbksmHtek9Oa8u/N+0jFnVrvYrjWiESPc5gElr
	 LB/F0wgsdh00Bi1oIaxaAbdtVdcjcIfK8AwCV/XjvY0bd8BADWxwLDax5BMg+Ddi3i
	 ihNPPKcB+lcJa+mXB6meVpmO4uXy1SmiQY56yLj0nfMJHe6NLcNuebYXLICPcykfp+
	 vH1gQ2jsdpzlIp8ztTpY+Rw0FQiuDKGa/ToDEIT/BwwzfRrex5EhfqJYXIt4U6D+vf
	 rlzF7kYhChT8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D597406BD;
	Sun,  6 Dec 2026 15:55:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ED2862C7
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 15:55:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DEA30406BD
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 15:55:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pLEDhlYstZ9a for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 15:55:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EADD940621
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12d; helo=mail-lf1-x12d.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=eUOV5UKy
Received: from mail-lf1-x12d.google.com (mail-lf1-x12d.google.com
 [IPv6:2a00:1450:4864:20::12d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EADD940621
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 15:55:23 +0000 (UTC)
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-5c126f80426so2335105e87.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 07:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796572521; x=1797177321;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=f8rnEIjYHKybXTGaUHwIUD38oQlM9u3KNVLKSWRLSI4=;
 b=eUOV5UKy8tB4OfMneP+d5y/pbiSkOdR/5H9PoncsxIrSpk3xTIn+IU8njEvk60lKyz
 hUf2Q18XfukUnppixGqzYouT6VtdUIx+kecpHfJAGBq9l8CPaSdJ7PHzMq3EgQW41hpu
 Dmgts3KddjMIZ6+DgWWdC2cUjXOpXGO7IIHkB4mqyHXJD8pqUfnxbudRGwnmiILKslfs
 B0yZcQnWTxD7ocGcoUNNGG73NfqHzpoZKMGHXTu6TfKytQxIeQmmY/a8O5Zx20UtTWUj
 UdSHiZpfvLfd3BD+0H9MSboSjUj1vMx1K4T7kME4MyRgkHH5PehBsQkW4I7pl2voN7M7
 d9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796572521; x=1797177321;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=f8rnEIjYHKybXTGaUHwIUD38oQlM9u3KNVLKSWRLSI4=;
 b=Yb0G3uke9NT4hn/JOIWfrZM6cckwiYGOD+7t2IiExYaGU1Pl84lQ3gArcN6JWuUSp0
 y6TRbxMc6qC42ZX63RFXBkiE4J38DV6xnQGnDB4UriuwoaKAVvPkmkZREYraRKva3bqX
 XMq5Yft3ewxxtwshV3hlL4wjMuxXsuNxo+hhwlY9Fer8FE5MWXHOCul8PL9kGAeudbvp
 AThCisb/TMBrvAsTgbSmUcjsF0QDItmGwHNv7WjiEh9Dk/Lbab0prV8ffWGG7wnNYuEt
 rvLNq1RQVZHSFTltIfG0NT1QTuRMvZ1vTLyOg+AODmZFVugPBFW++1+7zfbqJOEF9Enm
 rlqQ==
X-Gm-Message-State: AB4q+uGk1deMWgpfsThTQFmn75onznweTOJKfmFxgByNrqE9Z4fxrGaQ
 rPec0tlQUIfGcsq4LZb+UHiXsB6/yC/jmR7rqiiMI1ozhHPRdJbo/6iSLFCNI5j1lLBFxNaKgcu
 FhHY/S7+i9U/qzXx24JcIFKnr+rkqMBQ=
X-Gm-Gg: AZFdTZfpDxq72xFus8wGtxdgeZY4sExfeX4ntXtny03B9DZcNgCpYSqMYFBtM+Vm3ck
 7NFagPDS4054Xm65d5CkFF9uoapgPXFL7Rfk3M0f9lqA4Xi4BmK9nWhWVBYy7m/EpqQxIznZDGs
 rCVx+NTdvhTtjkeScqtQ7wiKccxVmJbc8n+Dyuao69JczZeCGoLsBvYcx9OWs9L0DEVNo3oiqQc
 hFtopSFzST5zSKFYUXb5ym0Y2lxmroYBazHguB9jR1b1XObLLT2Fc8cEeLlYJREZqB9dpZUXgTn
 Ufbf8Nl3EXV3KkeutKOWmmSAHy65L7OCltMeWVJVV6ZqS1IPhoGliQvyFOVbfBK+wPg6KITflQ/
 UDWaJp2gjcdaJF2Yky2HleF0kmC/Ik2aN5mxxvLuqt6tARK7XrbYaOtEXmytOamEzVAiJeSwrP2
 8ysp0PcXZTS9v3I/gbqayaav4c
X-Received: by 2002:a05:6512:3090:b0:5c3:17b2:e3a2 with SMTP id
 2adb3069b0e04-5c386165388mr2030794e87.29.1796572521134; Sun, 06 Dec 2026
 07:55:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
 <20261202102716.572884-14-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261202102716.572884-14-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sun, 6 Dec 2026 12:55:10 -0300
X-Gm-Features: Aa3M54p2mskAgjzgADzHVAJqiOO_jilSXvPsRHa8W1uswfgewprfx49sqUF_MDo
Message-ID: <CAOMZO5DFr1DBuJE86Qf8qufkY_ovijT+Wa7QOMueNWMrbp3Y_Q@mail.gmail.com>
Subject: Re: [PATCH v3 13/26] video: Update mxsfb video drivers for
 iMX8MM/iMX8MN display
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Heiko Schocher <hs@nabladev.com>, 
 linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>, 
 simon.holesch@bshg.com, Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Valeriy.Yatsenko@bshg.com, Leonhard Hesse <leonhard.hesse@bshg.com>, 
 michael@amarulasolutions.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ye Li <ye.li@nxp.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 7:28=E2=80=AFAM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> -       plat->size =3D timings.hactive.typ * timings.vactive.typ * bytes_=
pp;
> +       /* Max size supported by LCDIF, because in bind, we can't probe p=
anel */
> +       plat->size =3D 1920 * 1080 * 4 * 2;

This change significantly increases the framebuffer memory reservation
for all existing mxsfb users,
including memory-constrained i.MX28 and i.MX6 boards.

Could we retain the existing framebuffer size calculation for boards
using the legacy display binding
and only use the maximum reservation when the video link framework is neede=
d?
