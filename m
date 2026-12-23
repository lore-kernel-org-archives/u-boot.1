Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219EB606A31F
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ujWoAGzQ;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=cN+h0//G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F069580D84;
	Wed, 23 Dec 2026 14:17:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N2TcdvggSS59; Wed, 23 Dec 2026 14:17:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2264C8100F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035455;
	b=GYAvZrRYBVwqjQXRQQouYUrUyKDOcJHGU4Qz0VA/f6rDFcpaCJNm1Lwgn1rVXnxonK17
	 wPq0R+0Ms5eU2P9VYhR0Rv3+EJPw6L3SM0qxcueLrHgZDJ739xLkphweizvvnyQmzlxw2
	 jqhr2b57bg3oJYbP4UZ1947bNgDsiKoA4QolDhdeGheeKXBMC6dTfcaW9llxL+uykQF+b
	 1EP6QUd/j+eZViHpSSH9lU2WX2UJ6Xnn4764KTjzqOORPDdoNUcGQ+FFf+RnoQFihYqvL
	 PeC577XWZt01hEbNNUoz3rrbM8oydEKc9KltN+TObuP4ZN7xYOt409JTW87/D0llKwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eRbFhVMI/dpe3eweSa0n8jrWkgHzZFrcyT4Wp3Y2qX8=;
	b=e3xzLa14mcVYcSPF5iDDMnr7Hsopn7bjG+++rVyfBhs0isz+s3zTzi0VtX0xc2dI1Qdf
	 DYC3VMWD6vFNvf6Dd3oiTtnYFGZv3j50QC8uW01wfH3Hy0W+ORDe5DeofkVZAD0PIktyf
	 zvvOVbIZdxAIjJAD4KIsK1DUqiHAP89Xg0LLSD6l9YpI4wXMOUTYyzf0hXbh34kTgpUXx
	 7VdMZh8wAaalnD7KUY+0LaDpeAMFFiIpGhYMSO6HtencaCp8uATcJkiJeFxUxzu7x24GC
	 GdInVijnO9OJhq6Mb3u3uSfcW4qS+TP5DjVlB/OKLIWpYAso/H5vDjRcC+NzM7F4qqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035455;
	bh=eRbFhVMI/dpe3eweSa0n8jrWkgHzZFrcyT4Wp3Y2qX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ujWoAGzQcxIp++f1IT0yWddT88QNwSMHdJE5w6m13DzQgyVCr4cwAh5dwVIOhdAfc
	 qmQeLySVRDgNm1gWQ79kcQTXsmmoDyrGaim7Gaxkge6HI9PoHVcC7EKauSAIGV57/k
	 mDWnGgaC8fFCMIC9pLJ1JIxN3z8ha0tODGbA4iTfOJe7J3LYmx2Kd9QWWNnYtfuC/e
	 wiTz0WeK126NM5G6kYKCMUzYkk8/zq/n9Z8kjMip6O8+9kmVZmoMVJIemZwHrxoJ0u
	 3hmFCsIdgA1Y/JgHAvnDhy2X0iLX0niGbmUR3sOahN9J1pAEz4Qfx26hVt08ocd4hm
	 bfnXcsmvv2lOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2264C8100F;
	Wed, 23 Dec 2026 14:17:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CDA742A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AFFFA60B3B
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yRngTsPU2Y3J for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:17:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CFD0360B43
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=116.203.77.234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.203.77.234;
 helo=mail.fris.de; envelope-from=frieder@fris.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de
 header.a=rsa-sha256 header.s=mail header.b=cN+h0//G
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CFD0360B43
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:24 +0000 (UTC)
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
 t=1798035439;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=eRbFhVMI/dpe3eweSa0n8jrWkgHzZFrcyT4Wp3Y2qX8=;
 b=cN+h0//GFFlHTUEL2gV67/BdBGhP/f8pUDCtnYpu3phI4zcPmmH8Zt4R3F2XHMa/4+mTSs
 jSrkgNTleGKm6/bSZTppq6Lfyh0rZtw3FXvXHtrLtLtVkWxe2cIsawfWly0ACNku9LK5sl
 FuyWql+EO5ABWG/cpm608894QBMjSp2vigPIoyF4TI2ZnTpbd7k/NAUejUonQjYDSk3zjQ
 npGhUgt/RyajR3Ipk7ZIaEq4nKXw5B5Zy8f5u1Y9R74NVc8bfhDmr5WwYkqU3wy0V5BkHt
 LQx/CSxBuRMF5J5h0EjdTbmrqUyIiVjT/7avhGVqAZ9ES8FIriLjDhq3is+ezw==
