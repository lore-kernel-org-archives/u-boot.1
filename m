Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E87606A332
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Heh2ALvE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uR1uL7s3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B55E405EF;
	Mon, 21 Dec 2026 10:01:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 12v9oSCKOaYh; Mon, 21 Dec 2026 10:01:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 875F8405DC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847304;
	b=LTunA6m9109ZyWyI6X/Ysd1sqag99a1FKF+9Ia5Z4nQyv6Jue+uCD+vovaqQ77/KgjMm
	 bu4g9SbMiv9HnVg7meqjP+ni0CLXFxzZjVW3Hq1qvaDMgAivXt/hJfypPhG2+lK5pmz/j
	 gLZo9kCJCErRk4vdpIgAf097jY6etbEtZZrQ4I+keDn1G6I3zOMfRkHDfJP/4qSyersRn
	 +5NnjsmcgDz9ixU6tAnCU5Cckznda9SutSLoK389vflQLwrVOJYDVJ0GWXkzH4wkhuKUB
	 o1rsY8joOw3ELcxWfFi+TqGVTsnx+G/fGAFzdrGESXwyNR/H3O3hf6o5WV7us4a/MXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7OSu7iPWS0z0R78bPDC336EEC1vU6JDJmkvUdjzVbsM=;
	b=PfmcX+7F655LzJ5nPsrQUVzgP2j6YOg1jPJNnXfND7S/Snpjr3EQmIg7Rql82owhzgTr
	 dOzE758sPlYD8c/lzt8CkZqqQT7q1tlEi+pY7t1HrEkTNhigDRG/843xfPuA35uxhS8/Y
	 RbMmwBrFwQZIhFmtK6+A/Ck9VvkwO97vpOVDzu64EknrNpPuY/0t1f1V5W2qO518MkVlD
	 TfBiwtzMQwl9vZ+s9JYJzEpqmJ2NXyDjHEE5a9P6pHsYDLAv287NiecGvRF8PuQfmkNUa
	 +O60BJmFwG3Oae50e8BAyQ7MRbwQLTrAH/+7+n3UiPpUNF6Be+4V9lGD3fNQ4cFn35w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847304;
	bh=7OSu7iPWS0z0R78bPDC336EEC1vU6JDJmkvUdjzVbsM=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Heh2ALvETaZ7Dmwb6A8poiYv93Vo8YCtjcl2ZI+u9LXSryiqavdhy7nm2AfAPR7P0
	 u5skFnLU84dBcfWTkwnbwXB3tFEpYzYUdeC3D4KiTb2Pah+mExOzeFuCQXj9Osv5iT
	 PAjyfauNIkOmUhSE1WerWwKT8FVgVJrkP3Ej+aNgRFQjPh3hgv8z2M24z6oRvr32C3
	 fEb+e06BStrz5qpNscJN/Yo5slFLsatuQxTWLPCZK2sKxgpK37XxpDbdeuD0ktScXQ
	 nmylYELvAeVYv4ap5AEmH46rXyh/XawG+kcYLm4tLNy7/xGOsDsyJV0wwH/CsOLHey
	 IaYw0hbrBEyuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 875F8405DC;
	Mon, 21 Dec 2026 10:01:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B6C4105
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:30:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1D30A60622
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:30:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a4Bo2PxEtEec for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:30:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 05D4260621
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uR1uL7s3
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05D4260621
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:30:03 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so1987205e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797841802; x=1798446602;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7OSu7iPWS0z0R78bPDC336EEC1vU6JDJmkvUdjzVbsM=;
 b=uR1uL7s3rUCknGMOeMTBi/TYhMVoixJI/H+/K8q81H2phpSMs6A3Zt2OZYn9/ptLmT
 W0udi5A8+cWc3Zx4VZETdlCPcx2tSvN1o1yHRdhs33Gti2BnZ9s6dZhOmLxsKaXMPUXc
 RggnbZcyPzeyhd0FXpu/ygbI6O+nPtUxW3wHb5XjB2maUlhUcWNnhTZoAVBeEALUL9ST
 h6sKPY524tckWOlb5dDAvGp7sS1h5hSq6B6M9WmuTlP1U/+eslWCQjffoE8szxdPKcy1
 OqvnJcOauv4LFHc9SFhVnzRhBHCPK+KVOdU461Y+DnpVKd8Y5nHIdBzENRYl4wGMR74Z
 Y1tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797841802; x=1798446602;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7OSu7iPWS0z0R78bPDC336EEC1vU6JDJmkvUdjzVbsM=;
 b=26WzhyAmLPZVlT9jhosolA3Rn7kAHowcG6Ux3B6OzTjsPaBp3h62UyI2ZyoxY8eJDZ
 uy+djz/6xWpL99divZlcqqJBkCGjiQmXs2Yx5DjS9a/ohaTjwD6M81utbcX9wIzQElME
 UcYD346UN9IVx27U4BTpWUOHGBQS8IiJgqUjm79xHjcZ8QikLmgTQC9uP3FFfLPTOmCX
 TUgD3C+IuMrJbXJSG8XjMnrGqcQn8FiaoLmS7Ye9vJKMgLHHdPLKlwAriZO7X+KTfHih
 p6U82Xn7heRt/9lPtU8D9tZ/uFO4WrZOIW6cyDBPlsVQJ8t+YQ7ipAtqwCtocPtV4j5R
 l1dA==
