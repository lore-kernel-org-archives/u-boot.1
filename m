Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A186A606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S0e6hx9H;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ava1iz0t
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7BC6E408DF;
	Mon,  7 Dec 2026 13:15:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lsm8NLM8A2SA; Mon,  7 Dec 2026 13:15:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAA4D408D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649349;
	b=XFGWypsvsPJB/JvMlMpdSxE1uqCi9TWOCLfF9utOrRmJprgQV3wLKB4wASf3NPj6MFDZ
	 y37HDYEnqE5FcAmooxP9Fw6E00U4+G2V/bW4X/rk8ojhY8KMTsFDLQ3D3Q+BX8dkHRlHR
	 7EpIghx+8x30YvnlcWV1jyEoK/y+k9+QZpLsC718/sbhpP53bhYCub3dqFbd8qTjW6cBZ
	 awjefTq2yb1j0QJ0lxEzm4yMssdln/POg4057Gxa9YtomKna0Gl6cqvnYUUyHxev4Xp/C
	 eKiLxp2wwWy9IvrWODSteRDqymFwoxThvpkzRWDgl3IygvHpJR+esBr5BRB3HPCYmWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649349;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oJk98DiFjKj1o1zw4B64FHKTUiUP7SHaFSVWemKGgFA=;
	b=Uawzy7gGsBUm/tZYxINckHnKtTdS6GXGAr+GNE0xF+NeDP/r7Dy9/JePoD6LvJqOi8ld
	 cu97HE9BT33tqTyjfm2gQ61dx5XJPiHGUztelAkCCp41JjUKvRAjaq/U/WY1fFxxK5NNU
	 jQb5lkpXNl/i75+kNf85AP/70UkoQCfGu0OR7NaAQLZEYPTJBmxrICQ+sLyUi+deP4zDo
	 cmVVVPuHs9rxQxFm3AviH3FHHHLrqHKXPJ5wJavpypN+o3Zmd8YUTXDl678qlAy2nNOeV
	 zoSIeqju11FkiiK0QmQFZHejbJGfso2fWmlbpLLoWCBmIlPAAwBqaj9jWqDgMmWxnEQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ava1iz0t;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649349;
	bh=oJk98DiFjKj1o1zw4B64FHKTUiUP7SHaFSVWemKGgFA=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S0e6hx9HDGq0s86MKtafUSQzmBbzOhvYjz7/AF1KFD6Ss7bIe+FixD7vRLouNlLES
	 hI2DF/H600X2fh/VFtulSZEWALHeauUBPTlEnQhdIRWACO88L2lC3mQokwlv5Tl5k7
	 chK/CBljyVrnf/5yhY6f+vzDDxtdjHnmebi8LNhNiueIFtDofJOaX5I1ILOVHzDbdN
	 1i3CNGnO3QNMcFnIFMnZPCz1KIyooOobPdUWL1p1ts7PRPkSMq9jJNm+NjZDbxh0fo
	 MAim5pElAsZIPNjVtumzhWZ0VjTc6VSQcaS7bj44CCO47NJbf+WfNIFx65ej2hLcBT
	 iqkabZo4e1YRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAA4D408D7;
	Mon,  7 Dec 2026 13:15:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0916D95F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EFC5E4069C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KPTcfdSjgQtd for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:16:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1A3654068C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.153.233
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.153.233;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=7944e803c=jamie.gibbons@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=ava1iz0t
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.153.233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1A3654068C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1796638603; x=1828174603;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=CYpUkOUChKvwPixxE5p/k0stzDzoBw/QhHwuBTBVQOs=;
 b=ava1iz0t6R8KVR/0B2hUssUxoFPhRdg30g3FzMBysUuiRODzb8yTz9QI
 D2g8DmP3YAHnnqpODh9Qu6chBv7vI0IyWLu2/7i6zUGvUSx+7FlzaL8Rr
 dS+lyP522uJ2knVliKT2TDTPb01a1KnwZWmetuhY0zhbWIbYvNFRpbe2p
 mAOmvBCA2772iFbS9Hpb7VhL8r7v06PgFh6Y4wFhB9MGNtklfD+ghxsxJ
 C7TSEdCbjv+LZdLVDeY1KU860JfZ3GpNNaRWZdwcxrw0qbGJHt55kYN33
 62iyGpHHtgro6WcbSkFcZKQFO4gl4ZI0QK8nW9+DvffZ+P3yvYeIMMbqY g==;
X-CSE-ConnectionGUID: TnP5pgIRRYyhEU435RUETg==
X-CSE-MsgGUID: HXzdINOyQzS3SLkwV8XVJQ==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; d="scan'208";a="298961469"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 07 Dec 2026 03:15:40 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 03:15:29 -0700
Received: from jamie-dev.microchip.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 03:15:28 -0700
From: Jamie Gibbons <jamie.gibbons@microchip.com>
To: <u-boot@lists.u-boot-project.org>
CC: Conor Dooley <conor.dooley@microchip.com>, Valentina Fernandez Alanis
 <valentina.fernandezalanis@microchip.com>, Tom Rini <trini@konsulko.com>,
 "Tim Ouyang" <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, Yao Zi
 <me@ziyao.cc>, <jamie.gibbons@microchip.com>
Subject: [PATCH 2/6] riscv: dts: remove dtb build for Microchip Icicle target
Date: Mon, 7 Dec 2026 10:22:43 +0000
Message-ID: <20261207102247.66878-3-jamie.gibbons@microchip.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207102247.66878-1-jamie.gibbons@microchip.com>
References: <20261207102247.66878-1-jamie.gibbons@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mpfs-icicle-kit.dts no longer exists in this directory as all
Microchip dts files use the Linux upstream src.
This commit removes the redundant line, ensuring that only the DTB
specified by each defconfig is built, and preventing build errors when
the DTB is not present for a given configuration.

Signed-off-by: Jamie Gibbons <jamie.gibbons@microchip.com>
---
 arch/riscv/dts/Makefile | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/riscv/dts/Makefile b/arch/riscv/dts/Makefile
index c588ce546bf..d06e82c649d 100644
--- a/arch/riscv/dts/Makefile
+++ b/arch/riscv/dts/Makefile
@@ -3,7 +3,6 @@
 dtb-$(CONFIG_TARGET_ANDES_AE350) += ae350_32.dtb ae350_64.dtb
 dtb-$(CONFIG_TARGET_ANDES_VOYAGER) += qilai-voyager.dtb
 dtb-$(CONFIG_TARGET_K230_CANMV) += k230-canmv.dtb
-dtb-$(CONFIG_TARGET_MICROCHIP_ICICLE) += mpfs-icicle-kit.dtb
 dtb-$(CONFIG_TARGET_QEMU_VIRT) += qemu-virt32.dtb qemu-virt64.dtb
 dtb-$(CONFIG_TARGET_OPENPITON_RISCV64) += openpiton-riscv64.dtb
 dtb-$(CONFIG_TARGET_SIPEED_MAIX) += k210-maix-bit.dtb
-- 
2.43.0

