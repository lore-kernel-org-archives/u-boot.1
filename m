Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B58606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 19:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hkUItskT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BB9840B8A;
	Fri, 11 Dec 2026 19:25:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HfoyfFQJQLpb; Fri, 11 Dec 2026 19:25:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 810F640C32
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797017148;
	b=afEfQfarbq0TPTSkusjYodYegM2yz3YRbfd5c/PtJHiJixzAUcke6jB0+Xy6HIyoWk+H
	 FTGrP4Gi8fES3IQ0t5953AAOeunY4KC/va+pghKq53FOkLZasoZZmYGXtuceRyjfA8tlK
	 Xvq2oTE+bMsaAYn0xlwK+z/y2PtR0Oea9IGQtMEUztTxQtgqvA3zGiIckjwAuAJNpxRgs
	 rfM53TPfaIlJZMvKEnrJXQjmWCDwac4Uyf/DBfcJvi7wHcZ7sk2Fpx0qSKQ9l9gnXR314
	 58dSBm+EUxgyCW0XNVdku4YqLqrkInwEQOzZkWUBkcy/PJBnM/ON2B+E54on9+hV9xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797017148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Subject:To:Cc:Message-Id:Date:From:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bEZkTSG766Gpbfn9bCRXFd2nD5IObZHZ+wvo2IguKNQ=;
	b=ZiI5h9Tj7TXDK9oMLEdEM6xjVePgMyaQpGapE0yVqfT8EU2dF3btgDB/Zi3ttNoV9cxB
	 ahhVlnFJA3/5btkOj+DFXbmvCJoAeye8onqXspFpQdwzcnM7YjVjjjOteWRSxxWVlf0q6
	 TXJOAr683gMsfNg/b/SFpM2qfCS9jccstj2oI8gaY1rCQqFX3Sa0flst7ysSK4ZrrOW+c
	 PJtrm6jFQM2HQU1F4sTb2CYXozhFtLZlvC2jT1zh2hnaleAAxK+s7EeOovLIz1cJlwy78
	 Z2IeluIp/bUfxxJV3YyAfTnS3AMBFq0fMYblpok9gsL9M8tqbaWKF+x0rqDjD5pg0RA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797017148;
	bh=bEZkTSG766Gpbfn9bCRXFd2nD5IObZHZ+wvo2IguKNQ=;
	h=Subject:To:Cc:Date:From:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hkUItskTjSIr8L1uOnXpDm2bQ6LCo6Xsy1fVRVxIwR6gqiG0HLJL5J+KTCPCWnWQe
	 rphh6vMMDCUBNJhhKtCPsWz2JsMxJa4PecVx6yh9Q1uMwKs9QGr3MLP1V/V4AxRoM/
	 PzARPL8YOWSN4oJmoqiQKVgVp1YUVNkORa122OIVbMCL8unqBy/1N+9gcH/3rgxboN
	 9CRhW6dAs9unnsJ15IfUzot73HQXixHc7cMpXObE4WA+Q3EmS4QlRyEIO/16tWN/E2
	 RF5A4A65zUp0XnCvLLEzJz6tPCReozLGHWHI/isbqvDizsMS3bzvil8w9y1ZouCMeM
	 MIWflaoESGGBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 810F640C32;
	Fri, 11 Dec 2026 19:25:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8411A1BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:25:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 753E640199
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:25:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xtn8Nko--Rnt for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 19:25:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D145140111
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=213.95.11.211
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.95.11.211;
 helo=verein.lst.de; envelope-from=duwe@lst.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lst.de
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D145140111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:25:44 +0000 (UTC)
Received: by verein.lst.de (Postfix, from userid 2005)
 id 48AD568C7B; Fri, 11 Dec 2026 20:25:38 +0100 (CET)
Subject: [PATCH v2 0/4] Almost complete Raspberry Pi 5 support
To: Peter Robinson <pbrobinson@gmail.com>, Matthias Brugger <mbrugger@suse.com>
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>, Anshul Dalal <anshuld@ti.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Johan Jonker <jbx6244@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>, Yixun Lan <dlan@kernel.org>,
 Simon Glass <sjg@chromium.org>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>,
 Anders Roxell <anders.roxell@linaro.org>, u-boot@lists.u-boot-project.org,
 duwe@lst.de
Message-Id: <20261211192538.48AD568C7B@verein.lst.de>
Date: Fri, 11 Dec 2026 20:25:38 +0100 (CET)
From: duwe@lst.de (Torsten Duwe)
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi,

The NVMe part is now completely merged, and the board_late_init()
has indeed turned out to be unneccessary.

The remaining patches are simply the RP1 components for their
respective subsystems and the trivial enablement of DWC3 in the
config.

Changes of the patches themselves are due to the substantial feedback
by Simon and Anders. Some header file additions were (meanwhile)
superfluous and thus got dropped.

With this series, USB should work now, ethernet is still pending.
Remember to apply the fix[1][2]!

	 Torsten
	 
[1] https://lists.u-boot-project.org/pipermail/u-boot/2026-November/641214.html
[2] https://patchwork.ozlabs.org/project/uboot/patch/20261119183502.30B9C68BEB@verein.lst.de/

Torsten Duwe (4):
  clk: Add support for RPi5 RP1 chip clk
  gpio: Add support for RPi5 RP1 chip GPIO
  mfd: Add support for RPi5 RP1 chip MFD
  configs: Enable DWC3 on RPi5

 configs/rpi_arm64_defconfig |   6 +
 drivers/clk/Kconfig         |   7 +
 drivers/clk/Makefile        |   1 +
 drivers/clk/clk-rp1.c       | 211 +++++++++++++++++++++
 drivers/gpio/Kconfig        |   8 +
 drivers/gpio/Makefile       |   1 +
 drivers/gpio/rp1_gpio.c     | 369 ++++++++++++++++++++++++++++++++++++
 drivers/mfd/Kconfig         |  10 +
 drivers/mfd/Makefile        |   1 +
 drivers/mfd/rp1.c           |  86 +++++++++
 include/pci_ids.h           |   3 +
 11 files changed, 703 insertions(+)
 create mode 100644 drivers/clk/clk-rp1.c
 create mode 100644 drivers/gpio/rp1_gpio.c
 create mode 100644 drivers/mfd/rp1.c

-- 
2.51.3

