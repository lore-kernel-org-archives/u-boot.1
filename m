Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A71606A31C
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RgqijkAJ;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LHRK39NJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF49D405B7;
	Mon,  7 Dec 2026 20:00:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lFybV2OQ3Q_P; Mon,  7 Dec 2026 20:00:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CCFC0405BD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673627;
	b=tOOnhAkQVMm0A8uFwT3vU8u7nFcgOV9QV8ZwS7yGJJTBT0kIRCFuiNKmaCRSWWYMyrg8
	 IzBOBcNvsTG0gQGeSGDC3qq8tp7LZW1XAK1bAueNm1EceXhP176X5v1oTYsFBuUCp4+0L
	 VsTNsI0LJHEXK9IvHzt8zazTN58dKRHjiE4qfQTys0pHhnsgsJ6bT4mHmOBS6T0NhflUI
	 Sg/BKsbntBkVaiG7guhdmwxCiQECAZOoBEe9XEj5nNcQCs9arOGF3JZBRky2oHChB09rY
	 +7HACs0CiMW4LaegcHaESgPKdZ+UFgsT7MUd4rg01DFyxFQFgjKXDqkOBAgGzoU6olA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673627;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=H0UmzmTKfkwI52EgJ4i9gOCB+pwCgvAsKD0pz4cQPeg=;
	b=sKVLIUqGOrclDz9GbeMHXYMSlukVsWCPZxf5o9nszHh83H9DBLUzz7U6l2joIg+JYpUe
	 Fh0/LZOoCD9kbKVNIh2Wn/LHDk9xnnHqi7M4BpUVChUOK2TeKI1Hyhd8fkk7z32HIcdnd
	 bBVk9cJXu/YCCvriN8T5GbGuNTkZO6W0qjGV3s3mUMzYU1nueCsrav//+LmsWBpxkr9cA
	 xPVdvfOZOlMkILQMIt3HqGxXGhN9/a7dOnllZEqSyv1KZioELvwNFfps3c56ZkWEG7VY6
	 VcgFz6H+mEciOJnJYWNARyr0iOuNM77Zs8ymU/Glbd6gd93KUN1xwk5Ol/o9zRtpyWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673626;
	bh=H0UmzmTKfkwI52EgJ4i9gOCB+pwCgvAsKD0pz4cQPeg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RgqijkAJmc9cTrK86vR4kj2iDAj96Mj7c1YrJERIEDx8S8ptKl34W7c982iYq4XD2
	 mUaDoXrkBRqymqIhbzkNyMbpnLm0kyf1LDUt0QlX7cijYMUN9jORW2kbLryj+k/47g
	 pmmzmb1PxcjoKtlbZsPMK2D65MQDKL+efXx/GVVC7mDb437rFNXL4/3nuApXOlTjx/
	 snKLYOOocuxUNz0dHuB3CE8rKge2/dURaN3s7VBbi7orm5V+YyXSmcpfWKgWHpO5uU
	 dmuYMW+E6lauCyIAbraDHRXCT34T96ht07mO0BpUeLVev9ohJGHBjzL8z0Vdfh+5mj
	 5hkFelphG7qBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCFC0405BD;
	Mon,  7 Dec 2026 20:00:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6DB5B49E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5FA9A40100
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1T1oV0eOCu4c for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 76C83400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=LHRK39NJ
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 76C83400F1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:24 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-703be215729so1600194eaf.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673623; x=1797278423;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H0UmzmTKfkwI52EgJ4i9gOCB+pwCgvAsKD0pz4cQPeg=;
 b=LHRK39NJEnV/Nzuv1iQZi8FTBreaN4lLDpnR7e+Xb8elokGP2w2noYoy4AuzFMbM4h
 Zkz6l3DM3uknPcZzurSgzQauuwe+sOtJPqXh1EifXBrjWvhuoLTH8Xbt74E8SclPHt+i
 1sh2OWikR5YgTf2UQZo3eJX+GHHGOAxJv7o5H62eJ5iYn3esWrr1PcbULtHn7CKkvgyb
 d1UMH2qXJcB450Qolfg648cl76+ZiQGcL7Zy8cdqI3s4uI8KTcZyTkco+kq3dVpjTF2F
 P6dQpC6fKFuywlEPtwGQP/czOIN9+Rjy3rEJf7ha1fDUDpxvw2BUR4RaPwGdEdXhKRgH
 MFbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673623; x=1797278423;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H0UmzmTKfkwI52EgJ4i9gOCB+pwCgvAsKD0pz4cQPeg=;
 b=T9yGvYpNnnG+fNKpDMJswyTjh+DHl/+tOdBLPrGjNXqc9gC0mouV9/IXcISCfbgGKP
 hCv/xI8yryry26sFvx70kpP2l33nxXrIi/EursFsqPhmuf5tVoYbREaeI0N7HkAqKDly
 /MJWEweFb+PUoR9IFFltRAc3cMB13XmjCRSsU3xykAfOvyFKrWbme4R7m3C9Mx31K6fQ
 bFujB209L+p/4UGLybFZ7Gb7EjRTzAcWBz87DGSZoDJRO+VQF3a5FtBJpgTwV2ZGjRDG
 EeZt3tqtS6z1TsaeRo/00el2bX2Y9Jt/cZWqe+t67BfXXpZeNCq4hlLPNc8r0199RaAL
 c0hQ==
