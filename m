Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF2C606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ucu5IwrH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKuniOzk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 73FCA60B05;
	Tue, 15 Dec 2026 17:16:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pJaNhqnOb28L; Tue, 15 Dec 2026 17:16:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 63392608D1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797354985;
	b=ePrKu0WemXjv0mbW5943mMzTHTr7JW9o9SFc2aZ+NJukzOKFgs0GIMkWYcVdJUHQHDj5
	 X9m0Kz/H9CbvdmC2GfKvodbzbDggtiy8kXHhvXYWM6WNZTnVXqAMggcVaQb6SyqEpb7jz
	 cpQkOJqMohPifMUyq/8Btv2ytru4qi/OicvWmDIniVKzCSUYXFS3Bj7wwcwBoHUYthr2T
	 R//gRtAcS3rl2ncl6QL/ioz6CoKXj1JXr0If5TXk2aAfeQfgDItAp20oHGrM/Kourg1bY
	 OQpH8xMX6GYB4v87RerBQbVlGs1qygJm2yaI2Ix6oAoySnYcJ6MWnap69n5vmU9UWFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797354985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EE9Cb42RB/o8+9cfV4VhMtKJ7TX1kgGHfl3zzWjDJPM=;
	b=sLfQOkZdgwBvQUy/NswIm5d7yfB+2x1y8LIbwV0a1DnZYSEq1vqMrGPyIx5D7EK6d2S0
	 OCQpJ/qyVSjyWY/4ZWdaWzviZ3PLr/+TiDL7rD2tGpArvVzXDM9E5TWC1M9MmWHXb4fck
	 IillOhApD7Ojr4DgprJBm5F3XVULjxyT8wfeEXi4IQzCKgg3K293qw/bfzyWYaWeZC2ku
	 BFAZNaIlj+T4vdEx5PAIp3pZVGtDEVWwGVpRqEUleGVpYXfRQfLIw/YoLnYFqFidsMhi1
	 f1FwI/YOebsKUKewQ222tc8h24tdSaYinG8gTExKR7bh2g4/hwpFiS0UWqaTCmGHbQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797354985;
	bh=EE9Cb42RB/o8+9cfV4VhMtKJ7TX1kgGHfl3zzWjDJPM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ucu5IwrHoECUiUaU9F+E1DWaEHLHSC3QRPwrceaz+FSMb5ULH27B3aeYmEBlLitGs
	 LQleLRuiiP8xVYJml6q5aq4KSDo856IgLxi3vG4fS8jV86P5DFty+upI4MwKwKaprE
	 e/Urtj6tqTDQ1Adds6RBQXlL2alQvraLrOoBAZRnq+o89BaBvT6qrQONM73Av81kn9
	 BwUNAmzI7/NbCd1JzKW6vAzrQuVKYXCLaaVi9gj7zpCU7koD1sh6neVzEsPKOXGTqM
	 /Iei0FixFw7Bgz/4O/1ml/KmvsCg8Uj+TW6gUJ2R/5NL9uds2vgLlVVzPYQwJCYhkM
	 AlFW/BJoa9LqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63392608D1;
	Tue, 15 Dec 2026 17:16:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AC25372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2BA1C817D3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eX3_1t-3Wdyx for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:16:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E8B880FDD
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=RKuniOzk
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3E8B880FDD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0F450400A9;
 Tue, 15 Dec 2026 17:16:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 472A51F00936;
 Tue, 15 Dec 2026 17:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354981;
 bh=EE9Cb42RB/o8+9cfV4VhMtKJ7TX1kgGHfl3zzWjDJPM=;
 h=From:To:Cc:Subject:Date;
 b=RKuniOzkFoPRF2GKUCEbMqd8sRGCXw4zRBh8sq+nGHd88CTD349IMHGM6NG9qRrBZ
 TbPLFz0Gh+XYXtW5soaJdKmc/EF4kvpUK+a10gEpN4o2N8Y8YQS9UYZTn0O629UhWg
 H5Lf3DzSGDkNDash1KmF4fd6gUSaVvY2bPjlMllgoagRji3fDSxIIndgJlYXeRa5BA
 nfr1JPZyZjdPGCg8LiTKm5KttWCazekjpSZskBlKX+wpzzq027+cihXsG22pnH90x6
 l6YirkTLcg5xES14RhQtrHK8yePvci0/oq4vVS5x82ynrvVF5UaorI9h0mL8XWWWY/
 1xoP2XIG/AqRg==
From: Conor Dooley <conor@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: conor@kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Subject: [PATCH v1 0/5] pinctrl: port polarfire soc pinctrl support from linux
Date: Tue, 15 Dec 2026 17:16:00 +0000
Message-ID: <20261215171608.2884526-1-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

The motivation to add pinctrl support is restoring the adc/mmc on the
beaglev-fire to qspi, after recent revisions moved it to spi, using
pinctrl. This requires two additional drivers, one for "iomux0" that
determines if peripherals get routed to the fabric or "MSS I/Os", and one
for the remainder of the iomux registers that control which MSS I/O a
feature is routed to and the configuration of that pin.

Since I would be porting the iomux0 driver, I opted to port over the
pic64gx (a sister chip to the polarfire soc) specific driver too since
they required basically the same tweaks. I've got no current user for
this, but I'm sure someone will want it at some point and it was low
hanging fruit.

The dts change to add the pinctrl configs to the dts should appear in
linux 7.5 and arrive in u-boot via the usual manner, I see no reason to
cherry pick it over etc to expedite things. The patch itself is here:
https://patchwork.kernel.org/project/lei-conor/patch/20261208163018.3221072-2-conor@kernel.org/

I've not added a maintainers entry, cos I plan on sending a larger patch
to add explicit coverage for all polarfire soc related drivers.

Cheers,
Conor.

CC: Tim Ouyang <tim609@andestech.com>
CC: Leo Liang <leo.liang@sifive.com>
CC: Yao Zi <me@ziyao.cc>
CC: Tom Rini <trini@konsulko.com>
CC: Conor Dooley <conor.dooley@microchip.com>
CC: Jamie Gibbons <jamie.gibbons@microchip.com>
CC: u-boot@lists.u-boot-project.org

Conor Dooley (5):
  pinctrl: generic: support non-string pins properties
  pinctrl: add pic64gx "gpio2" pinmux driver
  pinctrl: add polarfire soc iomux0 pinmux driver
  pinctrl: add polarfire soc mssio pinctrl driver
  riscv: mpfs: imply pinctrl drivers and subsystem

 arch/riscv/cpu/mpfs/Kconfig                   |   6 +
 board/microchip/mpfs_generic/mpfs_generic.c   |   2 +-
 drivers/pinctrl/Kconfig                       |   1 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/microchip/Kconfig             |  27 +
 drivers/pinctrl/microchip/Makefile            |   5 +
 .../pinctrl/microchip/pinctrl-mpfs-iomux0.c   | 236 +++++++++
 .../pinctrl/microchip/pinctrl-mpfs-mssio.c    | 483 ++++++++++++++++++
 .../pinctrl/microchip/pinctrl-pic64gx-gpio2.c | 309 +++++++++++
 drivers/pinctrl/pinctrl-generic.c             |  21 +-
 10 files changed, 1088 insertions(+), 3 deletions(-)
 create mode 100644 drivers/pinctrl/microchip/Kconfig
 create mode 100644 drivers/pinctrl/microchip/Makefile
 create mode 100644 drivers/pinctrl/microchip/pinctrl-mpfs-iomux0.c
 create mode 100644 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
 create mode 100644 drivers/pinctrl/microchip/pinctrl-pic64gx-gpio2.c

-- 
2.53.0

