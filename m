Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB0F606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GpOJA5tR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKT+Kmf/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73C2381E92;
	Sat,  5 Dec 2026 15:58:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pvw2zK0F1mtN; Sat,  5 Dec 2026 15:58:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A803281E9E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486311;
	b=LrZwt+FTsQuGjtk8qRasK9B0Us4fp1dbHE8XgKTC3sWuxAX41mUg9xzEPm/1kcM9+pI3
	 /xod38fH/YDh4DMF4n6QrMkWgY6Xbys8r17r+EIVmcuBIPExZKtUcA1g784pNew+7i3+V
	 1CSy8mSHb3pyHhIZnn0TWVU2zD+srYCS3sgQmNWyi1f6gDjN7orabtMC176El7Wnww7kM
	 Yg0dd1vg4yJzsedxAzVgOuitiKPLQEtQ3SkxLEsoz0hOQv0Sbz1OHhNgP2mNV45cI/pt/
	 kCir+y5LYmznF8V2nDtY1Lg/du7KnXhsifsCwEZRObRIMJVG4zCFKc5d8nZZ61Taleg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qy+GEPvxZR8QePnWS58MwQK8VYwcQltg/+QOMhCLa4E=;
	b=AV0hImVNnMLSS3aqOzBtpTA87wbnTlKTZB64Oyn7H3Jlv5N+j48bZTEolpR2IEqMXfLl
	 8QctO2GZMPZU1hCUXwL08WIwW2JBhTMAGK3aoy+zhqvuLq2r+yj9F7sAT1V1DPPFpwjEZ
	 o4+EeWDxG8UxWlADPpKqtGLk+VonVhAHX8fqFL0iKTjkV75jlenGRwPJDMftdty/LWArb
	 TG6/p25U7MadJIgR9hlG3GdnWLU88BjQoLLX2864mmrsybAS88eK2qp+LkNDmTgvYHOWM
	 qOOGutG9Dz7PVLl4lk4bGIqsEo1qZxmVXyUTzfKU4h+o6vQrQFiuLO0R0Orf4HCwY5g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oKT+Kmf/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486311;
	bh=qy+GEPvxZR8QePnWS58MwQK8VYwcQltg/+QOMhCLa4E=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GpOJA5tRqsykgYSFXuAARZEr2Gdxqo8kFX+EhFj7LBltoQ8HIa3F5L0l4sGUodULS
	 vzPHDZBh/wIIW1+D+Q8A00paDjZyJ9ztChOgiNNPvQoJUWV1cl2OXCJW/soURutGl+
	 4T2QicpOZWLioq9auPB5D6klHdiDuyvcCMA6yPwgVUqkwWOb4o/QelQQy4+QQhEG9h
	 DLdexCxtG8Rf1+Zc6RPhjV9mgHCoyQDYeDC3LWEbF8TzOrutZI11CYh8r1H7mwQONm
	 Dp9x35kdShFFY3t0p12Hg26hqaXxCLsdQSmIh1trxu8bACosSEgXqaLF/3AUWQp2Gx
	 8j2B8Px/Bq71w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A803281E9E;
	Sat,  5 Dec 2026 15:58:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BCE16325
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:14:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AE5D481EE7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:14:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZnnTpGaFehVy for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:14:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1C2081EE1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oKT+Kmf/
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C1C2081EE1
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:14:58 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-491971ac844so1571315f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465696; x=1797070496;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qy+GEPvxZR8QePnWS58MwQK8VYwcQltg/+QOMhCLa4E=;
 b=oKT+Kmf/j35K6vA0h942aVbC9z0Ch6Y/kNWfjdukBrCpK1qSTOpH4exisAee+83XqA
 qElquc5MBWVIpD25+/ytA4A4/XYM3SgJSMJFGNwPo0rdrlqWEuJcRXDaRv4ox+Qf0TXO
 VJs81SW/9L5XGDARvg8X+Xqe0TgWD3N+3qAEylSCFn45kpgyu9hwJ7gGhQ9hlZ+SOP1G
 3EumkD/bK1xlqm2pE9DU1I1rG+Ta8MigqNnoTuUuCuSSkC31/r6pr7wDRzd1pAFIuggJ
 /JpXEzbaO/5y9kf5/xGf0TNoTBLiYuIMyw56AjEP5LZRFqCG/7Dv87Br6X+bFsIo2B5C
 CkrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465696; x=1797070496;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qy+GEPvxZR8QePnWS58MwQK8VYwcQltg/+QOMhCLa4E=;
 b=O7wFj7Qhad6SCcRZOS6JTuvG3iGlrZ25KXxnAJDnP/v+XHmQfx26ZvkyMxUUVuy5b3
 Gn2iFaJs1fJjpNw/syS9Tcnsxv4YskZ+GRV16rVYQUxRetG8C78oftiCE8ZdThBB5fef
 g+6Jxz1Mbyz5s4T07vhQFUAiz3jiXVHdyyAyuNaoK42CId7z4ylHhdq0HbnXVLEzZ3X7
 Ba7xP4G3AABxYku+lI/34Xz0YDypRC51zcnJ6NG8BAPX7iGXEYDroca8EDf+V7GdPucU
 HN901V5puyyYIXfOA1M//bXPtnfJY8Kffhl5g7Aff0MpD+K/DCWyOGR0we02MPQ3iYV1
 J6tg==