X-Gm-Message-State: APuU4Z/TIdxJFuTiyTq0MCCFLVH2u+kncpbmXFvh2oOXHW2qT9fUJS1d
 YZi1J2sNHKTaMEefe4diTl37JGhoIg/HUvPCAoUplInozVBYf4WhB2MnAZGZu/YqqCM=
X-Gm-Gg: AZFdTZeFkcb/5+4G9VlFJNUAxFj/SoGcnAYln2Z3uV7s+DRLr2OyFE3GgLax1kTMnxN
 P8Nqapl2SgUQoIJo4GMeXI0VtuY68tjdlwiFM6ibwT8BqMgGvT95VEWT7MjW+rySNQ6TGkU4k45
 EkeSnynv76PaYzcVYvPi6lTYN61KSBJqSTO8Wy2+IP9tDvhHA1kEDD0QUdxreo0NjSVj9eBQQq6
 HFLHfG8ruHc/+Ad2VlAVXbWRWQ5vPhJpiKfXzMHe2d2qg6kXUxYZx54BDJnj1FnDr3eCsYUX/5d
 PV6gRmL/ztNUAkKsg5RBc/CNGFwYXMu2N7tl8EOE+JrB41roCYFgmNHmtlW3VaX7TfJytofavKw
 BieCgkpjd34z0TWSYpUA8ZCpw+UOfrjE7liAZMXkTe3pw+OZVprnHvWwn88cXr8QVEx6Bgc5yCB
 UKZPEcCDjfEaC9QvakpCTQpcgUk2taPDAstLmCsBrx8j3eIYRfoJNYQARZVNqIh4HPMgY2a1H5R
 0I90M/7lWK76NSV2G5qwyCOKLqk2NDPUD/9O813fGafP/zRr36/HMwRRyF73faKLrbPdpNgPrGT
 Vsl688XOqwcFvBKc4VzUyZjVLIvYnFiktg==
X-Received: by 2002:a05:6820:8591:20b0:70b:9806:c916 with SMTP id
 006d021491bc7-71bf206b420mr6654782eaf.51.1796673621802; 
 Mon, 07 Dec 2026 12:00:21 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:20 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 07 Dec 2026 13:59:13 -0600
Subject: [PATCH 7/8] test: dm: fastboot: cover more than one flash backend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-7-611b03ff70e5@baylibre.com>
References: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
In-Reply-To: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: u-boot@lists.u-boot-project.org, Carlo Caione <ccaione@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4916; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=ZfChzNUxFeh0xOG769KwtPZrQzAnLkqDJFJIIA3yXgc=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxA3ym2Dv+TRI9ocwQhQFmMPSPTKGhEt6ndVA
 v7pxykMA4+JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQNxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AtdUH/1qBE5UKugxsOLd9e0BVQ6iH7ukdLXoIbJzqnJL
 lBDM/ea9aAf/1KjbsUdQl4srKW1uBhYZEXU5O6RMq1DgbSQdNXzMi4xEeJl8UAAlDlkmiVfCQ7U
 cYwtyUc/pDn9UX0DO+Fa63MLlHWUlfIJy5T6mIIWPyWMlP9juyRbNe8bdyOS4M23EwG0DqrwK8s
 we4ob9VkLt2u//qHNLiMt9WFFFspY/PmKqsTv1ljvjKNzsWvMHgL2FmAUpimvAl+u7T60PU9lfl
 EfI7v+YYhGqLIyQvrKon1gJR09o1RgB4ywWesVtOQJ/XcV8Cf8Wb/jx/MWo5DZLGPDuTecsxex7
 O+go=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the block flash backend on sandbox next to the MMC one, and test
that each partition name goes to the backend that contains it: a partition
of the block backend's device, a partition only the MMC backend has, a
whole device named by fastboot_block_get_disk(), and a name that no
backend has, for which the host gets the block backend's failure.

The block backend uses mmc2, so that it does not share a device with the
MMC backend on mmc0.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 configs/sandbox_defconfig |  4 +++
 test/dm/fastboot.c        | 88 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index ce7115dda19..a44e1a43111 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -214,7 +214,11 @@ CONFIG_DMA=y
 CONFIG_DMA_CHANNELS=y
 CONFIG_SANDBOX_DMA=y
 CONFIG_FASTBOOT_FLASH=y
+CONFIG_FASTBOOT_FLASH_MMC=y
+CONFIG_FASTBOOT_FLASH_BLOCK=y
 CONFIG_FASTBOOT_FLASH_MMC_DEV=0
+CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME="mmc"
+CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID=2
 CONFIG_FASTBOOT_CMD_FLASHING=y
 CONFIG_ARM_FFA_TRANSPORT=y
 CONFIG_SCMI_FIRMWARE=y
diff --git a/test/dm/fastboot.c b/test/dm/fastboot.c
index 00a66031ca9..a0afefa18c2 100644
--- a/test/dm/fastboot.c
+++ b/test/dm/fastboot.c
@@ -15,7 +15,9 @@
 #include <part_efi.h>
 #include <dm/test.h>
 #include <test/ut.h>
+#include <linux/errno.h>
 #include <linux/stringify.h>
+#include <linux/string.h>
 #include <u-boot/sha256.h>
 
 #define FB_ALIAS_PREFIX "fastboot_partition_alias_"
@@ -300,3 +302,89 @@ static int dm_test_fastboot_flashing(struct unit_test_state *uts)
 	return 0;
 }
 DM_TEST(dm_test_fastboot_flashing, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+#if CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK) && CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC)
+/* Give the whole of mmc2 a name, for dm_test_fastboot_backends() */
+int fastboot_block_get_disk(const char *name, struct blk_desc **dev_desc)
+{
+	if (strcmp(name, "fbtest-disk"))
+		return -ENOENT;
+
+	return blk_get_device_by_str("mmc", "2", dev_desc) < 0 ? -ENODEV : 0;
+}
+
+static int fastboot_test_gpt(struct unit_test_state *uts,
+			     struct blk_desc *desc, struct disk_partition *part)
+{
+	char str_disk_guid[UUID_STR_LEN + 1];
+
+	if (CONFIG_IS_ENABLED(RANDOM_UUID)) {
+		gen_rand_uuid_str(part->uuid, UUID_STR_FORMAT_STD);
+		gen_rand_uuid_str(str_disk_guid, UUID_STR_FORMAT_STD);
+	}
+	ut_assertok(gpt_restore(desc, str_disk_guid, part, 1));
+
+	return 0;
+}
+
+/* Each name goes to the backend that has it, the block backend first */
+static int dm_test_fastboot_backends(struct unit_test_state *uts)
+{
+	char response[FASTBOOT_RESPONSE_LEN];
+	char expect[FASTBOOT_RESPONSE_LEN];
+	struct blk_desc *mmc0, *mmc2;
+	struct disk_partition mmc_part = {
+		.start = 48,
+		.size = 1,
+		.name = "test1",
+	};
+	struct disk_partition blk_part = {
+		.start = 48,
+		.size = 2,
+		.name = "blk1",
+	};
+	u8 buf[512];
+
+	/* The block backend uses mmc2, the MMC backend mmc0 */
+	ut_asserteq_str("mmc", CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME);
+	ut_asserteq(2, CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID);
+	ut_asserteq(0, CONFIG_FASTBOOT_FLASH_MMC_DEV);
+	ut_assertok(blk_get_device_by_str("mmc", "0", &mmc0));
+	ut_asserteq(2, blk_get_device_by_str("mmc", "2", &mmc2));
+	ut_asserteq(sizeof(buf), mmc2->blksz);
+	ut_assertok(fastboot_test_gpt(uts, mmc0, &mmc_part));
+	ut_assertok(fastboot_test_gpt(uts, mmc2, &blk_part));
+
+	/* A partition of the block backend's device */
+	fb_run("getvar:partition-size:blk1", response);
+	ut_asserteq_str("OKAY0x0000000000000400", response);
+
+	memset(buf, 0xaa, sizeof(buf));
+	ut_asserteq(1, blk_dwrite(mmc2, blk_part.start, 1, buf));
+	fb_run("erase:blk1", response);
+	ut_asserteq_mem("OKAY", response, 4);
+	ut_asserteq(1, blk_dread(mmc2, blk_part.start, 1, buf));
+	ut_asserteq(0, buf[0]);
+
+	/* The block backend does not have it, so it goes to the MMC backend */
+	fb_run("getvar:partition-size:test1", response);
+	ut_asserteq_str("OKAY0x0000000000000200", response);
+	fb_run("erase:test1", response);
+	ut_asserteq_mem("OKAY", response, 4);
+
+	/* A whole device named by the board */
+	snprintf(expect, sizeof(expect), "OKAY0x%016zx",
+		 (size_t)(mmc2->lba * mmc2->blksz));
+	fb_run("getvar:partition-size:fbtest-disk", response);
+	ut_asserteq_str(expect, response);
+
+	/* No backend has it: the host gets the first backend's failure */
+	fb_run("getvar:partition-size:nosuch", response);
+	ut_asserteq_str("FAILfailed to get partition info", response);
+	fb_run("erase:nosuch", response);
+	ut_asserteq_str("FAILfailed to get partition info", response);
+
+	return 0;
+}
+DM_TEST(dm_test_fastboot_backends, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+#endif

-- 
2.53.0

