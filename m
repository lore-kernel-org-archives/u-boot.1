Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00305606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 16:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Jtr6RYQR;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Z/+PZCAf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 791DD61005;
	Fri, 18 Dec 2026 16:29:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n3fvqoTt35wo; Fri, 18 Dec 2026 16:29:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6137960FD1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797611369;
	b=UItoAN6xLNdQIMZEqSOpfRxdLhfYXtHEJ2f0PoHEg4xvQ1TftrPNoiFPD1vwkt4rXH3V
	 B+4uI1DA/Y+hG3Px3yfn1ueY3SkqsTA6iVfPf1ihwJ2RHiJwJMZFxW5HrJbUyXvXpp5SY
	 0ypLKYRyS98ZALV/E3BhANK32kol2Gr5zQOu/meUcQM+s/o5So6DCLDD937k6RYw8UcPj
	 6Bdl34sSchsWQuV0+zevk0s+ah7UULy8DgRbWg3EOveTUfCXWAIKK5PVSETGZZjifCY4a
	 AfPfLSY5rT9vcQV+/AafxpUPrp+du7y9LUM/wJ8dfLrghi7h5KAQ/+ZVLHgtWh5tJ0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797611369;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xDhF/rNnYgIJsij/5cZABAOgT2tifvI9j10N8wxeLPE=;
	b=rupe6A7l+u+JTyrG4ZceQPN/S7ZMmRwTQBGs9kX1uWqZkQrdVlRAQdVssLzsxOzJYo7P
	 18O3HNyLROvwnpkU4QN7kILqilijrqFLQyGhHSaai4OGDVmnjPUSEhM5H5iv4PIjWeY0G
	 EJfemcJFCNaAf+gVbLY4VJJgzunyaON+ulzsG54W2HsinPqho8VITbHmOFlRfXrxaEoio
	 +vIx0lqK4MOAJ3m/R4px/ccdAMJjVnxjWXZkamK7yvoH+sZ9Cr/2dOMXDOJ3Vo9X/7u9F
	 yuWYf+STjf3UgGmp/T33/oAAPGzoeIwW/p9PvhDUAWCZwh3OkwMuimx2dbEtSJxMNKQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b="Z/+PZCAf";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797611369;
	bh=xDhF/rNnYgIJsij/5cZABAOgT2tifvI9j10N8wxeLPE=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jtr6RYQRuvLx0fFKKirvxL7ai/y0wFe0OtJKChhsSJjwFaav7bBXX06l08hi0KDXp
	 EzJQsHnjNqILyvWGJEb/27nBTy2B5tfjJrGp89xVCn/RH3+JMDu64G4bcHj2MA6E4V
	 Q58wJ6EsENsrOSLj8lAfhOktI3i+ibAd7UO4gIfNpD4iHrpzctUOH6GvW0JKv2IRan
	 MorTbFeIk/uspHn7XfzjS+Z5WEx25YidBSvDtGqvpQ5T6md5mGdPrIjhFm12Rz4lgD
	 isq8xA3mg0I1t9tehijJPG23ONm3toyYj9657aYNf8OLvhowtIkMX7Vdy4iATCSJWj
	 UpZXJf7whUNKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6137960FD1;
	Fri, 18 Dec 2026 16:29:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 48CA3475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 46A3F60833
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s6DAZdOgGNLr for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:45:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D4C1D606F1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=68.232.154.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.154.123;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=80542ee0a=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=Z/+PZCAf
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.154.123])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D4C1D606F1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1797608715; x=1829144715;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=OgUAQY9s3e3hgTyn1hXMKJ48q5+EicN1O/+Zv2p2al0=;
 b=Z/+PZCAfVo0zjek4D6RU4AfM152yyl8M5XVYNd+ojlVpj114Essfb75x
 sb98XcKRIInguacOzo4HkhOvdXT4wEIOEGb/PX0NVcDh3CtWRCzyoReiN
 IYAONglhpWildkQZI2DR/8i4+TD8aKT69mC5+Grb0fFEuZl/27jeS4hmF
 kYCe2gaFWl9+509hNb8j08jsUuTL6/TxmNFUz6w/clGoepk6VjiMClYLV
 NrDdoR3UvxbDJsChB26qkoVmwNsJEjK+aiX9jGOiMElAG2HFHgdpchFeL
 9eU5nIQxhXHGngXA5WKaBEvPGcG9S31kPx3zlht16V1wqneHk/nNY7pRY A==;
X-CSE-ConnectionGUID: ElkdUeVcT96limW950SRmA==
X-CSE-MsgGUID: Cowv4BDKSHKd9q+oTawK0g==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; d="scan'208";a="67098560"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:45:14 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 18 Dec 2026 08:45:04 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 18 Dec 2026 08:45:03 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Bin Meng" <bin.meng@processmission.com>, Nathan Whitehorn
 <nwhitehorn@pa.msu.edu>, <jamie.gibbons@microchip.com>
