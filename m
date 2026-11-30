Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59330606A325
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 13:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ireMeTOM;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YN2ER7Vc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17E5560743;
	Mon, 30 Nov 2026 13:53:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J7z0Ak-eEchW; Mon, 30 Nov 2026 13:53:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CEDF160730
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796046797;
	b=Kiwbma5lpn+kZFm2O8sZ4RBhnumEakFQlx2pjmVD+h6Ou834zqo3pwaAH4SKqHN/Lnn4
	 OyOOvILAWjj9HTSDhbh6CQd9jUEGLsycwkFGyfh5LnccCvrAY4thh6nAfYkljoqhUQ48f
	 h/8AndZmhgYNO+ByIdPx/UP+FlglKFlCQz8xCIneU3BtEI0g8Arp8fWeYXqnD+J7nWiDR
	 qacI/PvDw8EbINKLtZPXUHaZhRHHsIkQjvh2W8fsK6NCyV/wA+U1uzQBbIq+U1T5ey2Ih
	 EaplUSQ6oBMZRgL/Mt/bTTDBmiTx0srtdixR5Feg4zWvPZYS5taLGgYOV/oAgH5UZ3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796046797;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:User-Agent:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fDC0eUVrIkqo+mLPZ9i2A9BxbpBQipvnTjThWYd6p6k=;
	b=L9gag5CKk6HEvcDSmVqtQV1K6KMdSkwXWTsJzoeknbyy9+nveH8VLKPHuXP5rlh3EDEk
	 mqQP2c4wvh9t2E3npShnuqbRtkkzDru2Z5Ud/kgGyOl54oA123SIJCscEeYt66Ri9t9Ci
	 kXvpriV80eSn/je3JYQCzga2zvf9WQJ2utF9D0BFNyWI9m/GtS23pH697bRadRPWinGip
	 pc9UyXhqLT8nobki7BkVVWpP5ogWtBVlj8oQlf3GLEGQ+EvQJ8XP3DDcR/o5/eqG80dfC
	 ACG9qPLL3th8c0Y5G34DPxCbrVlS/2vruodTFh6KInVVEE0CF4Xad0q6ks8kZB0cKXg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796046796;
	bh=fDC0eUVrIkqo+mLPZ9i2A9BxbpBQipvnTjThWYd6p6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ireMeTOMoplZnZLqmV+gzFVicC0ivM++otdmXTk3Vb+V/aRTymgSsppSItKp+xfNx
	 2FJmXEQ2NoiV6WwYxjhOr3m0x+4JiZN17CH4OpcafaXBsgEAAZJ6g3p9M97qRrydUM
	 3fS9ofcBj2Gm3BCkQVdux2pajq5y3kfFpa0WigI6ZFRrk88ws8OKaGx05XRzxVvSwe
	 L7f3QF5jPl3wSbrxptsza/XLOSN7eG4RrrSBrM6LWiill/fEUNucKJChnmc5epMT1b
	 LMGlKtnaiK1DcCcKeSdTLvzkFOFtmMLxHg7+l6pncaFpJnYBv4UtJlLQoGLt9tmsPY
	 Hxf+kVumyx9aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CEDF160730;
	Mon, 30 Nov 2026 13:53:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CD328A11
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 13:53:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C0F174067A
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 13:53:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XNRqS9B9eVHm for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 13:53:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 27AC54063E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=romain.gantois@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=YN2ER7Vc
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 27AC54063E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 13:53:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 5CE70C2AC68;
 Mon, 30 Nov 2026 13:53:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2B42C6007C;
 Mon, 30 Nov 2026 13:53:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 517B411EA03E5; Mon, 30 Nov 2026 14:52:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796046784; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=fDC0eUVrIkqo+mLPZ9i2A9BxbpBQipvnTjThWYd6p6k=;
 b=YN2ER7VciNRqFsyL8R+iySyefIUoQxC+vRtH3QrZWDgI6c7dfon3mqMrIElcDcCm3h0am1
 +3FpdyjpDXfXwlJTfXt7lnhfauHqydN03HOaeGJpE5EWnw5rjPDvrXGUweMcrxiDOuG+oE
 K/09p2cWn3K8bmOX5s58wXzWtyVod5AM9iyG5xwGh60AjQnjRyUHYE9LgvmYJVL2H4rVgd
 x13rLXh+aDX7l074erm8yp6LS6ZINOj9G4JEXQqZS3p2dnIi/fjC1Xh91nMXmxRWTUz/dD
 wxkZBc58TPPdxu+VjOymN2mLtyzS7OAopc+jZXRfN5QknCUc+m9OkqiXaQdK0g==
From: Romain Gantois <romain.gantois@bootlin.com>
To: Marek Vasut via U-Boot <u-boot@lists.u-boot-project.org>
Cc: Romain Gantois <romain.gantois@bootlin.com>, u-boot@lists.denx.de,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@denx.de>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Marek Vasut <marex@denx.de>,
 Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Kever Yang <kever.yang@rock-chips.com>,
 Peter Robinson <pbrobinson@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 George Chan <gchan9527@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Ralph Siemsen <ralph.siemsen@linaro.org>, Simon Glass <sjg@chromium.org>,
 Peng Fan <peng.fan@nxp.com>, Kory Maincent <kory.maincent@bootlin.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Philip Molloy <philip.molloy@analog.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>
Subject: Re: [PATCH v3 2/2] usb: gadget: Add Renesas RZ/N1 USBF controller
 support
Date: Mon, 30 Nov 2026 14:52:42 +0100
Message-ID: <20261130135242.187599-1-romain.gantois@bootlin.com>
In-Reply-To: <8ac0dcf1-fb31-496a-b141-35d77983c3f8@mailbox.org>
References: <20260723-rzn1-usbf-v3-0-34dd7c4ddd99@bootlin.com>
 <20260723-rzn1-usbf-v3-2-34dd7c4ddd99@bootlin.com>
 <32d38204-8f6e-4a56-923e-b73b08eec87b@mailbox.org>
 <31ghNLzIQOah4QfwbFFCUw@bootlin.com>
 <8ac0dcf1-fb31-496a-b141-35d77983c3f8@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: koshi/0.3.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On Fri, 24 Jul 2026 17:19:24 +0200, Marek Vasut via U-Boot <u-boot@lists.u-boot-project.org> wrote:
> >> Also, can you test whether 'ums 0 mmc 0.1,0.2,0' works to expose eMMC HW
> >> BOOT partitions and HW USER partition as three separate UMS devices over
> >> the same USB connection ?
> > 
> > Sure, I'll give it a try.
> Thank you !

I've finally gotten around to testing this. I didn't have any usable
block devices on this device so I used blkmaps instead of eMMC
partitions:

ums 0 blkmap 0,1,2

The three block devices were exposed successfully over the same UMS
gadget and I was able to read from them.

Thanks,

-- 
Romain Gantois, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
