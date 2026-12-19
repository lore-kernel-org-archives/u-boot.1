Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45DC606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 00:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hk9ixUnS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A1246103A;
	Sat, 19 Dec 2026 00:10:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z52h0nrLgZrF; Sat, 19 Dec 2026 00:10:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E670260651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797639032;
	b=C6sIv8duFzAVtfBayuFBZh3v5QTvfLZcYcWbNWFa7ihSAOtjBaplz0+9fLd0RTHZkw7V
	 y7dTUiLlgow7X49Z6HkBWY2oRpS5PDgfK8IheD31kuYBHsEI6L+spStEyfvvV0YbqFbYg
	 EcrVhVhqJ1FG1QnVLmUtjPfNhfaWzsjxb+GcNSzF0qfQvzTTNUiFGIrb+npVY7BV3OjIc
	 ZORhmIVSCrqt8KVD7bUk2pCQ9dkHMU5T7zlCg+uG9NIHB9WCj/KvZC7cTRpSK7VtH7cCb
	 Hou2swnDxj3AbMdH2nbynz6cM/JBmDdIvNp0aAmo/XOLfXypWpsoeFW3CvsmqWL99BQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797639032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ab//Lid5k975Q0KSd8c/QBnKJyP12gnvvj+U3Z/mXGA=;
	b=CXeHJ4fHH/z6rxNY/TfVUfeeckREay0n0O51g8koqEvx/BRlto/nLHG5TnNcCQrNqMug
	 Y9Ffa9SgJ7mLm4L4gNhsz06jsCx3nxEHTwpsAgfwU+fLMf0BRvN71jYNz9Q44DJFgTE3L
	 6IbcgZU7VWyw99ztlAFQNVGBg+mKVt+dm9J+pKeBaLRDY6THsLZ72zkLVsRPqEsdwZRH3
	 FpG5cp8kEpRPSv1AiFTocWEJ8AgIbayYEL54CsWTmg1FIVdlTG+8VGCxnCkPrGQKO8b1c
	 2DX6LrA/5WTO/EqRBUB7qFvA0twTcANuv//wuQZLXnbtAIPOaW92RpD/JAikzL3I2jQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=makrotopia.org;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797639032;
	bh=Ab//Lid5k975Q0KSd8c/QBnKJyP12gnvvj+U3Z/mXGA=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hk9ixUnSLa5goeOIIE8/kq5DT0hzkCtDoz6F4opbctALh1/UZStKKmfeQ9xYHm2Dc
	 PVXic2t663t2P/xUbm8HGCpLYABFdm89j8MVds8zX3XdJjA2C2gwrM0ejhsXrNRPaH
	 hjltUjUe2J4Z2VrX8ZCI00nFL7a5ABdsGZ8dY0OkRv4eZRyJ8r31I46zgMrdYwuvTD
	 RoLFdQFA8/bPCkHnhQheAYpElcD9wjxlWbMwF3d705Zmn+4Vk7LcxfiQjfZpd3nyOj
	 HwUswdPwLVgp71JUkZH4LqJp/k4rB0sXAbEfj7yFhRmRBIDfMSvz3FzCfNGgs6qplo
	 mp3wEXn6JDPhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E670260651;
	Sat, 19 Dec 2026 00:10:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 225964BD
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1FF1C60651
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5WviVq0s6AoI for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 00:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8B1A560AC8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8B1A560AC8
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:10:27 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xegJb-000000002eU-10vA;
 Sat, 19 Dec 2026 00:10:17 +0000
Date: Sat, 19 Dec 2026 00:10:14 +0000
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
Subject: [PATCH 4/6] test: boot: Test booting OpenWrt images
Message-ID: <4c01d17b8aedc0397ae9af1330671e931d798345.1797638783.git.daniel@makrotopia.org>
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

Boot the test images with the OpenWrt bootmeth and check what the kernel
is given in /chosen. An image with a root filesystem gets root=/dev/fit0
rootwait, with an existing root argument replaced and bootargs restored
afterwards. An image without one gets bootargs as it is.

Add a partition with an image whose root filesystem has a dm-verity
node, and check that the kernel is given root=/dev/dm-0 rootwait
together with the dm-mod.create and dm-mod.waitfor arguments from bootm.
mkimage needs veritysetup to build that image. Without it the partition
stays empty and the test is skipped.

