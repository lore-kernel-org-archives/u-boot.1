Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367C8606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lsodVxrw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H2RzMWEU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 08632811B3;
	Wed,  9 Dec 2026 16:56:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Okslv3RFpKJ6; Wed,  9 Dec 2026 16:56:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B13A581189
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835401;
	b=fJLwgimSu1iTmZa0dP4HQ6qV38dHbay8VwfECQTRnHOsLzEcUXpRHEhLETZ0WbT5wAfB
	 E3rrvUYNHbdUHjs8ALwmdAZSP+BW0bEEps8BhuiU6bLWKMbDBVXvuux4tGw52AcpakI+K
	 uSnEyFY2e+qR2wNpxRbAyLz8/322AWA+ltAryDxlwWOrsoujayxGZAgsmCKhAnXcEEv19
	 sKZoV2vC52hKjFDNqKMClIE0m6X/K/hgHOgJ7yatqS5h4UDkHobQITRjcT6AARRSjhf/j
	 d1EOP8UnJyODRbOJVwRK1B8adaYgAQ8k502DObeWFgqIbShvPvPuleE+we+bcvMNDmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835401;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 Date:Message-ID:From:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/8Su1wmlL+ykiY4RVVm8oObkXmHZ1JK7gV5B6IZS/eE=;
	b=Ng2sY96tzo3EZueCfpJDdWiXIQXBKHUYSpx4Dh9B/WDgiyoTrLxt6AVztw1fkvAJkKJY
	 6Ay004YtEEmkSKEHmw9jTwDb1eKKczraysmOHf91wCaFsWdApJwjSxF3qt8Ohv5kboe1b
	 bMJVqroXWa22d6d+eXckL0FyF63F2QIdUwSZSY58jkLfEo+Vb3PLAiqVSgcwBleFxfhOT
	 vcrQ78PcqjrelUYglkiK3wU0tV8UZUn4d6oV76Yj1ddpcRVfvDPnb7Sxz+ZWCvURBCGma
	 3sGy1RpW0JwHf3DjWdMIvKGW1QwYm9O2oTZ0ESy3s7G8gZJFRm5rOY2N+CKnvVX2R8A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796835401;
	bh=/8Su1wmlL+ykiY4RVVm8oObkXmHZ1JK7gV5B6IZS/eE=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lsodVxrw1UIZZzc2NMJN/X22+X8UZVVQD3C/63zElP6oK3NFrsm77Ar3dojVx+q2f
	 653L1vrQNU9cD9TmJyHbXYvqoAy4A2pwsa854aYxhaH6yXMIQ4yfaaYxCd1Gou4MEB
	 UxovawlDltKO4PKvgHFXOsby4Z0DHFerKETrSGVaKMjzJIwVpYMJDwiRVqPr3iGFy/
	 Is8/Os7YV3lJol3QzRXXIVx8qYmMDV0aK2vlBnXwaPKrQj4P14O/Mw9IkOEOYyjBB+
	 JlZ+1/cuG993yQ25YWS6KEbapa53mow9b3beAAtTicv8gP40z9Y4eYq3IYZ6wVhP3z
	 hufgp+oYQPb5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B13A581189;
	Wed,  9 Dec 2026 16:56:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3754A1C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:56:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1CE2F608DA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pUKl8B8oQKl9 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 53086608C7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::1; helo=mta0.migadu.com;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=H2RzMWEU
Received: from mta0.migadu.com (out-1.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 53086608C7
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:56:36 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=lcbLhgDjnHAE+e9udze4ljmQkRi6FIvbgkTz5zpERYA=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835394; v=1; x=1797440194;
 b=H2RzMWEUC0bSF9Dax+hTrtHNgzG9BtVGhomPYuDog2EjRofgan9UWK4TYLhWCtL/bdBnxT9Z
 QfQtd/a+DpJfxkXw3NHuzPgHIPw4Sy8ZuGHVjkQoJIGgE1es+Zw8i7DzrKBgtk1tKRbllR8wo2e
 iiwGkteuZf8jBot444q/9vhE=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by mta11.migadu.com with ESMTPS id 5213dfe628877635;
 Wed, 09 Dec 2026 16:56:34 +0000
X-Mizu-Trace-ID: 5213dfe628877635
X-Migadu-Flow: FLOW_OUT
Date: Wed, 09 Dec 2026 16:56:28 +0000
Message-ID: <382dd3a92d453acd509d28e84bc6663e@linux.dev>
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PULL] u-boot-ppc: PowerPC updates for next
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Hi Tom,

