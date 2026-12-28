Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C89E606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Etd8F6jj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD8AD40598;
	Mon, 28 Dec 2026 18:55:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5HDeXNmffWnE; Mon, 28 Dec 2026 18:55:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E684440585
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798484129;
	b=V2279FDv/L79fxlQnuipcgAHEM2oulAnIJQC2L6vS8d3bqoePyRy0trALu60Ky32wTTe
	 /vvFvVnSaGkBtcpr/udUAujrQ5cn2oLRiCNHYHnx+rtsgMtKzU/hOGnrR544M1b5fo6gd
	 ulWc2x5tQ302kdkKeyH2evR62xnhLkPDnSRCAp5nvx8mgvDTxxZP2dch6fUfLdL/KgFGf
	 t3tLzcuPYjNnuG7Drtgm7EvD9kiIMg5gevVws47oZeK8Dv6buXCxmcd7WB6SfWOfJYYMh
	 g+/haaOr5C3DuPLLoHMvQqdwqRaZcri1r1ZvV43/5kmD/rULd+7aRnrKWwSviPSPnlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798484129;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=f0siVsSHyasb5fwDqhMjSWef2REpvtsQo7R7EMUYTB0=;
	b=GIbPur4qrhbvzQb4GeO0XYD2UIB0+lHALRPyiTDbF4Gm9rT6b5maI5+sQNYTRei/3EnS
	 DkzCS+zSyuuxpMQiI3MlwDQyzO8UAjcRYGaBARtUXtggw/RoEtuJCIJNxHL4oTi6J6V8H
	 15Jw8kkK3E7ON9gicbVHEO+Vbsuo4OfQw4tVUwX/jGmAwW13k45CCGVKAItV95oKvYe3P
	 KpymlJ57Izlua5HQQy+QRx6Ey0UiH8S+KWrmVz6fQQPlgI2dHYr7qr0+t1rmS4v5FVjXj
	 j1Lkr6Tv+aqQniIgiEU4Nc6OrPJuk1OTL4xaeROiZLsJ6mL62WLy3zokm7KzBh/wYyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798484129;
	bh=f0siVsSHyasb5fwDqhMjSWef2REpvtsQo7R7EMUYTB0=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Etd8F6jjC8ESWHVVRlMgCKRVJKBmGlSZNLSdVBkUTmErhG+WZkw0ls3ygp1Ekvxp9
	 eCOlgo/D/+WesByUO6jTEFy3TiKAw9ZN7oKVMAm3yPueEUFuzo54b/J34uUm1PY9U/
	 itQZ+mY2gi9WPQuHhqcDsedoWSXEVn45pRynIna5wVMIsmUgr2zqQnJ+uRigVoBUTk
	 EB1jCY9IKVlpz8G4KjD5/OfmQv52kfBOAbpUOUTHw1cfBlQ/jl5bfBcKDOFhza28ch
	 FQ86mcdQgnLHVOHrcfEZWr70vQgFiGSahaUWIz0F/wxhcd1EQCUa9eSvcK8MXBhjtE
	 4Z84kiss7Dy9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E684440585;
	Mon, 28 Dec 2026 18:55:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A4DE43D9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A281B80B20
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A92BKtgQlJTd for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:55:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CEF99808C5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CEF99808C5
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:55:26 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.3)
 (envelope-from <daniel@makrotopia.org>) id 1xiFsL-000000004KF-1lUS;
 Mon, 28 Dec 2026 18:55:17 +0000
Date: Mon, 28 Dec 2026 18:55:14 +0000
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
Subject: [PATCH v2 4/7] bootstd: openwrt: Boot the FIT through imagemap
Message-ID: <75dc76fb2f417fed6789aa9688cdf5f3114f49fb.1798086514.git.daniel@makrotopia.org>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boot a bootflow by handing an imagemap of its partition to bootm, so
that the kernel and the devicetree are read on demand. The configuration
is the one bootm picks for a FIT given without a configuration name. The
bootmeth resolves it once and passes its name on, so that both look at
the same one.