X-Gm-Message-State: AB4q+uFcUre/OgQKyRQC5dkm3SN1ecE5cAxwZjigB9zhi9j/lGxx23+c
 YfEWJ1EZ9KGVVDEO/x8n27zMFHmX4DO68ph3uYXS6a5b1JYt7V8U2uqS
X-Gm-Gg: AZFdTZfVmjZArb45GvHQDVyIX1EaEeFMJ/mEHWYO1qmo06GjCKTSY3wDKzAcqRlOC16
 6cm9LiZLk2vIIwlwvuMbL9OuB76oXi8leFzLZqYJWVRxSUm5dqLXo+AXj4VGQfS3l1V+ZtRxwu7
 6aYV+0ktYrU/uwKWjw3S4jK0N5C8N2W75i/Kgrg0Ea+39Vpd8dH9LSMbs+XOtLATLqSuIhovSrl
 +JAICtEf7K2X5Yf/Y8c+x1VZLDPMSmVt93GTtSQkrFrdoMICz1+0P60sm37N+OCAWXACfYK6TlH
 pqDT9KJolZbRGggKyRaz1e42VI4FA1mTex/qemBTc5RorHGP2LcCiL6o4aPcp4YfyGC1Y8zVVkk
 s5+TYdu0rICyzPxQjdjIso/f+cg00etkYPiO8+C2/thCPY91F5CC/gOGh6eCWp5TlKYvSRp3LFk
 NO8MW0dKnL7RGEG/SjYFWq6RRfhYMynYc1PFsqIztlwPESrP86m2Bn7orcAqFuW5IOkLxzpuySi
 AQseQcg8TuEK5FZhxt8JhEuzEs+cEOXwvZkxhmlCG+JBs9ha81ZR7gBIUIu+iDFwc3zSE876pdI
 /nxv/25k8NDvjlKSgGGnPP03itxa3knKCOQntA==
X-Received: by 2002:a05:6000:2413:b0:498:a72d:c097 with SMTP id
 ffacd0b85a97d-4d1e8cc3678mr9742414f8f.19.1796465696217; 
 Sat, 05 Dec 2026 02:14:56 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.14.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:14:55 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Subject: [PATCH 00/11] NAND boot and SLC mode for the NextThing Co. CHIP
Date: Sat, 05 Dec 2026 10:14:35 +0000
Message-Id: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2N0YrCMBBFf6Xk2SxJ2kw3RcT/WHyYpBMdsVGbV
 gTx3ze2y75cOHA55yUyjUxZdNVLjPTgzNdUQG8qEU6YjiS5LyyMMqCNamQ48U0mTL0Eb8BC6xT
 VVpT/baTIz8X1c1g5z/5MYfoI/h4j3ecSmdabGChnXCJdtf1v5Dk9eY0sRvnQUkn/3USoUdvoz
 f44IF++wnXYfcQeM8kCA09dZZ2JtXKujRB645qAqkFHEJWCMq0F64JCLQ7v9y+oYoJiAAEAAA=
 =
X-Change-ID: 20261204-chip-nand-6b2656790e35
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=3990;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=KWhcmNkVzudDnBqr3aKTfIebiVjz2krAN1A7w2iMDfo=;
 b=Vdi4Hbw1PTqiN6BvroBOCSc/zfIvFkVTHE99Sz+Lv0XIxAqfhbFKsNAt0svEczSqTlCh1GVuG
 YtlHDfM1HzjAcHViJVR4WClA1867Gd7XrwSHUuWJhS4o0m20fyUu6Yj
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello there,

