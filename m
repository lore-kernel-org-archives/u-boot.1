Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A98606A337
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 00:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CSv2pVjI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F7756100F;
	Sat, 19 Dec 2026 00:09:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y-sFHFHZMVTm; Sat, 19 Dec 2026 00:09:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D5AC6103A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797638971;
	b=H9aJ38DXgTUpL+rcFET5je7tW/2dIsEqMhVaGWF08Bm2O8KFhTEiaNB/+6WKQJWoB+w+
	 JC5UpdfVr5Es6xVp3YDYkuYqkYGWNEkbhOXw3/1+Cu2ewSs4Tay23vOIrUW/vI/YFQwjw
	 O7RvQ1ebjYaYzwhurfGbugRPQ5PYzeCtP9FM68JPYtrntusD1mNPlCMaoFIU+g0G5axy9
	 IwHglBTk2ooW/HhxjMf4O6WGHMelOhysDOgGlOM2P0+oE/N6uodR8NezmK/gay7tz0sxi
	 3CpGNaylkVoPVcdLGlYoE+UOlppc9WvFCyyL6jji9zWMricWPy15TItBzmAkflcT80g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797638971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8TvsiIf7Ato2/gZtfuMnlUVafMbrFDNsa9OpGQ9lNdE=;
	b=n6QDFWT7ivII6Ol4jOvtPw8u1RZk7XndaXehN9XeV3uE3mqc9evy15ycBpFGN5lWNh/h
	 NkxxDzMzXZ8qIKVVONRRKJ3BGCPDPegNViVl/iU6uYjpdn4C3bLIgM6dsgVXD0H6dOpgn
	 zi0zFbLRdFPzy/ToEfmrXUXDIjwXtUw+F59mVFpB0Yw9+Ph02rYeFG4+qiTYT+wSiZ40D
	 BciyKd1hNSfOuY4xpQdyPWK/VxnwfJkcUu7Ptsvj3XxuLHDLGhxOUtFOyLQ+GKIWkkqlv
	 1lq+NXyxBDhq4GNHRLPfAHZyRhfOxdNojuix2YkTLSgfx/yct9fDDFiMpT4IIAiUPEA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797638971;
	bh=8TvsiIf7Ato2/gZtfuMnlUVafMbrFDNsa9OpGQ9lNdE=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CSv2pVjIJayRodhxcoNR5pcqHkJRZQthoIkCKr04Vjzyzep+DZc/Xra3JaSR3wGbD
	 DQN+jE50xuGqnLQs24pW4fUD4LEaCAi3KfV6gz7ip3wHyk88sg8iRtCj2etCiM2Ag+
	 mGUM3a+S/SMUQQKkRrLtX0Wxxz2dGuPs7cnzqPtNOpdjj4owITmIqYjdF8ukOmq6qV
	 Fdv1F7Uj98DsIFa2pyXOhwALYOHy4uNd1zdeLPKHTQOwyrTOaj8Y5vPA2sdXvynURu
	 6mrZczw696E7W0+xPsCTMQTd4vgXxX7W8+ekDX8ujLo+/4pbSpZSPveTL4w4ALRH6s
	 c6viPQHH/1lnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D5AC6103A;
	Sat, 19 Dec 2026 00:09:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8217830A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7FA36410ED
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kJykFSOZKcYj for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 00:09:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 65259410A5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 65259410A5
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:26 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xegIe-000000002bB-0sGp;
 Sat, 19 Dec 2026 00:09:18 +0000
Date: Sat, 19 Dec 2026 00:09:15 +0000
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
Subject: [PATCH 2/6] test: boot: Test finding OpenWrt images
Message-ID: <b65f296fdad696d742d96b2afcdf38ef83b26bcf.1797638783.git.daniel@makrotopia.org>
References: <cover.1797638783.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the OpenWrt bootmeth on sandbox and add mmc14, a disk with a GPT
whose partitions hold: no FIT at all, a plain devicetree, a FIT with
embedded data and only a kernel, a FIT with external data and a root
filesystem, a copy of that with a corrupted kernel, and one without a
default configuration.

