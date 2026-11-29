Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17597606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=amr7BaSy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OixIRAlX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9C66808C5;
	Sun, 29 Nov 2026 06:28:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hR26ibtQVdiA; Sun, 29 Nov 2026 06:28:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3BA79808D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795933708;
	b=NK/lA2zwI1mu9d7mopzSgNYe1/UPmlSYUtwSUwQ84VGSmG6GfmESq699Ur+rf4nR6DXD
	 Vq92DaIkQGao8CDezI1zzi0HvFGG22NPHHjA2OM5iv31O4kRcE18CgBm4bgdf0QOclO69
	 WjhX/9cZpr2UOto95M8HIfQtPpONH38BniuBT60esJIV7Ko7rSPkgekUxo5CmPnXayDZC
	 JWaPyqf5TTtC+Q66+ADVmuLtHKcBNnyViOQZ7fZXBNR8LDANe7sWz9kHqWKgVmFRuHtsB
	 pf4jr+JpdjNoxd5wKnlN8VeoFFN9nY6J7ZdrAnzQUovsObW/0F3BZsMhQBBQYyG7fVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795933708;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BXw8r+pVRSzOshVeEGff1Pcew/unHiR0y1TDJjqsdvc=;
	b=XtK5pa8aSzTVpsfNZudC/odGFMQb7IF7zCdQJNG664qRs5zmHcjsMzQdatSjjysFOsfE
	 GLIyk+BoO26A+RWJsFGEclq9p3xO3yIgndJirGnNk34W+VCI2hi6S2JDG8zU6FNhNK1fu
	 AFewC9QNDcBd5W85BvE6GBKDAcgmBNWuMiq9QrntSM4hHfLWJPj7ki3fFbCvk34czgs8+
	 /ggDBkkJcn4sQQDaCPfDXACRW5XbuiygE4Y5TmhcXG5MgHAKKeNzGXSUe8k6IUEOU1Q+K
	 uaK4ZbdcGDIHalA1o8HCGBg7yk+RU4wKPTOXy34GwwC1jbtFdIFgxV1e531yZDdO9zg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795933708;
	bh=BXw8r+pVRSzOshVeEGff1Pcew/unHiR0y1TDJjqsdvc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=amr7BaSyDUtmBaATuMz+LjS9BRAPy8vLyLn4rZOjwCswt3QVtRyT7eDzJn+jeuai2
	 H5YD2rPgwM7aRuZd0zfZ8XHsmPTShoWx8m7lHi2M2CK+Rzo4UARISKgNbn3yhjsY5+
	 Z9up97aQRjG0dD1oYF+glXTjK/lwyo/5+iDIOFZie0il9kjqkZ12U1kMkLHaFaynsJ
	 rlbRqKye2b5ftTsxh+7i8KgZvsXl5uxZmuANTA+NfktiT3muXSkF5oQUI+MQSkqaid
	 XAtLPrHrWXN9yc9j2sHe/2L9uzYqIZiUH9JyzWVVhOblEZhxsqNGD5QnyknR2noW0Z
	 Fh49/DBManr/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3BA79808D8;
	Sun, 29 Nov 2026 06:28:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ED0C09C7
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:28:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DCEC2400BC
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:28:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gWF8BxmhKl5C for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:28:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 746784005B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=OixIRAlX
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 746784005B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:28:24 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so5915071f8f.1
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795933703; x=1796538503;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BXw8r+pVRSzOshVeEGff1Pcew/unHiR0y1TDJjqsdvc=;
 b=OixIRAlXe1WoPsFsf93/IzH58/4MiqSq7leQM4OOiU+kBwjFKcudfPleT+d/We10Pm
 vw0mT84ITpzlKFNrX3xrSlHYF7YhEaJliTtIwkF3JZ/VUjDgeWfnHp2KcnMKAPRnk/Zp
 yuLmZ+gy3eftBc9+XGMGZVBYzX3soelYksvF99jtMQcpFtUEzYEb87947P3i1a7y7clY
 m4HHU+zPHTf45A4Wn69PlZXJi7Tu/5eXByoIhlS9U5TvcBFUKVFyXgjIQkqGtUfs0FK8
 kG3BK40ZKQYzFtwp7zAPdtZ+PQwEutC65yg9L82Zlj2kg/WTLtbozjMwxm3PUAs/iYo6
 lLrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795933703; x=1796538503;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BXw8r+pVRSzOshVeEGff1Pcew/unHiR0y1TDJjqsdvc=;
 b=wZJz+Ye4MuA9LOyE3muu6+XInMr8Hxg+xA+B7/A0V35dNtXwQ/neyxJTFCBIOzFoSX
 NOjujAalhoUyOYoctPAIA4VUJb+20zL7X39HAIbq490Suj3GXr4c/hfbNWXqseWTyBCl
 iGekbDvxbO7P3nau5JmFqxUeCEFQa3oqAx7snD7bK4mG0bnA7mgb0MKGj7PPAG/Lm0x+
 1X2W5th7IGDaJfTRJ+iA/82Jp98QfBWMBpUXKsd40366uU6YAdgYALdSa+0WJpAN8+vP
 WF+qO3jClUqKDkiyqqsWNewjbCzxMwuTRvlAUd9wHIg4DgCxWnllsFTOsGSd0K+c1D1D
 ulEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGxlt6enyFQcJD9UUV8WUck0MJYVoTbSssZt+XFX+7km7ZPhdobZg+bTN0X9ueKPUvFfBK0hJk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/iePbUafaK48DUQUtVdPhPv7RRZJ60m9vFewza4NgPXME2jAYJ
 zknevnCctg+J1/kMMA87mznQZ2wvFEm+tQB/PP/CsCFfUJO+pyRcp8UY
