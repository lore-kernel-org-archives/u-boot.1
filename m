Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6402D606A332
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 00:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zCjXqisa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EAB060651;
	Sat, 19 Dec 2026 00:09:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0hb9vtiq4OCx; Sat, 19 Dec 2026 00:09:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF02660FF5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797638969;
	b=Nzs4A4iQmgkr12fRdBvQN9Q7jbGFYGuMwtMECjoYK53oQPdvVooj+2u8oSNKfwsCf3uq
	 yqSRCYaOHdq4b7TYJ8MSR8jYz0HLqbbsZo01Opw0F8cywSHZRpPrqiUftwIlgfT591rjK
	 9m0OM6rva+l/fRmTvzQmhcm/BZTw+oN39sOvvYgk0yImXyZ5ulCbLpFGfdMBEUXa76Y3X
	 yyPLDtvg9UKRpFvNSOkENi1jl0kEfn1UxSmmHdTS0byfaPfz7F1z2Uv+IDQ5gDsMhIziw
	 UEY54Oq8aXKM64fRNEQvmHAz7V0bqcxgGDT/IW0sFUT8Ti/Dl8JpuaNWYX0fn0e5h7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797638969;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Xgs8D/w0b3nRvrhgBlvrO2Ss/Tgw6x1+HbbkoOu6fTY=;
	b=alQSbthcr+6HmisvO3MhSZSaDWOiWJwvrXYGN85sN8ZKYjmNs90KQbYk+wsI3+GWQwIQ
	 M90MbfZWe+UVZ6OgCiENQbiH+1BE5BUWqr5wmglabKmh39uykCccq6K3QKN1LNe9kf2Rg
	 RHD4LyFJmbbsSOiDekOha6Aq6rLtKK8ipwZi7gYwWQHugQenb8e48PzO4VynRb+uE9RHD
	 yL7PH41SEWHUqubcxoaMG5NuUhPlh4Dj2/7K7t7ITkw/U/WbJFsgYvAQ9f2uYqmbUU7AK
	 p61AMddzMFaWx8gb7Ko3WuNpGdtBxzUfAUA6DBIH4xi75eR1yZLMw7k0whVxYwr4H2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797638968;
	bh=Xgs8D/w0b3nRvrhgBlvrO2Ss/Tgw6x1+HbbkoOu6fTY=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zCjXqisaSXX07lLtXCJZxiPNNKlpsD0SIE/w+zc5o4H1PBs9kR0CQMaHuNuuLVt3w
	 uU2ij+F2cT1z0WzBzyB7DxPFpiTI0K/aCuzNAUk0z99n9BW9lok4Gy67R/I3eaIZ+m
	 xVqqyj0P4iyh9eRDpHhRgEmESGPavZeFOw4QzEkVr2/E9urko1ZeSp6j4ceEIFJM7L
	 Rw8TiFb0vVDXroDbYpLxM199B+/0RsmrUwKeiSRCKu3Zvi884RzJCebo+NgaOcT32y
	 6xvLBg8S/BGCgvNK1dEKOL2jeZne/jWej8RiJmjgx8xM3TWWkUR63EbW1B/rmqxTHw
	 CqiixrpKf4L0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF02660FF5;
	Sat, 19 Dec 2026 00:09:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FF0030A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4D45A400F8
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bWD_emfLnMc3 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 00:09:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 29BF640070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 29BF640070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:25 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xegIM-000000002aR-3DkP;
 Sat, 19 Dec 2026 00:09:01 +0000
Date: Sat, 19 Dec 2026 00:08:52 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Tom Rini <trini@konsulko.com>, Daniel Golle <daniel@makrotopia.org>,
 Sam Shih <sam.shih@mediatek.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>,
 Michal Simek <michal.simek@amd.com>, Ye Li <ye.li@nxp.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Bradley Morgan <bradley.morgan@linux.dev>,
 Alexey Charkov <alchark@flipper.net>,
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 u-boot@lists.u-boot-project.org, openwrt-devel@lists.openwrt.org
Subject: [PATCH 0/6] bootstd: Add a bootmeth for OpenWrt FIT images
Message-ID: <cover.1797638783.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OpenWrt firmware images are FITs written straight to a partition. The
FIT holds the kernel, the devicetree and, for a regular image, the root
filesystem as a loadable of type filesystem, which Linux maps from
storage as /dev/fit0. So far OpenWrt boots them with board-specific
scripts in the environment.