If that configuration has a loadable of type filesystem, set the root
device in bootargs for the boot, replacing a root argument already
there: root=/dev/fit0 for a plain image and root=/dev/dm-0 for one with
a dm-verity node, for which bootm adds the device-mapper arguments. Add
rootwait in both cases, as the kernel has to wait for the device to
appear. Put bootargs back when bootm returns, since bootm appends the
dm-verity arguments on every attempt. An image without a filesystem
leaves bootargs untouched.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v2: no changes

 boot/bootmeth_openwrt.c | 176 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 175 insertions(+), 1 deletion(-)

diff --git a/boot/bootmeth_openwrt.c b/boot/bootmeth_openwrt.c
index fc00dd3adfd..0a474ee2e30 100644
--- a/boot/bootmeth_openwrt.c
+++ b/boot/bootmeth_openwrt.c
@@ -10,15 +10,25 @@
 #include <blk.h>
 #include <bootdev.h>
 #include <bootflow.h>
+#include <bootm.h>
 #include <bootmeth.h>
 #include <dm.h>
+#include <env.h>
 #include <image.h>
 #include <imagemap.h>
 #include <malloc.h>
 #include <part.h>
+#include <asm/global_data.h>
 #include <linux/err.h>
 #include <linux/libfdt.h>
 
+/* Block devices Linux provides for the filesystem image of a booted FIT */
+#define OPENWRT_ROOT_FIT "/dev/fit0"
+#define OPENWRT_ROOT_VERITY "/dev/dm-0"
+
+/* Longest command line bootflow_cmdline_set_arg() handles */
+#define OPENWRT_CMDLINE_SIZE 2048
+
 /**
  * openwrt_map_fit() - Map the FIT metadata of a partition
  *
@@ -53,6 +63,100 @@ static int openwrt_map_fit(struct udevice *imdev, const void **fitp)
 	return 0;
 }
 
+/**
+ * openwrt_conf_node() - Select the FIT configuration to boot
+ *
+ * The choice is the one bootm makes for a FIT given without a configuration
+ * name.
+ *
+ * @fit:	FIT to look in
+ * Return: offset of the configuration node, or negative on error
+ */
+static int openwrt_conf_node(const void *fit)
+{
+	int ret = -ENXIO;
+
+	if (IS_ENABLED(CONFIG_FIT_BEST_MATCH))
+		ret = fit_conf_find_compat(fit, gd_fdt_blob());
+	if (ret < 0 && ret != -EINVAL)
+		ret = fit_conf_get_node(fit, NULL);
+
+	return ret;
+}
+
+/**
+ * openwrt_root() - Get the root device a FIT configuration asks for
+ *
+ * Linux maps a filesystem image of the booted FIT as OPENWRT_ROOT_FIT. With
+ * dm-verity that device only backs OPENWRT_ROOT_VERITY, which bootm sets up
+ * on the kernel command line.
+ *
+ * @fit:	FIT to look in
+ * @noffset:	Offset of the configuration node
+ * Return: device to pass as root=, or NULL if there is no filesystem image
+ */
+static const char *openwrt_root(const void *fit, int noffset)
+{
+	const char *root = NULL;
+	const char *uname;
+	int img, i;
+	u8 type;
+
+	for (i = 0;; i++) {
+		uname = fdt_stringlist_get(fit, noffset, FIT_LOADABLE_PROP, i,
+					   NULL);
+		if (!uname)
+			break;
+
+		img = fit_image_get_node(fit, uname);
+		if (img < 0 || fit_image_get_type(fit, img, &type) ||
+		    type != IH_TYPE_FILESYSTEM)
+			continue;
+
+		if (IS_ENABLED(CONFIG_FIT_VERITY) &&
+		    fdt_subnode_offset(fit, img, FIT_VERITY_NODENAME) >= 0)
+			return OPENWRT_ROOT_VERITY;
+
+		root = OPENWRT_ROOT_FIT;
+	}
+
+	return root;
+}
+
+/**
+ * openwrt_set_root() - Set the root device in the bootargs variable
+ *
+ * @root:	Device to pass as root=
+ * @savedp:	set to a copy of the previous bootargs, NULL if there was none;
+ *		valid on failure as well
+ * Return: 0 on success, negative errno on failure
+ */
+static int openwrt_set_root(const char *root, char **savedp)
+{
+	const char *bootargs = env_get("bootargs");
+	char with_root[OPENWRT_CMDLINE_SIZE];
+	char cmdline[OPENWRT_CMDLINE_SIZE];
+	int ret;
+
+	if (bootargs) {
+		*savedp = strdup(bootargs);
+		if (!*savedp)
+			return -ENOMEM;
+	}
+
+	ret = cmdline_set_arg(with_root, sizeof(with_root), bootargs, "root",
+			      root, NULL);
+	if (ret < 0)
+		return ret;
+
+	ret = cmdline_set_arg(cmdline, sizeof(cmdline), with_root, "rootwait",
+			      BOOTFLOWCL_EMPTY, NULL);
+	if (ret < 0)
+		return ret;
+
+	return env_set("bootargs", cmdline);
+}
+
 static int openwrt_check(struct udevice *dev, struct bootflow_iter *iter)
 {
 	if (bootflow_iter_check_blk(iter))
@@ -97,9 +201,79 @@ static int openwrt_read_bootflow(struct udevice *dev, struct bootflow *bflow)
 	return 0;
 }
 
