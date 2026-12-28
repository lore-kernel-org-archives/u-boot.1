Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156F8606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hBootYVZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C51780B1B;
	Mon, 28 Dec 2026 18:54:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7U4X3DQqpFCh; Mon, 28 Dec 2026 18:54:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1BF7680A5A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798484065;
	b=QBE7TrVi9CDElnbhwF031O8y/CWsch/oCv/HY/duVpDg+qJr7AXNCpDaWLW9qU4J9/dR
	 YKnqWBjBUBPAu8hFJwTYK6803qHJYxM+DX8o+nbJu4T+tOlPQwgcNG4mshs379h87jrlN
	 moz82thifwA8LkhCuSFf/yB3RkjcfxU1NCu6JwDXyfyK4WiIz6xJH0Nb9a5/3cR3XQcPK
	 D23UAoF7xqF1uDhKTHQsLbI2TBpOwgMw5qdT/1/w+9eakoEK+Injw9xmxQX+bpfOuvEXV
	 PsHONfyPtYk5QpI1rqTauewXoWrms/YdYWGqRAbYnsKMsBL9vwdIKUoH/fmQ3+0/APA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798484065;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RpeHgtugOirhChgrw7vZbYZLzP00Ce+xHM6CzAKKthU=;
	b=XuuK6kXLAL7e91FM4xZDo04NWzuIa/3IWRFCeQM/9+B9CFUmddDH3ZWumtQ80pWlR5KX
	 4xdEC97fNJkTNLVXyWrLCMPMqFdcAD49SHhUigE5vG70oCGSiGAaCCOXnlrrx7z3WrOBx
	 oSQFLYFPO9wJLvb2CbFvTvfj87l++2z9i5wj7WUhjbWY8nX5wQMxjuBlm21KCcsD3I1jB
	 KOBUmuhS59j/M+bwBOtKHlvOrjYavGxuJoQz9zkkxL4nbKrzI2kLWKcFg52W0g8UWS4fz
	 CRnvJnnkIUijpznlLbuim5ZXq59c2j3znUky1RauFjROPSQ9iBe/jFvMmmzaq/B+WeQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=makrotopia.org;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798484065;
	bh=RpeHgtugOirhChgrw7vZbYZLzP00Ce+xHM6CzAKKthU=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hBootYVZRTDxydBZDFVF8eXNkykPDC3kuDVRRzbf5PKVOS/ZPeTkjY75/dIrpd+tB
	 sVd+rRSG8eXB6kzJ9usmNkm3qKEjq1c1n31WerLIdHeZButd1HZzM3ZYzHwJsIucfr
	 GdZPexASBrlAAVOc2BmP52y7Cr589OKbq8gF/8jDfVn0p5M2OcvuTXds8QBwn1fqWF
	 7mY4PXJ5U9Olg77lMdMdz2vck0OyikJ2A9m+9m3ryZTsYa1puemZ+pCCzdeX7NMfPd
	 tDs09AnwI8iB413WuoZvJ71OAsiqL7Q2bZ+w1ozHVhhluDIAiDnmBtp1Zqs/JP6MkF
	 VC+fdOA07YOYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BF7680A5A;
	Mon, 28 Dec 2026 18:54:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 744CFA0F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:54:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5A7CC80A5A
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:54:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xjQk-bhrFJeI for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:54:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F40C0808C5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F40C0808C5
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:54:21 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.3)
 (envelope-from <daniel@makrotopia.org>) id 1xiFr2-000000004GS-17yl;
 Mon, 28 Dec 2026 18:53:56 +0000
Date: Mon, 28 Dec 2026 18:53:52 +0000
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
 Peter Robinson <pbrobinson@gmail.com>, Johan Jonker <jbx6244@gmail.com>,
 Alexey Charkov <alchark@flipper.net>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, openwrt-devel@lists.openwrt.org
Subject: [PATCH v2 0/7] bootstd: Add a bootmeth for OpenWrt FIT images
Message-ID: <cover.1798086514.git.daniel@makrotopia.org>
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
Changes since v1:

 - new patch 1 enables imagemap in sandbox64, sandbox_flattree,
   sandbox_noinst, sandbox_spl and sandbox_vpl;
 - the bootmeth is enabled by default on sandbox, so that its tests run
   in every sandbox build and not only in sandbox_defconfig;
 - the tests are checkpatch --strict clean, see below;
 - the commit message of the BPi-R3 patch states the growth in bytes.

