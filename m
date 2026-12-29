Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE563606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 18:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=owfmwHaZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=MiK3IeAg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=HR4J+MW5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B000760747;
	Tue, 29 Dec 2026 18:05:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cyuREQLobndp; Tue, 29 Dec 2026 18:05:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B2E32606D7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798567532;
	b=L4cCDAUPcGW/zW62+lrRg70oYF3t8sG7jc8eqUA1dshn/UowJHxnPSlsT5Tb5Xp8bx3D
	 dIlCJg5otk+DatucfvfVXt3vtmrRQMvI3Xfx+2yu2laiJOgBX5m5GKpYqB+/TyDfRkNso
	 81SYN9UX72n5IWWGSpKrnrrHIzIi2wX9Y6TRhMZXr+T69Jdkte3gGgtnh6ZT47ea6KQAX
	 OwH60i/m+86tFB7GATC5XXLKokfFBFjMP5X5sdf3DQB14apviSMHiN2nSlefWx4cGc2DP
	 UYO+XCfUCLT29MI7FZURjCykSJPm5wIkh2s5nAs+Rhvx8xl3Enur/XTqrpRXwkIVIZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798567532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Received:List-Unsubscribe-Post:From:To:
	 Cc:Subject:Date:Message-id:X-Mailer:In-reply-to:References:
	 MIME-version:Content-type:Content-transfer-encoding:Reporting-Meta:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+twsNiCLXaFi94f0+/mzRukt/yxc6k6+F1z47iZAc6I=;
	b=jvJoEl3/rAiEaL28lG0Uv8UBJPIG8RbaZ+bSvaHvp7uGlN5+/3G4yiVJ3LCRAfrO5DOf
	 mCTHsqBMJitkUXEc2amtzvxCewRXKSTPHfpV2ggPU5q89E5XMEFT4+vio+0QyoZtkWydP
	 tRuvpktGSOjtf0UUm/iNVsKZXVPo+bqrlp8loAz+yWHNiFdv08PREbYqt1oigrwMcwWYb
	 46QBEh6ciVONiBp7lLiyednsLkZ+XwH+7JqhHUH//AZE8oXLdOgDlK6djU0TQLYnj5UXD
	 8HNJnx5IJsuXwbfFVATCMSBfFC9DtM56dbJi+6XnRKPbAwMnBprL6zBkPY1d6mAPR2g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=alegon.dev;
	dkim=pass header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=MiK3IeAg;
	dkim=pass header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=HR4J+MW5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798567532;
	bh=+twsNiCLXaFi94f0+/mzRukt/yxc6k6+F1z47iZAc6I=;
	h=From:To:Cc:Subject:Date:In-reply-to:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=owfmwHaZns3HIE7plOyY/3SjHqgiyUlbLIX6qAJ9MlO63xUlDVg+W5G15A6fWCTCP
	 W7TkUvFjnWc6X8Zb7T+omNb4PBiWrKlwmGsnBBj9ay3vSJxopBnMxzxW8coaTfOsye
	 WOxv73kcnGZ2I6m8rKGhIDdh6HfYTVDpCiWXFiSKzpptIrSyQidyZx8/dHcIVbQMca
	 xkWZ2wYIJiOtVTaJmJIEl+kv0kAhyW7NvcPq0TmDtHINm8+N0LkOt74rrBKogQ8N9N
	 xWvYyEBNcedctE7UtQ13QuqQ8olOrh62ZsjJdOenDtM3LVs62/+pmClkZD2S3JM9Kc
	 pV8JBm3kWe9Iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B2E32606D7;
	Tue, 29 Dec 2026 18:05:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6439EB6A
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1C5EF606CA
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HAZTouIeJcnv for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 18:05:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 31F0D606D7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=155.248.140.126
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=155.248.140.126;
 helo=aee248adj126.mad1.oracleemaildelivery.com;
 envelope-from=bounces+u-boot=lists.u-boot-project.org@mad1.rp.oracleemaildelivery.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=alegon.dev
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev
 header.a=rsa-sha256 header.s=mail header.b=MiK3IeAg; 
 dkim=pass (2048-bit key) header.d=mad1.rp.oracleemaildelivery.com
 header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256
 header.s=prod-mad-20220811 header.b=HR4J+MW5
