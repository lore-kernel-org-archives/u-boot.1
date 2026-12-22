Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D848606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 14:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zqtLTmvc;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UwqBYaFL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 23DD760879;
	Tue, 22 Dec 2026 14:15:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KCK28tRkhPkH; Tue, 22 Dec 2026 14:15:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72CBF608B7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797948932;
	b=kpMnDF9xxTc49Sgjg+tXiLCNUO9ir4oLlwewn5lmVt64UX5n87YRNY6wh3rlx4WHaIl9
	 83HnyllUA9AMBP0gcOI78kGp/t2omYYWxMENuN71rBd/P2RRDuqisoA9Ec4R6k7WPeUkE
	 MER85KlKAvsABIzDJS6JUkXRxR9vZFjuSHwFfkqNhWmroUbqzlb2I0FeGyddyhwHWlmTD
	 5602LO6fqsjqfxbyz9C51mmH2HFJGiDipa6Azx2saHRno+KUnGXM9UfqT60e8fAE2ZMEU
	 O248hbS5nISfTjej5uVLwenkgnK+ifYUe/MW2URCztbKOOhVPE0PEviujK0Jkz7r+jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797948932;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YG4g2t2gXzpPPAchYwWtAtWCasE6BN0+2nhx5JCZ4iQ=;
	b=GztSz5leLoAg0vNsNLeuMDSfGg9Z7ThrAaK/QOHmarTPlvzm7L2AaCuNKlm6/NFubLxS
	 L9+gh4U0tJT8GnK+kWVtkdBZcvJSeFkWeXGryXEjoIWuwP+7SUVLeAqPg9G6HIOMYJf+O
	 7H5iWWOuuViXZ4XpkTtxIhTE/mzDKjHSfAqijLQEMLe7eg7eyqnvKYcfuiH3cpmDNDLvH
	 mgrQiLqeREM3TtHP9hQmipaGaqfKp1Fqn29qH0G/Al8UASHhX5TzR7WJwZPM494/qp1Ym
	 j9ruCCrIZJyok6tBxwkRJwnYm5wRoT6X13j5RhNIV4Zbq02XChnnbhsn2VhqfqXLbFQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UwqBYaFL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797948932;
	bh=YG4g2t2gXzpPPAchYwWtAtWCasE6BN0+2nhx5JCZ4iQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zqtLTmvc01jBgh5RvJgwMX2PKwypPEAMWP23nneo8wStwB97daFc76dKbs3DXcyYT
	 jTpabJwEZjYQWLsyfBMw5TP+KdsfHNvlSPpsclOhm8x8ztcP7Xm5UU9Cw6cSkOzHWy
	 pGYnJckC1pnrToj5/w93XdErIfkrlA77VNaQRc/B6zdjBNSVMAxEFRNSrZqqBS6ebg
	 nzpPKUR+MOWt1G8IzogVdPxlKOPYcVDgprsN9M555ZKzb/4st4YgDndWqdKk8x1SBJ
	 cnBwKKjOztZakFxbQzcVi8v0dvl1hmM8PydDINfp4y+GWg87p5vTClBp8V0UAkky5n
	 ors7gwaFCMHkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72CBF608B7;
	Tue, 22 Dec 2026 14:15:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F578105
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:15:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0529E608B7
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:15:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XIZRAbWd7s51 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 14:15:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C60C60879
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=UwqBYaFL
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5C60C60879
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 14:15:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id C5CC61A1B11;
 Tue, 22 Dec 2026 14:15:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9106A602E5;
 Tue, 22 Dec 2026 14:15:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 15B7B103C1009; Tue, 22 Dec 2026 15:15:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797948919; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=YG4g2t2gXzpPPAchYwWtAtWCasE6BN0+2nhx5JCZ4iQ=;
 b=UwqBYaFL6PvHr9BYx6N6gArxhGz3+x+JprXJ1AcIAUB2cWGiFt3/F5CrtDlJeWUV7EhHuh
 Nj1gNWCDEk4NEjfeWM7wP8N34zQ2IpjRExpOZj7evF/8VTnfqlgn/8ImSNkLDj8QtBOj9h
 IXT2VyQ2DJ5yhcy+5bhbEzm2TJLyzZWyq/59/TWzpU5DgCwxOSrSd9xKvZevDXnAqCuxRm
 L/9NZgnFoJIBKCKUnLhPp0caET1uY6xGC5+0MJ9ubz1Gup4vYAcq6JmpHgQUnjw1OWupDI
 JO3L0hYt4GRRP2yxHH/sFldonrI75bc+S0TntvJ+AspC5PTmKxVayH62G51HuA==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tom Rini <trini@konsulko.com>, Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>,
 Suneel Garapati <sgarapati@marvell.com>,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
Subject: [PATCH] mtd: spi-nor: macronix: add mx25um51245g
Date: Tue, 22 Dec 2026 15:15:11 +0100
Message-ID: <20261222141512.1520740-1-maxime.chevallier@bootlin.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the mx25um51245g Macronix flash, a Octal SPI NOR flash
with 64MiB of storage. It's the same family as the mx25uw51245g already
supported.

This was tested on Marvell CN10K CRB, however the controller doesn't
support DTR here, so this capability only comes from what the datasheet
says.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/mtd/spi/macronix.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/spi/macronix.c b/drivers/mtd/spi/macronix.c
index 9ca55fc4f99..3676399f47f 100644
--- a/drivers/mtd/spi/macronix.c
+++ b/drivers/mtd/spi/macronix.c
@@ -48,6 +48,7 @@ static const struct flash_info macronix_nor_parts[] = {
 	{ INFO("mx66uw2g345g",   0xc2843c, 0, 64 * 1024, 4096, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
 	{ INFO("mx66um1g45g",    0xc2803b, 0, 64 * 1024, 2048, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
 	{ INFO("mx66uw1g45g",    0xc2813b, 0, 64 * 1024, 2048, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
+	{ INFO("mx25um51245g",   0xc2803a, 0, 64 * 1024, 1024, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
 	{ INFO("mx25uw51245g",   0xc2813a, 0, 64 * 1024, 1024, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
 	{ INFO("mx25uw51345g",   0xc2843a, 0, 64 * 1024, 1024, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
 	{ INFO("mx25um25645g",   0xc28039, 0, 64 * 1024, 512, SECT_4K | SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES) },
-- 
2.56.1

