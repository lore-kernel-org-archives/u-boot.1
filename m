Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E29606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=egD7vPCn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4C5Nu+S
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1577F80F88;
	Wed, 16 Dec 2026 08:35:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwFTj7vPAZ56; Wed, 16 Dec 2026 08:35:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 04EA182011
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410118;
	b=NLSubxLhE8T22y2D5awwOPA/eHfLNIP0qVIDTaBNmNozMhcVsVFhfNdJWq1A06MNt+Sr
	 eLF8LeMEYmo5Y7ojFaEAu+MVL68LhrNLajoAhtz66bFw/nDKxzCQ3GFHJEuc+biKeOUvF
	 awNZwnbLmwBBtkmckon9w0tpj0Ikx3Vu3Ih2H19MPm4iOjAtoghXMLA7qouXA5tvkG2k6
	 wmZvDbJKdUi1eUbcYn3FAyope8KAvltcKeRVsDU4T05TZdHhzhl1brLg42n4Z4By6WIhE
	 XLUgFO3azT4lUSUwzHhrlL1PHGBj3BXyewTSL38unvbQsCBtIX5zSqCV9e+ZJqGIuJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410118;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DrHfStFqjd0OeXmJu3jR882kK0c5CpXJSb7+dtitydM=;
	b=WZuS1/E+Sq2oSSIFqETAYyUwJMKdTqoL6vQCpqez8GfNRQyaQZT8YrgJMWY0tNygGtJm
	 55Hcp+rKmP1sX4Q2t0KacoQZZ+Z7Xl7xlIxw8RUTm8jeYDaxlZBKgq6VhR7oO09FlY7jN
	 HjiJV7zDeXygdSYchQolShF279i/3TXJ3aZq5ozpxabVJzPWlDsUBuuiA8QQCs0y8fXfI
	 gbAZhf6BL37pRkRbDnNZ7voB88/lc1kW1axXkSxIiaSZcx1f6QqD+Y4EYchwU1dL7OaTP
	 bI+efrgP8FPxQ2CJif/8p2IiktGEFFhhS1GOo+VBKXEoCfL2TH9uvfAN6Wi0wLNHytQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410118;
	bh=DrHfStFqjd0OeXmJu3jR882kK0c5CpXJSb7+dtitydM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=egD7vPCnD8vvxQLpngbXYi/DBojva9xeWDWI9Mo31xjj3vIGJ0vZMv7JkVjr6yqWS
	 LnfByJj+sRkpLjlnnXObqkVgaDrYFZnW1hpggOBNqxKDVNRNwphzMHGUnHgIp8bTPh
	 oiHG47k3OWxONNfWzIX6Zx0LEGCPHRKD1sWo3P1cF/6BzMCJpCKJGEssP3RhXkAFXo
	 CfFjb5jHzwHvhqXSRna4MK0VYXyO2zFWsZnQiKBlnrR/C2wrkKZ2rNrabZyp3vJG0M
	 MXm8qjtf/nRI14A02vHF7wrCfSQqxcPYLy9kKa+HISvkzjxzBdjb6aqfH9rNdetSjo
	 9sVJ3LZXHUrGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04EA182011;
	Wed, 16 Dec 2026 08:35:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A446D7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7B7E340EC5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gtPy5k2oe5D6 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2231B40E94
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=H4C5Nu+S
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2231B40E94
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:14 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso1051050f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410113; x=1798014913;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DrHfStFqjd0OeXmJu3jR882kK0c5CpXJSb7+dtitydM=;
 b=H4C5Nu+SBz01c5Pz5kE3jSlOnYcPPr+vJXgSfO8md44VI6kF1FnM3aoxrcdtwhzRi5
 g+G1hNLYwd4kdV7LH9j7wFluO4xGz51krxNSKQC9cVxzRhqh9WFI0rbY2K5BIyFRx9KB
 0Z7NtEOZx4SbhHJ7ZbzEpC2asRzjpH6+MTyCjahYJNt8Ot8tlsmpqPi6vhXNI0E2JOy0
 4t9wIh4e53ASyUzz5LhIY1jOaWH7MRfENDLfRu5o+uFhZixi5dqBB2HFQLLQHLz9Ek9n
 CILjiHkGYPAA4gJsUtOtrD3wDRAWid8rrUJMl1zVQXqQC6a8zqmswRyhaQf14yBwDHgR
 7BTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410113; x=1798014913;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DrHfStFqjd0OeXmJu3jR882kK0c5CpXJSb7+dtitydM=;
 b=DK3actYGd2f99PWvOzPF00fXmLTNI7xKt3XnlvcReMt2q6cOeEmagJ4nLheYZZM2DG
 0ivuFneNHsxSCcNx0T5FgZQIdqvxxRmixzDeZ41lCHZaASif9e96PpfZVPUV/V2pABgy
 dhIWsSGRVccgR002Tyd1ReC3WlV7loXa/sObBcllP2Dn5+/L8q4bwCzMcIhgryApfMWA
 2zOrMo7T5vZlomPf19PVYz5rWRt6dKWiKbyIbegslumv0aZeaEqm0fwRfWqRhESV9nZn
 pa21EiHuuEdjnoInPzXEF8y3Csn9HLQ6xIEDZsUcoy9U2z8rYse5vvts8dpwFAeNPuJQ
 691Q==
