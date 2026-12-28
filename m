Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9442606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZWlgJyxB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C62F34061F;
	Mon, 28 Dec 2026 18:55:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qh1wtCpvMpmV; Mon, 28 Dec 2026 18:55:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 780E4405B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798484140;
	b=VEUwieTnNS21yHmewMHMVKq48+S9sip2t3J79aUpBNmVV05XrbMlswQ5iUAIImyH7BmE
	 FiGTjeuuk5ZxHcz1EM1m9tU4gVZij+lpEjH7zdNR6k9pEfoaHhP6R86wtu8noPYllHO1P
	 xg/Gn1HPkHKR+H4QPrb4bh0O43nZepTDFrbX78GuJR+QMU+lloZOSAheH/9YzCuSqOWtw
	 Y3d8eiOY9D20aX7dxkzGLWAeV78YXEkvLTL55G3LgdtKZhwD6mcsKmEU8vlL7IxHvV755
	 BCdDoac24ktOZJ6xOtDt7Zo+MHYsYSUseir1/O8An+6Mrm0GZQ/Scex0vfT3o4FaWfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798484140;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=D0ABana2eT53rQyjkaFCXA67y8BdETP2v2n5oXJMln8=;
	b=ZaEsnr614+itoRnKvhqHPlz9rqBm2CtpId2vWArSgglUF8OUp3RZlh/ahE/4Ng4t35zT
	 Zq08VD+t9CZZf7Lz6dV6NuQ7DjZQb9Ik9HDcm0DqRhs8q7Ub0nDyJkH++kaWn1vaIz6fK
	 btnkn3OpglDOYfRTv5X7MFXEkI1u5F9CY6XfW29oTSJw6m4sDaxSUFGuaD0/ZlARzXHBd
	 knZRC7m+SdZQgSIsevX0qLxgF4SYRndjGpur2SGzzpSNxo7TyuitOaQ8JG/9/wn/2FyJ8
	 v7yUEcdLQmhFGTmuA8DR4ExNigKMMdBLIE8SgxXZVizlSM54ke07bZrDw85Hv8DTF8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798484140;
	bh=D0ABana2eT53rQyjkaFCXA67y8BdETP2v2n5oXJMln8=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZWlgJyxB2IidWzVfjtaJWFxlz1XniF7U4cv7R5QO3J0BRztqwEW7cpi8OY3Xo+1+b
	 GuF/qog+hYKs3u6NpauaJ2wMCmW28+MuC8PfKr6atjxwOmm+o0Cl4EwkCIRWxGJvr6
	 BvA8uXcW4Hl2MuUo81zNXDhNfZZX9o8I0QC4xFnnMr+w55AUqL9Ua/YPHEinS1inze
	 EHBhtCBq9bfc4JeLqDMNUIyLkGre+Ei/WsM0KhQDVFasUjvnoWC3169Cq7MLYDxOnZ
	 U29FWpl78DomUBx9CXZHn10UuIi6BKIhksTmH2i4fhIIuKZFbb73YErvOcumnA7S7N
	 ebJ0MJgB6184g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 780E4405B3;
	Mon, 28 Dec 2026 18:55:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E1E0DA0F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C6CEF80B20
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3b8a1EZjItYe for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:55:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8E44880A82
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8E44880A82
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:37 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.3)
 (envelope-from <daniel@makrotopia.org>) id 1xiFsW-000000004LC-2mgK;
 Mon, 28 Dec 2026 18:55:28 +0000
Date: Mon, 28 Dec 2026 18:55:25 +0000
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
Subject: [PATCH v2 5/7] test: boot: Test booting OpenWrt images
Message-ID: <d96a67bec5510a1b9869a9d91594d27e85e0369c.1798086514.git.daniel@makrotopia.org>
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
v2: make the tests checkpatch --strict clean: build the expected
    console lines from format strings, compare the dm-verity arguments
    in two parts so that no string is split across lines, add a blank
    line before BOOTSTD_TEST()

 test/boot/bootflow.c     | 349 ++++++++++++++++++++++++++++++++++++++-
 test/py/tests/test_ut.py |  27 ++-
 2 files changed, 369 insertions(+), 7 deletions(-)

diff --git a/test/boot/bootflow.c b/test/boot/bootflow.c
index 3a093d7ba2a..80ef23aa6b6 100644
--- a/test/boot/bootflow.c
+++ b/test/boot/bootflow.c
@@ -1985,12 +1985,32 @@ static int bootflow_rauc_bootcmd(struct unit_test_state *uts)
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
 /* Device holding the OpenWrt test images */
 #define OPENWRT_DEV "mmc14"
 
 /* Line of "bootflow list" for an image: sequence, partition, name, label */
 #define OPENWRT_FLOW "%3x  openwrt      ready   mmc       %4x  %-25s %s"
 
