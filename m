Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A268606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=I8JJ8q/1;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=BMZ+2vQc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 550BB80B86;
	Wed,  9 Dec 2026 10:09:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fNYTfHzcIM3m; Wed,  9 Dec 2026 10:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 34D4A8111F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810986;
	b=U5sqUCeV4Yv6R/g6HV1IgmEZMYBgpTsRIoVhgOB2EBSY3C14m8W/CzdleUtC/6FVqEWL
	 8Cw1+HUw7iFp14LOuUhZ06ZzDmYvlmATJZ8ijvUXSVOUPBBI4ofRszP3mb/bejJXtVh5y
	 +h1ttSimQZiYV5tUBxgKs3lbVi+/L1zE26jVgVtfGZBxPBcgnMhlOkG2w2aHAg65GWgTn
	 4LcwCxoyhxukFOq0rb1T9M9G77O/6qCKwIKlZYpOcFRFmUnPkJBU+3Cjx2svR4tJGke9J
	 evPvBWE1uPSzwnargZnboihH5a2vSEG+h0l1ldOi216fByAbMQgwiQKDA/iaKmhGJ9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810986;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=krPZxULW7t7HKAQvmAtQ8JeEuJzOf24Hb7erPftYG6w=;
	b=NeoNkT9gdSSgJ4jmw6KFzCkHIAk0yzkxqNFXSe1/rGzSD4nLLodZPGBBXLRSqPN1zkfE
	 i805fBAkJ2XeIoMhJGeIyeEGRlDfOsgT0qUIjPz2+R8vOJj7XlRnpQM4ezFJe0bPaz0Vj
	 b8LNtj3Bo2j57REaOuacJVDyiHuyC+Ufm2x1QHrQ2b6QG9vX+ZB4I+rJgSBuiPCLqIdib
	 khW/eT96AjfZG+7xjSnVQ27llQR392yS6TefmhqgDX6L35Rk/vFoKUUMA+4+noRf6gfnP
	 /CHItPWlNFcig67pmktNNS2oO1QedEN6jIHerOvDbdLfYOb6fp0ZIbcesWMh/kleclw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796810986;
	bh=krPZxULW7t7HKAQvmAtQ8JeEuJzOf24Hb7erPftYG6w=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=I8JJ8q/1KG4yf6GqhzW8LDc/DJk222nYDR6s3AOy5erarzBo3Z3kCmxHAahTAUIdF
	 iK95PwxT9HqSU63Ut5BC+gmIcDCQjmPukHoAxScyxpL60GYpoYZDMj4vjYmVEqV7FU
	 RXwhk6EdoWKGsRTey+YKcDEaU1tRGXmX1I6T4oNCnrU+bVsB/BQvkP6JKDZxbPHnwv
	 xglAbTCkaVpMQ0caEWgMc73UIjT8XQFMnaomPVJ5NJGw6Ari7MYQxubS0AupBPMHFg
	 YVNJEf+Y6AbEN6yuKRd6BwjFdB1SkzlQIXT10kZ6aHo23znoGhcfYZyWV/2e4fJDSQ
	 xdu6rVed6p8iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34D4A8111F;
	Wed,  9 Dec 2026 10:09:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 223D59E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0743E400EA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D4MLLAkb3HZ9 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:09:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AC3B140076
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=BMZ+2vQc
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AC3B140076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 2F9C14E41921;
 Wed,  9 Dec 2026 10:09:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D984B601DE;
 Wed,  9 Dec 2026 10:09:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6934911ED051C; Wed, 09 Dec 2026 11:09:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796810977; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=krPZxULW7t7HKAQvmAtQ8JeEuJzOf24Hb7erPftYG6w=;
 b=BMZ+2vQc5XLYkqNTTGa/Ma7D5q5DLTGmp2w/nIMNPXO2I3kxzJAHTkRraes7VlldarW6ug
 WwsxS+0ZWzqdRBVUUvtQ2sryK2zjG8Q28aNOluLgwr6fAr8JLQrIMkNvvMgWa8D63n2sBZ
 FR+hdBuGA67Ju5QhYT4e70bUylSXTy1eIGUmjODSNdqFlU4QbzmUrP5z6RLIIA5EjV4Rub
 yMhQCDUeFlkXLs3Mj2u2aQ22ibxGiUMsOkAE1kgozC1Hh0jHC2CzQn0irawNx0P68jM+2B
 CaLOQ5cGjYYpCbzIoHh90MD/0puX8B4sjw3UwGslMCEpAKt5lvXu/QFqMl2+mg==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aaron Williams <awilliams@marvell.com>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, sgoutham@marvell.com,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
Subject: [PATCH 0/6] arm: octeontx2: Add Marvell CN10K SoC support
Date: Wed,  9 Dec 2026 11:09:24 +0100
Message-ID: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series introduces support for the Marvell CN10K series of SoCs.
It's based on ARM Neoverse N2, and shares some of the Octeon TX2's boot
sequence. The main differences are the platform identification, that's
done based on compatible instead of MIDR registers, and the memory
layour that's slightly different than OTX2.

This series allows reaching a prompt and booting a kernel, but doesn't
include support for networking, which will come later.

This was developped based on the work from Marvell engineers
Naveen Mamindlapalli and Subbaraya Sundeep, who will co-maintain the
CN10K support.

The devicetree comes from TF-A, so we don't have any in this series.

This has been tested on CN106, on a crb106-1u board.

Thanks,

Maxime

Maxime Chevallier (6):
  arm: octeontx2: add CN10K SoC support
  arm: octeontx2: Allow using the sysreset reset_cpu() implementation
  arm: octeontx2: map the CN10K shared firmware region
  arm: octeontx2: map the CN10K DRAM as inner shareable
  board: octeontx2: support CN10K
  configs: add octeontx2_cn10k_defconfig

 arch/arm/include/asm/arch-octeontx2/soc.h | 11 +++++++++
 arch/arm/mach-octeontx2/Kconfig           |  3 +++
 arch/arm/mach-octeontx2/cpu.c             | 21 ++++++++++++++--
 board/Marvell/octeontx2/Kconfig           |  2 +-
 board/Marvell/octeontx2/MAINTAINERS       |  7 ++++++
 board/Marvell/octeontx2/board.c           |  4 ++++
 board/Marvell/octeontx2/soc-utils.c       | 28 ++++++++++++++++++++++
 configs/octeontx2_cn10k_defconfig         | 29 +++++++++++++++++++++++
 8 files changed, 102 insertions(+), 3 deletions(-)
 create mode 100644 configs/octeontx2_cn10k_defconfig

-- 
2.56.1