Date: Wed, 23 Dec 2026 15:16:51 +0100
Subject: [PATCH 5/5] test: dm: Add a test for the SMBIOS sysinfo driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-smbios-fw-inventory-v1-5-6adc9ce5b9e4@kontron.com>
References: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
In-Reply-To: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
To: u-boot@lists.u-boot-project.org, Adriana Nicolae <adriana@arista.com>
Cc: Tom Rini <trini@konsulko.com>, Raymond Mao <raymondmaoca@gmail.com>, 
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Vincent Jardin <vjardin@free.fr>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Frieder Schrempf <frieder.schrempf@kontron.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=3379;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=41W/lBHGTW1m89HKoGrau2wIwKizNW4GBSbzCActi5E=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVv7+pubf6OvHVTQ37Zc+a3YVdk9KjbuTLWq0987Z31bc
 TWBJceyo5SFQYyLQVZMkUWK3+K1rVmsj/yx6iiYOaxMIEMYuDgFYCJ79zIyXLIzYNV73HXPgOWl
 FcP3uO3BTlOFtVbITdRatfZDqK2nOMP/kM3vHKXil53qOVR6dMnkd+f/NHxJbtq+/MoaPjsmtvN
 fmQA=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frieder Schrempf <frieder.schrempf@kontron.com>

Sandbox provides neither cache nor processor information, like most
architectures other than armv8. Add a sysinfo-smbios node to the test
devicetree, enable the driver for sandbox and check that the device
probes and reports the cache and processor values as not available.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
 arch/sandbox/dts/test.dts |  4 ++++
 configs/sandbox_defconfig |  1 +
 test/dm/Makefile          |  1 +
 test/dm/sysinfo-smbios.c  | 45 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 51 insertions(+)

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 841923965b0..4e52e3677e4 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -2228,6 +2228,10 @@
 		names = "rev_a", "foo";
 	};
 
+	sysinfo-smbios {
+		compatible = "u-boot,sysinfo-smbios";
+	};
+
 	some_regmapped-bus {
 		#address-cells = <0x1>;
 		#size-cells = <0x1>;
diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index e8b462e7c11..e1f99746f14 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -353,6 +353,7 @@ CONFIG_SPMI=y
 CONFIG_SPMI_SANDBOX=y
 CONFIG_SYSINFO=y
 CONFIG_SYSINFO_SANDBOX=y
+CONFIG_SYSINFO_SMBIOS=y
 CONFIG_SYSINFO_GPIO=y
 CONFIG_DM_THERMAL=y
 CONFIG_PMBUS_THERMAL=y
diff --git a/test/dm/Makefile b/test/dm/Makefile
index 89f9a9d1edf..b57a61892e8 100644
--- a/test/dm/Makefile
+++ b/test/dm/Makefile
@@ -152,6 +152,7 @@ obj-$(CONFIG_RESET_SYSCON) += syscon-reset.o
 obj-$(CONFIG_SM) += sm.o
 obj-$(CONFIG_SYSINFO) += sysinfo.o
 obj-$(CONFIG_SYSINFO_GPIO) += sysinfo-gpio.o
+obj-$(CONFIG_SYSINFO_SMBIOS) += sysinfo-smbios.o
 obj-$(CONFIG_UT_DM) += tag.o
 obj-$(CONFIG_TEE) += tee.o
 obj-$(CONFIG_TIMER) += timer.o
diff --git a/test/dm/sysinfo-smbios.c b/test/dm/sysinfo-smbios.c
new file mode 100644
index 00000000000..6d5e2ef64ad
--- /dev/null
+++ b/test/dm/sysinfo-smbios.c
@@ -0,0 +1,45 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Test for the SMBIOS sysinfo driver
+ */
+
+#include <dm.h>
+#include <sysinfo.h>
+#include <dm/test.h>
+#include <test/test.h>
+#include <test/ut.h>
+
+/*
+ * Sandbox provides neither cache nor processor information, so the driver
+ * must probe and report all of these values as not available.
+ */
+static int dm_test_sysinfo_smbios(struct unit_test_state *uts)
+{
+	struct udevice *dev;
+	char buf[64];
+	void *data;
+	size_t size;
+	int val;
+
+	ut_assertok(uclass_get_device_by_name(UCLASS_SYSINFO, "sysinfo-smbios",
+					      &dev));
+	ut_assertok(sysinfo_detect(dev));
+
+	ut_asserteq(-ENOSYS, sysinfo_get_int(dev, SYSID_SM_CACHE_LEVEL, &val));
+	ut_asserteq(-ENOSYS, sysinfo_get_int(dev, SYSID_SM_CACHE_MAX_SIZE,
+					     &val));
+
+	ut_asserteq(-ENOSYS, sysinfo_get_int(dev, SYSID_SM_PROCESSOR_CORE_CNT,
+					     &val));
+	ut_asserteq(-ENOSYS, sysinfo_get_int(dev, SYSID_SM_PROCESSOR_CORE_EN,
+					     &val));
+	ut_asserteq(-ENOSYS, sysinfo_get_int(dev, SYSID_SM_PROCESSOR_CHARA,
+					     &val));
+	ut_asserteq(-ENOSYS, sysinfo_get_str(dev, SYSID_SM_PROCESSOR_MANUFACT,
+					     sizeof(buf), buf));
+	ut_asserteq(-EOPNOTSUPP, sysinfo_get_data(dev, SYSID_SM_PROCESSOR_ID,
+						  &data, &size));
+
+	return 0;
+}
+DM_TEST(dm_test_sysinfo_smbios, UTF_SCAN_PDATA | UTF_SCAN_FDT);

-- 
2.56.1

