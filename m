Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BAB606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 00:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Cit8KD9x
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49EC96103D;
	Sat, 19 Dec 2026 00:10:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t9Xqnd2nqNPC; Sat, 19 Dec 2026 00:10:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5F79760FF5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639044;
	b=Y++scHtapucOahZi1khWHsyXDIgUacmczYsgFtZKPMq6NSL8UDx0mrQMUVtnXTfbHB9j
	 ZI1Ta0NWxoxekYahGZ7iG+Coyt5/9xE/+S72u15TDbm7QnQ3EisOC375B+dCHsfCTO5NX
	 V2BIjzuPWdqAF86X1Wmy5U4J+IR11lIOmXz0qWYobGeA+jyCuzy9szHn5jtSHkIGFYnF6
	 YyzhjhJr3TKX37RnQOke+a+T1hMRzTmc4/fRbqeVVpMJHA1i2/MZuNQWLVA3RXluZSfqE
	 fWOGKEacWoSBG0gUbYey/kf822F4mYWugqf5SmtlL0qjYECEW/qUco4CB72mj0gCszg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/0QEoBKckCrTFI8MZKPtDfxTpUVVueQZBC8wxOMuE4k=;
	b=J+JWcD3HyuFnRRugu/073uqNEkipqfTYXsPewHsj1Z/G1VfIxezJNVKNvVexArZLU0bF
	 Ciq1y5TsboebfvAvo4JpX4C7DIx+9tGwY9ccgxFDZk6/nGHiKukzYEm+BpNlEKmGdyf4G
	 pFXvVG/fTdnkha/kK+lUQsO6q/W5C8tWYwk0Rf4fGL45pUEEEL6C5EVpzBSs+8gegwP7s
	 z/Ypx52pBZiGPGOdbx9U6ZDQ5hEF+bY7K039950Qu4AkXDP4fP1WQZS7nKJjUSSA+jbEj
	 c2sltkWlFQsnDOZX6jD2DCzbdZcOQhtS+dIB2I9hB4A9aubRN8wa6WClZbM1ktk6ZIw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=makrotopia.org;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797639044;
	bh=/0QEoBKckCrTFI8MZKPtDfxTpUVVueQZBC8wxOMuE4k=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Cit8KD9xKS8JrFSZpZJ7CmT87QfSYnOH77OxKCOAJ1Xm8xujyVsNij+6yd5i/BO6Q
	 cvq36zDWclpCPgBw14iKmjOC76y3GvflkhzxRDqvmNJGMzlhbC1Zegf/MdoH0kiHic
	 385m+qvSEyXZfCj2dyjEoz9uZVHk/zHsiWPxC4lFKKM/NSoFZpLMwUGkscUiflVSuX
	 GPO3c3dpIeCdhzbz/l1FB31aK2Wpkxc4sssljWCE5WXdY5I06rQ0C1qfzYylAg7Nyi
	 M75dslPppwkKQYmGP+Sj6qNu5ftX8Myh6RMJO9ptzZ9yBEHMA3ojASdSBGrxIDpqZu
	 FjGtbF42zr3OQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F79760FF5;
	Sat, 19 Dec 2026 00:10:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 52B93199
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3856B6100F
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NN9x5Byvy5l5 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 00:10:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2BA5860FF5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2BA5860FF5
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:42 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xegJs-000000002f0-1VDt;
 Sat, 19 Dec 2026 00:10:34 +0000
Date: Sat, 19 Dec 2026 00:10:31 +0000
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
Subject: [PATCH 5/6] doc: bootstd: Describe the OpenWrt bootmeth
Message-ID: <5c2f46041a59e9e7f14cc739fd63ab68580b18b7.1797638783.git.daniel@makrotopia.org>
References: <cover.1797638783.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cover.1797638783.git.daniel@makrotopia.org>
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document what an OpenWrt image looks like, how the bootmeth finds one,
which configuration it boots and how it sets the root device on the
kernel command line. Link the page from the bootstd index and overview,
and from the imagemap documentation, which names the bootmeth as its
user.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 MAINTAINERS                      |  1 +
 doc/develop/bootstd/index.rst    |  1 +
 doc/develop/bootstd/openwrt.rst  | 83 ++++++++++++++++++++++++++++++++
 doc/develop/bootstd/overview.rst |  1 +
 doc/develop/imagemap.rst         |  5 +-
 5 files changed, 88 insertions(+), 3 deletions(-)
 create mode 100644 doc/develop/bootstd/openwrt.rst

diff --git a/MAINTAINERS b/MAINTAINERS
index 3e8c2fa09a7..9588308ea01 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -881,6 +881,7 @@ M:	Daniel Golle <daniel@makrotopia.org>
 L:	openwrt-devel@lists.openwrt.org
 S:	Maintained
 F:	boot/bootmeth_openwrt.c
+F:	doc/develop/bootstd/openwrt.rst
 
 BTRFS
 M:	Marek Behún <kabel@kernel.org>
diff --git a/doc/develop/bootstd/index.rst b/doc/develop/bootstd/index.rst
index 9271b5eef14..498f8b50e69 100644
--- a/doc/develop/bootstd/index.rst
+++ b/doc/develop/bootstd/index.rst
@@ -13,6 +13,7 @@ Standard Boot
    qfw
    android
    cros
+   openwrt
    rauc
    script
    sandbox
