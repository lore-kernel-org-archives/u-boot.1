Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02AB606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y+M8zPDc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvHIQZlm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4AD7E80B39;
	Mon, 28 Dec 2026 18:33:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HeyshBBfq3qO; Mon, 28 Dec 2026 18:33:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9AA1A80808
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798482795;
	b=Yn94LUsCvCGlZBaBAlb9S/2T8ED5iGkOdYpRxzo7TGBgktDQkxHEXilbfl2iUHxWhv6T
	 Mf4SfyMoe5HNdtvOKMBaxkqV2JrhFOVafxlEE8exfh7+JYipCX2d0mnNEKodXaTMWRy4g
	 VPlqAt1isiYd6vhH+hRqZVHbcfP71rsSxxwxn92Jr0/eRSCBzwmX6nHXddiH7ZHp2geyR
	 zlUPm1TbqS0TUL66VJvoWzKkc6JPAmED2SG2gR0AOQpIqhKnt7HLKGS+DK6Lt0361mzTO
	 tsLSa2f4/eqTo34/KR3AY5qWjjtu4HfbkjxFDOHPzoS9lePeUis3cLX4V+Kym3OxWwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798482795;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WP6jEFo/h4MbN5jht/Fe8msjuPTs55czHZnXko1jSAA=;
	b=NT+Y5azv2c9BWXK+HOmvYbo07l/KAunr14iL1HhoiW/hKwDCBQnD8ovNd9Q5TcLzAJmX
	 31IXmLyAFXYBE+9/Gcxes19KTWxnvoVTbE+5ORreupKs2kt0KeiYCLPRVPfiPj6Nedhn/
	 oeEfXxEDzwt8dOqwadYm38SZ0hvK7esc2KgTxMLmmmENGZ3FRl0f7RQQAOtkt1vGNVdXN
	 xm/4XuXTmvs+CWM/8UL1H1v0QMxUKR36UIWe2fadi2Jb6JeSkDB1e5pYvCNxJSeF5T0LY
	 BGCPA9L/ScOeZd3Otb0o1Up4ro2cw7OntjQhT6K43DDIDEdSxwa6ABmBOqIGZgJeBpg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvHIQZlm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798482795;
	bh=WP6jEFo/h4MbN5jht/Fe8msjuPTs55czHZnXko1jSAA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y+M8zPDckIbbf6Eu4HfySo3BWWjZ472zhAMHVLSJPf4L1UZI2IwKDslM8HNw7C/jG
	 Ov1LsQOG7VO0ucV7A55Rs7vQqEmQLZh46LdE9pjjIvh1xL5Qzk2YeAWmr9E8BYKej4
	 YDMS9oDGZSvLRys4blYiGAg9o63pU6ABKAAmyCJv3w++mqp1Tx5FEa3urWAXCTCbIn
	 3D4TDfPaN9Za0cFuwFhWq5mL5tap3HW+bIoHO7uEKOL3pwfqGLhxozrc7Cg/QiggYn
	 kPqJNl/l9vOOgS30Ovf1AJBuLtq1rZHAgeIsycf0D5GCl8UEYYmdfHWXqXO2eU7Q5i
	 lBtZSELhUwd9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9AA1A80808;
	Mon, 28 Dec 2026 18:33:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A999896F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:33:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9B70280808
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:33:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jYrqOBg5vgdt for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:33:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7DBAA807DD
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=mvHIQZlm
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7DBAA807DD
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:33:11 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c5aefeaf05so4204103e87.3
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798482789; x=1799087589;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WP6jEFo/h4MbN5jht/Fe8msjuPTs55czHZnXko1jSAA=;
 b=mvHIQZlml6k2Z93xCZs9+kkrhKy4FXtl4MGMoTGdLFg4ahoVqpTAoH8eSpWrh6YRH2
 h3tPkcoQ0vs6too42Yg50lK/NcpOrhxBW8bC29On2n4K/5EMDo3l5B8GJ0P+Xkic+yRp
 PZpolcLv2A8+MsuCH5kjPMUNTm0U5iGena/1PPjRkKgJoGPW81i8l/cpXvxV/4Lj7Jaz
 8pYHSqQCB/xxYaL1fKZbpldrSYLkI7rSEr1PnMapY18Ez5fgMbWoEDyjc3/0unSnA1iu
 kF3ySTjAMVsnv/uF1IzAjcPA57HaS7m9RNfi2zE6QQJJHET7YBGl/Sw61qqbkKYVi7V0
 ia7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798482789; x=1799087589;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WP6jEFo/h4MbN5jht/Fe8msjuPTs55czHZnXko1jSAA=;
 b=VzFO4/ETD3WEITDQgknXMDOgzkmlFl5SDQu6TwKwFSOOztxk6XTckFNWilZEwwLfll
 th3VvW0q7cmZSrNib8+F6GPteBkkYLbi9z1KABaZgXLJsDyvhzvnw9esUkFBCqjvSsyW
 Y9XUDTUEpTmxuzoLlP5KUo2FjMCYC7JLEP/PBkjtmp34tBzcKMa6GNwOPVaKbWoVSaI2
 lYxPnL1Lrts0slWbE7nplQH5Lii/e8lHQiuXBiMU+AuJ1tBWok7DnS+XbdmxWv88rae6
 yxCaVywNXzj3u3plwaCtCqB6qZ/hmTW9+MKdAcm1mL/yNVh0/A2rSPR/SLpLaa5KzPo8
 GyDg==
