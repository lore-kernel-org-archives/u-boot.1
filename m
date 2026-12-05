Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D893606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 22:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=niCYZr3O;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvF1ShbX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBF7B6064A;
	Sat,  5 Dec 2026 22:01:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CI6JoYzl0J-v; Sat,  5 Dec 2026 22:01:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0E1126062B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796508060;
	b=DjCH/uzln5amTeuRLZdwJzk+S3mvTB1ldleWpRTTw8452XyyXlGVNf9ZJtY+jAeESjwq
	 rgYVtngaNRWfjW+uSqJGefpg7ZfzWRQbpB3KiqNSEIpVRRkBB1GM5x5wv+DPWBzexLS3U
	 nEVpZWUDO+h96CHhAfUH/8K+/hDHneKfizFN2uKwgaY24PDbMuNqQgwJ+8h3RoP5Se+dO
	 Z1dbGLVS25qDIDYlHog/GzDAmfKfJBUaSwQQ8AJNemC23OVNjDuU43+ZGfMP/tptvhvBc
	 LrUKclewbpUkOpN4nGDLHVUdY63PejSSfQNnBIw2YuU5vhAIBbXJU0z+N8MhZBQKQtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796508060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=k4KC/RvizLccHWCA2D5kqVwDEXByeIxoY2VZtY+p30g=;
	b=iwJKwLPH4iwbmtV5W1djPtoW0n3LurMHSjJhJIvFlb0fgwpbvD9jxMrWTu+53tifgNwc
	 LDfVwrDqmz67z4aqTjsTVwx8HBhjWcUkq66xL/3BdZHEefJD9YmGLWa4GFHglZCIpit+c
	 mo2QO22pNWpeVT2glX0g3XWxvwtq7ZH4gYHWaCjzZ94rzhX2OrRsI9ez1jyo5vQpVI13X
	 4kgJB3JRoLnxP8Q33rcjpQ+F86oHFF3cMEXjXsisX0yqAqjqsd6NlWHlLoFfqq14Tx/PF
	 /SiTLOfIdyqMmDWkIma/c9yfWS01fV/aBmPOusizWDK6/L3TqovTYe255WieN8JgejQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796508060;
	bh=k4KC/RvizLccHWCA2D5kqVwDEXByeIxoY2VZtY+p30g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=niCYZr3OwAzVcAA6r1CO6PrJ76U8KPPeLDPzXXMWXEsnJhfw8Fk4IJrM797Q3icIe
	 C5aot8mwcoar3iWfox3MP/k3hiq4mRUSlsCZcERDczOekdDf+REcl6zJlHPThzvpmE
	 XbU3iWq21IxAP+oEO7cd7QiT4gI2hxPrBGOKGZ52D7jkxcIgTOTMOieEVc3MauJRcu
	 TNtz5KfdDV0XVPilZthopPAkhvusRnL/c3MRbzF0IaT4fQBg5O49TXA7yroqGA2hLM
	 AWODIk9Us9p4DWapSk5gk8RwStOFdmFPJnBYpZ4YYV6KXDUyStkWIhzwydVKS4w8/J
	 nBejCrIN6Q2pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E1126062B;
	Sat,  5 Dec 2026 22:01:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 324F0325
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:00:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 23FBC4005F
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:00:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RWVTorsgicDO for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 22:00:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0291240052
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uvF1ShbX
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0291240052
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:00:57 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c1a947b4adso1511206e87.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 14:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796508055; x=1797112855;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=k4KC/RvizLccHWCA2D5kqVwDEXByeIxoY2VZtY+p30g=;
 b=uvF1ShbXO2odyTWoImSvn4Y5ypYTOTIvsDZ2Itz8wuusv0GJ4R1vGgNmR/4Jg36QJl
 2K+A3UttuY9AiYiricWydhP5HafWi5Vyp+CttLWY7hvuRXaa0fXtQeq+zZDCT1LoXDJH
 /7JNJ7fkbPa4nLEhVpBxvo4KXbj/CItLtNk832p453KNcHuhgGj3pacGJ2oOCakZOJrR
 klqfl9V6uGMihqKKE38vWqF5zQHOXv/hZ+iAkUNyhO/KO65Lhn6WeJ7j1ha+TP5+o+8K
 YY3ED46+xMmaAg5V2f4vKWY3jPWMr6Vj1rRKoGd1LKalkxgB0JoYzGcr8CFtc7I6Lzr/
 vZUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796508055; x=1797112855;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k4KC/RvizLccHWCA2D5kqVwDEXByeIxoY2VZtY+p30g=;
 b=EfDPG5t9P83aAxXb4gUCIXdq+1wzJlznJQ0kWGWLixhS2+OMF8QWvj0afXn/Eh172F
 TsHjQkgs/5j0XFct5D21ePoWZ+1//bZv6g1/iphWhcMXhVAFnvS+mn2KTixtjcPJaAGp
 2eRsN7SOBJST1cHdK8/UC2xHRhZtNChJbBWzf4LNaw+Txae0GL6FroSHYGZKYvud0zrw
 +LLcg5sjc0/dRMn0G4TdPH7IIe54HNva0Z5XANfDFQPDhbeiCMPJezyR9Cdh6Bpm18+4
 LO5HIc5pIH54qHczKF6HPTqGMEkPW3KUh8PNa0lFtDJhiydvoC2iH8WpCjSEyKaDg/Ra
 tbrA==