+/* Line printed when booting the image in a partition */
+#define OPENWRT_BOOTING \
+	"** Booting bootflow '" OPENWRT_DEV ".bootdev.part_%x' with openwrt"
+
+#define OPENWRT_BAD_HASH \
+	"Bad hash value for 'hash-1' hash node in 'kernel-1' image node"
+
 typedef int (*openwrt_test_fn)(struct unit_test_state *uts);
 
 /**
@@ -2057,10 +2077,72 @@ static int openwrt_run(struct unit_test_state *uts, openwrt_test_fn fn)
 		ret = fn(uts);
 
 	std->bootdev_order = old_order;
+	env_set("bootargs", NULL);
 
 	return ret;
 }
 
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
+}
+
 static int bootflow_openwrt_scan(struct unit_test_state *uts)
 {
 	ut_assertok(run_command("bootflow list", 0));
@@ -2075,8 +2157,15 @@ static int bootflow_openwrt_scan(struct unit_test_state *uts)
 			   "broken");
 	ut_assert_nextline(OPENWRT_FLOW, 3, 6, OPENWRT_DEV ".bootdev.part_6",
 			   "noconf");
-	ut_assert_nextlinen("---");
-	ut_assert_nextline("(4 bootflows, 4 valid)");
+	if (openwrt_has_verity()) {
+		ut_assert_nextline(OPENWRT_FLOW, 4, 7,
+				   OPENWRT_DEV ".bootdev.part_7", "verity");
+		ut_assert_nextlinen("---");
+		ut_assert_nextline("(5 bootflows, 5 valid)");
+	} else {
+		ut_assert_nextlinen("---");
+		ut_assert_nextline("(4 bootflows, 4 valid)");
+	}
 	ut_assert_console_end();
 
 	return 0;
@@ -2090,6 +2179,262 @@ static int bootflow_openwrt(struct unit_test_state *uts)
 
 BOOTSTD_TEST(bootflow_openwrt, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
 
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
+	ut_assertok(env_set("bootargs", "ro root=/dev/nope"));
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(OPENWRT_BOOTING, 4);
+	ut_assertok(openwrt_check_booted(uts));
+	ut_assertok(openwrt_check_bootargs(uts, "ro root=/dev/fit0 rootwait"));
+	ut_asserteq_str("ro root=/dev/nope", env_get("bootargs"));
+
+	return 0;
+}
+
+/* Test that the root device is set in bootargs for the boot only */
+static int bootflow_openwrt_cmdline(struct unit_test_state *uts)
+{
+	return openwrt_run(uts, bootflow_openwrt_cmdline_check);
+}
+
+BOOTSTD_TEST(bootflow_openwrt_cmdline, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+static int bootflow_openwrt_boot_check(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow select 1", 0));
+	ut_assertnull(env_get("bootargs"));
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(OPENWRT_BOOTING, 4);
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
+
+BOOTSTD_TEST(bootflow_openwrt_boot, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+static int bootflow_openwrt_initramfs_check(struct unit_test_state *uts)
+{
+	ut_assertok(run_command("bootflow select 0", 0));
+	ut_assertok(env_set("bootargs", "root=/dev/nope"));
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(OPENWRT_BOOTING, 3);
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
+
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
+	ut_assert_nextline(OPENWRT_BOOTING, 5);
+	ut_assert_skip_to_line(OPENWRT_BAD_HASH);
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
+	static const char target[] =
+		"verity 1 /dev/fit0 /dev/fit0 4096 4096 20 20 sha256 ";
+	static const char root[] =
+		"root=/dev/dm-0 rootwait dm-mod.create=\"rootfs-1,,, ro,0 160 ";
+	const char *bootargs;
+	int chosen;
+
+	if (!openwrt_has_verity())
+		return -EAGAIN;
+
+	ut_assertok(run_command("bootflow select 4", 0));
+	ut_asserteq(1, run_command("bootflow boot", 0));
+	ut_assert_nextline(OPENWRT_BOOTING, 7);
+	ut_assertok(openwrt_check_booted(uts));
+	ut_assertnull(env_get("bootargs"));
+
+	/* bootm added the dm-verity target to what the kernel was given */
+	chosen = fdt_path_offset(working_fdt, "/chosen");
+	ut_assert(chosen >= 0);
+	bootargs = fdt_getprop(working_fdt, chosen, "bootargs", NULL);
+	ut_assertnonnull(bootargs);
+	ut_asserteq_strn(root, bootargs);
+	ut_asserteq_strn(target, bootargs + strlen(root));
+	ut_assertnonnull(strstr(bootargs, " dm-mod.waitfor=\"/dev/fit0\""));
+
+	return 0;
+}
+
+/* Test booting an image whose root filesystem uses dm-verity */
+static int bootflow_openwrt_verity(struct unit_test_state *uts)
+{
+	return openwrt_run(uts, bootflow_openwrt_verity_check);
+}
+
+BOOTSTD_TEST(bootflow_openwrt_verity, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
+/* Test that a boot which fails in bootm releases what it took */
+static int bootflow_openwrt_broken(struct unit_test_state *uts)
+{
+	return openwrt_run(uts, bootflow_openwrt_broken_check);
+}
+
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
+	ut_assert_nextline(OPENWRT_BOOTING, 6);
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
+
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
+	ut_assert_nextline(OPENWRT_BOOTING, 4);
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
+
+BOOTSTD_TEST(bootflow_openwrt_long_args, UTF_CONSOLE | UTF_DM | UTF_SCAN_FDT);
+
 /*
  * Test the BLS bootmeth against entries that live below a '/boot/' prefix,
  * so that they are only found via the second bootstd prefix. The Fedora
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