X-Gm-Message-State: AB4q+uG4NJhasANwYX67D9Gi/puAByaQ6f5iGfcsjn9DDrQki3/i2dFE
 CeWlr6AFlHSeOqxsj3wDpXJuBsrIrwOhO7XPOxIjvoUYQOdseUKZEULR8F+oFNWO+ehDK7u0eQQ
 XFRQSxIqGJ5Dh//kZa9/820fNcS6aokQ=
X-Gm-Gg: AZFdTZceMUd2MMBXeQ0SJRy4sSxJuC0MLBaFuSp2DjffEByGXNSaH7dOkIZ4RHHBObJ
 Ylo9XWMjBaC/5AzaRqOYCrInMuFlRXYc24ppH3QJ+bLDaoF+Ar2SaZxXki7+nVOrHOM86l+1+WF
 j8VXJIuZ3XCuaIWBlbJ4FOnwBiNkpMb7DJShhP0FF5iElAx3PxijW6QfGzRyIm9C8KQKW+KZtCC
 VaRFkVsCK49eQCUZBZzx6pTN9n9fa1FBBmUnDcwW/nY6gwlHolwkdlpCQMQhTvL0lmw4FRfFw0U
 yCU2Os1/PLink4MWqWMfm5QwAxqPS5tR+VsLdYYSo0wRkenqBbC1frLGW6WkJO6pAxL2cZ1SsOM
 1at8ZvXwhxPUVfr5UYEAYinRUjjLLAfROmB1uovFuRtX5bDmR0b2uigV9Wilf0+qqo9maefdRxz
 R4wQzIV2yXWoTM2XQABH6ezNryagrthWf79AS3TXCGVBjTjQ==
X-Received: by 2002:ac2:4f07:0:b0:5bf:f1fe:6c0e with SMTP id
 2adb3069b0e04-5c5a3cfedcbmr4962458e87.30.1798482789078; Mon, 28 Dec 2026
 10:33:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-7-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165350.1402014-7-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 28 Dec 2026 15:32:57 -0300
X-Gm-Features: Aa3M54qkKm3WQmz1z5MlxTilrvO0mo_ByOVNEHG2MTauujICYVrODSW-5xg6OhE
Message-ID: <CAOMZO5D0COMpGdR3umqpZvCGUWyYxKJQsKuigZXi4c39dPh__Q@mail.gmail.com>
Subject: Re: [PATCH v4 6/6] clk: imx: pll14xx: add 63.861 MHz entry for
 PLL1443x
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 1:54=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> Add the rate needed by the pixel clock of the Sharp LS068B3SX02
> panel, used on the BSH SMM S2/PRO boards.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Reviewed-by: Fabio Estevam <festevam@gmail.com>
