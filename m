Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1819606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 15:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bMfRc7Q0;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ehonVF+2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE0DB807EB;
	Mon, 30 Nov 2026 15:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JnQhFMnQA0md; Mon, 30 Nov 2026 15:23:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C223580780
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796052238;
	b=gOSnoAO/ZVrM1hf9u0Eq283SAWzUUGicWL6n0/J+ZxEEHtke4+xmrEMVR94+Ze2D54tz
	 5fupgQBbH8qB7pae6qKF58mSD5auFcwkt6NpL41t1OaeCP/yJvcEHm7oqOmBzcLkbOiLo
	 3buznoeVX/X8rT+uDPz0cZcvqAtiUhsjL/4IpA3wieISxjstHqL1aERzEbXlhrBsW68fr
	 TCMkQk8l7g12p5XdmU+G4GO/bnYjHFs11mbr+s/+qy05UWU5m616Po17U+/ckhkptSrGW
	 egIY5V9WAMV4Wvzl+bH1hm0E29Lap/BUuvr46UIR2JYDS+MwRNgC+++mjud2YK1TBQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796052238;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UaL27pAMbU/oJCqxjZ2GL/kMyEnwprxOd/+cK8Vx/t4=;
	b=XYRWmgEsKqGVuG9PpwHPOrgSK2Ar1j5Dd4f1Se5+zWiRNzj0GBtaffYmm/EHT8GAO/v8
	 37oUmBmSxIS9ui6e39XpTwiYoGon3q0J+KdxQKOdiu4mM5n4UX6Eqmy7Fht2mtHLnTEj0
	 j3yUxTDFnDiI/castTkL9+VPT5S8iU5xEYVFDorZhd8Pgrv3iHoYG3QHuG2/rPp5u87Qp
	 oxFPEo32q/VORPxoFL9ZsayIt5bbt/XJoIr4sec0b72ahkRbD59TMIy9oZ1cgUIl1GGbX
	 ELq+pIl7Hk2eugErlhJIcyk9pASG83YJpilAX9e1cmTFQZP0N4RjV3uylzTRkTejP4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796052237;
	bh=UaL27pAMbU/oJCqxjZ2GL/kMyEnwprxOd/+cK8Vx/t4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bMfRc7Q0BOllfPWTn+B/giIVBXrtjWl3mMWWLqU59japtnKvChZzLJLLK5ZtLjdsM
	 8B7Q2VBp2FhLAl09hztXZaJAufGKlTWwZmwWEl8jHwirU2oipD4slge6htZGEtU/B1
	 9Nke6imt9xxCLNtDcdbeXOPQVG+U+IfVchMqCqhdOx+1O/4WUnpgH4K+4C0PbYAcpj
	 IFfgjzLVuZMPJ6hH6eyUrrJo4Q8Fnwh2fgnWtUb4WGjFgOZKwzY7XtMB/FhL79fWHu
	 WjI24CZ8qZ3qUB0gFaQ1wsRGAfl6vkknHMOp8SeJvS1Bo6WiUiATaF4Ohnhu3VDt+w
	 o7+vE/UWLBgYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C223580780;
	Mon, 30 Nov 2026 15:23:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E11A6373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:23:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C638B405E2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:23:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TuieV7Ct8ETu for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 15:23:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 694AE405D8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=80.241.56.152
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.152;
 helo=mout-p-102.mailbox.org; envelope-from=marek.vasut+renesas@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=ehonVF+2
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 694AE405D8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 15:23:53 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jdSTy0Hr5zKqVh;
 Mon, 30 Nov 2026 16:23:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796052230;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=UaL27pAMbU/oJCqxjZ2GL/kMyEnwprxOd/+cK8Vx/t4=;
 b=ehonVF+2LbnGf9/VZaWMOnIgK5yItDAMF2bu3czbB/PjnfpEb2ywZhTKTs9wtcxo3bVdQo
 YcicLT1vFFuekktrWduecyuZuCPB7NiZBwRoo/t9TNZMtRNuveZVAbphIv40NzD6YvBH/d
 OPY1wzTG8r91zVFb8dSK3qvL2saEYyKhA93Th0o9o7NinInTGAvcvLBZ26Thf2tV56uoI6
 Zvg/EyHjtwXRLf7gT6nqbMNKXVnohvVHfwZqGpnpUy/fUbw3ChmB9jfCnw3OCjZ/rnlKw6
 lmJgJgjuzFK27gzpQHh210133ITv+3O1P6r6rAk3DFBbdV74nXw3blabY7aqsw==
From: Marek Vasut <marek.vasut+renesas@mailbox.org>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>
Subject: [PULL] u-boot-sh/main
Date: Mon, 30 Nov 2026 16:22:45 +0100
Message-ID: <20261130152341.138376-1-marek.vasut+renesas@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 31ecd92b36c40b3e709
X-MBO-RS-META: tycfythqczkz3gedrf8trffe7z7sxq44
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yet another new firmware v4.40 support, since it got validated,
and a fix for ECC carveouts on X5H Ironhide.

The following changes since commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d:

  Azure: Move Qualcomm boards out of aarch64 catch all builds (2026-11-27 10:52:43 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-sh.git main

for you to fetch changes up to b7738ab2d0d468e9a6324714fdaa8097dfe48173:

  power: domain: renesas-r8a78000: Add SDK SCP 4.40 map (2026-11-30 11:12:02 +0100)

----------------------------------------------------------------
Marek Vasut (3):
      arm64: dts: renesas: ironhide: Drop stale ECC reserved memory nodes
      clk: renesas: Add SDK SCP 4.40 map to Renesas R-Car R8A78000 X5H CPG clock driver
      power: domain: renesas-r8a78000: Add SDK SCP 4.40 map

 arch/arm/dts/r8a78000-ironhide-u-boot.dtsi           | 3 +++
 drivers/clk/renesas/r8a78000-cpg.c                   | 4 +++-
 drivers/power/domain/renesas-r8a78000-power-domain.c | 4 +++-
 3 files changed, 9 insertions(+), 2 deletions(-)