Check the failures as well: a kernel which fails its hash, an image
without a configuration to boot, and bootargs too long to add the root
device to. Each must leave no imagemap device behind, leave bootargs
alone and, repeated 16 times, leak no memory.

The tests boot one image each. Sandbox keeps every devicetree a boot
registers until the next test starts, and its registry holds four.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 test/boot/bootflow.c     | 386 ++++++++++++++++++++++++++++++++++++---
 test/py/tests/test_ut.py |  27 ++-
 2 files changed, 386 insertions(+), 27 deletions(-)

diff --git a/test/boot/bootflow.c b/test/boot/bootflow.c
index 6d77c526638..d8782254fcd 100644
--- a/test/boot/bootflow.c
+++ b/test/boot/bootflow.c
@@ -1986,18 +1986,32 @@ static int bootflow_rauc_bootcmd(struct unit_test_state *uts)
 }
 BOOTSTD_TEST(bootflow_rauc_bootcmd, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
 
+/* Address the kernel of the OpenWrt test images loads to */
+#define OPENWRT_KERNEL_ADDR 0x1000000
+#define OPENWRT_KERNEL_DATA "OpenWrt test kernel\n"
+
+/* Number of times a failed boot is repeated to look for a leak */
+#define OPENWRT_REPEATS 16
+
+/* Length of the longest command line the bootmeth can edit, with its NUL */
+#define OPENWRT_LONG_ARGS 2048
+
+/* Bootflow of the dm-verity image */
+#define OPENWRT_VERITY_SEQ 4
+
+typedef int (*openwrt_test_fn)(struct unit_test_state *uts);
+
 /**
  * openwrt_scan() - Scan the OpenWrt test device with the OpenWrt bootmeth
  *
  * @uts:	Unit-test state
- * @old_orderp:	Returns the bootdev order to restore when the test is done
+ * @bootstd:	The bootstd device
  * Return: 0 if OK, otherwise the test failed
  */
-static int openwrt_scan(struct unit_test_state *uts, const char ***old_orderp)
+static int openwrt_scan(struct unit_test_state *uts, struct udevice *bootstd)
 {
 	static const char *order[] = { "mmc14", NULL };
-	struct bootstd_priv *std;
-	struct udevice *bootstd;
+	struct bootstd_priv *std = dev_get_priv(bootstd);
 	ofnode node;
 
 	/* Enable the requested mmc node since we need a different bootflow */
@@ -2006,13 +2020,10 @@ static int openwrt_scan(struct unit_test_state *uts, const char ***old_orderp)
 	ut_assertok(lists_bind_fdt(gd->dm_root, node, NULL, NULL, false));
 
 	/* Enable the openwrt bootmeth */
-	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
 	ut_assertok(device_bind(bootstd, DM_DRIVER_REF(bootmeth_openwrt),
 				"openwrt", 0, ofnode_null(), NULL));
 
 	/* Change the device and bootmeth order */
-	std = dev_get_priv(bootstd);
-	*old_orderp = std->bootdev_order;
 	std->bootdev_order = order;
 	ut_assertok(bootmeth_set_order("openwrt"));
 
@@ -2023,19 +2034,97 @@ static int openwrt_scan(struct unit_test_state *uts, const char ***old_orderp)
 }
 
 /**
- * openwrt_restore() - Restore the bootdev order used by the device tree
+ * openwrt_run() - Run a test on the bootflows of the OpenWrt test device
  *
- * @old_order:	Order returned by openwrt_scan()
+ * Restores what the test changed, whether it passes or not.
+ *
+ * @uts:	Unit-test state
+ * @fn:		Test to run once the device has been scanned
+ * Return: 0 if OK, -EAGAIN to skip, otherwise the test failed
  */
-static void openwrt_restore(const char **old_order)
+static int openwrt_run(struct unit_test_state *uts, openwrt_test_fn fn)
 {
 	struct bootstd_priv *std;
 	struct udevice *bootstd;
+	const char **old_order;
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(BOOTMETH_OPENWRT))
+		return -EAGAIN;
 
-	if (uclass_first_device_err(UCLASS_BOOTSTD, &bootstd))
-		return;
+	ut_assertok(uclass_first_device_err(UCLASS_BOOTSTD, &bootstd));
 	std = dev_get_priv(bootstd);
+	old_order = std->bootdev_order;
+
+	ret = openwrt_scan(uts, bootstd);
+	if (!ret)
+		ret = fn(uts);
+
 	std->bootdev_order = old_order;
+	env_set("bootargs", NULL);
+
+	return ret;
+}
+
+/**
+ * openwrt_check_booted() - Check that a boot ran to the end and cleaned up
+ *
+ * @uts:	Unit-test state
+ * Return: 0 if OK, otherwise the test failed
+ */
+static int openwrt_check_booted(struct unit_test_state *uts)
+{
+	ut_assert_skip_to_line("sandbox: continuing, as we cannot run Linux");
+	ut_assert_nextline("Boot failed (err=-14)");
+	ut_assert_console_end();
+	ut_asserteq_mem(OPENWRT_KERNEL_DATA, map_sysmem(OPENWRT_KERNEL_ADDR, 0),
+			strlen(OPENWRT_KERNEL_DATA));
+	ut_asserteq(0, uclass_id_count(UCLASS_IMAGEMAP));
+
+	return 0;
+}
+
+/**
+ * openwrt_has_verity() - Check whether the test device has a dm-verity image
+ *
+ * That image needs veritysetup on the build host and is the last one found.
+ *
+ * Return: true if the image is there
+ */
+static bool openwrt_has_verity(void)
+{
+	struct bootstd_priv *std;
+
+	return !bootstd_get_priv(&std) &&
+	       std->bootflows.count == OPENWRT_VERITY_SEQ + 1;
+}
+
+/**
+ * openwrt_check_repeat() - Check that repeating a failed boot leaks nothing
+ *
+ * @uts:	Unit-test state
+ * @fn:		Failing boot, which has run once already
+ * Return: 0 if OK, otherwise the test failed
+ */
+static int openwrt_check_repeat(struct unit_test_state *uts, openwrt_test_fn fn)
+{
+	ulong mem_start = ut_check_delta(0);
+	long delta;
+	int i;
+
+	for (i = 0; i < OPENWRT_REPEATS; i++)
+		ut_assertok(fn(uts));
+	delta = ut_check_delta(mem_start);
+
+	/*
+	 * The amount in use moves by a chunk remainder whenever malloc() picks
+	 * a free chunk of another size than last time, so it cannot be held to
+	 * zero. That stays within a few remainders however often the boot is
+	 * repeated, while a leak costs more than a pointer on every repeat.
+	 */
+	ut_assert(delta < (long)(OPENWRT_REPEATS * sizeof(void *)));
+
+	return 0;
 }
 
 static int bootflow_openwrt_scan(struct unit_test_state *uts)
