Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62DB606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zKp6qjFY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 94E5880B36;
	Mon, 28 Dec 2026 18:55:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lbbvd4Gw_zUC; Mon, 28 Dec 2026 18:55:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7712380A82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798484119;
	b=KmoANzV9/+QNr6jGK59ECjrcZyhRnL22HCQXT3STbnIkN3+4IHxJa5nr0xoy1wmiJsTP
	 Yr9IFTTbNcugHRuCPCVuQapqnR68r/xomqeiXmSUlDWJlFrEu+6tWrIsDy0AcnIpcSW4d
	 SMXLhcDcZMzpb5KaBhbTLrxsGB4O2TQyi1E7X5L05OBuFPIKeNqt+86jRiS7wMoJ166cc
	 +gCmMq4Pi+r/SiMB9jBoHDLxSiiRdsYKgvykuihPV6iyvPeJ6rdTGaqEbmEcskeEMop0/
	 JeCDJtetyVlCiRF1fhfU3uq/S0DA1GgiwuLTmA6jwn47ATJlwmWYVZgkcV405SVR5rQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798484119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dhpaEQb8gEeCQyEpOrkC4U0dhREPDe+Bsmy6bcltxK8=;
	b=Ro+mrU78ZsDJz79txGD2/w7oFuEd8f22fl0vBFTOMPpWQAhKhaBVKZTGySjU13fwe1KS
	 OidtYZDgbrDqjx20gVYD0iRst01VsoLwLPHIRPmCFYt0ipMCYz+4ReuKtSU8bBRtyRmmB
	 sqB2HQ9aTJ09VVQqBqe0T/2nI2cMebbmX6u7ecNsbafABCd58rncIDF89JI83mS/ANPCG
	 94NCSDtOJQ0b+LXKRXB9Agy6DMNLyau8H37wV+t2BL6s2q1csBxqbmUcLaflfBxEl0yWG
	 tzNL823Yh3jsUVPuZuINRIRwMiJmqAYR90sLt8o2WGffhXqN4J3ACr7KkBAgANlJHbQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798484119;
	bh=dhpaEQb8gEeCQyEpOrkC4U0dhREPDe+Bsmy6bcltxK8=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zKp6qjFYKZlu2Nu4L0r9pxzp5YFIrkic/KVmWNpPw8XgPxJZLy4CklY0+Lzorf876
	 vAYz1+nRAx0FP2mzUfXf5DFGLmgKMs4Cm94NB/IQZHVCqm44aqvVB5JK+qvxubfABP
	 tkRaujl9385crqgj59uENxJ+USU8ayOR2bCB0eiVbwtlMGKtsh46e1H+kmuZp795Qk
	 FO6CHu7tl1b3PJfsEXmGf22k6729uBU5gDmj74pB5aR10L3m1tFcdB7EoScypygDxa
	 TIg+3eHqhwdyuMZYAwhb/eSlppf+agmPIJSmx5PGgIfJvRSFJInFC64g6hz1BcEIfD
	 TJPQZiKO7prPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7712380A82;
	Mon, 28 Dec 2026 18:55:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 769CE3D9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B96140158
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nl6qDbwlYMZD for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:55:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5814240159
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5814240159
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:15 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.3)
 (envelope-from <daniel@makrotopia.org>) id 1xiFsB-000000004JZ-0n0W;
 Mon, 28 Dec 2026 18:55:07 +0000
Date: Mon, 28 Dec 2026 18:55:03 +0000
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
Subject: [PATCH v2 3/7] test: boot: Test finding OpenWrt images
Message-ID: <6c9bf1081e47449035c769508b399126b89c775e.1798086514.git.daniel@makrotopia.org>
References: <cover.1798086514.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798086514.git.daniel@makrotopia.org>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add mmc14 to the sandbox test devicetree, a disk with a GPT whose
partitions hold: no FIT at all, a plain devicetree, a FIT with embedded
data and only a kernel, a FIT with external data and a root filesystem,
a copy of that with a corrupted kernel, and one without a default
configuration.

