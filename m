Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBE4606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 19:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kyPSMlDs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkMcva9P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65912606CE;
	Wed, 30 Dec 2026 19:21:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ky0xSdETggHX; Wed, 30 Dec 2026 19:21:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0A824606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798658477;
	b=nPIisFAHlfLaLbn7GKghvb1AW8ppCX3Zee4ClVrFbMSIzHpwavr8ihJNV2Uo/zp/1JEl
	 Q0d6h/YFX2CcPvW01hoO6gBJcKplpxHCgYVBr0+uKVgADI/L/ZTEOS1LtFEXtnNMZCrwj
	 Lwv/+D1RXEU5t2CYrfMpfDAWI21hBCTDdDlANCHAjRKmi9JaXAujvws1MlKf4PLRd+Mby
	 mqyJVzhT/gVfEyR/SlvYaBb7vwGUyaF32yueXZjJ40DchDcKh3HX5rVz+OeI5OwGf1s+B
	 6efESn1kkCJmjtOEOskgVsSBJyvM2gGGaVm5VW3ATmFM2banh9oys0XMfD37e/O6gFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798658477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JM5bTeWjeu4jgsA2rPxN5EJNs+Op6QgErlZniXYiWxo=;
	b=YrXp4Nxj4iTDPBT4fHXHn9qG1MHsY6TWwVArnNgEY57T8ufxvpCUY6Hu7xvUoDNPhWFS
	 lHFbWZNzdKw7nsAXOX+oL8OW/xBh0VS8JcncSLCGpfZGWm7k6Y4Ba4Oye5Vh3oJNzbmji
	 MlTi7fc18LhlvW7Jqg3TKLCOLLSeNgUoCfJ2mNCAjAJE0WGBdZrg3znLb0hBdCbocxwtr
	 dLSTg0IPRwmO9Mqq2XKqUf3JcLnb0iBupXVEXTDBHi3B5+dQITQ/s+1LD2N630Kh5jyVx
	 5LtCdgcwczD/qR7bXoP8SrhgskwtH0x2YoIkAfZSSvMbOgwCbo5pSUt3F0Aq3BcnujQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkMcva9P;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798658477;
	bh=JM5bTeWjeu4jgsA2rPxN5EJNs+Op6QgErlZniXYiWxo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kyPSMlDs8+jZmU01Fx5BojZ0GRoMKBXN22Lojkmmliy3aQ8XL5SJDyKOy6GhAhEwo
	 Dh+/qK+DDDrp3CA2P5em0Oi13+mlaFwk14d6DME55W9fouxosavxxQ4mlF1pWw2T1N
	 /l/VgGsjggPwsEeD5IOUk6g8SPielwwJKSM72bLkCFAXlEZCWzIr7zxPuh9vEWVfi8
	 SeY5RHCnZoMx2oiib/bPgz61GO1ud0ZvAifYyF3M1BYq+nxxuTlVnY5T0aRhLTu/Dq
	 T8iO3ixhIDCkKAvz5pbg+6ADTgae6vy/8GmH2GmWpDr7rGaoG2WFXHi8g92nprM4rC
	 ZLBWCzfg46djg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A824606BD;
	Wed, 30 Dec 2026 19:21:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 011D4D3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:21:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E6B8C606BD
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:21:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iUB_FGEYhPPP for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 19:21:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E927760661
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::12e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12e; helo=mail-lf1-x12e.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zkMcva9P
Received: from mail-lf1-x12e.google.com (mail-lf1-x12e.google.com
 [IPv6:2a00:1450:4864:20::12e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E927760661
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 19:21:14 +0000 (UTC)
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-5c5c1897e69so4594135e87.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798658472; x=1799263272;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JM5bTeWjeu4jgsA2rPxN5EJNs+Op6QgErlZniXYiWxo=;
 b=zkMcva9PIhvpRIA84Z1DQc7saV2PwtcwaGjbKoADWo128FKnPsfRBJ+/xWK/c/fmDc
 HfJYvdaOHKRm7TPk1r5d8E/KZK88yRrT+72iIiDiXcy09Amx67yNk/OGEKKVTd64Bl34
 3lilONQy+RwYa9o5A2jmjGw0YjAMiB4OrUpqByIeM9/Q1AHoNORZXMG+gaHiNQkhntl2
 JkWM4yV3DjXX9WKQwxSJgivhicEv+A/pu0Jkax1eC+Xfo6PY6b+jgoHjNjR5cXXfEVxU
 UPPnjHISjt0HQBkw/FrNYbxksQq+SQq2tKk0GPVuCd5LoJnfTT02A/lfduWR/QwMdgav
 tD5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798658472; x=1799263272;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JM5bTeWjeu4jgsA2rPxN5EJNs+Op6QgErlZniXYiWxo=;
 b=KUlwvOtsrDiNUexRb4d3Cy43DP3EFeiQJHMMDD3+TX3N3Ec8GvCy056vgfrGZQ1uUF
 gNQaODY/Fac5+pSl/fo91JsMj1Qlg5ERfJ3Hr8YzMh89v40zZ0pYTK+E2Z2XKpX7vwdv
 6EKxjsnL4FHGigrZxxn/xThKKcJi25GYE6PXqeWcFrVJ9H1oG7D3v88FZCD8D5n6Ql6F
 DxuLCu32zrO9r1rWlSdZbn3yn9mu1UwW/N44Gdj3JWcaUVMjadMJ75wS4IGpQAE7cuOt
 zt+Fhq6TsdqeFstEvMIbBWb1eoeQ47FCk/8y+TEJCFlU+oENtOvqq6be5IAFcZRSDTL6
 dRZw==
X-Gm-Message-State: AB4q+uHWo1Rquc6mdNqr/9CljsAtBJCVrKXHrVHP5K85Pyqw29Q6obNO
 rdiri5agbj6hgFqfJTAL5ckI/jaqbXfBfUhu4tqHTbyhymrg6HWdpBiEqG8HV7Zjd30qmuo3HbJ
 w+dCXdlhFxTMfg2iu4yS6ynxNzmLYFJs=
X-Gm-Gg: AZFdTZdnb3FRr+Cv4s0artIJPHRSKnywaZToU5GrqnSKY3ZdhEqA75Y434eCpx+by6o
 naAC5XdMhhaarz9sdklFtjR3WM+vbdYZZxzHjBckZ1QYTUX7X5euWY4aYvJPxdbyCBx4oezo8wQ
 hOBGfwx7VYIrJZIXBaDdY2z2wh50FZpcho08YAc/vdnqe5NTcRPlN3v1RMjsRCLeXfnBAGCjqVa
 eIYOM/J6nrfMOVCpdjggVW1civMX9PxeVAtJKoqt1whwVxpAvSaFP59BSB3VvH6/BXpAPcittSd
 hGnwh9Nu94hL61EzvrZyp3JKlfIxbh+/CZEASauqc2BFY03th7MA5bZzS28//aTnj9iGBXXWJCu
 FksPrVJOgH2g0t8+oxfdT2r3yen+G7Zv5ymHO9S4UDcj0mBK60cvOJhIqbN2Qc1BEcSbGr93wUY
 CuUQTw1daZYxfFShCBkGc/zYxO0LfN5/pwvpVYQk+AYevW5nrjn9IaNxFmJOUaNgSXEARZkw==
X-Received: by 2002:a05:6512:3988:b0:5c5:c8b9:65d0 with SMTP id
 2adb3069b0e04-5c5c8b967e2mr4863085e87.13.1798658472299; Wed, 30 Dec 2026
 11:21:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
 <20261229201006.465386-7-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201006.465386-7-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Wed, 30 Dec 2026 16:20:59 -0300
X-Gm-Features: Aa3M54pAxDlmsV980_Q43DJaT355F4mChtj5ewzdxH0GI_0P2RE9pRtHdwmTSJQ
Message-ID: <CAOMZO5DazT0RfdKFPF8fRUjNhDcEUsoOh5O5BPGwNwAwykH9Pg@mail.gmail.com>
Subject: Re: [PATCH v5 6/7] clk: imx8mn: add video clocks support
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com, Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 5:10=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> From: Michael Trimarchi <michael@amarulasolutions.com>
>
> Add clocks support for the video subsystem.
>
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> ---
>
> Changes in v5:
> - Do not register the video PLL clocks in SPL

Reviewed-by: Fabio Estevam <festevam@gmail.com>