X-Gm-Message-State: AB4q+uFHgFKSxfPTFTuxWT+Ic4dyeUcwfaRMWXg3AbHb5ptGQzvWD1Py
 MFREcJBKHaZb54hfJZIaCStHqhaC0FaYaaZH2wcmrPccYmCig/D94mGil6DjYolka80=
X-Gm-Gg: AZFdTZd6FGGZZZeCH6V5k853L0JuqVEQRC0h5gyRRYUL/FdOo/RSoI3QoFBUE3/qYk3
 56bfgplECHB8G7ZHJs8EQMB8m5lNLzS3Xm7LBVXrguRGB/QuQE3aw+llgjf9tL+M2LhbgD2E5dE
 O2ToOxlnwuT6jM5vPYHt186qHj1QuSYNHicErPwVPGplGHcVhaAh2XR79UufNx05gdKfZ7ZLRb5
 RJKGLVhhXv5nXoXV7qaRIEokhLzTezAxfvoxbrGqvTBTymsAVUKs/mPswoTCmnDkYDYhQTj9XXG
 ZdR/j3ANjLp/NpmeYxVHVONNYgwufKNRpshCdbbp/MzTRt4uItJTGtGDl/keMGR/QgwG8SiIYYN
 gkW88jBs0GvZB8l/txTDoxEGOcLISKi/WwqvAI89vUt8qVOhE5Pc3e/mA000pl9ND1WhBgLawSb
 ak5jvMDcOYAm84evLVDLNdAoNL+GQldf1ByOMNEbj9YPcukrw3YwwIO9t0grvgsqDpZrzUVyG2L
 0A6k0ebXrN/vZoPvDEWUurizqJym76GyVOxYWhC6isXzUcgs70g88SMlxSIPJ4kttGPJC7KVywj
 xh3btIwfrfJrBwtEj7H8G5GDz6SwZOFxTLf4cSxakShdw3X3/MHxWVGo/XU6SGApqOPeW7QfQn/
 WLE+WA6HWq2mKfuMh3s302/R0cDbyum82OgWxE5JRrpWe/hFLFjIrS8wUGH9wOiZO8VDW/jU=
X-Received: by 2002:a5d:584d:0:b0:4e2:b53c:87b9 with SMTP id
 ffacd0b85a97d-4ea7da89092mr2864363f8f.25.1797410112573; 
 Wed, 16 Dec 2026 00:35:12 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:12 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v4 00/13] powerpc: Enable LTO on mpc85xx
Date: Wed, 16 Dec 2026 10:34:55 +0200
Message-ID: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series allows LTO on mpc85xx and enables it for the CZ.NIC
Turris 1.x. The Turris NOR image is limited to 768 KiB. LTO, together
with dropping NVMe and SCSI from the NOR build, makes room for the ubi
command and the BCH ECC code required by the NAND.

v4 is based on next, which has the series "Avoid 64-bit divisions that
need __udivdi3() or __umoddi3()" [1] and "Makefile: Set LTO_ENABLE
before including config.mk" [2], needed by patch 6.

The series consists of:

1-2. PowerPC global data:
- Drop an unused SPL copy of gd.
- Make the global data pointer LTO-safe.

3-4. PowerPC private libgcc:
- Add GCC's out-of-line register save and restore routines from Linux.
- Select the private libgcc for mpc85xx LTO builds, as the LTO link
  puts it inside --whole-archive, where a toolchain libgcc does not
  link.

5-8. mpc85xx LTO support:
- Discard the LTO keep-syms section and its fixups.
- Drop -ffunction-sections and -fdata-sections with LTO, as 32-bit ARM
  does.
- Allow CONFIG_LTO=y on mpc85xx.
- Pass the make jobserver to xPL links, as GCC 12's lto-wrapper
  requires.

9-13. Turris 1.x:
- Enable LTO.
- Select the BCH ECC code required by the NAND.
- Make the NVMe and SCSI boot targets conditional.
- Add the ubi command to the NOR build.
- Put the OTP MAC addresses and serial number into the kernel device
  tree also after the environment has been reset.

Patch 10 fixes NAND probing, which hits BUG() without the BCH ECC code.
Without LTO, that code would grow the turris_1x_sdcard u-boot.bin to
1055339 bytes, more than the 1 MiB that its SPL loads from the card.
The build does not catch this. Patch 9 therefore enables LTO first, so
that no step of the series gives an SD card image that is too large.

With Debian's GCC 14.2, turris_1x_nor's u-boot-nodtb.bin shrinks from
752448 to 751208 bytes while gaining LTO, BCH ECC and the ubi command
and dropping NVMe and SCSI. The turris_1x_sdcard u-boot.bin shrinks
from 1045827 to 992451 bytes.

All 68 PowerPC defconfigs build, and all 56 mpc85xx defconfigs link
with CONFIG_LTO=y. There are fewer than in v3 because next has removed
boards. No .discard* section or zero fixup entry remains. test.py on
qemu-ppce500 gives the same results as on next, with and without LTO.
With the kernel.org GCC 14.2 used by CI, both Turris LTO builds fit.
With Debian's GCC 12.2 and make 4.3 in a Debian bookworm container,
the Turris SD card SPL links at -j8 only with patch 8.

v2 was boot-tested on a Turris 1.1 from NOR and SD card. Its NOR build
also booted OpenWrt from a kernel in a UBI volume on NAND, and Linux
received the OTP MAC addresses and serial number even after
"env default -a". With the SD card build, ethaddr and serial# values
set in the environment were preserved. On an earlier next with the
64-bit division series applied, U-Boot from the SD card build of this
series started on the same board and loaded files from btrfs. Against
v3, the code of v4 only drops the 64-bit division patch and the
T104xRDB hunk of patch 2.

Changes in v4:
- Rebase onto next. Drop "powerpc: lib: Add 64-bit division to the
  private libgcc", as the callers avoid these divisions now [1].
- Patch 2: drop the T104xRDB hunk, as next no longer has that board.
- Patch 4: no longer mention the 64-bit divisions.
- Patches 9 and 10: the SD card build without LTO fits into 1 MiB on
  next now, so say that the BCH code is what would not fit.
- Measure the sizes again.

Changes in v3:
- Based on next, which has the generic LTO fixes v2 depended on.
- "powerpc: lib: Add 64-bit division to the private libgcc": name
  lib/div64.c as the source more clearly and explain why the high word
  is only divided first when the divisor fits into 32 bits, as Bradley
  Morgan asked.
- "powerpc: Drop -ffunction-sections and -fdata-sections with LTO":
  compare with 32-bit ARM, as ARM64 keeps both flags with LTO.
- Collect Bradley's Reviewed-by tags.
- Measure the sizes again on next.

Changes in v2:
- Based on main.
- Replace "Makefile: Link a toolchain libgcc outside --whole-archive
  with LTO" with three patches that make the private libgcc work for
  mpc85xx LTO builds.
- Add "powerpc: Drop -ffunction-sections and -fdata-sections with LTO".
- Send "Makefile: Skip undefined symbols in keep-syms-lto.c" and
  "Makefile: Pass -static to the LTO link" separately.
- Explain in "configs: turris_1x: Enable LTO" that the SD card image
  already exceeds 1 MiB without BCH ECC.