Received: from aee248adj126.mad1.oracleemaildelivery.com
 (aee248adj126.mad1.oracleemaildelivery.com [155.248.140.126])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 31F0D606D7
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=mail; d=alegon.dev;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=+twsNiCLXaFi94f0+/mzRukt/yxc6k6+F1z47iZAc6I=;
 b=MiK3IeAg2FDpzpGBoUjDvKdB8V5EzWeiztR2+1uo7IsfYZE0o+ZTkxJPKDSzoC7Yd+FDrzdMwrBv
 RpZvLIdrHzChYcaRvFpK4YIwH/I9cWD89DVvPXTwIIZlTOlsCy//cPIvWcNWr863k6fQp0cMLAvk
 F2jmUFNoBovxARV2jp1o8OXf4uyfcqiOWURainwAJgC0CRea1kCMtXP5pIYb+tdj/RswKIKhBkti
 o1UBAvO0uQD1469V5Jnj33HnCJKema7XnxwdUQw7DxL0TFmNe0+2uWzOEOEJ3+qSZWGYIuNqiAJM
 NLwmnAmlez2KaL3Xq98kyp4BpTQ1DYq3L4Ulaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=prod-mad-20220811;
 d=mad1.rp.oracleemaildelivery.com;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=+twsNiCLXaFi94f0+/mzRukt/yxc6k6+F1z47iZAc6I=;
 b=HR4J+MW5Y0LPbDiwseLXMp0ScA+oJfAF1npWKlWEBkRUnV4lTroTEaLFDYQr9Vw2Up/iHQOMIwl+
 rmPuSKiO0Pz2u313vkAuOZOc3N/2VaNCcSo6yy2rtgnw0wkorMJq5TRzbEtVO5PmNreBXq0RzVS4
 gJSnayck8cfOkefj476IRz8sciSJ86gji4ssGYShhTlEeeqQJN5inuexS26a2BNCST6mJJrezXP5
 NpP2+OTVFOVjnPIM6xdFWdqa1kDKcVAA//EkjoIh3c0gBZq6ZfIvvDfn6d3zenTKejZgiMOFjWhv
 Y6WjefLlAm4vtPogDm2wOmPbUv5Bi+6ZJrv7RQ==
Received: by omta-ad1-fd2-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com
 (Oracle Communications Messaging Server 8.1.0.1.20261204 64bit (built Dec  4
 2026)) with ESMTPS id
 <0TQT1CAMKJL5RC50@omta-ad1-fd2-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com>
 for
 u-boot@lists.u-boot-project.org; Tue, 29 Dec 2026 18:05:29 +0000 (GMT)
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,	Sughosh Ganu <sughosh.ganu@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
Subject: [PATCH 4/4] drivers: rng: add generic Jitterentropy RNG driver
Date: Tue, 29 Dec 2026 19:05:01 +0100
Message-id: <20261229180504.3182337-5-me@alegon.dev>
X-Mailer: git-send-email 2.55.0
In-reply-to: <20261229180504.3182337-1-me@alegon.dev>
References: <20261229180504.3182337-1-me@alegon.dev>
X-Archived-By: <archiver.kernel.org>
MIME-version: 1.0
Content-type: text/plain; charset=UTF-8
Content-transfer-encoding: 8bit
Reporting-Meta: AAHglszwlhcB1fdDkqKEn4dwpidp3DXAJyoBSbr2PyW1Z4w/oRXhzp7D9nSK/I55
 yCIrJhxs4vhCJi2G3efU1YVeZgAhYjXOb5sk01gdpSBLnklJtU4sp6YbQDDDGTh4
 0u2/hnlOcBm7KdW6Cy89beYZ0TSA3KuGcnUyIbnwmQctHGG5OWyLh5/MeBcjz+Qm
 0qecMe+zgBShIJpBp0GQqPQNNAhUnPZGTs0HBE/eNTGZzM+l+X6BCiIyiwiFrisA
 hXLaTzKselmC+a1KtCmOlkT1yhIJWlUy4/NfLPB5HmpFpJOmpbwtFmwCfK2OFUXJ
 LxYRS75f6m7zoXV3UN3DIJ6d0FO02h82e+NGR7DtWrGnOoiG2osCU+kZlhnzrpU3
 qOlBPwVHiOUDlHqkXcAwsG9lcbvC9l4oJMQcCoxhx131MQ9CuY7LCNp/x2eLoQ==
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that previous commits have added the required plumbing for building
the Jitterentropy library with Kbuild, let's implement a straightforward
RNG driver that uses that library to generate random numbers that
conform to applicable standards.

This is a software-only RNG driver that does not communicate with any
peripheral, so `U_BOOT_DRVINFO` is used to force its binding to a dummy
device irrespectively of the device tree.

Signed-off-by: Alejandro González <me@alegon.dev>
---
 MAINTAINERS                     |   5 ++
 drivers/rng/Makefile            |   1 +
 drivers/rng/jitterentropy_rng.c | 127 ++++++++++++++++++++++++++++++++
 3 files changed, 133 insertions(+)
 create mode 100644 drivers/rng/jitterentropy_rng.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 08da8a965ae..112f246fdbf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1162,6 +1162,11 @@ M:	Vincent Jardin <vjardin@free.fr>
 S:	Maintained
 F:	drivers/thermal/jc42.c
 
+JITTERENTROPY RNG
+M:	Alejandro González <me@alegon.dev>
+S:	Maintained
+F:	drivers/rng/jitterentropy_rng.c
+
 KWBIMAGE / KWBOOT TOOLS
 M:	Pali Rohár <pali@kernel.org>
 M:	Marek Behún <kabel@kernel.org>
