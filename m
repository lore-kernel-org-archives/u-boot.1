Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02C2606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y0rNxffV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scGA6HoJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E06482340;
	Sat, 19 Dec 2026 07:24:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nbFjHBPMC_WB; Sat, 19 Dec 2026 07:24:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8A1E082341
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665070;
	b=qvyzhbOS8UQG42bdRxvBy3g3efusPlmklBQ4q3v6LbQJx+5gX3qkYvUpLML96WcoQMsQ
	 SRWGbK+pAMEnhWSXAZj/fDAXSU0yv8fSO7XkjkfBJW2uHpUnm0/LNhEUws0H5PcU6xF9p
	 Ge/84HZc+OZz7ZBNIlWrBodmQ3c64jJw3CxXwtb5Z5VyUrPPboTeCfn6LwEsDkCSJP0yR
	 iQcuHHigVrIVzb2z0vkt3Nt5O8OI1Tch1DdEJULh74YXTA9oUYARZjG55sHsqH8iei4eG
	 N2KM8sb9pujEvPT16DmEGg05HRIhiFwWt4mSP02lS+a2r4/IiX8s51fT1ot/nJDwvlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665070;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:X-Google-Original-From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jzoSI9lnpCPNsAliCO1TC6nrbUHr5tmBqjgzqn4OsqI=;
	b=h5WFfmbwu9aSLRw2rm/exi/sXYVY/tx4zSHUn6GHvn8bx3gZ8WT+jIn+DvqG3/lYSIpC
	 ITrbARhyY+Ziimf0mShBD1o0KG2a4SrhoMYy04Lx2g4DTaj4QRrKBWVeroWvUtEBt6gbu
	 J2b7KGJWT+A1KYJjb2v/k5ZwSnd/BSqbYBbcu2ftH80uklGWmCn4xWSJ5cd3txm3uEh/K
	 j3lNvLoyN6JBuu9AK/y0TNDzbJr+qjPmxdV26Us+VrTyK4koYdUujToZznsEqIFRo2eq+
	 HGSEqNp4Iaj5XUQGAK2QRa0vCcqPIjTDDXV+oHpNxIZ9fRi3wQd0MU4ufjvz4dwp9vg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665070;
	bh=jzoSI9lnpCPNsAliCO1TC6nrbUHr5tmBqjgzqn4OsqI=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=y0rNxffVqvpMsNAaa+vBYDNF/XI2B4Dj5k+ZVbUizs+0RtG3mcWNyKzSGmw1tdkS9
	 27rh3SPic3S9rnPNpiczdAGJm5YhVsWP7ktsFW5Q+ZMPsFUpiMFgXVd4pnMAUi6ney
	 sx8UkdUKyJ2SH9JA+CMORwdoapKeZxJZL8aYNxYG25asRhpFt6kVOBCE7EAkgYinHQ
	 Y8BE2phmaQKJEHdewB8h8Vj82PK6CtnxKmAzPzQc3Eult8YCFk0UIO2QIsxWglgpXQ
	 ly2LyBbe2ZxgT4Y1YAhDjMa1i23cEj9dgRgM7wiXuWlRRqySK3rqV6KrXFXyGBWv4a
	 bHguZjH85mZyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A1E082341;
	Sat, 19 Dec 2026 07:24:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 80144364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:29:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 60D7240B0B;
 Sat, 19 Dec 2026 01:29:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PKe9ANxJChZp; Sat, 19 Dec 2026 01:29:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6734C40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com;
 envelope-from=otavio.salvador@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=fail (p=quarantine dis=none)
 header.from=ossystems.tech
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=scGA6HoJ
Received: from mail-dy1-x132d.google.com (mail-dy1-x132d.google.com
 [IPv6:2607:f8b0:4864:20::132d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6734C40070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:29:54 +0000 (UTC)
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38a43c0b706so3988792eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797643794; x=1798248594;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jzoSI9lnpCPNsAliCO1TC6nrbUHr5tmBqjgzqn4OsqI=;
 b=scGA6HoJDyceoa4B+2EklxecH3HNWZKWisRix3ZbprT76XBrqP1nBD4OGri3Q0Np7X
 mflPvPA6j4B9s5jgfl4TnOhoMN93nRH0X/eaeF0gJZY7d1xBsZHOR1/vXpCTK9AtOvx8
 ljl+3DOK/fo7jfP4xUkJg5vp5irHZVxffZhrp3+4LU+mR+T8lYTxAnxPlryjgK6IPXdf
 suHKDzBcQsM+s5gb9xl/c7BWfMlHKLoq5Dg0BxAh84LuU54R5/7QJL059q1UHdiX1DI9
 B6vmwnecAbJPZanBJITU9XxtEQn6pQX9lyuznHMzFDq7O4M8QBEY46BIf5OJ4PsFjzlJ
 EpiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797643794; x=1798248594;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jzoSI9lnpCPNsAliCO1TC6nrbUHr5tmBqjgzqn4OsqI=;
 b=l2v9KsjbP0YC8WjV5STCr5aBxMJnUrSzZHFc13Z4RjwCWqjSQwnP3UoD7QYjTT9wPc
 RwXyLNfan/0fk3LgD4N6uimfytOlA1yS7MkNhiBHpqAK1q1QwyBDS90F+IR6VF4uq77F
 n9n+2UglAqJXrrbOJuir2noT+1FwM8rfvMY7z0NoA6iaTSMFW7im4zoizBAkQXYj0LXT
 s68k8RXL9PZ75UKLIVeorwSUrkWbYirYNFV3WzgzAo1kIsTOfEMavLoJ0ZZ5mStJaJSv
 LjVkPG1RrrqsaENh9J9xkfp3d4Zb98b+JxNIVGY8/thNrvNJamQKuxnpswZDD29aJ5p+
 8xUw==
X-Gm-Message-State: AB4q+uGbiGSfFeV9WzvlkdyKiJ6odIIQn0p93PPVys3V8h6ZgcnFISyL
 Xy6P6tYLetqb7aPsg9Rov996wnWYy0jsoaMH6kuCxbQkoRKeYq7KcrvQfJWepA==
X-Gm-Gg: AZFdTZejBGoZP3Gbi713iwWxlZhYjvzPvX+tmpqZ2NKjOeOB56aOu4PcfyFV137bjh1
 kU+HWpCNzbFJclPBMH1ImV/KiPicL325/aZj5eabDvtYDVHf+KHqD3HcP60dA22bJu3ecxU+wuB
 XjyN0nMcaOjRZ8E1L56QZqYiA3A7tyz525W7I5Syo0+vqy16baQ4l6hkQVU0tFN6wxNHr1BwSOF
 cJpAXsNyhl42xFUFu8wc7bn25FRiZyxBcL/FqAIZ1+U5QmLYpIj8WUB56p8rjwChlsIYuRxfL4l
 5j0nUVV4C7G0lacY/DyOwjxgpsYgzTAOwWdShNrNhsIxo8H3Al75xY+LkUZxhdlZQMgOZVFjX/9
 gw1o9mTvK6xoqrnpB6nP6lzhxZOO5AeguaaJw6YZKeheOhSGNyhoJN7ewdPEuSfufas2xWdQ1oY
 wvWdc31x9vZnULcxDUFMfcjeyO517DUnJbLLzf5PZPT3ZFi3MIKrg5vbo8RnhLXNx3UtpCEi4mR
 vZ7XBX2QZ2J1PmMNDFwXiue91QnR5ex9f2BDWLGjhob+REI8huoVZdqdAOTytpEe3w0MVXnG8/U
 qA7ggnOIKnWJ0WwvAnH629epUJAAI0j8uaFjJyBpJEpcn/bEBb28l8CyWjarJCkbocstZV7lq+2
 m/Lz0Qof2DRmkl40DlffAry091uS4R6NubQdF5vAqCzhDSmXf8BhEh0jnCHt4/8he5/9K7UgOSU
 8A94ffvrjtwxE6ux8iGtKb7GalF4epzQgK0DBY2sTOr0m7pT2i2jYemQ==
X-Received: by 2002:a05:7300:5415:b0:387:428e:611e with SMTP id
 5a478bee46e88-38a9a331bc3mr462607eec.23.1797643793634; 
 Fri, 18 Dec 2026 17:29:53 -0800 (PST)
Received: from localhost ([200.163.147.15]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a99fea2bcsm913188eec.3.2026.12.18.17.29.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 17:29:53 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: u-boot@lists.u-boot-project.org
Cc: Gaurav Jain <gaurav.jain@nxp.com>, Tom Rini <trini@konsulko.com>,
 Heiko Schocher <hs@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>
Subject: [PATCH] crypto/fsl: do not use CAAM Job Ring 0 on i.MX6 and i.MX7
Date: Fri, 18 Dec 2026 22:29:51 -0300
Message-ID: <20261219012951.2984834-1-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On i.MX6 and i.MX7, the boot ROM uses CAAM Job Ring 0. The HAB API
functions that U-Boot calls (for example, hab_auth_img) run in the ROM
and use this Job Ring again. U-Boot also uses Job Ring 0, so the ROM
and U-Boot change the same ring. After a HAB call, CAAM operations in
U-Boot fail, for example the hash verification of a FIT image:

  Verifying Hash Integrity ... sha256Error in SEC deq
  CAAM was not setup properly or it is faulty error!

Commit 45651a3d6910 ("imx7: Disable CAAM Job Ring 0") fixed this for
i.MX7 in imx7s-u-boot.dtsi, as a temporary solution. i.MX6 has the
same problem. A device tree fix must go in each board -u-boot.dtsi
that does not include the SoC -u-boot.dtsi, and it does not fix boards
that are not in the U-Boot tree.

When CONFIG_IMX_HAB is enabled on i.MX6 and i.MX7, make the driver skip
Job Ring 0 and use the next enabled Job Ring. If the device tree
enables no other Job Ring, keep Job Ring 0 as before. Without driver
model, use Job Ring 1. The ROM can then use Job Ring 0 and the HAB
functions continue to operate, for example to verify signatures on a
device with HAB open. Configurations without HAB do not change.

Link: https://github.com/Freescale/u-boot-fslc/issues/56
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Stefano Babic <sbabic@nabladev.com>
Cc: NXP i.MX U-Boot Team <uboot-imx@nxp.com>
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
 drivers/crypto/fsl/jr.c | 56 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 54 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/fsl/jr.c b/drivers/crypto/fsl/jr.c
index 3a5032bcaf6..3775b51078d 100644
--- a/drivers/crypto/fsl/jr.c
+++ b/drivers/crypto/fsl/jr.c
@@ -27,6 +27,14 @@
 #include <dm/device-internal.h>
 #include <linux/delay.h>
 
+/*
+ * On i.MX6 and i.MX7, the boot ROM uses Job Ring 0 for the HAB API calls,
+ * see caam_jr_used_by_rom()
+ */
+#define CAAM_ROM_USES_JR0	(IS_ENABLED(CONFIG_IMX_HAB) &&		\
+				 (IS_ENABLED(CONFIG_MX6) ||		\
+				  IS_ENABLED(CONFIG_MX7)))
+
 #define CIRC_CNT(head, tail, size)	(((head) - (tail)) & (size - 1))
 #define CIRC_SPACE(head, tail, size)	CIRC_CNT((tail), (head) + 1, (size))
 
@@ -47,6 +55,11 @@ struct udevice *caam_dev;
 #define SEC_JR0_ADDR(idx)	\
 	(ulong)(SEC_ADDR(idx) +	\
 	 (CFG_SYS_FSL_JR0_OFFSET - CFG_SYS_FSL_SEC_OFFSET))
+
+#define SEC_JR_ID	(CAAM_ROM_USES_JR0 ? 1 : 0)
+
+/* The Job Ring register blocks are 0x1000 apart */
+#define SEC_JR_ADDR(idx)	(SEC_JR0_ADDR(idx) + SEC_JR_ID * 0x1000)
 struct caam_regs caam_st;
 #endif
 
@@ -700,8 +713,8 @@ int sec_init_idx(uint8_t sec_idx)
 	caam = dev_get_priv(caam_dev);
 #else
 	caam_st.sec = (void *)SEC_ADDR(sec_idx);
-	caam_st.regs = (struct jr_regs *)SEC_JR0_ADDR(sec_idx);
-	caam_st.jrid = 0;
+	caam_st.regs = (struct jr_regs *)SEC_JR_ADDR(sec_idx);
+	caam_st.jrid = SEC_JR_ID;
 	caam = &caam_st;
 #endif
 #if CONFIG_IS_ENABLED(OF_CONTROL)
@@ -856,6 +869,42 @@ static int caam_jr_ioctl(struct udevice *dev, unsigned long request, void *buf)
 	return run_descriptor_jr(buf);
 }
 
+/*
+ * On i.MX6 and i.MX7, the boot ROM uses Job Ring 0. The HAB API calls that
+ * U-Boot makes after boot (for example, hab_auth_img) run in the ROM and use
+ * this Job Ring again. If U-Boot also uses Job Ring 0, the ROM and U-Boot
+ * change the same ring, and CAAM jobs fail ("Error in SEC deq").
+ *
+ * Keep Job Ring 0 if the device tree enables no other Job Ring.
+ */
+static bool caam_jr_used_by_rom(struct udevice *dev, u32 offset)
+{
+	ofnode node;
+	u32 reg;
+
+	if (!CAAM_ROM_USES_JR0)
+		return false;
+
+	if (offset != 0x1000)
+		return false;
+
+	ofnode_for_each_subnode(node, dev_ofnode(dev)) {
+		if (!ofnode_is_enabled(node))
+			continue;
+
+		if (!ofnode_device_is_compatible(node, "fsl,sec-v4.0-job-ring"))
+			continue;
+
+		reg = ofnode_read_u32_default(node, "reg", 0);
+		if (reg && reg != offset)
+			return true;
+	}
+
+	printf("caam_jr: Job Ring 0 is used by the ROM, but no other Job Ring is enabled\n");
+
+	return false;
+}
+
 static int caam_jr_probe(struct udevice *dev)
 {
 	struct caam_regs *caam = dev_get_priv(dev);
@@ -879,6 +928,9 @@ static int caam_jr_probe(struct udevice *dev)
 			continue;
 
 		jr_node = ofnode_read_u32_default(node, "reg", -1);
+		if (caam_jr_used_by_rom(dev, jr_node))
+			continue;
+
 		if (jr_node > 0) {
 			caam->regs = (struct jr_regs *)((ulong)caam->sec + jr_node);
 			while (!(jr_node & 0x0F))
-- 
2.54.0