Subject: [PATCH 3/3] doc: microchip: add documentation for MPFS Discovery kit
Date: Fri, 18 Dec 2026 15:52:19 +0000
Message-ID: <20261218155220.1990086-4-jamie.gibbons@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218155220.1990086-1-jamie.gibbons@microchip.com>
References: <20261218155220.1990086-1-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Mailman-Approved-At: Fri, 18 Dec 2026 16:29:21 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-25.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Documentation to support the addition of Microchip's PolarFire SoC
Discovery kit.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 doc/board/microchip/index.rst      |   3 +-
 doc/board/microchip/mpfs_disco.rst | 105 +++++++++++++++++++++++++++++
 2 files changed, 107 insertions(+), 1 deletion(-)
 create mode 100644 doc/board/microchip/mpfs_disco.rst

diff --git a/doc/board/microchip/index.rst b/doc/board/microchip/index.rst
index 571b8877f08..00d7b3d797f 100644
--- a/doc/board/microchip/index.rst
+++ b/doc/board/microchip/index.rst
@@ -4,7 +4,8 @@ Microchip
 =========
 
 .. toctree::
-   :maxdepth: 2
+   :maxdepth: 3
 
+   mpfs_disco
    mpfs_icicle
    mpfs_video
diff --git a/doc/board/microchip/mpfs_disco.rst b/doc/board/microchip/mpfs_disco.rst
new file mode 100644
index 00000000000..5c6d022a97d
--- /dev/null
+++ b/doc/board/microchip/mpfs_disco.rst
@@ -0,0 +1,105 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+Microchip PolarFire SoC Discovery Kit
+=====================================
+
+RISC-V PolarFire SoC
+--------------------
+
+The PolarFire SoC is the 4+1 64-bit RISC-V SoC from Microchip.
+
+The Discovery Kit development platform is based on PolarFire SoC and capable
+of running Linux.
+
+Mainline support
+----------------
+
+The support for following drivers are already enabled:
+
+1. NS16550 UART Driver.
+2. Microchip Clock Driver.
+3. Cadence MACB ethernet driver for networking support.
+4. Cadence MMC Driver for eMMC/SD support.
+5. Microchip I2C Driver.
+
+.. include:: mpfs_build_boot.rst
+
+Microchip boot-flow
+~~~~~~~~~~~~~~~~~~~
+
+HSS with OpenSBI (M-Mode) -> U-Boot (S-Mode) -> Linux (S-Mode)
+
+Build the HSS (Hart Software Services) - Microchip boot-flow
+''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''
+
+(Note: HSS git repo is at https://github.com/polarfire-soc/hart-software-services)
+
+1. Configure
+
+.. code-block:: none
+
+   make BOARD=mpfs-disco-kit config
+
+Alternatively, copy the default config for Microchip boot-flow.
+
+.. code-block:: none
+
+   cp boards/mpfs-disco-kit/def_config .config
+
+2. make BOARD=mpfs-disco-kit
+3. In the Default subdirectory, the standard build will create hss.elf and
+   various binary formats (hss.hex and hss.bin).
+
+The FPGA design will use the hss.hex or hss.bin.
+
+.. include:: mpfs_design_hss.rst
+
+Custom boot-flow
+~~~~~~~~~~~~~~~~
+
+HSS without OpenSBI (M-Mode) -> OpenSBI (M-Mode) -> U-Boot (S-Mode) -> Linux (S-Mode)
+
+Build OpenSBI
+'''''''''''''
+
+1. Get the OpenSBI source
+
+.. code-block:: none
+
+   git clone https://github.com/riscv/opensbi.git
+   cd opensbi
+
+2. Build
+
+.. code-block:: none
+
+   make PLATFORM=generic FW_PAYLOAD_PATH=<u-boot-directory>/u-boot.bin
+   FW_FDT_PATH=<u-boot-directory>/dts/upstream/src/riscv/microchip/mpfs-sev-kit-.dtb
+
+3. Output "fw_payload.bin" file available at
+   "<opensbi-directory>/build/platform/generic/firmware/fw_payload.bin"
+
+Build the HSS (Hart Software Services)- Custom boot-flow
+''''''''''''''''''''''''''''''''''''''''''''''''''''''''
+
+(Note: HSS git repo is at https://github.com/polarfire-soc/hart-software-services)
+
+1. Configure
+
+.. code-block:: none
+
+   make BOARD=mpfs-disco-kit config
+
+Alternatively, copy the default custom config for Custom boot-flow.
+
+.. code-block:: none
+
+   cp boards/mpfs-disco-kit/def_config_custom .config
+
+2. make BOARD=mpfs-disco-kit
+3. In the Default subdirectory, the standard build will create hss.elf and
+   various binary formats (hss.hex and hss.bin).
+
+The FPGA design will use the hss.hex or hss.bin.
+
+.. include:: mpfs_common.rst
-- 
2.43.0