- Shorten the commit messages of "powerpc: mpc85xx: Discard LTO
  keep-syms sections" and "xpl: Pass the make jobserver to the xPL
  link".
- Keep Marek Mojík's Reviewed-by from v1. His Tested-by is not carried
  over because the images have changed.

[1] https://lore.kernel.org/u-boot/20261125124259.95636-1-pepe.schlehofer@gmail.com/
[2] commit 5f3bcac3f7f9 ("Makefile: Set LTO_ENABLE before including config.mk")
v3: https://lore.kernel.org/u-boot/20261119133310.22732-1-pepe.schlehofer@gmail.com/
v2: https://lore.kernel.org/u-boot/20261018083516.49229-1-pepe.schlehofer@gmail.com/
v1: https://lore.kernel.org/u-boot/20260928110434.70686-1-pepe.schlehofer@gmail.com/

Josef Schlehofer (13):
  board: nxp: p1_p2_rdb_pc, p1010rdb: Drop unused SPL gd copy
  powerpc: Make the global data pointer LTO safe
  powerpc: lib: Add GPR save and restore routines to the private libgcc
  powerpc: mpc85xx: Use the private libgcc with LTO
  powerpc: mpc85xx: Discard LTO keep-syms sections
  powerpc: Drop -ffunction-sections and -fdata-sections with LTO
  powerpc: mpc85xx: Allow LTO
  xpl: Pass the make jobserver to the xPL link
  configs: turris_1x: Enable LTO
  mtd: rawnand: fsl_elbc: Select NAND_ECC_BCH
  board: CZ.NIC: turris_1x: Make NVMe and SCSI boot targets conditional
  configs: turris_1x_nor: Enable CMD_UBI, drop NVMe and SCSI
  board: CZ.NIC: turris_1x: Fix up MACs and serial number from OTP

 arch/powerpc/Kconfig                      |   2 +
 arch/powerpc/config.mk                    |   8 +-
 arch/powerpc/cpu/mpc83xx/cpu_init.c       |   3 +-
 arch/powerpc/cpu/mpc83xx/spl_minimal.c    |   3 +-
 arch/powerpc/cpu/mpc85xx/cpu_init_early.c |   3 +-
 arch/powerpc/cpu/mpc85xx/u-boot-spl.lds   |  11 +-
 arch/powerpc/cpu/mpc85xx/u-boot.lds       |  11 +-
 arch/powerpc/include/asm/global_data.h    |  30 +++
 arch/powerpc/lib/Makefile                 |   4 +-
 arch/powerpc/lib/crtsavres.S              | 213 ++++++++++++++++++++++
 arch/powerpc/lib/gd.c                     |  14 ++
 board/CZ.NIC/turris_1x/turris_1x.c        |  20 ++
 board/nxp/p1010rdb/spl.c                  |   9 +-
 board/nxp/p1010rdb/spl_minimal.c          |   2 +-
 board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c     |   3 +
 board/nxp/p1_p2_rdb_pc/spl.c              |   9 +-
 board/nxp/p1_p2_rdb_pc/spl_minimal.c      |   2 +-
 board/nxp/t102xrdb/spl.c                  |   4 +-
 board/nxp/t208xqds/spl.c                  |   4 +-
 board/nxp/t208xrdb/spl.c                  |   4 +-
 board/nxp/t4rdb/spl.c                     |   4 +-
 common/board_r.c                          |   2 +-
 common/init/board_init.c                  |   9 +-
 common/spl/spl.c                          |   4 +-
 configs/kmcoge5ne_defconfig               |   1 -
 configs/turris_1x_nor_defconfig           |  10 +-
 configs/turris_1x_sdcard_defconfig        |   2 +-
 doc/build/gcc.rst                         |   6 +-
 drivers/mtd/nand/raw/Kconfig              |   2 +
 include/configs/turris_1x.h               |  20 +-
 scripts/Makefile.xpl                      |   2 +-
 31 files changed, 361 insertions(+), 60 deletions(-)
 create mode 100644 arch/powerpc/lib/crtsavres.S
 create mode 100644 arch/powerpc/lib/gd.c


base-commit: 6851b31c76c8ba6ff148f59bf53ce1642ef95987
-- 
2.54.0 (Apple Git-157)

