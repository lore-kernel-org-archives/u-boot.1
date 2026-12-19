Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6555606A338
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 00:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FeR2aPVP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A468D60AC8;
	Sat, 19 Dec 2026 00:09:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QCMbwMO7BYcN; Sat, 19 Dec 2026 00:09:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9ABE86106A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797638978;
	b=JiUvigdY0Q1rjZ/cG6VX0FpHvJsnnOCW3xwSGQ1FRAyx7el2lmJuao8FGPFfytfLE0CA
	 GJxU+IZS5tSbzRm4jr+svW8/6DwMdYsES5AET3uqWaLKhEKHYX/D2b6+3WeSNyY/dHG/+
	 /bOomC6SNS5aFP1V2tIVwwUS3/WSgeDx+5LoCOSMrZwwaEjuQG/Viv4Lq0mMHARS3MaxG
	 oXyYgtyFGNXbULwc25kJMnsGgXprQre38+kjS80W6LXUCVwnXvGKMNE2C9dRT3E1A7zM6
	 WY1z75/8I524z699cszouO1+yNbFLbsqBP3T0jGpv6bxIIgMJPsysUQVlHoLSXh18gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797638978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=TM7fZgiMayuVboUH9sINi8FJ/DhuVs39tIVZODWPrlE=;
	b=MspSekebXCTyNxsT4jet7RVABfG9fXH0uzRIymVnGUFL6mcSDN1eghJHBL7RIdlGmCrn
	 qCnTC3y2BsMYr/rU6p+sk1Lxqk2PknYNygVixxr7K56CxTVB+eTAbvBGCBfTLDaObbkUZ
	 aQwJ62vnKverNQZSjfXSLSFIeCX3hU831//oQKaNQ3pLMUDfuNMY1ZE23aJlkRe6Y1eGi
	 reoSArt4S7DdypxlSRTMLTAO7htDf/Mc+KEN3G0rgZe8j0lqxoEMAOL7x+f1acbX5x1Sn
	 KwgTBZ9J1dnvT0E3Ah0AkWhLTUJjALD8/HawpvcQLptuekz19Sv6TScKlMKTKf7VYfA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797638978;
	bh=TM7fZgiMayuVboUH9sINi8FJ/DhuVs39tIVZODWPrlE=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FeR2aPVPXOAG9eGt6BvoxOaM+En/fSGU3P3AcALp2K2Wo6mCgOEAAUbSjBUTWp0ww
	 jsWg8S0ziXuOx4GSESmQuga9JLb3a2ljmsq3fnj5tEUybN7w1ozN6yFeHMbDKQDX9+
	 wi0QOj8FMg8qdNXdz3r8SdA5P3tn7hBKJ/6QKxns59q+2g1UN2ozxMlQykIJLSuzeR
	 xzfwz1fBDf/poZxlyRWB8JrV46y29Pwrp1qGUKKo7bm00GLt6/otJkTCv8fSGTLzMs
	 kqbc1y8SsaQJ34jdSt7Br6VaJEP4xgI0CBUG7vYabcvt2goFP0rCebU224HKF0pLFi
	 8u9YFtvGhJn/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9ABE86106A;
	Sat, 19 Dec 2026 00:09:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E6EDF3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DB68B400F8
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ESUUPXB_SNa for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 00:09:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1691640070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1691640070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 00:09:35 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xegIn-000000002cC-43Ac;
 Sat, 19 Dec 2026 00:09:28 +0000
Date: Sat, 19 Dec 2026 00:09:24 +0000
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
Subject: [PATCH 3/6] bootstd: openwrt: Boot the FIT through imagemap
Message-ID: <3835e4a3e9b579f0f5831028c290e6e6144f7e62.1797638783.git.daniel@makrotopia.org>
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
