Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B55606A327
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OSR+OeUu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OFJExQ0Y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F62960A9F;
	Fri, 11 Dec 2026 13:15:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XAnGYl_h2BDo; Fri, 11 Dec 2026 13:15:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6EE7260AB2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796994915;
	b=tGQu3jZzmC726IEY4hsTt/DSqSE+RdyHHxMPhysofPYNQO/TuFfsMD7o/yGKIa13tYIW
	 GEtf2aefewpcSblI/ifAfmdAhto7IOa0/+4+ytzvvu3jqlfKbWpsMr6XB0STexhJPyUTR
	 9VNw8o37WV3qjgfP0ihXismNgQRNNYvhIn6z5V9FSHZY6uJVYnhwNd9exP+39RzTvZG3Z
	 Eodss0mNny/ThJ2AITZ/yAA9TRfka9Umr9Ici72pGa8raPVJJdSUIPbRZ08qTV5XruCkN
	 CCkR0MtoS98iQO/1oT8yIRa5+QxGP+fb/J/3kftZKho9aRzTWp9ei/BkQrzVx8G37Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994915;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zTwecsUn3p+0I13tGpAeRFH/8rmHqAWPqCoM4Nhv3aY=;
	b=szVuZyXT7AsnQ35jWYmVrpe32mouEdDUKm0h60vAHyxpmU2hsem6zzuwEHXp+s2dqWF2
	 aYhLzRwuK/z4MDiHyQD9K4XvZcUayIE7dL42SmyhsEb5nnxZ741ZpjLcoj8pj0a+4KKsU
	 Cte07oJrqHhoXyo8nq6h9KVW3Y8KlYg1sL3/1z9wQuTK9BDhGnhBIj4Q1NS/vFT2kCcgE
	 C04DZNtPe/jNXATvocxTO9WwbYa6atN1c+GpDC8KryHJFel43q0Gk26q/b7PQhD8Q+6yu
	 4z3T4G2saBJtizXzwjU/ALVpqy7qSX1oegnmZmH7Rsb9vSbZGVv2xYyIuD7DRRdwIvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OFJExQ0Y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796994915;
	bh=zTwecsUn3p+0I13tGpAeRFH/8rmHqAWPqCoM4Nhv3aY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OSR+OeUuB5lTykn8lTkRGZSdX9tws6CSI0EOUtn/7qUU8KgGcecEITAVB3pQE5paN
	 zb5NNvcTdz+Tz3ZS18Y4jrBMqeG8L3rVUDORtclPCRL6PX6lZ6pZlDAQ5D+w5YUjGy
	 wem/vggTYHaEhLgChRO11qL8lKfcW4aStv1Bmrxql1EBZ8p+mH6RDshmZmwMLo88eL
	 /WEp+5GlKi+78gxOXHVfvx1tFYCJm01qQQRqJ7r2R1rbYsW8G/nI0r1Y6bwX3ERc1n
	 2pn5BmEvpeqooD3eLUacPwE8gU+AW70I8ek9zatYompGX1hhdkh4Tr+VmL42s0QWNd
	 ispq7B4c5s0tQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6EE7260AB2;
	Fri, 11 Dec 2026 13:15:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3243636A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:15:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2FD5660AB2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:15:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IWgXegZU7V4t for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:15:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 50DC360A9F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=OFJExQ0Y
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 50DC360A9F
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:15:12 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso75120866b.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796994910; x=1797599710;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zTwecsUn3p+0I13tGpAeRFH/8rmHqAWPqCoM4Nhv3aY=;
 b=OFJExQ0YjnE74N/iPaupIv338o6SgX+gJUqmigfGii2nZUlHw09a//9cpCMuMIkgQA
 TZpe2LqJnbcpaoTApzFBSFpaTw7cN42bC4ee0Hc7Kn/Bl4NEb1yIw4vOIgMyI3LgDWMH
 bj+v3Tlo93z/8OzN76AAqmxeVEqtZt11LYl9Lj7qOy0YbYtbg2Zr1cxpbwkW6pZqjNxl
 4CIhdYal/FXybESWu9vWfy8P3+un0p/LRXZYncPVzSvWHNH0CKlcEFb7EWuTAzw2JtZa
 infGDtF6cNjjEbji0+/uTEZcmorA91SOXXGHfDqgWI0l5J+S9U4obr2kppIZf65JcHQ7
 7lgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796994911; x=1797599711;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zTwecsUn3p+0I13tGpAeRFH/8rmHqAWPqCoM4Nhv3aY=;
 b=aV9Ja0a+ntJfzcrCw54g10LSY/uHdQjAA+X1uOsjgq3WQ6UVH2r9iJWS4HpqeDUQil
 VkStT8xfTdjy0ujv3I31eX8t6QXdEyr1p/+70IzhMrfnyQ9Iwsp9V0EjTl/QUeRV3Pbm
 w8iygYy3qeEWjUs8ljhC8zcUE/CYPMoVLQDutM33UFf/yaNNfnUq4MRTxkBya1KTvAoI
 XDjumrynqOw/kwPgoblN30MtpzIb9kCBwZQsYYDu0b5D1pkpN1m2h/pNXw/58sS/kbYJ
 Gj/7DatAx9HxDBSFCSvWuHHcSPHJbHKzDT9L/p2mhg0KtWrTZpIMfquRZ/IRqB8furEG
 U1AA==
