Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70332606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 05:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v8AuzUtr;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=VwKV+tDV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4265E4051F;
	Sun,  6 Dec 2026 05:31:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9UhQRfkyUI-t; Sun,  6 Dec 2026 05:31:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 75A3A40535
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796535060;
	b=A9l8DhMA8DCfjpXV/WjvTsqdJfRGK38B35K6uW+WWuNNdPcBWP52HRhx5umiTicVe/FC
	 bAPSwLE+a0htZ0szjUcIeEkvigjmS4V4RedvzRSxKk85h2FstQHY4SI4OD11T+atUeVmW
	 zyTAskQyHbo7Kn3WS/Of7vTrTayydTRFXLuSxhdmaLM514+sGQdzbq47/EXaAAAB9P2G9
	 2VPi4L6Kl1ySBGPqQw5zu48fBexbxZUrQPUwBbYg1zuyTWG+sIAjKZLwpXOY+9yKGKGgv
	 JEHZindXRGH77rPdYXnRFXBcHgyFTmaSKQtJp5N24xJ1pbtkttH7PlIYaCbnII+wMng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796535060;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ABasR7UwLTWSQ5+8qKg1WiPrW1EqodMovKytaaY1aEE=;
	b=V8eqD7/FruC3Z0Q+18kvy2PUzPEWKfz8KqN2libr7/wyF876p9nfguUDWbgPqQIGABqA
	 WejsSyL+jROgscQGRO+ASg8rivM95/yOaaTC5PlQyd6bQ3IAZnrRSUzjaLXuM+emLfweP
	 Wv3eTzn+9FmpWlNXGvM9kg2MneXnDis2VnaGV1Nmr9bzPENYCZg14+DNZsR6rW4vpVlVI
	 wQoGr2v2CWItF7vkWkQV5B+6kji8HyMOpYdHqhWIJCE62c5x/g692ppGaZ6LCT6AN+Wxw
	 a3CkAq8iaLSdaaUafIt/TFJ7NBwt0lQfcKdeG6gFZWQ/TDrQLY8en4304FK2JbA97jw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796535060;
	bh=ABasR7UwLTWSQ5+8qKg1WiPrW1EqodMovKytaaY1aEE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v8AuzUtrYSi3M2ACOTC4YM98ziuTOTKEnZdF1dj46BbhUTbvGV4ISRVRMXTqYrUam
	 phc9uqlnNIEtQqOOVklnSu6l+Evrql/kusi/Xw/gy9r59xGNrAOQ793Z4Mt+wAPN4G
	 t9kKg0h+xnFua1lBlN4HxZR1qlH+ED0u1SdhErtwUqRPQQszJTPLeZ70ugMJdXWqCR
	 nY/8xcICHlEZnhq5zS8xWRqgqhwQTMOUiCHhuw1BD+CMyZpnPxKeyxrkuyiWPVg9EQ
	 56OuBnprGylShY0IbUAuyZvhOBuIc2EnKUSAiXdwHoozciPrtJctXhH7rQ+eobP7tD
	 6qpnOaIpJONTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 75A3A40535;
	Sun,  6 Dec 2026 05:31:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7205B158
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 05:30:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 582F4400A6
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 05:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BogVdymqN8aX for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 05:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7E33840063
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1233; helo=mail-dl1-x1233.google.com;
 envelope-from=advaitd@mechasystems.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mechasystems.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mechasystems.com header.i=@mechasystems.com
 header.a=rsa-sha256 header.s=google header.b=VwKV+tDV
Received: from mail-dl1-x1233.google.com (mail-dl1-x1233.google.com
 [IPv6:2607:f8b0:4864:20::1233])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7E33840063
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 05:30:57 +0000 (UTC)
Received: by mail-dl1-x1233.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so1784461c88.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 21:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mechasystems.com; s=google; t=1796535056; x=1797139856;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ABasR7UwLTWSQ5+8qKg1WiPrW1EqodMovKytaaY1aEE=;
 b=VwKV+tDV6SCaXHd7sCbMe9jHomv3VcF2bvci8YrJNklDuoPR4UEeIarSFSjM497N6n
 O/ZyZL3XcaFNco4PjWOWBayRQwPKg1mCN49lSWRW25HuL5YuebOufk1o1zrfM+e3Ls09
 uO7Gq3gkpbOOdvGi1XgpwZ+wvHUQVjny8JYKf8Rnn70iN5c1tZN0k66K1ZQemnHNdPnA
 ztU4FgzUM3zXuIS4EyFYVbOmhDvDTTeXqwMpAcJ7VlV/nkJvGX7fmMQoO88gVDEhKNeP
 Kc764Q88xoQA0X0KU/R44e2ddycemw9iQ5H1/0yK8JOsXWdb/1O6m/BIJw1TWf2tWitz
 GcIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796535056; x=1797139856;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ABasR7UwLTWSQ5+8qKg1WiPrW1EqodMovKytaaY1aEE=;
 b=vJI23aO+oSHfrUGdTu6CtvnFTkfRXlFjDo8axxAdyjxv/h2tZ44e/0IqfevBYTmIQ7
 h3oUJ6h5z+JispySSvupT316gNX6RiHvjFGGo9Iji9S0/ljkOLNbeG6MM+MXbnKi+ODA
 tYaAVUAdjqf13/H82aa38d8q9HGYILxec+MbnN09pQCIgvdyFJGB3SwprifKwlBOWEBY
 5T/0243Bk7RiVMrRjf0bil/R0Lb3PFhzGEKTwQ4eeyj92avU9r5CLW34V0TYUaQGsG9b
 JopmFiXvrZW6mEH+K0v5cVEX/7jVz/DRwHjuO/bcKmpPK/04YJ6w/KkuESSDNwdPXRHh
 9frg==