this series lets the NextThing Co. CHIP (Allwinner R8) boot from its
MLC NAND with mainline U-Boot, reading a UBI that Linux keeps in SLC
mode, and lets a U-Boot loaded over FEL flash such a UBI with
fastboot, the way NextThing Co.'s tools did.

It adds "nand-ecc-maximize" to the sunxi driver, page pairing schemes
and the "distance 3" scheme, the setup of the two MLC chips the CHIP
shipped with, and SLC emulation for MTD partitions, all following
Linux: reads always, erase and writes behind a new option meant for a
flashing U-Boot. fastboot then flashes SLC partitions through their
SLC device. The last three patches enable it all on the CHIP, the
very last one with a bad block table on flash, shared with Linux.

It goes on top of my sunxi NAND fixes series: without "Read
ECC status before OOB" U-Boot can't mount a UBIFS on this NAND, and
without the SPL fix it can't boot from it. Flashing a sparse image
with 16 KiB pages also needs the image-sparse fix from my fastboot
NAND series.

The NAND node lives in sun5i-r8-chip-u-boot.dtsi until the Linux
device tree has one. The Toshiba TC58TEG5DCLTA00 support is a port
from Linux that I couldn't test: my CHIP has the Hynix NAND.

How these were made: I developed them with an LLM coding assistant
(Claude). It wrote most of the code and the commit messages, and ran
the builds and the tests on my CHIP, over its serial console and FEL,
under my direction. I decided what to change, reviewed the patches
and the results, and I'm responsible for them, hence my
Signed-off-by. U-Boot has no rule on this yet, so I followed Linux's
Documentation/process/generated-content.rst and say it here rather
than in an Assisted-by: trailer, which U-Boot's checkpatch doesn't
know.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Filippo Falezza (11):
      mtd: rawnand: sunxi: Support nand-ecc-maximize
      mtd: Add page pairing scheme support
      mtd: rawnand: Add the distance-3 pairing scheme
      mtd: rawnand: hynix: Add H27UCG8T2ETR-BC init
      mtd: rawnand: toshiba: Add TC58TEG5DCLTA00 init
      mtd: Add read-only SLC emulation for partitions
      mtd: Add optional SLC writes for partitions
      fastboot: nand: Flash SLC partitions in SLC mode
      arm: dts: sun5i-r8-chip: Enable NAND controller
      configs: CHIP: Enable raw NAND and UBI
      arm: dts: sun5i-r8-chip: Keep the BBT on flash

 arch/arm/dts/sun5i-r8-chip-u-boot.dtsi |  37 +++++
 board/sunxi/MAINTAINERS                |   1 +
 cmd/mtdparts.c                         |   7 +
 configs/CHIP_defconfig                 |  13 ++
 drivers/fastboot/fb_nand.c             |  35 ++++-
 drivers/mtd/Kconfig                    |  13 ++
 drivers/mtd/mtdcore.c                  | 107 ++++++++++++++
 drivers/mtd/mtdpart.c                  | 261 ++++++++++++++++++++++++++++++++-
 drivers/mtd/nand/raw/nand_base.c       |  63 ++++++++
 drivers/mtd/nand/raw/nand_hynix.c      |  26 ++++
 drivers/mtd/nand/raw/nand_toshiba.c    |  13 ++
 drivers/mtd/nand/raw/sunxi_nand.c      |  74 ++++++++++
 drivers/mtd/nand/raw/sunxi_nand.h      |   3 +
 include/linux/mtd/mtd.h                | 112 ++++++++++++++
 include/linux/mtd/partitions.h         |   1 +
 include/linux/mtd/rawnand.h            |   3 +
 include/mtd/mtd-abi.h                  |   1 +
 17 files changed, 767 insertions(+), 3 deletions(-)
---
base-commit: 592f30997f6cd294ca04a9e6f0066f075659c0a1
change-id: 20261204-chip-nand-6b2656790e35
prerequisite-message-id: <20261204-sunxi-nand-fixes-v1-0-b84f63a15fb2@gmail.com>
prerequisite-patch-id: eeeba4832c5d82841194ed7b6e95bebd5945f1b6
prerequisite-patch-id: 18acb7b0edd4b04832ef4157eabc96cfb7661d2d
prerequisite-patch-id: cb3d99385bc6be0311b8f06c10f3cba2bc67ea9f
prerequisite-patch-id: 4f97b66fbb71fdb443045466cc4036ec21d088ab
prerequisite-patch-id: 82ab04dccfa7fe8a8d13573a59fbc6698baf2ce5

Best regards,
--  
Filippo Falezza <effeffe99@gmail.com>