Check that a scan finds the four FIT images and names them after their
partition labels.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 arch/sandbox/dts/test.dts |   8 +++
 configs/sandbox_defconfig |   1 +
 test/boot/bootflow.c      |  91 ++++++++++++++++++++++++
 test/py/tests/test_ut.py  | 143 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 243 insertions(+)

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 4e4bc871be0..600c430d630 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -52,6 +52,7 @@
 		mmc11 = "/mmc11";
 		mmc12 = "/mmc12";
 		mmc13 = "/mmc13";
+		mmc14 = "/mmc14";
 		pci0 = &pci0;
 		pci1 = &pci1;
 		pci2 = &pci2;
@@ -1431,6 +1432,13 @@
 		filename = "mmc13.img";
 	};
 
+	/* This is used for OpenWrt boot tests */
+	mmc14 {
+		status = "disabled";
+		compatible = "sandbox,mmc";
+		filename = "mmc14.img";
+	};
+
 	pch {
 		compatible = "sandbox,pch";
 	};
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 626daa3f624..4bc979e9d78 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -27,6 +27,7 @@ CONFIG_FIT_VERITY=y
 CONFIG_FIT_VERBOSE=y
 CONFIG_BOOTMETH_ANDROID=y
 CONFIG_BOOTMETH_BLS=y
+CONFIG_BOOTMETH_OPENWRT=y
 CONFIG_BOOTMETH_RAUC=y
 CONFIG_UPL=y
 CONFIG_LEGACY_IMAGE_FORMAT=y
diff --git a/test/boot/bootflow.c b/test/boot/bootflow.c
index 2278453ca4d..6d77c526638 100644
--- a/test/boot/bootflow.c
+++ b/test/boot/bootflow.c
@@ -35,6 +35,7 @@ DECLARE_GLOBAL_DATA_PTR;
 
 extern U_BOOT_DRIVER(bootmeth_android);
 extern U_BOOT_DRIVER(bootmeth_cros);
+extern U_BOOT_DRIVER(bootmeth_openwrt);
 extern U_BOOT_DRIVER(bootmeth_rauc);
 extern U_BOOT_DRIVER(bootmeth_2script);
 
