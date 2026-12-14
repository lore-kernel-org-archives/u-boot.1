Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B442606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HII26T73;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/JtEMJM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 041DB60AB7;
	Mon, 14 Dec 2026 22:24:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mIUtAdDmokZ0; Mon, 14 Dec 2026 22:24:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0C30660A51
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287050;
	b=YyGob8DraKMdiTBhBZjAIbzXQpmRtkl5Q43Ip39ZQTmtIGvnm8mDAc1NIlX9L3+07rzC
	 B2T2IdBevSpzLoUv/MqKqVw7vP5gsqn33GU8yTZqdgNX9wXp+pPqtuRH7CFTn/Q37R7es
	 VMES7tA3uoj2gaRy/OjpbAwPRo1tZDUNJYrd/olgfjYPhYculzSgMDMOrq82PmNJYXfvs
	 wE6L13C9JT/JadhXKB7bkWJVBYJxIaEt/O/tHGIJ5+xuMhvc+qsDMacD96wphA4FNVYrE
	 rpWJKpUbPXl3UhupClJ44nckbFyG07Bw5yU8t1kN4VCsDgwKTu8YvcqlMmilegIFmGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287050;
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
	b=sJstUpnfdDBckgxiv2Ul2plidZAIHe6ufY/UDW7fu/MMoV/aICh6TfoSb7dX97Q+MDr6
	 ZtWEl9V1ax6qvYRbuRFen9IR/LJ7tOlSRuF5G1mmTY/xw4GrsbuEnfdYIbRk7lUbb7GMH
	 H6rrVn0Rmvo6TdvV245f38zzyKOZKP6FuOfgl/kVx9jXYkvMxswjZqX6BVWhMEDoKIaT5
	 luLQWP2dlsEOuux4Gsn475xSR31i18sOOpDAoS9/bnFmrI6vYzGFp0glev6DIH28n4ZGx
	 qkUZNich5tkIGcrR+/JKvRnqUz5+zaED3Te1g2EwFMWgCe+a/lVTM4SgRAu6mXO1k2g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287050;
	bh=7OSu7iPWS0z0R78bPDC336EEC1vU6JDJmkvUdjzVbsM=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HII26T73nyT1TsjwvzQRHrHdxG8IWt3pUnGRBGvX1aXClNTQ+Suw3lzyN1zXy0+wU
	 EHc5Qn3pPyfblqL/6uk6a8tQnJNvvAYb9+TQkIUp9CaMHN6CfBqbZWVtCdQc94LDmO
	 ccIYw41dg5GjfLBpLUR+dhRivWZHerOtwfzfle8LKnvStcb8k5gLmUq9j80qQ1KzAy
	 AFYwq+I3dyhpKH89LF/OB0Edn4TtSdbQVC5HRmdwZeIAFqK8lrRt1JFHI9n35t7SGg
	 x18qG1CMkZMzvB5gdT8CIEgHqTPUwnz4MtG1W64KudqzmyIdXwk7O6agk0wEYkksxG
	 f5Ulk3hmfS3gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0C30660A51;
	Mon, 14 Dec 2026 22:24:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A45B25C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E4C9980D44
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OnNU_ZuiddHT for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E078380D2D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=O/JtEMJM
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E078380D2D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:56 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so10336715e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273295; x=1797878095;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7OSu7iPWS0z0R78bPDC336EEC1vU6JDJmkvUdjzVbsM=;
 b=O/JtEMJMNW7j0AKlUmBk+Q5CpqWrMbXczMU2JH8CGfHphrzOPwAKtS1U9ZBmQ3cljT
 6I50Tp7zi64xQCG33Gp0hoIm4Nid2jNpZVtuFWjZRlioG2YH5xzehRssFKLhNn3nuKSn
 ihYgX95w97dxUy8T+aPlVtV6yokYnvMkee/LidFc1gS3TEi1Ph4Ed/rzeeOx3k0l5J5U
 M5E0/6fAtvR8WPT3VTpK0nO3lgkHDMr0COcB7iAtRdVdkBK2osVefKuaGeJMlOx0TZSV
 hfGk+PaJlf7mSgcogC0gnLjtzbQDRY/S68/eGGsDGA7K9R0BO1U8Uh84TpTCVDfKACHg
 nlPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273295; x=1797878095;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7OSu7iPWS0z0R78bPDC336EEC1vU6JDJmkvUdjzVbsM=;
 b=gLpN7kAgaINuqp1Vimrvx/9FN/4JqASv2j89H7cpKXSj3xAKuWg0CKLH6L4kryU646
 YjEjNi2eJEBonkCLXrQ70duSd2mLSM8VfNoFPECNdmGF34Wrv5TYxpijROlUDhpZNGGc
 SWsnC6Kyr8HvepHwonRpKx5q+ddnoRxDbN+np356UKfVbdsG+0BUhhM4nEkIhqGsFWXA
 4qNLXzeAfY5KnVLIjlhUOn/2+mQ7XCkz8mm556QwgQldj1Zo8U4yInHsMaIp3SyHZsyu
 oj94JuGZJR+gBAUxMcD/HFQqrKljR+jBWtR/fLei/UGuktf8+Y7/t+gNT+2b4oORe3BE
 vwgw==