X-Forwarded-Encrypted: i=1;
 AL+hErF6K338bUXV3/g9aQEDB/KxOzb86QDzWxw0h4QAJUm6KR3QokJOPcg67ytHQDeCOuu1VioLCuI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFIwqOZHT+25z8wO9/xYQ4hfqosYW0M44+Yzx11CkG12+pVACWC
 fsnzBwvgw3rHhORx++7TguYr5AJvGa/rJKapG/kALSGaQ0lszWFB4YuxHCB+U38UNXbJEAMD8QJ
 PveUzc208IoA8G/F2DcdBwYh/dLIS7iA=
X-Gm-Gg: AZFdTZcmJZ+rUO5+6LV54OlNr+Vgl3rxuwkHgO8pd6H9CWDq9wm0b7IoBBY+BffdU3z
 WhQMgeK6qX4KYJWPeswHCE21AmkbQO0Biy/Rc7iJAdC66xdxtDokJFiE71Y+c6LgxL69pBMbeAf
 vlm7YBjQMKNnsFa0LctxaiflgxZMfUqwvq/KXgZvDfgmZ6Q+zWZbiQXgWhnAYfHJMDDztHlbYuu
 vPZCDFEWurHQk6gpvs+QxAIlb/lxvGZqh4mWb1Ef9hZV5K02xuTG/1Dl5hKSIlpJ+4RoZKqz9wt
 ihEA331WbBo8neF0yfktjejna+WtH4mXuk0i13L7bXTrpYgDgCapa1+KH1AIXVCe3X1VuB0v0Vd
 bDHEe7oOUHehre/J/AsMcwbkrJiNltQa5sYnWqB/bZwNEfmQnwEhfFQE1L+2BFlAgxv3dEEMH3Z
 AWCJBFkbh0PPE9VgobKpPTjRhsZQ==
X-Received: by 2002:a05:6512:3d27:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c386188688mr1497162e87.32.1796508054916; Sat, 05 Dec 2026
 14:00:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
In-Reply-To: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 19:00:43 -0300
X-Gm-Features: Aa3M54p27Qkb23szmgGHltEDdhnohbHnSOQCDZT8FFd5BQ8DpyWhLWQbx-CAVQc
Message-ID: <CAOMZO5Cq=KJO+GUaFeRW8t2_5ao80yJ2gq2dEasp+93ZnLMsxA@mail.gmail.com>
Subject: Re: [PATCH 0/3] imx8mp: enable LCDIF1 -> MIPI DSI clocks and power
 domains
To: Advait Dhamorikar <advaitd@mechasystems.com>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@lists.u-boot-project.org,
 Lukasz Majewski <lukma@nabladev.com>, Stefano Babic <sbabic@nabladev.com>,
 Tom Rini <trini@konsulko.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Marek Vasut <marex@nabladev.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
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
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Advait,

On Mon, Nov 30, 2026 at 7:16=E2=80=AFAM Advait Dhamorikar
<advaitd@mechasystems.com> wrote:
>
> This series adds the clock and power-domain support needed to drive a
> MIPI DSI panel from LCDIF1 on the i.MX8MP platform.
>
> Without it:
> - The MIPI PHY reference clock is not registered, so enabling it fails
>   with -ENOENT.
> - The GPC has no MIPI PHY1 domain entry.
> - The media block control driver only handles LCDIF2 (the LVDS path),
>   so LCDIF1 and the DSI block are never taken out of reset.
>
> The register bits follow the Linux clk-imx8mp, gpcv2 and
> imx8mp-blk-ctrl drivers.
>
> Tested on the i.MX8MP Mecha Comet with a MIPI DSI panel, with
> Dario Binacchi's Samsung DSIM series:
> https://lore.kernel.org/all/20261121123451.2471185-1-dario.binacchi@amaru=
lasolutions.com/

Do you plan to upstream the i.MX8MP Mecha Comet board?

We need to have at least one user for the i.MX8MP MIPI DSI support
you're adding here.
