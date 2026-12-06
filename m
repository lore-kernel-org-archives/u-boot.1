Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881D9606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 00:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uPaSpOOA;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Qz2LgYkJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E14180F5E;
	Sun,  6 Dec 2026 00:48:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3rk7NDX4mmX5; Sun,  6 Dec 2026 00:48:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C366C80F3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796518135;
	b=Mh63Asx0YdkjdYra3W9Q5AACnCBF0is3r8zborAV9EOEZ+p19Lw6OUHJaHWaB8MWYpuL
	 4gfVV0G9xCNWdu0WoUkRtmzgBR0wj/B2q3BDO0aYDkdH7oM1YLTPejIKYq53CwmQSg45z
	 bEPnekbIM3GGu/SGqQPjaP1OjeWlW6vfz0q6dKodBtqWN7JvoW0s+roZ6tQ1cAgDrFQe8
	 vz3fkv4jBaBY7hLeu5Bc1P4OzlmkVRzZZXdfu1jYRvJQ0+rXrxRtX62E1R0zSpitK7DG2
	 gxqf3EJbjClSF5TtKnaayLeiuIVzEPJl4ATJbR/LBnLebPbcRTcveVGkdTHNnxnJyng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796518135;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DpGC26aWwVq6XmQMMA0aeWam0VtSg7xNzoeR+8AXEI8=;
	b=jpSI4zgxhC8zaCAcS64MnDm/tsyL6E04+o1dFmVhD2385pWW1p/pzXNlO5S3EklLrkMT
	 0srdOsL2UPE5jDPgIpsFMmCiUYcA419gY/cxT7WtWrMKSMCH368XkQ0qHELPN9n5YgyEo
	 pqaaITy3GYfEDPHaekn5HLWlmNYFC+xaw5rlfQodLKpxK5rV8p3keu+hVgBhfZ0QcS/jQ
	 /mWEF9azgpg4mICGyUxvyprknC/HaunKi6kv+fXqzFHnsLvvbDG28KDaMFQ19m71YkNFp
	 Al7/n4ic27tExH+35aoGN2QgNm8RWvS0IB+3oze8zaGR4sIL5zDJcNYfhyEcPUg3mUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796518135;
	bh=DpGC26aWwVq6XmQMMA0aeWam0VtSg7xNzoeR+8AXEI8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=uPaSpOOAKLgeKZJH6vzG7IpGS4QLaLDHxmquUM0ILp5qlE3reEIBrxUOMVQy0kPHl
	 JmaNdNc41HJt6o374ygIxBjn7NTrConfcibLtrIGsALla8i1WeusdsgOTbBpf7/15Q
	 PlxVjaqfB5CVsHLuFY/5zRwESQeEHPGnaoq2pYon0WbBKu21rDNUJT6XZRreKkIIb0
	 eVO7R5HXaNbgjq7aAXs0vZbwpJf18s6cHtkU8WvmuHLBczogTG+qMdXi43Zl6A2dPM
	 ZgK8VZNnAhiyQowodFZ/eeH5gJRiKloFVSkcrEgsJoB7Sv3SxrYhYY2hzuk2ZofCGp
	 qyXeXV4XE7sBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C366C80F3D;
	Sun,  6 Dec 2026 00:48:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FDCB784
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:48:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3D73440715
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:48:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zn7_lMSbl3FD for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 00:48:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 33F5040718
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::12"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256
 header.s=smtp-20201208 header.b=Qz2LgYkJ
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 33F5040718
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 00:48:51 +0000 (UTC)
Received: from localhost.localdomain (unknown [82.65.104.223])
 (Authenticated sender: vjardin@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPSA id 67C6013F880;
 Sun,  6 Dec 2026 01:48:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796518129;
 bh=hJ6CcmQ0THRbHkOpHX0rpgWBJ2eo2zmYLqNiBRVT/aI=;
 h=From:To:Cc:Subject:Date:From;
 b=Qz2LgYkJpFJ7aq/TzmrpIVyC/b/ZGqz6/Po3mFhExYTGB+0H/UN/IDFAa53C2TPy4
 4N9tucIlFlsyoijZDbHJ0VcpjrCufwtwIhfp8WCiu38ltxaoTB0NXPJnQ8qVzczAyd
 w7HsLUIDn2avcAn01QCCE1fLEOOOFcth17Rsx6kesr+MmGRifoh/jtJF07LVvZDhpC
 1xxBXpZ7R+Ag2wKTWfXdutQJkrNqV0kLsUAhC/UxvTJyydhkTxZtIDJfwyLfpSwlIa
 RLMp3+j0T2IEQB5s5co4/U+DSxOoxMFyvVjoguuANb4CLoweMVtwIyQ5L0+lObUxH1
 U2v8mHgApPLlg==
From: Vincent Jardin <vjardin@free.fr>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
 Markus Schneider-Pargmann <msp@baylibre.com>,
 Simon Glass <sjg@chromium.org>, Denis Mukhin <dmukhin@ford.com>,
 Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>, E Shattow <e@freeshell.de>,
 Vincent Jardin <vjardin@free.fr>,
 Daniel Schwierzeck <daniel.schwierzeck@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?q?J=C3=A9r=C3=A9mie=20Dautheribes=20=28Schneider=20Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Sumit Garg <sumit.garg@kernel.org>
Subject: [PATCH v4 0/4] dts: build the DTS from a directory outside the tree
Date: Sun,  6 Dec 2026 01:48:15 +0100
Message-ID: <20261206004826.2156344-1-vjardin@free.fr>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A board whose DTS is not in U-Boot does not have a clean way to build it.

Today the build systems copy the sources into the tree and follow its
layout: Buildroot has copied BR2_TARGET_UBOOT_CUSTOM_DTS_PATH into
arch/<arch>/dts since 2017 [1][2], and had to learn
dts/upstream/src/<arch>/<vendor> for OF_UPSTREAM boards this September [3];
Yocto layers copy their .dts into arch/<arch>/dts and sed a dtb-y line
into its Makefile [4], copy their -u-boot.dtsi there [5], or tell the user
to patch the dts into the U-Boot source [6].

This series adds a way to build it from a directory outside the tree:

    make EXT_DTS_DIR=/path/to/dts DEVICE_TREE=myboard

The benefits for the build systems:

- Buildroot: BR2_TARGET_UBOOT_CUSTOM_DTS_PATH could become a make option,
  EXT_DTS_DIR=<dir> in UBOOT_MAKE_OPTS, for every U-Boot layout at once,
  without the copy, the sed, or the question of where the -u-boot.dtsi
  goes: next to the .dts. A U-Boot upgrade no longer moves the files.

- Yocto: a BSP layer adds EXTRA_OEMAKE += "EXT_DTS_DIR=${UNPACKDIR}/dts"
  and keeps its device trees in the layer, versioned with the board, not
  with the U-Boot recipe; a UBOOT_CONFIG with several configurations
  passes its DEVICE_TREE per configuration as before.

- A bring-up, or a board whose device tree is maintained with the
  kernel's, keeps one device tree repository for both; nothing is copied
  into U-Boot until the board goes upstream.

Patch 1 drops the dtbs rule that dts/upstream/src/mips/Makefile repeats,
which makes the boston builds warn. Patch 2 makes "make DEVICE_TREE=<name>"
build that device tree in the directories built through
scripts/Makefile.dts, which listed Kconfig's only (the VisionFive 2
report [7]). Patch 3 looks for <name>-u-boot.dtsi next to the .dts before
arch/<arch>/dts. Patch 4 adds EXT_DTS_DIR, and EXT_DTS_INCLUDE for the
headers of a Linux tree.

