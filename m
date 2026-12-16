Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE4B606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NolfT0V8;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=aJjTLt36
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 44DDB40DA1;
	Wed, 16 Dec 2026 09:29:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ScsZGDyvrD2B; Wed, 16 Dec 2026 09:29:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 18F4B40DBD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797413358;
	b=hN5rmacAqt7jKgQc+pJoO4Hk0u+Lq/C/weSW6IuilRPRUwG7V+i83y6g8uP3ot4WCoj4
	 7aj+sgw9diLyFMYF3o35dazn+bCVeWg+qZ4gt8FkMH8WOPs1fDM3kAhfULG7QwFtwMioa
	 aeSZokT8CiJkmLPjiis/rPyzQAYgAhkJujhZOvE0SIRaBPC2mj9cbhmzywAZ2cOO/MjjA
	 hF13UDG6H9MY0TKTtXuiiwP2EZ0HoMIdWI8sLLFsb79KAZdZ4ygWcU3nJoh0EHBwLqfI4
	 G1RV/xq0DSviyHNnvDBW6xckVhSrL72EOqLE+BbMVIl6ef4giSbgyLIs+l8HM1tNMzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797413358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:References:From:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=67Ss4L8q3WFfaUyvhfs9Yzm9tDw4IGuRicWUYf6iuW0=;
	b=L72LEjC3vjOB6tsvcPsfQRumoRW3knWlfV4CrTVvvkUNx3qoKG0d/UOLHUf2YWCZmmJC
	 RiVPQe0jmaCuPhg97iK4QDiJfCm0/guoj29lWls7w92k9RgjWJmgQ1/yOu542mfvNm1O4
	 4Xz5x9KLxywxcdohBobPJVrSSxknfoqETXLUl7aIeBtZcg8AskL1jMi1v2itPdJ6EmVWO
	 nFPBq8f4JeYwPxHtOp9+JQGIcWeTs9WKMGlf6JXDGVC/MJJpovMcGFFv6DQ3e1KBEna+P
	 sZEYef3qNZRSW+EwqbWh8CjY7fdR11scA4TqaVzgzqZhcyOyIKlZKDrenHCZmE+WkEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797413358;
	bh=67Ss4L8q3WFfaUyvhfs9Yzm9tDw4IGuRicWUYf6iuW0=;
	h=Date:To:Cc:References:From:Subject:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NolfT0V8jkrDdwCc1xfGYUxherYbUmHM1QlU8N7tlwcuH1XsOeQ5znAVl2uqOvjkp
	 cJT5/hBBtV2P6ShA8RS8Tv8dR72kJ/m9QwGmrBT4vvepluWWY8KZ/sfivlyoEx0zAq
	 rTRUeZUVoUq/D0Z0udNkzRGPXDMxYq8S5IUa2tEf0YOZ5G8W18LpqqFI5sWBzfpA59
	 3904Iz1Rf9w0J3drE3aCXcddlYwKQk37K1xy7yFS8sVEeUa7+ggYkz2Rkwhxy+CcbQ
	 SA+LnlCT5eNOiguSFQWLzLkhNC+3US+Pd1Kf+X6KFenamfS10ePJJOrF0/qcm84a8r
	 aU3mkVrweO4Lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 18F4B40DBD;
	Wed, 16 Dec 2026 09:29:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 69CD4372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:29:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5B3368201E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:29:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YZIGI0mM3LxY for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:29:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E98FA82024
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=aJjTLt36
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E98FA82024
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:29:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 76721102DAF; Wed, 16 Dec 2026 10:29:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797413348;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=67Ss4L8q3WFfaUyvhfs9Yzm9tDw4IGuRicWUYf6iuW0=;
 b=aJjTLt36SDevHVLEXyv3VWZkT6MN1vaIckmh/sE92LZoIuu+ofLWNt1jdD40v06kZBrzQS
 nkpT9Jt7zZMFIvtr01QkpHtJ734s0aOWFZQJhQ+1M1cGsHaZPdm13+g6oARVPd3bX+kE7c
 kGNBiNxUJVo2FORZF5YoS7QkTKrfN1B3s6bHlvmcpmnaGf3rWgrCEoKbJ8NVlbWi2ORuh4
 gIQRufoowLujU3UidxTrI/Yakj3jsvXbOjtEdQOAiWkKyKXcGUNuhxpBy6pLKM+pNCUfuz
 nop/a0B66d3zcH3BAzunpv8OaEnU9i3M35wgW4Xe6xeLv0ez+hTGysxDwSke1g==
Message-ID: <4b562e9c-d296-7eac-fc38-1cdc8f401d97@nabladev.com>
Date: Wed, 16 Dec 2026 10:29:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Content-Language: en-US
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>, =?UTF-8?Q?Marek_Beh=c3=ban?=
 <kabel@kernel.org>, =?UTF-8?Q?Marek_Moj=c3=adk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