v1: https://lore.kernel.org/u-boot/cover.1797638783.git.daniel@makrotopia.org/

Answers to the questions Tom Rini asked on v1:

checkpatch: v1 had no errors, but three warnings and 23 checks in
test/boot/bootflow.c, where it followed the code around it. All seven
patches of v2 give "0 errors, 0 warnings, 0 checks" with the tree's
.checkpatch.conf, which sets --strict.

CI passes, 60 jobs, with the optional sage-lab jobs not run:
https://git.u-boot-project.org/u-boot/contributors/dgolle/u-boot/-/pipelines/2587

Locally every patch builds for sandbox and sandbox_flattree and passes
the OpenWrt and imagemap tests. All of test.py on sandbox gives 1489
passed and 224 skipped; 3 failures and 20 errors (test_efi_secboot,
test_sandbox_opts, test_event_dump) are the same without the series and
come from my host. The bootstd, bootm, imagemap and fit_verity tests,
now with those of the bootmeth, pass on sandbox64 and sandbox_flattree.
"make htmldocs" gives no warnings.

Size: only the two BPi-R3 configurations grow. For
mt7986a_bpir3_emmc, adding the options one at a time:

                             text+data   u-boot.bin
  next                          422867       438192
  + FIT                         459018       474344   +36152
  + IMAGEMAP                    462894       478224    +3880
  + BOOTMETH_OPENWRT            465640       480968    +2744
  + FIT_VERITY                  468835       484160    +3192

That is 45968 bytes in total, and the same for mt7986a_bpir3_sd
(437952 to 483920). Almost four fifths of it is FIT itself, which these
configurations did not enable so far as they boot with extlinux. The
bootmeth, imagemap and the dm-verity support together are 9816 bytes.
Apart from the defconfigs the series adds a Kconfig symbol, which
defaults to y on sandbox only, and one line in boot/Makefile depending
on it. mt7981_rfb, mt7986_rfb, mt7988_rfb and qemu_arm64 come out with
identical sizes before and after.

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

On the real BPi-R3 hardware, setup to start from SD card with an
OpenWrt initramfs image, "bootflow scan" finds the image, verifies the
kernel, the ramdisk and the devicetree and boots into OpenWrt, with
bootargs passed on unchanged.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Daniel Golle (7):
  configs: sandbox: enable imagemap in the other test builds
  bootstd: openwrt: Add a bootmeth for OpenWrt FIT images
  test: boot: Test finding OpenWrt images
  bootstd: openwrt: Boot the FIT through imagemap
  test: boot: Test booting OpenWrt images
  doc: bootstd: Describe the OpenWrt bootmeth
  configs: mediatek: enable the OpenWrt bootmeth on BPi-R3

 MAINTAINERS                          |   7 +
 arch/sandbox/dts/test.dts            |   8 +
 boot/Kconfig                         |  11 +
 boot/Makefile                        |   1 +
 boot/bootmeth_openwrt.c              | 306 ++++++++++++++++++
 configs/mt7986a_bpir3_emmc_defconfig |   4 +
 configs/mt7986a_bpir3_sd_defconfig   |   4 +
 configs/sandbox64_defconfig          |   1 +
 configs/sandbox_flattree_defconfig   |   1 +
 configs/sandbox_noinst_defconfig     |   1 +
 configs/sandbox_spl_defconfig        |   1 +
 configs/sandbox_vpl_defconfig        |   1 +
 doc/develop/bootstd/index.rst        |   1 +
 doc/develop/bootstd/openwrt.rst      |  83 +++++
 doc/develop/bootstd/overview.rst     |   1 +
 doc/develop/imagemap.rst             |   5 +-
 test/boot/bootflow.c                 | 450 +++++++++++++++++++++++++++
 test/py/tests/test_ut.py             | 160 ++++++++++
 18 files changed, 1043 insertions(+), 3 deletions(-)
 create mode 100644 boot/bootmeth_openwrt.c
 create mode 100644 doc/develop/bootstd/openwrt.rst


base-commit: 357b2ed9f1ea02f24cfc79d8af129b5103f35ee4
-- 
2.56.1