X-Gm-Message-State: AB4q+uFJvG1EQR29vuee1q2z9aTspiwmAO/QWYgEBNdZ7Q+OX3GZtaEp
 wqdJnJqb08Rk0CVFXgU5FB3Bfhcu0cM+9q6Eu9mFfmuFw0j9c73rogMBCEBG++9D86I4b8V+CSD
 lZ3fX6E0/otrjg0k+85l96qqtGZFmRibZVPONNJCiyg==
X-Gm-Gg: AZFdTZcr28SC7ImEFYCB9W+Qhhuks0hFNl8Vzkp+jechINDs2XcVEQ9lBcATs5peECU
 BcSxhwBa1RXrfUrqnMO9LfSqjZ86wVTHfK7MVWr8nyxg8EPVr9P9w/xGitGxSzv72IgFNMr6l59
 UvFP9sPaRgVjGC8WSoUWLdqcDi6/5+2G4KsQq2KknF3Ovd0wycPQLr5qDY10GwgyVRhSeXrN4Ia
 CATZSuP8vIYPNxKLCyi54bKT/wBaCElzIpVEJXbRClfg65eddZtCfU3fSYCXyfEM1FQo024pPyQ
 ZNuMPC+SQ6ESsu3pfx/X1jbSFUZe1Bo6mW+fbtZjEDvxZxrQSq/59KWrRZ2A8ZK5TsTAnLApaiZ
 DplUsYKq4u7OkiIzh+JMmkCtPcMqGugjhVyTZ6p7mgyzgAOpCpsm2fDry0qxC/GoIdMbGw3x+9Z
 EneZ3nlfwCz/Df3f7FUacySAQDXE62H5t1yl4klbxdFBGh97984Lq8SCO2
X-Received: by 2002:a17:907:8e88:b0:c55:cda4:af2f with SMTP id
 a640c23a62f3a-c55d1544355mr160310766b.47.1796994910550; Fri, 11 Dec 2026
 05:15:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
 <20261211-k3-pico-itx-add-ufs-support-v3-1-5623243c47e6@baylibre.com>
 <20261211104315-GKC230918@kernel.org>
In-Reply-To: <20261211104315-GKC230918@kernel.org>
From: Julien Stephan <jstephan@baylibre.com>
Date: Fri, 11 Dec 2026 14:15:29 +0100
X-Gm-Features: Aa3M54qX2Qh-i_1_ImK4EMkeKmQDtoZWfa1TJj-pwkdrIuZtFFttW1iXgb3ug2M
Message-ID: <CAEHHSvZ9Lt0OGsL_hQ3fVtQr_=SDiuv_0m6Oy5gHyzC+hjivLA@mail.gmail.com>
Subject: Re: [PATCH v3 1/6] clk: spacemit: k3: add UFS reference clock
To: Yixun Lan <dlan@kernel.org>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 E Shattow <e@freeshell.de>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>,
 Trevor Gamblin <tgamblin@baylibre.com>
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yixun,

Le ven. 11 d=C3=A9c. 2026 =C3=A0 11:43, Yixun Lan <dlan@kernel.org> a =C3=
=A9crit :
>
> Hi Julien,
>
> On 11:11 Fri 11 Dec     , Julien Stephan wrote:
> > Based on upstream Linux:
> >   8abba78dc0ee ("clk: spacemit: k3: Add UFS refclk clock")
> >
> > CLK_APMU_UFS_REFCLK is defined in the K3 clock binding but not
> > implemented, so any consumer referencing it fails to get the clock.
> >
> > Add it as a fixed /2 factor of pll1_d64_38p4, giving the 19.2 MHz UFS
> > reference clock.
> >
> > Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
> > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> > Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
> > Signed-off-by: Julien Stephan <jstephan@baylibre.com>
>
> You forget to collect my Reviewed-by tag, "b4 trailers -u" should help
> you with this thing (as you already use b4)..
>

I did use b4 trailers -u.. weird this particular tag was not collected
. Sorry for that!

Cheers
Julien

> --
> Yixun Lan (dlan)