Please pull the following changes for PowerPC.

If the world build job is red again, thats the GitLab runner timeout, not a
build failure.

The following changes since commit e82ab63cb18f9abefde245ac9757e112749dcabf:

  Merge patch series "arm: dts: am43xx: Switch to OF_UPSTREAM" (2026-12-04 14:51:52 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-ppc.git tags/u-boot-ppc-next-20261206

for you to fetch changes up to 14a63d98913fcadd74633ef8e52947b9b2393268:

  serial: mpc8xx: cap SMC receive buffer length (2026-12-06 00:26:34 +0000)

----------------------------------------------------------------
PowerPC updates for next

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-ppc/-/pipelines/2284

- Remove unmaintained PowerPC boards and SoC support: MPC8548CDS,
  P2020RDB-PC, P3041DS, P4080DS, P5040DS, T1042D4RDB, the matching mpc85xx
  SoCs, and MPC86xx.
- Add PowerPC documentation: overview, mpc85xx boot images, PBL guide, and a
  booting and porting guide.
- Two mpc8xx fixes from Jaeyeong Lee: drop stale I2C DPRAM definitions, and
  cap the SMC receive buffer length so it stays below the SPI descriptor
  area.

----------------------------------------------------------------
Bradley Morgan (24):
      board: powerpc: Remove MPC8548CDS support
      board: powerpc: Remove P2020RDB-PC support
      board: powerpc: Remove P3041DS support
      board: powerpc: Remove P4080DS support
      board: powerpc: Remove P5040DS support
      board: powerpc: Remove T1042D4RDB support
      powerpc: mpc85xx: Remove P3041 support
      powerpc: mpc85xx: Remove P4080 support
      powerpc: mpc85xx: Remove P5040 support
      powerpc: mpc85xx: Remove C29x support
      powerpc: mpc85xx: Remove P1011 support
      powerpc: mpc85xx: Remove P1023 support
      powerpc: mpc85xx: Remove P1025 support
      powerpc: mpc85xx: Remove MPC8536 support
      powerpc: mpc85xx: Remove MPC8540 support
      powerpc: mpc85xx: Remove MPC8560 support
      powerpc: mpc85xx: Remove BSC9132 support
      powerpc: mpc85xx: Remove P1024 support
      powerpc: mpc85xx: Remove BSC9131 support
      powerpc: Remove MPC86xx support
      doc: arch/powerpc: add an overview
      doc: arch/powerpc: document the mpc85xx boot images
      doc: arch/powerpc: add a PBL guide
      doc: arch/powerpc: add a booting and porting guide

Jaeyeong Lee (2):
      powerpc: mpc8xx: remove unused I2C DPRAM definitions
      serial: mpc8xx: cap SMC receive buffer length

 README                                        |   2 +-
 api/api_platform-powerpc.c                    |   2 +-
 arch/Kconfig                                  |   4 +-
 arch/Kconfig.nxp                              |   9 +-
 arch/powerpc/cpu/Makefile                     |   1 -
 arch/powerpc/cpu/mpc85xx/Kconfig              | 443 +----------------
 arch/powerpc/cpu/mpc85xx/Makefile             |  14 -
 arch/powerpc/cpu/mpc85xx/bsc9132_serdes.c     | 101 ----
 arch/powerpc/cpu/mpc85xx/c29x_serdes.c        |  70 ---
 arch/powerpc/cpu/mpc85xx/cmd_errata.c         |  43 +-
 arch/powerpc/cpu/mpc85xx/cpu.c                |  17 -
 arch/powerpc/cpu/mpc85xx/cpu_init.c           |  49 +-
 arch/powerpc/cpu/mpc85xx/fdt.c                |  28 +-
 arch/powerpc/cpu/mpc85xx/fsl_corenet_serdes.c | 665 --------------------------
 arch/powerpc/cpu/mpc85xx/fsl_corenet_serdes.h |   4 -
 arch/powerpc/cpu/mpc85xx/mpc8536_serdes.c     | 250 ----------
 arch/powerpc/cpu/mpc85xx/mpc8548_serdes.c     |  57 ---
 arch/powerpc/cpu/mpc85xx/p1023_serdes.c       |  59 ---
 arch/powerpc/cpu/mpc85xx/p3041_ids.c          | 112 -----
 arch/powerpc/cpu/mpc85xx/p3041_serdes.c       | 133 ------
 arch/powerpc/cpu/mpc85xx/p4080_ids.c          | 112 -----
 arch/powerpc/cpu/mpc85xx/p4080_serdes.c       |  80 ----
 arch/powerpc/cpu/mpc85xx/p5040_ids.c          | 111 -----
 arch/powerpc/cpu/mpc85xx/p5040_serdes.c       |  99 ----
 arch/powerpc/cpu/mpc85xx/release.S            |  23 +-
 arch/powerpc/cpu/mpc85xx/speed.c              |   6 +-
 arch/powerpc/cpu/mpc8xxx/Makefile             |   1 -
 arch/powerpc/cpu/mpc8xxx/cpu.c                |  23 +-
 arch/powerpc/cpu/mpc8xxx/fdt.c                |   8 +-
 arch/powerpc/cpu/mpc8xxx/srio.c               |   6 -
 arch/powerpc/dts/Makefile                     |   6 -
 arch/powerpc/dts/mpc8548-post.dtsi            |  36 --
 arch/powerpc/dts/mpc8548.dtsi                 |  27 --
 arch/powerpc/dts/mpc8548cds.dts               |  29 --
 arch/powerpc/dts/mpc8548cds_36b.dts           |  29 --
 arch/powerpc/dts/p2020rdb-pc.dts              |  59 ---
 arch/powerpc/dts/p2020rdb-pc.dtsi             |  50 --
 arch/powerpc/dts/p2020rdb-pc_36b.dts          |  59 ---
 arch/powerpc/dts/p3041.dtsi                   | 149 ------
 arch/powerpc/dts/p3041ds.dts                  | 158 ------
 arch/powerpc/dts/p3041si-post.dtsi            |  43 --
 arch/powerpc/dts/p4080.dtsi                   | 148 ------
 arch/powerpc/dts/p4080ds.dts                  | 220 ---------
 arch/powerpc/dts/p4080si-post.dtsi            |  62 ---
 arch/powerpc/dts/p5040.dtsi                   | 137 ------
 arch/powerpc/dts/p5040ds.dts                  | 281 -----------
 arch/powerpc/dts/p5040si-post.dtsi            |  70 ---
 arch/powerpc/dts/t1042d4rdb-u-boot.dtsi       |  12 -
 arch/powerpc/dts/t1042d4rdb.dts               |  89 ----
 arch/powerpc/dts/t104x.dtsi                   | 148 ------
 arch/powerpc/include/asm/config.h             |   1 -
 arch/powerpc/include/asm/config_mpc85xx.h     |  56 +--
 arch/powerpc/include/asm/cpm_8xx.h            |   4 +-
 arch/powerpc/include/asm/fsl_law.h            |   8 -
 arch/powerpc/include/asm/fsl_lbc.h            |   5 +-
 arch/powerpc/include/asm/fsl_pci.h            |   7 -
 arch/powerpc/include/asm/fsl_secure_boot.h    |   1 -
 arch/powerpc/include/asm/fsl_serdes.h         |   3 -
 arch/powerpc/include/asm/global_data.h        |   7 +-
 arch/powerpc/include/asm/immap_85xx.h         | 253 +---------
 arch/powerpc/include/asm/ppc.h                |  14 +-
 arch/powerpc/include/asm/processor.h          |  36 +-
 arch/powerpc/lib/bdinfo.c                     |   2 +-
 arch/powerpc/lib/bootm.c                      |   7 -
 arch/powerpc/lib/ppccache.S                   |   4 +-
 arch/powerpc/lib/stack.c                      |   2 +-
 board/nxp/common/Makefile                     |  11 -
 board/nxp/common/cds_pci_ft.c                 |  17 -
 board/nxp/common/cds_via.c                    |  95 ----
 board/nxp/common/ics307_clk.c                 | 149 ------
 board/nxp/common/ics307_clk.h                 |  14 -
 board/nxp/common/ngpixis.c                    | 247 ----------
 board/nxp/common/ngpixis.h                    |  60 ---
 board/nxp/common/sdhc_boot.c                  |   2 +-
 board/nxp/mpc8548cds/Kconfig                  |  24 -
 board/nxp/mpc8548cds/MAINTAINERS              |   8 -
 board/nxp/mpc8548cds/Makefile                 |  10 -
 board/nxp/mpc8548cds/ddr.c                    |  51 --
 board/nxp/mpc8548cds/law.c                    |  18 -
 board/nxp/mpc8548cds/mpc8548cds.c             | 170 -------
 board/nxp/mpc8548cds/tlb.c                    |  87 ----
 board/nxp/p1_p2_rdb_pc/Kconfig                |   3 +-
 board/nxp/p1_p2_rdb_pc/MAINTAINERS            |   8 -
 board/nxp/p1_p2_rdb_pc/README                 |   7 +-
 board/nxp/p1_p2_rdb_pc/ddr.c                  |  68 ---
 board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c         |   2 -
 board/nxp/t104xrdb/Kconfig                    |  12 -
 board/nxp/t104xrdb/MAINTAINERS                |  13 -
 board/nxp/t104xrdb/Makefile                   |  13 -
 board/nxp/t104xrdb/README                     | 386 ---------------
 board/nxp/t104xrdb/cpld.c                     | 116 -----
 board/nxp/t104xrdb/cpld.h                     |  45 --
 board/nxp/t104xrdb/ddr.c                      | 148 ------
 board/nxp/t104xrdb/ddr.h                      |  56 ---
 board/nxp/t104xrdb/law.c                      |  31 --
 board/nxp/t104xrdb/spl.c                      | 131 -----
 board/nxp/t104xrdb/t1040_nand_rcw.cfg         |   7 -
 board/nxp/t104xrdb/t1040_sd_rcw.cfg           |   7 -
 board/nxp/t104xrdb/t1040_spi_rcw.cfg          |   7 -
 board/nxp/t104xrdb/t1040d4_nand_rcw.cfg       |   7 -
 board/nxp/t104xrdb/t1040d4_sd_rcw.cfg         |   7 -
 board/nxp/t104xrdb/t1040d4_spi_rcw.cfg        |   7 -
 board/nxp/t104xrdb/t1042_nand_rcw.cfg         |   7 -
 board/nxp/t104xrdb/t1042_pi_nand_rcw.cfg      |   7 -
 board/nxp/t104xrdb/t1042_pi_sd_rcw.cfg        |   7 -
 board/nxp/t104xrdb/t1042_pi_spi_rcw.cfg       |   7 -
 board/nxp/t104xrdb/t1042_sd_rcw.cfg           |   7 -
 board/nxp/t104xrdb/t1042_spi_rcw.cfg          |   7 -
 board/nxp/t104xrdb/t1042d4_nand_rcw.cfg       |   7 -
 board/nxp/t104xrdb/t1042d4_sd_rcw.cfg         |   7 -
 board/nxp/t104xrdb/t1042d4_spi_rcw.cfg        |   7 -
 board/nxp/t104xrdb/t104x_pbi.cfg              |  36 --
 board/nxp/t104xrdb/t104x_pbi_sb.cfg           |  38 --
 board/nxp/t104xrdb/t104xrdb.c                 | 159 ------
 board/nxp/t104xrdb/t104xrdb.h                 |  11 -
 board/nxp/t104xrdb/tlb.c                      | 132 -----
 boot/Kconfig                                  |   4 +-
 common/board_r.c                              |   2 +-
 configs/MPC8548CDS_36BIT_defconfig            | 108 -----
 configs/MPC8548CDS_defconfig                  | 106 ----
 configs/MPC8548CDS_legacy_defconfig           | 106 ----
 configs/P2020RDB-PC_36BIT_NAND_defconfig      | 164 -------
 configs/P2020RDB-PC_36BIT_SDCARD_defconfig    | 145 ------
 configs/P2020RDB-PC_36BIT_SPIFLASH_defconfig  | 147 ------
 configs/P2020RDB-PC_36BIT_defconfig           | 125 -----
 configs/P2020RDB-PC_NAND_defconfig            | 162 -------
 configs/P2020RDB-PC_SDCARD_defconfig          | 142 ------
 configs/P2020RDB-PC_SPIFLASH_defconfig        | 145 ------
 configs/P2020RDB-PC_defconfig                 | 123 -----
 configs/T1042D4RDB_NAND_defconfig             | 144 ------
 configs/T1042D4RDB_SDCARD_defconfig           | 138 ------
 configs/T1042D4RDB_SPIFLASH_defconfig         | 141 ------
 configs/T1042D4RDB_defconfig                  | 114 -----
 doc/README.mpc85xx-sd-spi-boot                |   8 -
 doc/README.mpc85xxcds                         | 225 ---------
 doc/README.pblimage                           |   6 +-
 doc/README.srio-pcie-boot-corenet             | 118 -----
 doc/arch/index.rst                            |   1 +
 doc/arch/powerpc/boot.rst                     |  61 +++
 doc/arch/powerpc/index.rst                    |  13 +
 doc/arch/powerpc/pbl.rst                      | 145 ++++++
 doc/arch/powerpc/porting.rst                  |  78 +++
 doc/arch/powerpc/powerpc.rst                  | 171 +++++++
 drivers/crypto/fsl/jr.c                       |  14 +-
 drivers/ddr/fsl/Kconfig                       |   8 +-
 drivers/ddr/fsl/ctrl_regs.c                   |   1 -
 drivers/dma/fsl_dma.c                         |   4 -
 drivers/gpio/mpc8xxx_gpio.c                   |   1 -
 drivers/mmc/Kconfig                           |   3 +-
 drivers/net/Kconfig                           |   4 -
 drivers/net/fm/Makefile                       |   6 +-
 drivers/net/fm/fm.h                           |   4 -
 drivers/net/fm/p1023.c                        |  72 ---
 drivers/net/fm/p4080.c                        |  98 ----
 drivers/net/fm/p5040.c                        | 106 ----
 drivers/pci/Kconfig                           |   2 +-
 drivers/pci/pcie_fsl.c                        |  23 -
 drivers/qe/Kconfig                            |   3 +-
 drivers/serial/Kconfig                        |   1 +
 drivers/usb/common/fsl-errata.c               |  15 -
 drivers/usb/host/Kconfig                      |   2 +-
 env/Kconfig                                   |   3 +-
 include/asm-generic/u-boot.h                  |   2 +-
 include/configs/MPC8548CDS.h                  | 312 ------------
 include/configs/T104xRDB.h                    | 397 ---------------
 include/configs/p1_p2_rdb_pc.h                |  21 -
 include/fsl_immap.h                           |   2 +-
 include/fsl_sec.h                             |   3 -
 include/pci_ids.h                             |   4 -
 include/serial.h                              |   1 -
 170 files changed, 549 insertions(+), 10642 deletions(-)
 delete mode 100644 arch/powerpc/cpu/mpc85xx/bsc9132_serdes.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/c29x_serdes.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/mpc8536_serdes.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/mpc8548_serdes.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/p1023_serdes.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/p3041_ids.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/p3041_serdes.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/p4080_ids.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/p4080_serdes.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/p5040_ids.c
 delete mode 100644 arch/powerpc/cpu/mpc85xx/p5040_serdes.c
 delete mode 100644 arch/powerpc/dts/mpc8548-post.dtsi
 delete mode 100644 arch/powerpc/dts/mpc8548.dtsi
 delete mode 100644 arch/powerpc/dts/mpc8548cds.dts
 delete mode 100644 arch/powerpc/dts/mpc8548cds_36b.dts
 delete mode 100644 arch/powerpc/dts/p2020rdb-pc.dts
 delete mode 100644 arch/powerpc/dts/p2020rdb-pc.dtsi
 delete mode 100644 arch/powerpc/dts/p2020rdb-pc_36b.dts
 delete mode 100644 arch/powerpc/dts/p3041.dtsi
 delete mode 100644 arch/powerpc/dts/p3041ds.dts
 delete mode 100644 arch/powerpc/dts/p3041si-post.dtsi
 delete mode 100644 arch/powerpc/dts/p4080.dtsi
 delete mode 100644 arch/powerpc/dts/p4080ds.dts
 delete mode 100644 arch/powerpc/dts/p4080si-post.dtsi
 delete mode 100644 arch/powerpc/dts/p5040.dtsi
 delete mode 100644 arch/powerpc/dts/p5040ds.dts
 delete mode 100644 arch/powerpc/dts/p5040si-post.dtsi
 delete mode 100644 arch/powerpc/dts/t1042d4rdb-u-boot.dtsi
 delete mode 100644 arch/powerpc/dts/t1042d4rdb.dts
 delete mode 100644 arch/powerpc/dts/t104x.dtsi
 delete mode 100644 board/nxp/common/cds_pci_ft.c
 delete mode 100644 board/nxp/common/cds_via.c
 delete mode 100644 board/nxp/common/ics307_clk.c
 delete mode 100644 board/nxp/common/ics307_clk.h
 delete mode 100644 board/nxp/common/ngpixis.c
 delete mode 100644 board/nxp/common/ngpixis.h
 delete mode 100644 board/nxp/mpc8548cds/Kconfig
 delete mode 100644 board/nxp/mpc8548cds/MAINTAINERS
 delete mode 100644 board/nxp/mpc8548cds/Makefile
 delete mode 100644 board/nxp/mpc8548cds/ddr.c
 delete mode 100644 board/nxp/mpc8548cds/law.c
 delete mode 100644 board/nxp/mpc8548cds/mpc8548cds.c
 delete mode 100644 board/nxp/mpc8548cds/tlb.c
 delete mode 100644 board/nxp/t104xrdb/Kconfig
 delete mode 100644 board/nxp/t104xrdb/MAINTAINERS
 delete mode 100644 board/nxp/t104xrdb/Makefile
 delete mode 100644 board/nxp/t104xrdb/README
 delete mode 100644 board/nxp/t104xrdb/cpld.c
 delete mode 100644 board/nxp/t104xrdb/cpld.h
 delete mode 100644 board/nxp/t104xrdb/ddr.c
 delete mode 100644 board/nxp/t104xrdb/ddr.h
 delete mode 100644 board/nxp/t104xrdb/law.c
 delete mode 100644 board/nxp/t104xrdb/spl.c
 delete mode 100644 board/nxp/t104xrdb/t1040_nand_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1040_sd_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1040_spi_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1040d4_nand_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1040d4_sd_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1040d4_spi_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042_nand_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042_pi_nand_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042_pi_sd_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042_pi_spi_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042_sd_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042_spi_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042d4_nand_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042d4_sd_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t1042d4_spi_rcw.cfg
 delete mode 100644 board/nxp/t104xrdb/t104x_pbi.cfg
 delete mode 100644 board/nxp/t104xrdb/t104x_pbi_sb.cfg
 delete mode 100644 board/nxp/t104xrdb/t104xrdb.c
 delete mode 100644 board/nxp/t104xrdb/t104xrdb.h
 delete mode 100644 board/nxp/t104xrdb/tlb.c
 delete mode 100644 configs/MPC8548CDS_36BIT_defconfig
 delete mode 100644 configs/MPC8548CDS_defconfig
 delete mode 100644 configs/MPC8548CDS_legacy_defconfig
 delete mode 100644 configs/P2020RDB-PC_36BIT_NAND_defconfig
 delete mode 100644 configs/P2020RDB-PC_36BIT_SDCARD_defconfig
 delete mode 100644 configs/P2020RDB-PC_36BIT_SPIFLASH_defconfig
 delete mode 100644 configs/P2020RDB-PC_36BIT_defconfig
 delete mode 100644 configs/P2020RDB-PC_NAND_defconfig
 delete mode 100644 configs/P2020RDB-PC_SDCARD_defconfig
 delete mode 100644 configs/P2020RDB-PC_SPIFLASH_defconfig
 delete mode 100644 configs/P2020RDB-PC_defconfig
 delete mode 100644 configs/T1042D4RDB_NAND_defconfig
 delete mode 100644 configs/T1042D4RDB_SDCARD_defconfig
 delete mode 100644 configs/T1042D4RDB_SPIFLASH_defconfig
 delete mode 100644 configs/T1042D4RDB_defconfig
 delete mode 100644 doc/README.mpc85xxcds
 delete mode 100644 doc/README.srio-pcie-boot-corenet
 create mode 100644 doc/arch/powerpc/boot.rst
 create mode 100644 doc/arch/powerpc/index.rst
 create mode 100644 doc/arch/powerpc/pbl.rst
 create mode 100644 doc/arch/powerpc/porting.rst
 create mode 100644 doc/arch/powerpc/powerpc.rst
 delete mode 100644 drivers/net/fm/p1023.c
 delete mode 100644 drivers/net/fm/p4080.c
 delete mode 100644 drivers/net/fm/p5040.c
 delete mode 100644 include/configs/MPC8548CDS.h
 delete mode 100644 include/configs/T104xRDB.h
