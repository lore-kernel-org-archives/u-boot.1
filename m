Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BF9606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LTqUlv5l;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EirhrVS/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8020C60AD1;
	Tue,  8 Dec 2026 20:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iIcOzL8zwcOT; Tue,  8 Dec 2026 20:19:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BACA660AED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761158;
	b=knOQZpGGhC5FxiH+qarvvv8cCi3+h0ZYSc9V0xz5ytdQspZkOGZmpl2WCY79Eb6B2vJQ
	 rTIyCRhj6CfVEgquyH/uSwTTN2ptjuNy5j1WsDzCirT2U6z4D3yscUHulxKU5VX62J+Y+
	 xVAZ5YRaZZPSEzVgNc8oxcUdLkhQXylm32NC4ShoxJbYIOBFwr4SK0vE+4M6eYNalb0eW
	 7AKNPa+nXTzE2ZTt2G/SwZpki9JViY76VYUSJIVQDsqKRDeucymm7xS8UVgdzZHGx7l2F
	 ARW7/BOQW5LL0mHRKy6sA4YrJ+vJyO2Xrhci6Fkr5BqdtBJur0tXHbTg1qBatzxgOBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761158;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YihtiFrWtKKxlJemN64QhYcBGSAHEm7NaFKX38Qod9Q=;
	b=ebJfRHefE9Aulb7gS36Mw0t4mU0NZyzFGpUpNY05zybSlXGyqdQxX63pNmR+vlVj+YzO
	 PgG/duekENLgdHxCMWc8CB3cyhpDkVMXAE+w8DAFoILYBR/4idzKvxNbBqu1xyNcMKjKh
	 HTyDAwYZr3ERveMrULhJBdjTBNYuAHGXx8S5H+5Kg2gLexiCYKKGnFCX0L7kmhbljSupo
	 5YS6DeHqkucQf/ml4JuUs+ckEgO5Gr1T9ahFd4FaEsR2MOSRt9GlPL5xuFFaKSpfXyjWu
	 U9FyKktrJwI7w/1C2M5enEBDRO9wXD3P7uPmeyukNBkSLL/vEwDA+S5sszZyMehSn1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796761157;
	bh=YihtiFrWtKKxlJemN64QhYcBGSAHEm7NaFKX38Qod9Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LTqUlv5lGXnSwpWLZPzXOxkZnjarHQfROL8rqP6ANw4avO+A6PdS5Gd4w7XpQhpUU
	 xI2wjnmkK4xfKkp0U74MdIO9daSIx3Cc0V+l3HnXLhWDrXNLO8FyZDmsjpHnhivLbl
	 45FLuj1VqUq/pIpSAhD0Jm25G03zw1UHXVWy/eTT1a3meYgmB8WlMm7slx1Uu/70bW
	 ZFS3tgo1mXXL1p2thHZX5TPRU3X9S+9Gp5qkCv2ujxc8UGN9Uf3XTxCXIDQmzKEP1U
	 RqeWwKQ7dtEZ+Cy6UViD3ZC5XTC+31c1rBwAGJ9+mkhkPZyDQkgdg/tG4ehe8aCADV
	 Rj9xXrdwJImMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BACA660AED;
	Tue,  8 Dec 2026 20:19:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 31552317
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2F48C810A3
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NNoAoXAvrZdA for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 20:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 55EAB80E25
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=EirhrVS/
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 55EAB80E25
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 20:19:08 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so1162475e9.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 12:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796761147; x=1797365947;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YihtiFrWtKKxlJemN64QhYcBGSAHEm7NaFKX38Qod9Q=;
 b=EirhrVS/C30SNqLLa+UE42IpxC+OeFPeLtI8s1jSIBJ1+ZJo6RYPJTw0+aX/BmiKXB
 N6FPWY/7rwnUduCJYlBpcXmOaeGFZVp0U0QhNXPHOwgIlc4eSOxXF5HmmxmoZxmaYgLE
 7qSf9AS8tyavgjPyAQdlcOnpoooLP+JDm+iYYlPp9hjH7UlgTr5P1dwr++y/cGqvM0WW
 2ssLJTPSNr+oLvIUKOtTx2yVc2cTpcV9UJ7cqx2uJwGWmthbKq6zNJfTXlOtw3cq+VLP
 x0Thafs5KCYvi3MIuaTawjK53FzYctkEXDLt780Qt42EtO/phKPLABnjtH725WX0JoWA
 j6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761147; x=1797365947;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YihtiFrWtKKxlJemN64QhYcBGSAHEm7NaFKX38Qod9Q=;
 b=XecQY7znq3inaXgC1O5TeDcMuuwzY+k7ZMQQ3ILH4s+qDxiAzhGWcrGVjqadZh7FA2
 GvwM9ho98oJJHslXPpTTWmEszOpp9IHDRO1KjUoUBfHvH86ZNy/6hy3DQ0v5jCxJ0RkF
 Vl0J3t6RPcmvgKckCuB3ZIilSCkUjiP8bh9a+IAtdenY1hdRrZ1ieBPDqn9GOuDAr/gb
 AiwXtN0KW5/mAPQyVwShl53UoS0e9VGPU5EEkjEww4cOP4hzsecyKUFpHiM6A5iRIIRm
 4JcAsdFUO3ZE0IHBy6zrFsjAuDh/W0NxZmNs1dEjjWNVJ6kMyFmgsPgMoSc5FEHvtrPq
 Fvqg==