Check that a scan finds the four FIT images and names them after their
partition labels.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2:
 - drop the sandbox_defconfig change, the bootmeth is on by default
 - make the test checkpatch --strict clean: get the driver with
   DM_DRIVER_GET() without an extern declaration, keep the bootdev
   order in a local array of the caller, build the expected "bootflow
   list" lines from a format string, add a blank line before
   BOOTSTD_TEST()

 arch/sandbox/dts/test.dts |   8 +++
 test/boot/bootflow.c      | 105 ++++++++++++++++++++++++++++
 test/py/tests/test_ut.py  | 143 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 256 insertions(+)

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
diff --git a/test/boot/bootflow.c b/test/boot/bootflow.c
index 2278453ca4d..3a093d7ba2a 100644
--- a/test/boot/bootflow.c
+++ b/test/boot/bootflow.c
@@ -1985,6 +1985,111 @@ static int bootflow_rauc_bootcmd(struct unit_test_state *uts)
 }
 BOOTSTD_TEST(bootflow_rauc_bootcmd, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
 
+/* Device holding the OpenWrt test images */
+#define OPENWRT_DEV "mmc14"
+
+/* Line of "bootflow list" for an image: sequence, partition, name, label */
+#define OPENWRT_FLOW "%3x  openwrt      ready   mmc       %4x  %-25s %s"
+
+typedef int (*openwrt_test_fn)(struct unit_test_state *uts);
+
+/**
+ * openwrt_scan() - Scan the OpenWrt test device with the OpenWrt bootmeth
+ *
+ * @uts:	Unit-test state
+ * @bootstd:	The bootstd device
+ * @order:	Bootdev order naming the test device, which the caller keeps
+ * Return: 0 if OK, otherwise the test failed
+ */
+static int openwrt_scan(struct unit_test_state *uts, struct udevice *bootstd,
+			const char **order)
+{
+	struct bootstd_priv *std = dev_get_priv(bootstd);
+	ofnode node;
+
+	/* Enable the requested mmc node since we need a different bootflow */
+	node = ofnode_find_subnode(oftree_root(oftree_default()), order[0]);
+	ut_assert(ofnode_valid(node));
+	ut_assertok(lists_bind_fdt(gd->dm_root, node, NULL, NULL, false));
+
+	/* Enable the openwrt bootmeth */
+	ut_assertok(device_bind(bootstd, DM_DRIVER_GET(bootmeth_openwrt),
+				"openwrt", 0, ofnode_null(), NULL));
+
+	/* Change the device and bootmeth order */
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
+ * openwrt_run() - Run a test on the bootflows of the OpenWrt test device
+ *
+ * Restores what the test changed, whether it passes or not.
+ *
+ * @uts:	Unit-test state
+ * @fn:		Test to run once the device has been scanned
+ * Return: 0 if OK, -EAGAIN to skip, otherwise the test failed
+ */
+static int openwrt_run(struct unit_test_state *uts, openwrt_test_fn fn)
+{
+	struct bootstd_priv *std;
+	struct udevice *bootstd;
+	const char **old_order;
+	const char *order[2];
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(BOOTMETH_OPENWRT))
+		return -EAGAIN;
+
+	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
+	std = dev_get_priv(bootstd);
+	old_order = std->bootdev_order;
+	order[0] = OPENWRT_DEV;
+	order[1] = NULL;
+
+	ret = openwrt_scan(uts, bootstd, order);
+	if (!ret)
+		ret = fn(uts);
+
+	std->bootdev_order = old_order;
+
+	return ret;
+}
+
+static int bootflow_openwrt_scan(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow list", 0));
+	ut_assert_nextlinen("Showing all");
+	ut_assert_nextlinen("Seq");
+	ut_assert_nextlinen("---");
+	ut_assert_nextline(OPENWRT_FLOW, 0, 3, OPENWRT_DEV ".bootdev.part_3",
+			   "recovery");
+	ut_assert_nextline(OPENWRT_FLOW, 1, 4, OPENWRT_DEV ".bootdev.part_4",
+			   "production");
+	ut_assert_nextline(OPENWRT_FLOW, 2, 5, OPENWRT_DEV ".bootdev.part_5",
+			   "broken");
+	ut_assert_nextline(OPENWRT_FLOW, 3, 6, OPENWRT_DEV ".bootdev.part_6",
+			   "noconf");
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
+	return openwrt_run(uts, bootflow_openwrt_scan);
+}
+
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