diff --git a/doc/develop/bootstd/openwrt.rst b/doc/develop/bootstd/openwrt.rst
new file mode 100644
index 00000000000..60cd91096db
--- /dev/null
+++ b/doc/develop/bootstd/openwrt.rst
@@ -0,0 +1,83 @@
+.. SPDX-License-Identifier: GPL-2.0+:
+
+OpenWrt Bootmeth
+================
+
+This bootmeth boots OpenWrt firmware images. Such an image is a FIT written
+directly to a partition of a block device, with no filesystem around it. The
+FIT holds the kernel and the devicetree and usually also the root filesystem,
+as a loadable of type ``filesystem``. Linux maps that filesystem straight from
+storage, so U-Boot has no need to copy it into memory.
+
+The image is read through :doc:`../imagemap`: only the FIT metadata and the
+images U-Boot needs are read from the partition.
+
+Finding images
+--------------
+
+The bootmeth looks at every partition of every block device which bootstd
+scans. A partition provides a bootflow if it starts with a devicetree header
+and the devicetree it describes passes ``fit_check_format()``. The partition
+label, where there is one, is shown as the file name of the bootflow::
+
+    => bootflow scan
+    => bootflow list
+    Showing all bootflows
+    Seq  Method       State   Uclass    Part  Name                      Filename
+    ---  -----------  ------  --------  ----  ------------------------  ----------------
+      0  openwrt      ready   mmc          3  mmc0.bootdev.part_3       recovery
+      1  openwrt      ready   mmc          4  mmc0.bootdev.part_4       production
+    ---  -----------  ------  --------  ----  ------------------------  ----------------
+    (2 bootflows, 2 valid)
+
+Bootflows are found in the order of the partitions. A FIT written to a device
+without a partition table is not found.
+
+The metadata of a FIT cannot be told apart from image data embedded in it
+before it has been read, so an image with embedded data is read in full during
+the scan. Images with external data, as created by ``mkimage -E``, avoid that.
+
+Configuration
+-------------
+
+The FIT configuration to boot is selected as ``bootm`` does for a FIT given
+without a configuration name: the best match for the compatible string of
+U-Boot's devicetree if ``CONFIG_FIT_BEST_MATCH`` is enabled, otherwise the
+default configuration of the FIT.
+
+Kernel command line
+-------------------
+
+The kernel is given the value of ``bootargs``. If the configuration to boot has
+a loadable of type ``filesystem``, the root device is set in it for the boot,
+replacing any ``root`` argument already there:
+
+``root=/dev/fit0 rootwait``
+    for a plain filesystem image
+
+``root=/dev/dm-0 rootwait``
+    for a filesystem image with a ``dm-verity`` node, if ``CONFIG_FIT_VERITY``
+    is enabled. ``bootm`` adds the matching ``dm-mod.create`` and
+    ``dm-mod.waitfor`` arguments, see :doc:`/usage/fit/dm-verity`.
+
+When such a boot attempt returns, ``bootargs`` is put back to what it was
+before, so that the next attempt does not start with the root device of the
+failed one.
+
+For an image without a filesystem, such as one booting from an initramfs,
+``bootargs`` is used as it is.
+
+Booting
+-------
+
+The bootflow is booted with ``bootm``. The kernel, the devicetree and any
+loadables U-Boot handles are read from the partition, checked against their
+hashes and signatures and loaded. A filesystem image with a ``dm-verity`` node
+is left on storage; its integrity is established by Linux. One without is read
+and checked like any other loadable.
+
+Use ``bootflow scan -b`` to boot the first image found and move on to the next
+one if that fails.
+
+The compatible string "u-boot,openwrt" is used for the driver. It is present
+if ``CONFIG_BOOTMETH_OPENWRT`` is enabled.
diff --git a/doc/develop/bootstd/overview.rst b/doc/develop/bootstd/overview.rst
index 058a97a6915..c48829dae4b 100644
--- a/doc/develop/bootstd/overview.rst
+++ b/doc/develop/bootstd/overview.rst
@@ -455,6 +455,7 @@ Bootmeth drivers are provided for booting from various media:
    - EFI boot using boot manager
    - :doc:`extlinux / syslinux <extlinux>` boot from a storage device
    - :doc:`extlinux / syslinux <extlinux>` boot from a network (PXE)
+   - :doc:`OpenWrt <openwrt>`: FIT firmware image in a partition
    - :doc:`sandbox <sandbox>` used only for testing
    - :doc:`RAUC distro <rauc>`: A/B system with RAUC from MMC
    - :doc:`U-Boot scripts <script>` from disk, network or SPI flash
diff --git a/doc/develop/imagemap.rst b/doc/develop/imagemap.rst
index 66c0db9e8a8..3bb1d3bb586 100644
--- a/doc/develop/imagemap.rst
+++ b/doc/develop/imagemap.rst
@@ -109,6 +109,5 @@ The ``imagemap`` framework integrates with the boot pipeline through
 4. Before jumping to the OS, ``imagemap_cleanup()`` releases all
    allocated resources.
 
-The ``bootmeth_openwrt`` boot method will be the first in-tree consumer
-of this framework, using it to boot OpenWrt-style FIT firmware images
-stored directly on raw storage.
+The OpenWrt boot method uses this framework to boot FIT firmware images
+stored directly in a partition, see :doc:`bootstd/openwrt`.
-- 
2.56.1