X-Forwarded-Encrypted: i=1;
 AL+hErGrw5GJwEraedalgYN46g6j1kbqDEatdBamWxbmmZaroCnjMRWLW9aFBKMtiLgMYDzAABGSyZk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9Fi9bY3JX2FAwpekm9YSVBgqjE/zmiwb8LParEHCbJP2STF6dP
 iuP37KYVNGkJzyMNMoqjsw/UBv/ampKDDSzoSNjieCsEQnh3zJRPpGlL
X-Gm-Gg: AZFdTZfYfMkYuQoK/1spRfVMHjRKrecEFi8VtfLKvBEAIiHJ+wXNDqDL5AWbWtijwhX
 /AvkU0dk/5NOwQy5VR9GVgljxt6y0JRrFw9SdaaFIzEffHHaG77H0CCPe5oCWeZQsqKRzJHGbhv
 cXR/26i9OCNevvK0CpO2xz7zJgI3Tl15QflWHhOBMzsQhiyyUCmWqfoosftlM5y13aGX7t1XB17
 gcl028i2LXfvpqWjil4ZK+ghn/MwFkYJqnA722M0bwfDbfhx26yt8Qx7R1es2RcSQWyDAFtdEcA
 far4W2S6SkycZDfXFqw9HkJKG2m7K48vujZOczk1LUY1DTgZU1enZSS8WIEwGVsHHL8y7uAdcod
 CmipLKfZpoA85VDuUNc2pT8KoyRZMPLxSxxyAvwqwH4/D02sDPQUdIVeKMaj02SWr+CzEL4s6fz
 86xMPz+VVQ/6YBTYBwLvysZGHcpP9lWGUQmRax9aKYDjD0wWiaVVDUkXhvQzM+fLsptaKRB1w/V
 KgotQoZjepOVdUDEo7LUIfRDtRaCzMq1dqbG32eLCOIh3skARZ0f2R9GdVY31yrt+bR+7nP0kY6
 bs0tKtYMEaKAt/+GWVlS8z6d++LrxIknie7cDu5/sLrJB1C4l7MUk2RcWsV04/sWdScsHE11iNP
 2d95jziHlAnnQMHVvD8go0aT0t8sonpOrKg==
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id
 5b1f17b1804b1-4bc34d6468amr150435255e9.25.1797273294611; 
 Mon, 14 Dec 2026 10:34:54 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:54 -0800 (PST)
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
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>, Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Yao Zi <me@ziyao.cc>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Charles Perry <charles.perry@microchip.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Subject: [PATCH v13 09/10] doc: develop/driver-model: firmware_loader:
 document new FS and FIP API
Date: Mon, 14 Dec 2026 19:34:10 +0100
Message-ID: <20261214183418.1308958-10-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214183418.1308958-1-ansuelsmth@gmail.com>
References: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 22:23:49 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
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