X-Gm-Gg: AZFdTZdrJRGC37O1uokOqgCNnb0PsCDqfYSIQOr0q4eTeTVyeQaGfn8Jq6hp8fA2lg7
 fcs0wq6jGbGW8Yg1/VYbsLl+f9I3UP9g8kuMf+rVmV4ERzVGKg4vtASmb1JNCNI6C1mWXdw/C2l
 23DRfYX9LCqtBoppaKqIjYkb4JDOeS1VgtfjzAHa3lvxq+pJP+g3IkkcefJIlFhs+pSqL9Qoz2F
 FP2dajwuY+HrmWWPejDNqFfwYEqAsp/sEgCx5fqZUOf4l7gVKMPRHg8wPMEYni0+hh6W7OOfYEA
 aEWGBJjyHSbdXv9Cz4mgAm+cRDlvmUZ/2RUE1OKMB+GX7zvylsWGFGfC5T1YL2O5URwypDVLvLR
 Tzfoe15Ud7th9q5+o9ReO/zEhRb6m3X+mexWs4GWsWnUW0R+DV4+CLyL516U6tdZXtSYcvKdHoS
 LKuU9wvMxrHsiUeRmbWpXh00qnCe13KsM56knIetwlVp9vMakLaePkhpr1Yd/N+H4PaAqnVhNIH
 OsfoEClPhrCBAYODs7beSP2bQlGea2mUYc4CSFjaWIjI3RoGgZVrE11X1/gpVa68IPwGKST5HUh
 AdGR9CJ+3efbcTxCM+W9jeAQZNffJvKYR88=
X-Received: by 2002:a05:6000:4205:b0:4a5:a777:b5d5 with SMTP id
 ffacd0b85a97d-4c0c6c33d55mr10741283f8f.55.1795933702566; 
 Sat, 28 Nov 2026 22:28:22 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf680fsm65342718f8f.14.2026.11.28.22.28.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:28:21 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut@mailbox.org>,
 Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 5/8] usb: ehci-vf: enable the PHY clock through the clock
 driver
Date: Sun, 29 Nov 2026 07:28:20 +0100
Message-ID: <20261129062820.3193769-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <967eabd9-038d-43b0-8e98-87a741cc1d97@mailbox.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

> Keep _nodev, but please document it.

Will do in v2: a comment at the call saying that the clock is in the
PHY node and that no U-Boot driver binds to that node.

> Also, I take it that these patches are for v2027.04, correct ?

Yes, the series is based on next.

Mehmet