@@ -2052,8 +2141,15 @@ static int bootflow_openwrt_scan(struct unit_test_state *uts)
 		"  2  openwrt      ready   mmc          5  mmc14.bootdev.part_5      broken");
 	ut_assert_nextline(
 		"  3  openwrt      ready   mmc          6  mmc14.bootdev.part_6      noconf");
-	ut_assert_nextlinen("---");
-	ut_assert_nextline("(4 bootflows, 4 valid)");
+	if (openwrt_has_verity()) {
+		ut_assert_nextline(
+			"  4  openwrt      ready   mmc          7  mmc14.bootdev.part_7      verity");
+		ut_assert_nextlinen("---");
+		ut_assert_nextline("(5 bootflows, 5 valid)");
+	} else {
+		ut_assert_nextlinen("---");
+		ut_assert_nextline("(4 bootflows, 4 valid)");
+	}
 	ut_assert_console_end();
 
 	return 0;
@@ -2062,19 +2158,265 @@ static int bootflow_openwrt_scan(struct unit_test_state *uts)
 /* Test that the OpenWrt bootmeth finds the partitions holding a FIT */
 static int bootflow_openwrt(struct unit_test_state *uts)
 {
-	const char **old_order;
-	int ret;
+	return openwrt_run(uts, bootflow_openwrt_scan);
+}
+BOOTSTD_TEST(bootflow_openwrt, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
 
-	if (!CONFIG_IS_ENABLED(BOOTMETH_OPENWRT))
+/**
+ * openwrt_check_bootargs() - Check the command line the kernel was given
+ *
+ * @uts:	Unit-test state
+ * @expect:	Expected command line, NULL for none
+ * Return: 0 if OK, otherwise the test failed
+ */
+static int openwrt_check_bootargs(struct unit_test_state *uts,
+				  const char *expect)
+{
+	const char *bootargs;
+	int chosen;
+
+	chosen = fdt_path_offset(working_fdt, "/chosen");
+	ut_assert(chosen >= 0);
+	bootargs = fdt_getprop(working_fdt, chosen, "bootargs", NULL);
+	if (!expect) {
+		ut_assertnull(bootargs);
+		return 0;
+	}
+	ut_assertnonnull(bootargs);
+	ut_asserteq_str(expect, bootargs);
+
+	return 0;
+}
+
+/*
+ * The tests below boot one image each: sandbox keeps a record of every
+ * devicetree a boot touches, CONFIG_OFNODE_MULTI_TREE_MAX of them, until the
+ * next test starts.
+ */
+
+static int bootflow_openwrt_cmdline_check(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow select 1", 0));
+	ut_assertok(env_set("bootargs", "console=ttyS0 root=/dev/nope"));
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(
+		"** Booting bootflow 'mmc14.bootdev.part_4' with openwrt");
+	ut_assertok(openwrt_check_booted(uts));
+	ut_assertok(openwrt_check_bootargs(
+		uts, "console=ttyS0 root=/dev/fit0 rootwait"));
+	ut_asserteq_str("console=ttyS0 root=/dev/nope", env_get("bootargs"));
+
+	return 0;
+}
+
+/* Test that the root device is set in bootargs for the boot only */
+static int bootflow_openwrt_cmdline(struct unit_test_state *uts)
+{
+	return openwrt_run(uts, bootflow_openwrt_cmdline_check);
+}
+BOOTSTD_TEST(bootflow_openwrt_cmdline, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+static int bootflow_openwrt_boot_check(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow select 1", 0));
+	ut_assertnull(env_get("bootargs"));
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(
+		"** Booting bootflow 'mmc14.bootdev.part_4' with openwrt");
+	ut_assert_skip_to_line("   Using 'config-1' configuration");
+	ut_assert_skip_to_linen("## Loading loadables (any) from FIT Image");
+	ut_assertok(openwrt_check_booted(uts));
+	ut_assertok(openwrt_check_bootargs(uts, "root=/dev/fit0 rootwait"));
+	ut_assertnull(env_get("bootargs"));
+
+	return 0;
+}
+
+/* Test booting an image with external data and a root filesystem */
+static int bootflow_openwrt_boot(struct unit_test_state *uts)
+{
+	memset(map_sysmem(OPENWRT_KERNEL_ADDR, 0), '\0',
+	       strlen(OPENWRT_KERNEL_DATA));
+
+	return openwrt_run(uts, bootflow_openwrt_boot_check);
+}
+BOOTSTD_TEST(bootflow_openwrt_boot, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+static int bootflow_openwrt_initramfs_check(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow select 0", 0));
+	ut_assertok(env_set("bootargs", "root=/dev/nope"));
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(
+		"** Booting bootflow 'mmc14.bootdev.part_3' with openwrt");
+	ut_assertok(openwrt_check_booted(uts));
+	ut_assertok(openwrt_check_bootargs(uts, "root=/dev/nope"));
+	ut_asserteq_str("root=/dev/nope", env_get("bootargs"));
+
+	return 0;
+}
+
+/* Test booting an image with embedded data and no root filesystem */
+static int bootflow_openwrt_initramfs(struct unit_test_state *uts)
+{
+	memset(map_sysmem(OPENWRT_KERNEL_ADDR, 0), '\0',
+	       strlen(OPENWRT_KERNEL_DATA));
+
+	return openwrt_run(uts, bootflow_openwrt_initramfs_check);
+}
+BOOTSTD_TEST(bootflow_openwrt_initramfs, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+/**
+ * openwrt_check_bad_hash() - Boot the image whose kernel fails its hash
+ *
+ * @uts:	Unit-test state
+ * Return: 0 if OK, otherwise the test failed
+ */
+static int openwrt_check_bad_hash(struct unit_test_state *uts)
+{
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(
+		"** Booting bootflow 'mmc14.bootdev.part_5' with openwrt");
+	ut_assert_skip_to_line(
+		"Bad hash value for 'hash-1' hash node in 'kernel-1' image node");
+	ut_assert_skip_to_line("Boot failed (err=1)");
+	ut_assert_console_end();
+	ut_asserteq(0, uclass_id_count(UCLASS_IMAGEMAP));
+	ut_assertnull(env_get("bootargs"));
+
+	return 0;
+}
+
+static int bootflow_openwrt_broken_check(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow select 2", 0));
+	ut_assertok(openwrt_check_bad_hash(uts));
+	ut_assertok(openwrt_check_repeat(uts, openwrt_check_bad_hash));
+
+	return 0;
+}
+
+static int bootflow_openwrt_verity_check(struct unit_test_state *uts)
+{
+	/* What the kernel is given, up to the salt and the root hash */
+	static const char args[] =
+		"root=/dev/dm-0 rootwait dm-mod.create=\"rootfs-1,,, ro,0 160 "
+		"verity 1 /dev/fit0 /dev/fit0 4096 4096 20 20 sha256 ";
+	const char *bootargs;
+	int chosen;
+
+	if (!openwrt_has_verity())
 		return -EAGAIN;
 
-	ut_assertok(openwrt_scan(uts, &old_order));
-	ret = bootflow_openwrt_scan(uts);
-	openwrt_restore(old_order);
+	ut_assertok(run_command("bootflow select 4", 0));
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(
+		"** Booting bootflow 'mmc14.bootdev.part_7' with openwrt");
+	ut_assertok(openwrt_check_booted(uts));
+	ut_assertnull(env_get("bootargs"));
+
+	/* bootm added the dm-verity target to what the kernel was given */
+	chosen = fdt_path_offset(working_fdt, "/chosen");
+	ut_assert(chosen >= 0);
+	bootargs = fdt_getprop(working_fdt, chosen, "bootargs", NULL);
+	ut_assertnonnull(bootargs);
+	ut_asserteq_strn(args, bootargs);
+	ut_assertnonnull(strstr(bootargs, " dm-mod.waitfor=\"/dev/fit0\""));
+
+	return 0;
+}
 
-	return ret;
+/* Test booting an image whose root filesystem uses dm-verity */
+static int bootflow_openwrt_verity(struct unit_test_state *uts)
+{
+	return openwrt_run(uts, bootflow_openwrt_verity_check);
 }
-BOOTSTD_TEST(bootflow_openwrt, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+BOOTSTD_TEST(bootflow_openwrt_verity, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+/* Test that a boot which fails in bootm releases what it took */
+static int bootflow_openwrt_broken(struct unit_test_state *uts)
+{
+	return openwrt_run(uts, bootflow_openwrt_broken_check);
+}
+BOOTSTD_TEST(bootflow_openwrt_broken, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+/**
+ * openwrt_check_no_conf() - Boot the image without a default configuration
+ *
+ * @uts:	Unit-test state
+ * Return: 0 if OK, otherwise the test failed
+ */
+static int openwrt_check_no_conf(struct unit_test_state *uts)
+{
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(
+		"** Booting bootflow 'mmc14.bootdev.part_6' with openwrt");
+	ut_assert_nextline("Could not find configuration node");
+	ut_assert_nextline("Boot failed (err=-2)");
+	ut_assert_console_end();
+	ut_asserteq(0, uclass_id_count(UCLASS_IMAGEMAP));
+	ut_asserteq_str("console=ttyS0", env_get("bootargs"));
+
+	return 0;
+}
+
+static int bootflow_openwrt_no_conf_check(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow select 3", 0));
+	ut_assertok(env_set("bootargs", "console=ttyS0"));
+	ut_assertok(openwrt_check_no_conf(uts));
+	ut_assertok(openwrt_check_repeat(uts, openwrt_check_no_conf));
+
+	return 0;
+}
+
+/* Test that an image without a configuration to boot fails cleanly */
+static int bootflow_openwrt_no_conf(struct unit_test_state *uts)
+{
+	return openwrt_run(uts, bootflow_openwrt_no_conf_check);
+}
+BOOTSTD_TEST(bootflow_openwrt_no_conf, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+/**
+ * openwrt_check_long_args() - Boot with bootargs too long to add a root to
+ *
+ * @uts:	Unit-test state
+ * Return: 0 if OK, otherwise the test failed
+ */
+static int openwrt_check_long_args(struct unit_test_state *uts)
+{
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(
+		"** Booting bootflow 'mmc14.bootdev.part_4' with openwrt");
+	ut_assert_nextline("Boot failed (err=-7)");
+	ut_assert_console_end();
+	ut_asserteq(0, uclass_id_count(UCLASS_IMAGEMAP));
+	ut_asserteq(OPENWRT_LONG_ARGS, strlen(env_get("bootargs")));
+
+	return 0;
+}
+
+static int bootflow_openwrt_long_args_check(struct unit_test_state *uts)
+{
+	char args[OPENWRT_LONG_ARGS + 1];
+
+	memset(args, 'a', OPENWRT_LONG_ARGS);
+	args[OPENWRT_LONG_ARGS] = '\0';
+
+	ut_assertok(run_command("bootflow select 1", 0));
+	ut_assertok(env_set("bootargs", args));
+	ut_assertok(openwrt_check_long_args(uts));
+	ut_assertok(openwrt_check_repeat(uts, openwrt_check_long_args));
+
+	return 0;
+}
+
+/* Test that bootargs which leave no room for the root device fail cleanly */
+static int bootflow_openwrt_long_args(struct unit_test_state *uts)
+{
+	return openwrt_run(uts, bootflow_openwrt_long_args_check);
+}
+BOOTSTD_TEST(bootflow_openwrt_long_args, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
 
 /*
  * Test the BLS bootmeth against entries that live below a '/boot/' prefix,
diff --git a/test/py/tests/test_ut.py b/test/py/tests/test_ut.py
index 3a650dce2e1..5d98a0da538 100644
--- a/test/py/tests/test_ut.py
+++ b/test/py/tests/test_ut.py
@@ -14,6 +14,7 @@ import struct
 import os.path
 import re
 import filelock
+import shutil
 import pytest
 
 import utils
@@ -683,21 +684,32 @@ OPENWRT_ROOTFS = '''
             hash-1 {
                 algo = "crc32";
             };
+%(verity)s
         };
 '''
 
+OPENWRT_VERITY = '''
+            dm-verity {
+                algo = "sha256";
+                data-block-size = <4096>;
+                hash-block-size = <4096>;
+            };
+'''
+
 def setup_openwrt_image(ubman):
     """Create a 10MB disk image with OpenWrt firmware partitions
 
     The partitions hold, in this order: no FIT at all, a plain devicetree, a
     FIT with only a kernel (as an initramfs image has), a FIT with a root
-    filesystem, a FIT whose kernel does not match its hash and a FIT without
-    a default configuration.
+    filesystem, a FIT whose kernel does not match its hash, a FIT without a
+    default configuration and a FIT whose root filesystem uses dm-verity. The
+    last one is left empty if the build host has no veritysetup.
     """
     mmc_dev = 14
     sect_size = 512
     sect_1mb = (1 << 20) // sect_size
-    names = ['junk', 'dtb', 'recovery', 'production', 'broken', 'noconf']
+    names = ['junk', 'dtb', 'recovery', 'production', 'broken', 'noconf',
+             'verity']
 
     tmpdir = os.path.join(ubman.config.result_dir, 'openwrt')
     mkdir_cond(tmpdir)
@@ -713,7 +725,7 @@ def setup_openwrt_image(ubman):
     utils.run_and_log(ubman, f'dtc -o {fdt}',
                       stdin=b'/dts-v1/; / { chosen { }; };')
 
-    def mkfit(name, with_rootfs, external, default=True):
+    def mkfit(name, with_rootfs, external, default=True, verity=False):
         """Build a FIT and return its contents
 
         Args:
@@ -721,6 +733,7 @@ def setup_openwrt_image(ubman):
             with_rootfs (bool): True to add a filesystem image as a loadable
             external (bool): True to keep the image data outside the FIT
             default (bool): True to name a default configuration
+            verity (bool): True to protect the filesystem image with dm-verity
 
         Return:
             bytes: Contents of the FIT
@@ -732,7 +745,8 @@ def setup_openwrt_image(ubman):
         if default:
             params['default'] = '        default = "config-1";'
         if with_rootfs:
-            params['rootfs'] = OPENWRT_ROOTFS % {'rootfs': rootfs}
+            params['rootfs'] = OPENWRT_ROOTFS % {
+                'rootfs': rootfs, 'verity': OPENWRT_VERITY if verity else ''}
             params['loadables'] = '            loadables = "rootfs-1";'
         with open(its, 'w', encoding='ascii') as outf:
             outf.write(OPENWRT_ITS % params)
@@ -753,7 +767,10 @@ def setup_openwrt_image(ubman):
         'production': production,
         'broken': bytes(broken),
         'noconf': mkfit('noconf', True, True, default=False),
+        'verity': b'',
     }
+    if shutil.which('veritysetup'):
+        data['verity'] = mkfit('verity', True, True, verity=True)
 
     fname = os.path.join(ubman.config.source_dir, f'mmc{mmc_dev}.img')
     utils.run_and_log(ubman, f'qemu-img create {fname} 10M')
-- 
2.56.1