X-Forwarded-Encrypted: i=1;
 AL+hErHm12b0gJGLY/oCojS9kIav9ZHMbwlpaLUdT1qmql8ExN8bmQyte1B4UhUu5HZs44mTdLvMwHA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHYcio4nbT2cneSbxFJ2ME5ifcSjJVdiZRNNfaHxgncmG3Oejt3
 PQcawgqXOr42AdbEEx7OPkdYp2V8ls17Vk/fE5JPZ6BvrYB6tm95t8g0
X-Gm-Gg: AZFdTZedIyWBaS5fMDWpOvxTbIzYsRBs3ikp/95g4aaDaOuwA7CF9VfLsAsaex5OebI
 Jh4fsfd36XBmNTZcqZyjQmORtj2a1drbCHLN4H1mUfxUiGIbFhgcqI1yDcT872BfINQVKoEfKzE
 BFioGRt9GmTxYcJEXbxFMBDHykok1v07sfeh55+w/fCYesOk9iUhhkz27Z8SPE1hidEXWi5b3oC
 utQUP92rkUvwq3C4Vkp6mzIbYajPayXXJlOP5LeI6wRK+HF1zR4+JxCsrGuPVE4H5X3EstYyNAo
 WZHsw7x9gK4t2VbyjT8ABdnKDuAhT0u7hLxtgJ+jI6L4B8yTJ7BxAcV0j2Nip1FGfxp4Hafzi3N
 5WnCGvmcEdRgE8zla2GPm/dum0xOPSGyJuvr6w4quNndzvZVi9bd9et0F2q23Tu/PJQnDd61Cc+
 yxG7syumMv/qxkMgWqo0BG79XMH0aZe5dOfy6g8bs2i8CEhljTD+Xx0XTj8IkzP0CZxTwNVElCb
 A2/PI/yrm5pBE9+QtT+p+cO/QV8fD36FTQQ6LsfHOHKVRzaZJE/uwpjs/h6oWgZ4GSpflzH9ahT
 b1EMCvPaxrFp2rMGpQiFnp8mdSstpUX8sIWKq/d4lHriJCjJLJTzen4jKRqz55eP7f9Fldpv6/r
 47ggfUTLwyjJQ3V7nVGdr5n00/lkkfgRm79jBq2VdRp34jKouYY9D/4LKN6aiW6uqN0VV+AUlzJ
 SuoQ==
X-Received: by 2002:a05:600c:c096:b0:4bd:b4af:d1ff with SMTP id
 5b1f17b1804b1-4bdb4afd3c8mr78562665e9.0.1797841801477; 
 Mon, 21 Dec 2026 00:30:01 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm3733564f8f.42.2026.12.21.00.29.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:30:00 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 "Maxin B. John" <maxin.john@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Charles Perry <charles.perry@microchip.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Subject: [PATCH v14 09/10] doc: develop/driver-model: firmware_loader:
 document new FS and FIP API
Date: Mon, 21 Dec 2026 09:29:18 +0100
Message-ID: <20261221082921.77478-10-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221082921.77478-1-ansuelsmth@gmail.com>
References: <20261221082921.77478-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:01:21 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the firmware loader documentation with the new
get_fw_loader_from_node() and request_firmware_size() API and the new FIP
config.

Provide additional example and description of the new suggested order of
operation on dynamic buffer allocation with request_firmware_size() and how
to reach a firmware loader device.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 doc/develop/driver-model/firmware_loader.rst | 95 ++++++++++++++++++--
 1 file changed, 86 insertions(+), 9 deletions(-)

diff --git a/doc/develop/driver-model/firmware_loader.rst b/doc/develop/driver-model/firmware_loader.rst
index 2d11a74d5e2f..d4e8063e9d72 100644
--- a/doc/develop/driver-model/firmware_loader.rst
+++ b/doc/develop/driver-model/firmware_loader.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: GPL-2.0+
 .. Copyright (C) 2018-2019 Intel Corporation <www.intel.com>
 
-File System Firmware Loader
+Firmware Loader
 ===========================
 
 This is firmware loader for U-Boot framework, which has very close