X-Gm-Message-State: APuU4Z9puhtY3wcVGl7v9Lg56qpFI64ahowB54++uPZihAFJ3HUE0r3v
 Y4Is2SSbWs+MZB3hQ5Nl8KlSEhgD3mehnkpmQotwRgLJH5MAssESlLpQxoxzCX9qg2U=
X-Gm-Gg: AZFdTZe/0vJekgy1WviDXvEXj06V6n9eYqUGQNtu+TgR6qmrmn93gAdKOHBiRAHiuu5
 lzJuy+9mS1VIYNWdmyvxsyEJKovDUExEUXDX/9WvsCTO1rEWLEHuLO13MT7hRWC8ugK4YeC/kRl
 1+z/SWK9ZnKTKWv/r+6P0GregM8pu7lrWxO+DMA3y13A4qKMh3RHlBLZLnGu2GqQ9WE91CQgrC3
 5jGQBvAtHAF0bkxI0kf/Q+zT1jvsrirKH3Va5IGrbyXszX4sv2Myy1oa0qid1H+ohET8bv1cjND
 sXAH73kKiMU8Cvf5O9beNHw9X4YLaTsNZJoFy7BF4sz3ajyYgwUlFYHe/sHOUe6eRe3bx/de7lJ
 cDLfkVTS+oQbkEoPmW0vcMm5IS95jvbuzWGmuiVFAQGoF3ufTJwJfhZLXchfZclQvWf86XqTlUR
 yERfV45XmfotdTkxIJJ3hAusU/ltm65HC4VBJLtMR3BH00xfVq6SyBuUBSya36Maw+j4g7AKQRm
 y7Y63SPIkxn6WosXPrajEMXIUck9mTwp7ZCuGkgv4ZLPsFaXuFwv5Ou+qxgvcB0rXlCi/9/stAw
 icnMGdxjF13rvgYD/Pskz2IoCDtI0M2juBYswTqB+gJUwdQeT0U=
X-Received: by 2002:a05:600c:8b4c:b0:4bb:b7a7:8377 with SMTP id
 5b1f17b1804b1-4bc0ed5b4f8mr9656385e9.32.1796761147097; 
 Tue, 08 Dec 2026 12:19:07 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c30220sm95349925e9.7.2026.12.08.12.19.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:19:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 06/13] gpio: spacemit: Add SPL support for K1/K3
 GPIO driver
From: Guillaume La Roque <glaroque@baylibre.com>
To: Anand Moon <linux.amoon@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Dave Klotz <DaveWK225@protonmail.com>, Eric Chung <eric.chung@riscstar.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, Tom Rini <trini@konsulko.com>, 
 Johan Jonker <jbx6244@gmail.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261127103030.4647-7-linux.amoon@gmail.com>
References: <20261127103030.4647-1-linux.amoon@gmail.com>
 <20261127103030.4647-7-linux.amoon@gmail.com>
Date: Tue, 08 Dec 2026 21:19:01 +0100
Message-Id: <179676114179.720960.13222112601554889894.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761143; l=370;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=neI4R+0kvSd2Dx6JoxO0rV51xuaG2xvXeHUPMeQTo6g=;
 b=noWt7FU0gsEgtoirGuLKtXMxyyC6wCkFRLBTF6THB3ouEVcMg99mfLLN6V4ft550mwQcu0/8E
 zSRC7N0FkaUAOH3rgDnvO/YAOz/zprc3X4C5NMhs8zAHO9EZN1QOvMJ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:30:05 +0000, Anand Moon <linux.amoon@gmail.com> wrote:
> Allow SPL to access GPIOs on SpacemiT K1 and K3 platforms during
> early board initialization, including GPIO-based card detection
> for SD controllers.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