X-Forwarded-Encrypted: i=1;
 AL+hErG4eAdWUPfhsDRF4j7Eqwbl58SHForr0xNUbj11koeC+8OkWzIcSCcGr9TfRAVbOU6nfgh6T8E=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8hUh/p15QRrjhFbQHEsqDE3HHkaT3YC8UOw116bljTwZbFtUTI
 GQhBuvReIaUxOjAI0YtkPxF2yWXcPG04eAW7fp1PCUxfJw4DHghwUOJnlCwF+864QBsBHSSFKD8
 TUvbQet12qQSYJMaIsXd/D4w7yJejK0j9f4QqR/hXyg==
X-Gm-Gg: AZFdTZf+P4znJp+PbCxTlQ1wIcmDURHaz/UhWzZRy26W4lXU/9zL0gYrTWOgmTVILo0
 p9y36h6Bc536uU1u7VsTZsBje9a7kELpgTPD4HEasKL1WZDv6tHQFEBu/snEhK9mQJejcp3sXXo
 ArzRFBUz2Lw3oKVnUFD/YTRc1ymKy2GP340R3Zir6yvtahMyjXk29ht/8yuVbM3KkZOxyLIFk3I
 dkXRhLyG5mRdaPEQMxdqoo1UkVZNi4bd1BdbiHUjrsXr8BT2UFt32OPXyFBSOpyVuGF16wzb3ep
 6/VluIYJ46AWPa8fhRhJ1wCrvRwL7B0T5PHuAcP8U+Dyjq1Q+F5iRzdLukIuI7CdyBv1LtSmcow
 0aykLmPruUQkkOTeyDljYtqjzefGvs3ogZdI=
X-Received: by 2002:a05:701b:2041:10b0:1b5:3878:aa29 with SMTP id
 a92af1059eb24-1b5d72342a8mr7229506c88.38.1796535056011; Sat, 05 Dec 2026
 21:30:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-imx8mp-mipi-dsi-pd-v1-0-5f4fe604564f@mechasystems.com>
 <CAOMZO5Cq=KJO+GUaFeRW8t2_5ao80yJ2gq2dEasp+93ZnLMsxA@mail.gmail.com>
In-Reply-To: <CAOMZO5Cq=KJO+GUaFeRW8t2_5ao80yJ2gq2dEasp+93ZnLMsxA@mail.gmail.com>
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Sun, 6 Dec 2026 11:00:44 +0530
X-Gm-Features: Aa3M54pjpP9TYTL1gBIFiHjHpn_93amyW5bxgmcgqsjhqvPgST7x91xwSpzHnCc
Message-ID: <CAAPs2HSBf2_e26rFk130RhMJ7J-60DHL97o3jEdFB8YAwsAd7A@mail.gmail.com>
Subject: Re: [PATCH 0/3] imx8mp: enable LCDIF1 -> MIPI DSI clocks and power
 domains
To: Fabio Estevam <festevam@gmail.com>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@lists.u-boot-project.org,
 Lukasz Majewski <lukma@nabladev.com>, Stefano Babic <sbabic@nabladev.com>,
 Tom Rini <trini@konsulko.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Marek Vasut <marex@nabladev.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

> Do you plan to upstream the i.MX8MP Mecha Comet board?
>
> We need to have at least one user for the i.MX8MP MIPI DSI support
> you're adding here.

Yes, we do plan to upstream the Mecha Comet.

The panel driver is already on the list:
https://lore.kernel.org/all/20261024060535.95010-1-advaitd@mechasystems.com/

Once Dario's DSIM series and the panel driver are merged, the display
pipeline will be complete. We plan to send the Comet DT and board
changes in the coming months.

Best regards,
Advait