diff --git a/drivers/rng/Makefile b/drivers/rng/Makefile
index b0650151dd4..ee6304197e3 100644
--- a/drivers/rng/Makefile
+++ b/drivers/rng/Makefile
@@ -21,3 +21,4 @@ obj-$(CONFIG_TPM_RNG) += tpm_rng.o
 obj-$(CONFIG_RNG_JH7110) += jh7110_rng.o
 obj-$(CONFIG_RNG_TURRIS_RWTM) += turris_rwtm_rng.o
 obj-$(CONFIG_RNG_EXYNOS) += exynos-trng.o
+obj-$(CONFIG_RNG_JITTERENTROPY) += jitterentropy_rng.o
diff --git a/drivers/rng/jitterentropy_rng.c b/drivers/rng/jitterentropy_rng.c
new file mode 100644
index 00000000000..100697e6289
--- /dev/null
+++ b/drivers/rng/jitterentropy_rng.c
@@ -0,0 +1,127 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Use the Jitterentropy library to provide random numbers through U-Boot's
+ * UCLASS_RNG.
+ *
+ * Copyright (C) 2026 Alejandro González <me@alegon.dev>
+ */
+
+#define LOG_CATEGORY UCLASS_RNG
+
+#include <dm.h>
+#include <dm/device_compat.h>
+#include <rng.h>
+#include <jitterentropy.h>
+
+#define DRIVER_NAME "jitterentropy_rng"
+
+struct jitterentropy_rng_priv {
+	struct rand_data *collector;
+};
+
+static int jitterentropy_rng_probe(struct udevice *dev)
+{
+	struct jitterentropy_rng_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	unsigned int jent_flags = JENT_DISABLE_INTERNAL_TIMER |
+				  JENT_FORCE_FIPS | JENT_NTG1;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_1))
+		jent_flags |= JENT_MAX_MEMSIZE_1kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_2))
+		jent_flags |= JENT_MAX_MEMSIZE_2kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_4))
+		jent_flags |= JENT_MAX_MEMSIZE_4kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_8))
+		jent_flags |= JENT_MAX_MEMSIZE_8kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_16))
+		jent_flags |= JENT_MAX_MEMSIZE_16kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_32))
+		jent_flags |= JENT_MAX_MEMSIZE_32kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_64))
+		jent_flags |= JENT_MAX_MEMSIZE_64kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_128))
+		jent_flags |= JENT_MAX_MEMSIZE_128kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_256))
+		jent_flags |= JENT_MAX_MEMSIZE_256kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_512))
+		jent_flags |= JENT_MAX_MEMSIZE_512kB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_1024))
+		jent_flags |= JENT_MAX_MEMSIZE_1MB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_8192))
+		jent_flags |= JENT_MAX_MEMSIZE_8MB;
+
+	if (CONFIG_IS_ENABLED(RNG_JITTERENTROPY_MEMSIZE_65536))
+		jent_flags |= JENT_MAX_MEMSIZE_64MB;
+
+	ret = jent_entropy_init_ex(CONFIG_RNG_JITTERENTROPY_OSR, jent_flags);
+	if (ret) {
+		dev_err(dev, "Jitterentropy initialization failed: %d\n", ret);
+		return -EIO;
+	}
+
+	priv->collector = jent_entropy_collector_alloc(
+		CONFIG_RNG_JITTERENTROPY_OSR, jent_flags);
+	if (!priv->collector) {
+		dev_err(dev, "Jitterentropy collector allocation failed\n");
+		return -ENOMEM;
+	}
+
+	return 0;
+}
+
+static int jitterentropy_rng_read(struct udevice *dev, void *data, size_t len)
+{
+	struct jitterentropy_rng_priv *priv = dev_get_priv(dev);
+	ssize_t ret;
+
+	if (!data || !priv->collector)
+		return -EINVAL;
+
+	ret = jent_read_entropy_safe(&priv->collector, data, len);
+	if (ret < 0 || (size_t)ret != len) {
+		dev_err(dev, "Jitterentropy read failed: %zd\n", ret);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+static int jitterentropy_rng_remove(struct udevice *dev)
+{
+	struct jitterentropy_rng_priv *priv = dev_get_priv(dev);
+
+	jent_entropy_collector_free(priv->collector);
+	priv->collector = NULL;
+
+	return 0;
+}
+
+static const struct dm_rng_ops jitterentropy_rng_ops = {
+	.read = jitterentropy_rng_read,
+};
+
+U_BOOT_DRIVER(jitterentropy_rng) = {
+	.name = DRIVER_NAME,
+	.id = UCLASS_RNG,
+	.ops = &jitterentropy_rng_ops,
+	.probe = jitterentropy_rng_probe,
+	.remove = jitterentropy_rng_remove,
+	.priv_auto = sizeof(struct jitterentropy_rng_priv),
+};
+
+U_BOOT_DRVINFO(cpu_jitterentropy_rng) = {
+	.name = DRIVER_NAME,
+};
-- 
2.55.0