Subject: Re: [PATCH v4 00/13] powerpc: Enable LTO on mpc85xx
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:34, Josef Schlehofer wrote:
> This series allows LTO on mpc85xx and enables it for the CZ.NIC
> Turris 1.x. The Turris NOR image is limited to 768 KiB. LTO, together
> with dropping NVMe and SCSI from the NOR build, makes room for the ubi
> command and the BCH ECC code required by the NAND.
> 
> v4 is based on next, which has the series "Avoid 64-bit divisions that
> need __udivdi3() or __umoddi3()" [1] and "Makefile: Set LTO_ENABLE
> before including config.mk" [2], needed by patch 6.
> 
> The series consists of:
> 
> 1-2. PowerPC global data:
> - Drop an unused SPL copy of gd.
> - Make the global data pointer LTO-safe.
> 
> 3-4. PowerPC private libgcc:
> - Add GCC's out-of-line register save and restore routines from Linux.
> - Select the private libgcc for mpc85xx LTO builds, as the LTO link
>    puts it inside --whole-archive, where a toolchain libgcc does not
>    link.
> 
> 5-8. mpc85xx LTO support:
> - Discard the LTO keep-syms section and its fixups.
> - Drop -ffunction-sections and -fdata-sections with LTO, as 32-bit ARM
>    does.
> - Allow CONFIG_LTO=y on mpc85xx.
> - Pass the make jobserver to xPL links, as GCC 12's lto-wrapper
>    requires.
> 
> 9-13. Turris 1.x:
> - Enable LTO.
> - Select the BCH ECC code required by the NAND.
> - Make the NVMe and SCSI boot targets conditional.
> - Add the ubi command to the NOR build.
> - Put the OTP MAC addresses and serial number into the kernel device
>    tree also after the environment has been reset.
> 
> Patch 10 fixes NAND probing, which hits BUG() without the BCH ECC code.
> Without LTO, that code would grow the turris_1x_sdcard u-boot.bin to
> 1055339 bytes, more than the 1 MiB that its SPL loads from the card.
> The build does not catch this. Patch 9 therefore enables LTO first, so
> that no step of the series gives an SD card image that is too large.
> 
> With Debian's GCC 14.2, turris_1x_nor's u-boot-nodtb.bin shrinks from
> 752448 to 751208 bytes while gaining LTO, BCH ECC and the ubi command
> and dropping NVMe and SCSI. The turris_1x_sdcard u-boot.bin shrinks
> from 1045827 to 992451 bytes.
> 
> All 68 PowerPC defconfigs build, and all 56 mpc85xx defconfigs link
> with CONFIG_LTO=y. There are fewer than in v3 because next has removed
> boards. No .discard* section or zero fixup entry remains. test.py on
> qemu-ppce500 gives the same results as on next, with and without LTO.
> With the kernel.org GCC 14.2 used by CI, both Turris LTO builds fit.
> With Debian's GCC 12.2 and make 4.3 in a Debian bookworm container,
> the Turris SD card SPL links at -j8 only with patch 8.
> 
> v2 was boot-tested on a Turris 1.1 from NOR and SD card. Its NOR build
> also booted OpenWrt from a kernel in a UBI volume on NAND, and Linux
> received the OTP MAC addresses and serial number even after
> "env default -a". With the SD card build, ethaddr and serial# values
> set in the environment were preserved. On an earlier next with the
> 64-bit division series applied, U-Boot from the SD card build of this
> series started on the same board and loaded files from btrfs. Against
> v3, the code of v4 only drops the 64-bit division patch and the
> T104xRDB hunk of patch 2.
> 
> Changes in v4:
> - Rebase onto next. Drop "powerpc: lib: Add 64-bit division to the
>    private libgcc", as the callers avoid these divisions now [1].
> - Patch 2: drop the T104xRDB hunk, as next no longer has that board.
> - Patch 4: no longer mention the 64-bit divisions.
> - Patches 9 and 10: the SD card build without LTO fits into 1 MiB on
>    next now, so say that the BCH code is what would not fit.
> - Measure the sizes again.
> 
> Changes in v3:
> - Based on next, which has the generic LTO fixes v2 depended on.
> - "powerpc: lib: Add 64-bit division to the private libgcc": name
>    lib/div64.c as the source more clearly and explain why the high word
>    is only divided first when the divisor fits into 32 bits, as Bradley
>    Morgan asked.
> - "powerpc: Drop -ffunction-sections and -fdata-sections with LTO":
>    compare with 32-bit ARM, as ARM64 keeps both flags with LTO.
> - Collect Bradley's Reviewed-by tags.
> - Measure the sizes again on next.
> 
> Changes in v2:
> - Based on main.
> - Replace "Makefile: Link a toolchain libgcc outside --whole-archive
>    with LTO" with three patches that make the private libgcc work for
>    mpc85xx LTO builds.
> - Add "powerpc: Drop -ffunction-sections and -fdata-sections with LTO".
> - Send "Makefile: Skip undefined symbols in keep-syms-lto.c" and
>    "Makefile: Pass -static to the LTO link" separately.
> - Explain in "configs: turris_1x: Enable LTO" that the SD card image
>    already exceeds 1 MiB without BCH ECC.
> - Shorten the commit messages of "powerpc: mpc85xx: Discard LTO
>    keep-syms sections" and "xpl: Pass the make jobserver to the xPL
>    link".
> - Keep Marek Mojík's Reviewed-by from v1. His Tested-by is not carried
>    over because the images have changed.
> 
> [1] https://lore.kernel.org/u-boot/20261125124259.95636-1-pepe.schlehofer@gmail.com/
> [2] commit 5f3bcac3f7f9 ("Makefile: Set LTO_ENABLE before including config.mk")
> v3: https://lore.kernel.org/u-boot/20261119133310.22732-1-pepe.schlehofer@gmail.com/
> v2: https://lore.kernel.org/u-boot/20261018083516.49229-1-pepe.schlehofer@gmail.com/
> v1: https://lore.kernel.org/u-boot/20260928110434.70686-1-pepe.schlehofer@gmail.com/
> 
> Josef Schlehofer (13):
>    board: nxp: p1_p2_rdb_pc, p1010rdb: Drop unused SPL gd copy
>    powerpc: Make the global data pointer LTO safe
>    powerpc: lib: Add GPR save and restore routines to the private libgcc
>    powerpc: mpc85xx: Use the private libgcc with LTO
>    powerpc: mpc85xx: Discard LTO keep-syms sections
>    powerpc: Drop -ffunction-sections and -fdata-sections with LTO
>    powerpc: mpc85xx: Allow LTO
>    xpl: Pass the make jobserver to the xPL link
>    configs: turris_1x: Enable LTO
>    mtd: rawnand: fsl_elbc: Select NAND_ECC_BCH
>    board: CZ.NIC: turris_1x: Make NVMe and SCSI boot targets conditional
>    configs: turris_1x_nor: Enable CMD_UBI, drop NVMe and SCSI
>    board: CZ.NIC: turris_1x: Fix up MACs and serial number from OTP
> 
>   arch/powerpc/Kconfig                      |   2 +
>   arch/powerpc/config.mk                    |   8 +-
>   arch/powerpc/cpu/mpc83xx/cpu_init.c       |   3 +-
>   arch/powerpc/cpu/mpc83xx/spl_minimal.c    |   3 +-
>   arch/powerpc/cpu/mpc85xx/cpu_init_early.c |   3 +-
>   arch/powerpc/cpu/mpc85xx/u-boot-spl.lds   |  11 +-
>   arch/powerpc/cpu/mpc85xx/u-boot.lds       |  11 +-
>   arch/powerpc/include/asm/global_data.h    |  30 +++
>   arch/powerpc/lib/Makefile                 |   4 +-
>   arch/powerpc/lib/crtsavres.S              | 213 ++++++++++++++++++++++
>   arch/powerpc/lib/gd.c                     |  14 ++
>   board/CZ.NIC/turris_1x/turris_1x.c        |  20 ++
>   board/nxp/p1010rdb/spl.c                  |   9 +-
>   board/nxp/p1010rdb/spl_minimal.c          |   2 +-
>   board/nxp/p1_p2_rdb_pc/p1_p2_rdb_pc.c     |   3 +
>   board/nxp/p1_p2_rdb_pc/spl.c              |   9 +-
>   board/nxp/p1_p2_rdb_pc/spl_minimal.c      |   2 +-
>   board/nxp/t102xrdb/spl.c                  |   4 +-
>   board/nxp/t208xqds/spl.c                  |   4 +-
>   board/nxp/t208xrdb/spl.c                  |   4 +-
>   board/nxp/t4rdb/spl.c                     |   4 +-
>   common/board_r.c                          |   2 +-
>   common/init/board_init.c                  |   9 +-
>   common/spl/spl.c                          |   4 +-
>   configs/kmcoge5ne_defconfig               |   1 -
>   configs/turris_1x_nor_defconfig           |  10 +-
>   configs/turris_1x_sdcard_defconfig        |   2 +-
>   doc/build/gcc.rst                         |   6 +-
>   drivers/mtd/nand/raw/Kconfig              |   2 +
>   include/configs/turris_1x.h               |  20 +-
>   scripts/Makefile.xpl                      |   2 +-
>   31 files changed, 361 insertions(+), 60 deletions(-)
>   create mode 100644 arch/powerpc/lib/crtsavres.S
>   create mode 100644 arch/powerpc/lib/gd.c
> 
> 
> base-commit: 6851b31c76c8ba6ff148f59bf53ce1642ef95987
> 

Thanks for that series... may I ask if you have any numbers
how the binary size changes because of this series?

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