It was tested on next at ecdcf9e365d (v2027.01-rc2) using:

- imx8mp_evk (OF_UPSTREAM, SPL, binman): with its .dts copied out of the
  tree, the external build gives dt.dtb, u-boot.dtb, u-boot.itb,
  spl/u-boot-spl.bin and flash.bin identical to the in-tree build,
  in the <vendor>/ layout. A *-u-boot.dtsi next to the source is taken
  first. Touching the source rebuilds, nothing else does.

- the same board built from a Linux tree as is (v7.4-rc3, net-next),
  EXT_DTS_DIR=<linux>/arch/arm64/boot/dts: the .dtb is identical to the
  in-tree one, with the dt-bindings headers of U-Boot, or with those of
  Linux using EXT_DTS_INCLUDE=<linux>/scripts/dtc/include-prefixes.

[1] https://lists.buildroot.org/pipermail/buildroot/2017-April/553477.html
[2] https://gitlab.com/buildroot.org/buildroot/-/blob/master/boot/uboot/uboot.mk
[3] https://lists.buildroot.org/pipermail/buildroot/2026-September/809302.html
[4] https://github.com/karo-electronics/meta-karo/blob/85984e583a110855586938454964a259a323054f/recipes-bsp/u-boot/u-boot-karo.inc
[5] https://github.com/toradex/meta-toradex-tezi/blob/b53871a3df70e8a1d960523d9a4f186e2e1e2bd1/recipes-bsp/u-boot/u-boot-toradex-tezi.inc
[6] https://github.com/Xilinx/meta-xilinx/blob/f55a2890a9fdca73e14253d2383823eff513ba9b/meta-xilinx-core/recipes-bsp/u-boot/u-boot-xlnx.inc
[7] https://lore.kernel.org/u-boot/034a4ae4-b579-42b0-b6b0-3a204737156f@proton.me/

Changes in v4:
- EXT_DTS_DIR can be a directory of a Linux tree (E Shattow)
- EXT_DTS_INCLUDE: include directories searched first, eg. headers
  of the Linux tree the sources come from (E Shattow)
- Patches 1 to 3 are not changed

Changes in v3:
- New patch. The boston builds already warned about the dtbs rule that
  the MIPS Makefile repeats; "scripts: Makefile.dts: build the device
  tree with DEVICE_TREE= too" (Tom Rini)
- Patches 2 to 4 are the patches 1 to 3 of v2, not changed

Changes in v2:
- Rebase on next, v2027.01-rc2
- control.rst: for a WIP board that (Tom Rini)
- 3/3 log: wording: directories, not folders (Marek Vasut)

Vincent Jardin (4):
  dts/upstream: mips: no repeat of the dtbs rule of scripts/Makefile.dts
  scripts: Makefile.dts: build the device tree with DEVICE_TREE= too
  scripts: Makefile.lib: add check of -u-boot.dtsi in the device tree
    source
  dts: build the device tree from a directory outside the tree,
    EXT_DTS_DIR

 .gitignore                         |  1 +
 Makefile                           |  9 ++++-
 doc/develop/devicetree/control.rst | 63 ++++++++++++++++++++++++++++--
 dts/Makefile                       | 24 +++++++++++-
 dts/upstream/src/mips/Makefile     |  6 ---
 scripts/Makefile.build             | 11 +++++-
 scripts/Makefile.dts               | 12 +++++-
 scripts/Makefile.lib               | 17 ++++++--
 8 files changed, 126 insertions(+), 17 deletions(-)

---
base-commit: ecdcf9e365df6249a57cd8cc946e7026804ff4ae
branch: for-upstream/ext-dts-dir-v4

-- 
2.43.0