@@ -13,9 +13,17 @@ and binary) from the storage device in file system format into target location
 such as memory, then consumer driver such as FPGA driver can program FPGA image
 from the target location into FPGA.
 
-To enable firmware loader, CONFIG_FS_LOADER need to be set at
+FIP firmware loader can be used to load a firmware from a specific FIP entry
+referenced by the specific UUID into target location such as memory, then
+consumer driver such as PHY driver can load such firmware to make the PHY
+operational.
+
+To enable file system firmware loader, CONFIG_FS_LOADER need to be set at
 <board_name>_defconfig such as "CONFIG_FS_LOADER=y".
 
+To enable FIP firmware loader, CONFIG_FIP_LOADER need to be set at
+<board_name>_defconfig such as "CONFIG_FIP_LOADER=y".
+
 Firmware Loader API core features
 ---------------------------------
 
@@ -23,11 +31,11 @@ Firmware storage device described in device tree source
 -------------------------------------------------------
 For passing data like storage device phandle and partition where the
 firmware loading from to the firmware loader driver, those data could be
-defined in fs-loader node as shown in below:
+defined in fw-loader node as shown in below:
 
 Example for block device::
 
-	fs_loader0: fs-loader {
+	fw_loader0: fs-loader {
 		bootph-all;
 		compatible = "u-boot,fs-loader";
 		phandlepart = <&mmc 1>;
@@ -40,20 +48,31 @@ device, it can be described in FDT as shown in below:
 
 Example for ubi::
 
-	fs_loader1: fs-loader {
+	fw_loader1: fs-loader {
 		bootph-all;
 		compatible = "u-boot,fs-loader";
 		mtdpart = "UBI",
 		ubivol = "ubi0";
 	};
 
+(FIP loader follow the same exact implementation by just using the
+dedicated compatible "u-boo,fip-loader")
+
 Then, firmware-loader property can be added with any device node, which
 driver would use the firmware loader for loading.
 
 The value of the firmware-loader property should be set with phandle
-of the fs-loader node. For example::
+of the fw-loader node. For example::
 
-	firmware-loader = <&fs_loader0>;
+	firmware-loader = <&fw_loader0>;
+
+And firmware loader device can be reached by the use get_fw_loader_from_node API:
+
+For example:
+
+.. code-block:: c
+
+	get_fw_loader_from_node(dev_ofnode(dev), &fw_loader);
 
 If there are majority of devices using the same fs-loader node, then
 firmware-loader property can be added under /chosen node instead of
@@ -63,7 +82,7 @@ For example::
 
 	/{
 		chosen {
-			firmware-loader = <&fs_loader0>;
+			firmware-loader = <&fw_loader0>;
 		};
 	};
 
@@ -117,6 +136,44 @@ compilation is required for both driver and FDT.
 File system firmware Loader API
 -------------------------------
 
+.. code-block:: c
+
+	int get_fw_loader_from_node(ofnode node, struct udevice **dev);
+
+Get firmware loader from referenced node
+
+Parameters:
+
+* ofnode \*node: node where the "firmware-loader" phandle needs to be parsed
+* struct udevice \**dev:  pointer where to store the firmware loader device
+
+Returns:
+	0 on success
+	-ve when error
+
+Description:
+	Parse the "firmware-loader" phandle from the passed node and
+	probe and put the matching firmware loader device in the dev pointer.
+
+.. code-block:: c
+
+	int request_firmware_size(struct udevice *dev, const char *name)
+
+Get firmware size from Firmware Loader driver
+
+Parameters:
+
+* struct udevice \*dev: An instance of a driver
+* const char \*name: name of firmware file
+
+Returns:
+	size of firmware
+	-ve when error
+
+Description:
+	Get the firmware size before reading it to validate how much buffer
+	is needed for it
+
 .. code-block:: c
 
 	int request_firmware_into_buf(struct udevice *dev,
@@ -151,4 +208,24 @@ instance:
 		return ret;
 
 	request_firmware_into_buf(dev, filename, buffer_location, buffer_size,
-				 offset_ofreading);
+				  offset_ofreading);
+
+Example of request_firmware_into_buf API from a "firmware-loader" defined in
+the device node and dynamic buffer allocation:
+
+.. code-block:: c
+
+	ret = get_fw_loader_from_node(dev_ofnode(dev), &fw_loader);
+	if (ret)
+		return ret;
+
+	buffer_size = request_firmware_size(fw_loader, filename);
+	if (buffer_size <= 0)
+		return buffer_size < 0 ? buffer_size : -EINVAL;
+
+	buffer_location = calloc(buffer_size, sizeof(*buffer_location));
+	if (!buffer_location)
+		return -ENOMEM;
+
+	request_firmware_into_buf(fw_loader, filename, buffer_location, buffer_size,
+				  offset_ofreading);
-- 
2.55.0

