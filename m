Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62225606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n+B1Jm9Z;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iq2xCb/+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 278D040DBC;
	Tue, 15 Dec 2026 16:37:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UoWEGQT2PIJU; Tue, 15 Dec 2026 16:37:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6F39240D9B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352647;
	b=am1jpRGXd1WpT0fkdsTKMBzudPlbsBmxcTTLJCdkPMrdbQkeO8stNFte607PWw0XPE0x
	 oNGVOoW+s+Rr+GlIkzdNSu8Qv02e5+N3fd0yDYe1VtByLP8yyQAnNB5NA4C1BB8neiULT
	 PW1Y283+300yFsN0ckGNo2P4ZOqmRxp2AXYIFFuhUnVWdBQe5K1fTfpyA93zMhcmXvK9N
	 7xvRflxCytj3o0U4iQgGe7ply0zbdxFabBRTJm47mJC7luOlVeyS/wbQOy7ovvXn63Tvd
	 9FkFJ5OgM1nhf9Z+LfHB1bTazIxkbU7UL/GrxXeH+tmbQ6xfwe8lCUiRLYSd2wpJIAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352647;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zVFOLszbn31SHIZsfSZIKSGAksgS7EizdjpfdrHdcC4=;
	b=MOOBKwIlfUbswUbt6NUOftWKH684+gCQb4CHjtaMeKrN7ACjAs2kZ/EQW6DxLF0d8rrQ
	 ym7VaI6pcxNbfjmMRs4I7XTnw9+jZ+AvbO0YGvu3yBMdPUcIh5nRlVhpcpIzJuiRf/H5Y
	 qB5RRnzKiWJzENQEtZTMl1VFnXmQtK7PoumMHSrs7YgULErIFXF+PETsjoMXdInm22hFc
	 pS8IbrUConf3P1wE0yWyZyg3zJj9urdcU6OUUeHTdNqJgL6/lw2i75jW7fv1JGKsLtriJ
	 qPa2ZBB0vQyHEQcDP8gmRiOEUuVgh2/tN1kOkpUmdpNJ44V0GE4sMlyKvC4s0KzYjFg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797352647;
	bh=zVFOLszbn31SHIZsfSZIKSGAksgS7EizdjpfdrHdcC4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=n+B1Jm9Zi6tOEegX0n0tlBPgb1tIMtXNyhY5Oq5H8TlOaS2/DSXQMnQdEnX4V6kE4
	 cVRpt5qc/vhtocNLv6LRs6C/azOeWxrvz0fzIJOIItc6FxYKxlFYQMrPfqDDx1gYPO
	 wIlAY1viqytk7GKV0m+3erUAHEqaJsg3eEUy7pqyNjG1EgN0xWuCqr9WR9bR8aP2V4
	 3yqIb/L8VFl6xbIdLp84nK0Ny197U5FACu6IqxiOBjknozlBmfTgdnH79Ps144TOWj
	 SsQZPf+Ci9YI07nOR0JWEOBiP7iirgtlFaN9PxJ6LQJZGaJBH+RpZ/v9NWllBoaCjW
	 0XIpUGj1kxzXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F39240D9B;
	Tue, 15 Dec 2026 16:37:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4572F364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2BE4A60D5C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7TANw93KkuOj for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 16:37:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1B5160C2C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=iq2xCb/+
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1B5160C2C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 16:37:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id B5F314E41953;
 Tue, 15 Dec 2026 16:37:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 88A4A60080;
 Tue, 15 Dec 2026 16:37:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8D20E103C1D33; Tue, 15 Dec 2026 17:37:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797352640; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding; bh=zVFOLszbn31SHIZsfSZIKSGAksgS7EizdjpfdrHdcC4=;
 b=iq2xCb/+u5ro28pwDQ+RVnnl9rn6sUELpqr4Uf9Mt+YkYX9D1P1OCP/dZ9krN7qiLRQ2v6
 YXYJg20exqITmWHtWwxwemftyhVpv1xt2Gmq/sLKKFH/NkdhySpBa9OStz4C0RDpusSDVw
 ENWi1ywgV7Kd/gUOK78xr+9EQmZoYMG+ntZLWTqM53URhTLdhQcdnaQpdOoEM3OQgrwlk7
 zwX1J5RhqFccR1vCIxE/g2C3VZK7WxhDiPx4zXZ3ERBa+z8WQgpCS1cB1ksk8zM0JqceMb
 KT8QTZDbL5GrZOWLKORaH81LgZhtkY7EIw67k0i5G6hKv95jam2KBC3lNF248Q==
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
Subject: [PATCH v2 0/5] arm: octeontx2: Add Marvell CN10K SoC support
Date: Tue, 15 Dec 2026 17:37:08 +0100
Message-ID: <20261215163713.517731-1-maxime.chevallier@bootlin.com>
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

This is V2 of the CN10K introduction series, it's basically a rebase
with the 2 last patches of V1 squashed together, following Tom's
request.

CN10K based on ARM Neoverse N2, and shares some of the Octeon TX2's boot
sequence. The main differences are the platform identification, that's
done based on compatible instead of MIDR registers, and the memory
layour that's slightly different than OTX2.

This series allows reaching a prompt and booting a kernel, but doesn't
include support for networking, which will come later.

This was developped based on the work from Marvell engineers
Naveen Mamindlapalli and Subbaraya Sundeep, who will co-maintain the
CN10K support.

The devicetree comes from TF-A, so we don't have any in this series,
it's passed using a raw pointer to the DT in the x1 register, just like
Octeon TX2 already does today.

This has been tested on CN106, on a crb106-1u board.

Thanks,

Maxime

V2:
 - Squash patches 5 and 6 (board file + defconfig), following Tom's
   comment
 - Rebase on next

V1: https://lore.kernel.org/u-boot/20261209100931.71325-1-maxime.chevallier@bootlin.com/

Maxime Chevallier (5):
  arm: octeontx2: add CN10K SoC support
  arm: octeontx2: Allow using the sysreset reset_cpu() implementation
  arm: octeontx2: map the CN10K shared firmware region
  arm: octeontx2: map the CN10K DRAM as inner shareable
  board: octeontx2: support CN10K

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