+/**
+ * openwrt_prepare() - Select the configuration and the root device to boot
+ *
+ * @imdev:	imagemap device covering the partition to boot
+ * @confp:	on success, the configuration as "#name", allocated
+ * @rootp:	on success, the device to pass as root=, NULL for none
+ * Return: 0 on success, negative errno on failure
+ */
+static int openwrt_prepare(struct udevice *imdev, char **confp,
+			   const char **rootp)
+{
+	const char *name;
+	const void *fit;
+	int noffset;
+	char *conf;
+	int ret;
+
+	ret = openwrt_map_fit(imdev, &fit);
+	if (ret)
+		return log_msg_ret("fit", ret);
+
+	noffset = openwrt_conf_node(fit);
+	if (noffset < 0) {
+		printf("Could not find configuration node\n");
+		return -ENOENT;
+	}
+
+	name = fdt_get_name(fit, noffset, NULL);
+	conf = malloc(strlen(name) + 2);
+	if (!conf)
+		return -ENOMEM;
+	sprintf(conf, "#%s", name);
+
+	*confp = conf;
+	*rootp = openwrt_root(fit, noffset);
+
+	return 0;
+}
+
 static int openwrt_boot(struct udevice *dev, struct bootflow *bflow)
 {
-	return -ENOSYS;
+	const char *root = NULL;
+	struct udevice *imdev;
+	struct bootm_info bmi;
+	char *saved = NULL;
+	char *conf = NULL;
+	int ret;
+
+	ret = imagemap_create(bflow->blk, NULL, bflow->part, &imdev);
+	if (ret)
+		return log_msg_ret("im", ret);
+
+	ret = openwrt_prepare(imdev, &conf, &root);
+	if (!ret && root)
+		ret = openwrt_set_root(root, &saved);
+	if (ret) {
+		imagemap_cleanup(imdev);
+		goto out;
+	}
+
+	bootm_init(&bmi);
+	bootm_info_set_imagemap(&bmi, imdev);
+	bmi.addr_img = conf;
+	ret = bootm_run(&bmi);
+
+out:
+	/* A boot which returns must not leave its root device to the next one */
+	if (root)
+		env_set("bootargs", saved);
+	free(saved);
+	free(conf);
+
+	return ret;
 }
 
 static int openwrt_bootmeth_bind(struct udevice *dev)
-- 
2.56.1