This series adds a bootmeth formalizing and enhancing the OpenWrt boot
convention. It is also the first user of imagemap, which was designed
with this bootmeth in mind. It aims to add the framework and a minimal
viable path to boot.

It looks at the partitions of block devices, accepts those holding a
FIT and boots one through bootm with an imagemap, so that only the FIT
metadata and the images U-Boot needs are read. The only thing it
changes on the kernel command line is the root device: root=/dev/fit0
for a plain filesystem image, root=/dev/dm-0 for one using dm-verity,
both with rootwait, and nothing for an image without a filesystem.
---
Planned follow-up series:

 - bootdevs for MTD and UBI, so that images on raw NOR and NAND flash
   and in UBI volumes are found by the same bootmeth through mtdblock
   and ubiblock;
 - selection of the FIT configuration, including devicetree overlays,
   which boards such as the BPi-R3 need to describe the storage they
   booted from;
 - passing the install-uuid of the booted image to Linux in
   /chosen/u-boot,fit-install-uuid, so that the kernel maps the root
   filesystem from the very image U-Boot booted;
 - choosing between several images, for example production and
   recovery, by a priority and role stored along with the install-uuid;
 - boot state kept across a reset, using pstore and the bootcount
   uclass, so that an image which fails to come up is followed by the
   next one;
 - autoboot on the BPi-R3 and support for further boards once the above
   is in place.

The install-uuid and everything building on it depend on the FIT
specification defining where such per-installation metadata lives. That
is under discussion in

https://github.com/open-source-firmware/flat-image-tree/pull/44

which supersedes the root-node property proposed earlier in

https://github.com/open-source-firmware/flat-image-tree/pull/40

The tests boot one image each, because sandbox runs out of entries in
its ofnode registry on further boots in one test. The series "dm: core:
ofnode: release flat trees after a boot attempt" addresses that; this
series does not depend on it.

On the BPi-R3, from SD card with an OpenWrt initramfs image, "bootflow
scan" finds the image, verifies the kernel, the ramdisk and the
devicetree and boots into OpenWrt, with bootargs passed on unchanged.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Daniel Golle (6):
  bootstd: openwrt: Add a bootmeth for OpenWrt FIT images
  test: boot: Test finding OpenWrt images
  bootstd: openwrt: Boot the FIT through imagemap
  test: boot: Test booting OpenWrt images
  doc: bootstd: Describe the OpenWrt bootmeth
  configs: mediatek: enable the OpenWrt bootmeth on BPi-R3

 MAINTAINERS                          |   7 +
 arch/sandbox/dts/test.dts            |   8 +
 boot/Kconfig                         |  10 +
 boot/Makefile                        |   1 +
 boot/bootmeth_openwrt.c              | 306 +++++++++++++++++++
 configs/mt7986a_bpir3_emmc_defconfig |   4 +
 configs/mt7986a_bpir3_sd_defconfig   |   4 +
 configs/sandbox_defconfig            |   1 +
 doc/develop/bootstd/index.rst        |   1 +
 doc/develop/bootstd/openwrt.rst      |  83 +++++
 doc/develop/bootstd/overview.rst     |   1 +
 doc/develop/imagemap.rst             |   5 +-
 test/boot/bootflow.c                 | 433 +++++++++++++++++++++++++++
 test/py/tests/test_ut.py             | 160 ++++++++++
 14 files changed, 1021 insertions(+), 3 deletions(-)
 create mode 100644 boot/bootmeth_openwrt.c
 create mode 100644 doc/develop/bootstd/openwrt.rst


base-commit: 357b2ed9f1ea02f24cfc79d8af129b5103f35ee4
-- 
2.56.1