@@ -1985,6 +1986,96 @@ static int bootflow_rauc_bootcmd(struct unit_test_state *uts)
 }
 BOOTSTD_TEST(bootflow_rauc_bootcmd, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
 
+/**
+ * openwrt_scan() - Scan the OpenWrt test device with the OpenWrt bootmeth
+ *
+ * @uts:	Unit-test state
+ * @old_orderp:	Returns the bootdev order to restore when the test is done
+ * Return: 0 if OK, otherwise the test failed
+ */
+static int openwrt_scan(struct unit_test_state *uts, const char ***old_orderp)
+{
+	static const char *order[] = { "mmc14", NULL };
+	struct bootstd_priv *std;
+	struct udevice *bootstd;
+	ofnode node;
+
+	/* Enable the requested mmc node since we need a different bootflow */
+	node = ofnode_find_subnode(oftree_root(oftree_default()), order[0]);
+	ut_assert(ofnode_valid(node));
+	ut_assertok(lists_bind_fdt(gd->dm_root, node, NULL, NULL, false));
+
+	/* Enable the openwrt bootmeth */
+	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
+	ut_assertok(device_bind(bootstd, DM_DRIVER_REF(bootmeth_openwrt),
+				"openwrt", 0, ofnode_null(), NULL));
+
+	/* Change the device and bootmeth order */
+	std = dev_get_priv(bootstd);
+	*old_orderp = std->bootdev_order;
+	std->bootdev_order = order;
+	ut_assertok(bootmeth_set_order("openwrt"));
+
+	ut_assertok(run_command("bootflow scan", 0));
+	ut_assert_console_end();
+
+	return 0;
+}
+
+/**
+ * openwrt_restore() - Restore the bootdev order used by the device tree
+ *
+ * @old_order:	Order returned by openwrt_scan()
+ */
+static void openwrt_restore(const char **old_order)
+{
+	struct bootstd_priv *std;
+	struct udevice *bootstd;
+
+	if (uclass_first_device_err(UCLASS_BOOTSTD, &bootstd))
+		return;
+	std = dev_get_priv(bootstd);
+	std->bootdev_order = old_order;
+}
+
+static int bootflow_openwrt_scan(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow list", 0));
+	ut_assert_nextlinen("Showing all");
+	ut_assert_nextlinen("Seq");
+	ut_assert_nextlinen("---");
+	ut_assert_nextline(
+		"  0  openwrt      ready   mmc          3  mmc14.bootdev.part_3      recovery");
+	ut_assert_nextline(
+		"  1  openwrt      ready   mmc          4  mmc14.bootdev.part_4      production");
+	ut_assert_nextline(
+		"  2  openwrt      ready   mmc          5  mmc14.bootdev.part_5      broken");
+	ut_assert_nextline(
+		"  3  openwrt      ready   mmc          6  mmc14.bootdev.part_6      noconf");
+	ut_assert_nextlinen("---");
+	ut_assert_nextline("(4 bootflows, 4 valid)");
+	ut_assert_console_end();
+
+	return 0;
+}
+
+/* Test that the OpenWrt bootmeth finds the partitions holding a FIT */
+static int bootflow_openwrt(struct unit_test_state *uts)
+{
+	const char **old_order;
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(BOOTMETH_OPENWRT))
+		return -EAGAIN;
+
+	ut_assertok(openwrt_scan(uts, &old_order));
+	ret = bootflow_openwrt_scan(uts);
+	openwrt_restore(old_order);
+
+	return ret;
+}
+BOOTSTD_TEST(bootflow_openwrt, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
 /*
  * Test the BLS bootmeth against entries that live below a '/boot/' prefix,
  * so that they are only found via the second bootstd prefix. The Fedora
diff --git a/test/py/tests/test_ut.py b/test/py/tests/test_ut.py
index 1eb66705f4a..3a650dce2e1 100644
--- a/test/py/tests/test_ut.py
+++ b/test/py/tests/test_ut.py
@@ -626,6 +626,148 @@ def setup_rauc_image(ubman, mmc_dev, part_names=None):
     boot.cleanup()
     root.cleanup()
 
+
+OPENWRT_ITS = '''
+/dts-v1/;
+
+/ {
+    description = "OpenWrt test image";
+    #address-cells = <1>;
+
+    images {
+        kernel-1 {
+            description = "kernel";
+            data = /incbin/("%(kernel)s");
+            type = "kernel";
+            arch = "sandbox";
+            os = "linux";
+            compression = "none";
+            load = <0x1000000>;
+            entry = <0x1000000>;
+            hash-1 {
+                algo = "crc32";
+            };
+        };
+        fdt-1 {
+            description = "fdt";
+            data = /incbin/("%(fdt)s");
+            type = "flat_dt";
+            arch = "sandbox";
+            compression = "none";
+            hash-1 {
+                algo = "crc32";
+            };
+        };
+%(rootfs)s
+    };
+
+    configurations {
+%(default)s
+        config-1 {
+            description = "first";
+            kernel = "kernel-1";
+            fdt = "fdt-1";
+%(loadables)s
+        };
+    };
+};
+'''
+
+OPENWRT_ROOTFS = '''
+        rootfs-1 {
+            description = "rootfs";
+            data = /incbin/("%(rootfs)s");
+            type = "filesystem";
+            arch = "sandbox";
+            compression = "none";
+            hash-1 {
+                algo = "crc32";
+            };
+        };
+'''
+
+def setup_openwrt_image(ubman):
+    """Create a 10MB disk image with OpenWrt firmware partitions
+
+    The partitions hold, in this order: no FIT at all, a plain devicetree, a
+    FIT with only a kernel (as an initramfs image has), a FIT with a root
+    filesystem, a FIT whose kernel does not match its hash and a FIT without
+    a default configuration.
+    """
+    mmc_dev = 14
+    sect_size = 512
+    sect_1mb = (1 << 20) // sect_size
+    names = ['junk', 'dtb', 'recovery', 'production', 'broken', 'noconf']
+
+    tmpdir = os.path.join(ubman.config.result_dir, 'openwrt')
+    mkdir_cond(tmpdir)
+    mkimage = os.path.join(ubman.config.build_dir, 'tools/mkimage')
+
+    kernel = os.path.join(tmpdir, 'kernel.bin')
+    with open(kernel, 'wb') as outf:
+        outf.write(b'OpenWrt test kernel\n' * 64)
+    rootfs = os.path.join(tmpdir, 'rootfs.bin')
+    with open(rootfs, 'wb') as outf:
+        outf.write(b'OpenWrt test rootfs\n' * 4096)
+    fdt = os.path.join(tmpdir, 'fdt.dtb')
+    utils.run_and_log(ubman, f'dtc -o {fdt}',
+                      stdin=b'/dts-v1/; / { chosen { }; };')
+
+    def mkfit(name, with_rootfs, external, default=True):
+        """Build a FIT and return its contents
+
+        Args:
+            name (str): Base name of the files to create
+            with_rootfs (bool): True to add a filesystem image as a loadable
+            external (bool): True to keep the image data outside the FIT
+            default (bool): True to name a default configuration
+
+        Return:
+            bytes: Contents of the FIT
+        """
+        its = os.path.join(tmpdir, f'{name}.its')
+        itb = os.path.join(tmpdir, f'{name}.itb')
+        params = {'kernel': kernel, 'fdt': fdt, 'rootfs': '', 'loadables': '',
+                  'default': ''}
+        if default:
+            params['default'] = '        default = "config-1";'
+        if with_rootfs:
+            params['rootfs'] = OPENWRT_ROOTFS % {'rootfs': rootfs}
+            params['loadables'] = '            loadables = "rootfs-1";'
+        with open(its, 'w', encoding='ascii') as outf:
+            outf.write(OPENWRT_ITS % params)
+        ext = '-E -B 0x1000' if external else ''
+        utils.run_and_log(ubman, f'{mkimage} {ext} -f {its} {itb}')
+        with open(itb, 'rb') as inf:
+            return inf.read()
+
+    with open(fdt, 'rb') as inf:
+        dtb = inf.read()
+    production = mkfit('production', True, True)
+    broken = bytearray(production)
+    broken[production.index(b'OpenWrt test kernel')] ^= 0xff
+    data = {
+        'junk': b'\xa5' * 4096,
+        'dtb': dtb,
+        'recovery': mkfit('recovery', False, False),
+        'production': production,
+        'broken': bytes(broken),
+        'noconf': mkfit('noconf', True, True, default=False),
+    }
+
+    fname = os.path.join(ubman.config.source_dir, f'mmc{mmc_dev}.img')
+    utils.run_and_log(ubman, f'qemu-img create {fname} 10M')
+    spec = 'label: gpt\n' + ''.join(
+        f'start={(i + 1) * sect_1mb}, size={sect_1mb}, name={name}\n'
+        for i, name in enumerate(names))
+    utils.run_and_log(ubman, f'sfdisk {fname}', stdin=spec.encode('ascii'))
+
+    with open(fname, 'r+b') as outf:
+        for i, name in enumerate(names):
+            outf.seek((i + 1) * sect_1mb * sect_size)
+            outf.write(data[name])
+
+
 def setup_bootstd_images(ubman):
     """Create the disk images used by the bootstd tests
 
@@ -641,6 +783,7 @@ def setup_bootstd_images(ubman):
     setup_rauc_image(ubman, 10)
     setup_rauc_image(ubman, 13, ('boot_a', 'root_a', 'boot_b', 'root_b'))
     setup_bls_prefix_image(ubman)
+    setup_openwrt_image(ubman)
 
     # Restart so that the new mmc1.img is picked up
     ubman.restart_uboot()
-- 
2.56.1
