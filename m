Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B60606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TqvRUAPk;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fVh5ja8Y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C249607D4;
	Thu, 10 Dec 2026 15:35:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xek0_vytOSa2; Thu, 10 Dec 2026 15:35:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65AB760AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916931;
	b=DKhpTMu05CoN7lAU644JBENvfkTC7D4o+NDnMjZTWaEWiBGvrFU6Doi22KIjp3RUGR1x
	 BP6roUz9fO2ktAfwvqpj3wi4LrOjuznoTOgdrxDC79/Q+RQZ/3NtVTKJFKQTmwdJao/lW
	 Qg/ivURk8quvSeFrGEe9iAbuvQfUtVL/GbqhZYish/IfpT/0d3zZ1FXKLl65z5H0CADNS
	 F6jOXGLVS2M+p5NcCnFrdgv3+/Wt/+mbv8kQr+t6gWZFigm6qyMIeYNmCyV3Q4HcyaStB
	 ruKXMezevww2o3DoSD/ffIpd+FggXKtcr7fibxDc8hyXmDeH1Kxmga/eIFLf4eQTCvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916931;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eLvtwww0Skc5GVALYvsfd4Z7EXwBH9UU7DLGpAVfSRM=;
	b=sI1darQy5MgMA8n0QcSW/NjhfBTZ9tqF+hC5fV4Y2ifm6jdwYEb7PSwsromDolb3NqkP
	 yD8Pt5WgXZTuwUPQUL32NKMvecMoXeTykqOK6QtgwvJO+EvcvjGGFgN6N+i4L4NN6QA5V
	 F+9CENvFh1kYc0+fpt/UkZiN1gqkPeX333NE/+GYqQ9RAV+6FAZzxrerDi7MZ7p5Blz9R
	 R0fAWxcQ12AGOnlTOmNzkGQGaXZWXLxbemcdZn/jtJcx0LZoZ1Qr2nFJT4YmsFHWUVZSy
	 H5rxU/R7B/gq4h2I8nP4LsOtRTJAuafofvyZQiU5+/0FNrbeN0DcwN4uNxcF/T8dxcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796916931;
	bh=eLvtwww0Skc5GVALYvsfd4Z7EXwBH9UU7DLGpAVfSRM=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TqvRUAPkuONBSs+IOQwrCIJAzIufdNnPDii3+laka0wBQsXoUHo9W5e14ZSJNWuRv
	 D0uOVzEeYUXpEB5N35OWRYAgCmFNeT/jP7BfXmSx6M/BY/GvH5xjPYAhZExH+SSqdN
	 QRRA9BLtX21c6caHmcwJcNj6Rj9uPdvTjqwjjZfmnvoNVSyb2gpRGGe0qLZL9BfCFi
	 s8cMYqoDfrYFI01JtFvzDQR/UmQ5oqNYZkUGzkeK4LXAr07mm1bRzCGDxKkU43oUP3
	 KrTs9lyu1jNo0E4EkAylSGsLzOh4/DEmo6zlpPcgBUxZ48LEYaS43S7psqWcN6FkUF
	 kW8RHwqRB9YGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65AB760AB0;
	Thu, 10 Dec 2026 15:35:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CD299372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B311240AFD
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rVnmymVG9gw2 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8305240AB5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:201:9162::2"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:4f8:201:9162::2;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=fVh5ja8Y
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [IPv6:2a01:4f8:201:9162::2])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8305240AB5
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796916920;
 bh=v34SwUbGDr8b5elK7AD1LKeygq+wdjhNJN0wK9PVKXI=;
 h=From:Subject:Date:To:Cc:From;
 b=fVh5ja8YVCsFp0puHlQJWHCQR7l/zidodNPbXEhrIwvcID1AKdHi4uUwqxPVUCxn5
 YoNlYvzZ4BiyTCjYFeAYO5hrJT6g4WlNGkDXi0m9tT3UBnWahgsIrVGBiA+Rsfh+/G
 VGHtzTUDEPPgSTsUF0dAJB3k2BqvxMkoaesf7fc1kjz3CalGCbrrRAGYmwlQ0CS5XW
 8PpuKwZRiNqcntgWFSRFcJhNIKsD9nxQkPvSLfDB3z9IssKFuXT9KEgZPrddWp4Uby
 TdPxjSBxhDxteEOvE7Od/wcGAG57gB1TgUkEcPDM+aquQ0tmv3lHaKSoMUYYRogn+4
 mMApHBlgR+ilA==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 3FFBA17E0183;
 Thu, 10 Dec 2026 16:35:19 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH v2 0/2] drivers: add support for MediaTek PMICs over SPMI
Date: Thu, 10 Dec 2026 16:35:09 +0100
Message-Id: <20261210-mt8196-spmi-v2-0-430268fa8342@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNQQ6CMBBFr0JmbU07JVVccQ/DorSjjAFKWiQaw
 t0FjAuXL3n//RkSRaYEl2yGSBMnDv0KeMjANba/k2C/MqBEIwvUohvPqjAiDR0L4yyeyBullYV
 1MUS68WuvXasvp2f9IDduic1oOI0hvve7SW3er5z/lSclpPAe0ehcalOo0oW2tXWI9uhCB9WyL
 B/ZQOFevAAAAA==
X-Change-ID: 20260923-mt8196-spmi-6ca27ed6131a
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 u-boot@lists.u-boot-project.org
Cc: Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mateusz Kulikowski <mateusz.kulikowski@gmail.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Michael Srba <Michael.Srba@seznam.cz>, Johan Jonker <jbx6244@gmail.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 Joy Zou <joy.zou@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2887;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=v34SwUbGDr8b5elK7AD1LKeygq+wdjhNJN0wK9PVKXI=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrGsa2F/eNt/Ms1+Wo1w9DpKj5fWlkS5oZukDkK
 X8b4O3IlluJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxrGtgAKCRDT67WWa7mR
 liZ8D/oD5snGMeMKOYaLo9cAJ5pGcVAkSMl5xCPEW9YPg5lA/jI9sfqsuA9OCSJSObuDRkk4xvF
 f1TTO3Yt9mys1KRBQWr27hmzoaTbPCigPohzovmoWrzzY56/UlGyFAt1mj37F3HVrEDx4dn7hD6
 UomKZEVLtpyNS4SiAHcJp4kXt92kdis8lIwr/poxlPA0W/h5cL/gsNXteurIL1GATuxeWkvhlSa
 pXmKZ3le25kn3a89xzz0O0bUYv34wpV6ZaSFo6rPMdoRe/yYG5YE+z8iStmGmGIuavs0M2pCR77
 o7AQqVF1k3orBvFcgWolBfbyK0U4SHY9Mc+F9PL5zEfZOoBXD4f2uvig7hHEnt1RDHjlXVlaykp
 tZ5xjQHYrf8KrxpESQMI6hFNmsl4R6/uKMdIqNd2EB2jboIXFlg/TSyeitota1QSBz6SOp+rvFy
 lx1Pe+s8T7EUVApet6VE3w4crP8IDAP4WDf8UuBOjiB005NS6QDuQRQy26GMgPtPTSaEYgagEzT
 7ug0OPbCwtFKHDv8P7rZtXvzTtXjt11Dw9fFlu+1NaLdNV2Zb9PkDq+sFRujJHyKf5rycMCr9Wn
 UEH65vtotQOYx6zP9aBiYzyWBJFNLnizK52SrM4pMY4kpw6j6jqzWc0iQDo4FNx2VAxRV887Kp7
 fZh4ikoEnEF2lcA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the drivers required to use the PMICs used on the Genio
Pro 5100 EVK, based on the MT8894 SoC (derived from MT8196).

Unlike other Genio boards (which go through the PMIC Wrapper block),
the PMICs used on Genio Pro directly through SPMI. This requires drivers
to be added for the SPMI controller found in MT8196 (and MT8195 as
they're nearly identical). As we don't need the full SPMI functionality,
this implementation is limited to 8-bits wide I/O, matching the
capabilities of the SPMI DM.

A simple PMIC glue driver is also included, tested with MT6373 and
MT6363 but normally compatible with other PMICs.

Those drivers are all based on the corresponding Linux drivers and have
been tested on Genio Pro 5100 EVK.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Changes in v2:
- Drop MT6373 regulators driver as it needs more work
- Drop unneeded definitions and includes from the SPMI driver
- Split the monolithic SPMI driver into arbiter and bus drivers
  - The arbiter driver is only used to bind sub-nodes to the bus driver
  - Arbiter-only features (e.g. IRQ setup and handling) are left
    unimplemented as irrelevant to the bootloader
- Limit the PMIC register count to 0x1FFF
- Fix formatting in both drivers
- Link to v1: https://patch.msgid.link/20260924-mt8196-spmi-v1-0-dd2263403691@collabora.com

To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
Cc: Mateusz Kulikowski <mateusz.kulikowski@gmail.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>
Cc: Weijie Gao <weijie.gao@mediatek.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>
Cc: Igor Belwon <igor.belwon@mentallysanemainliners.org>
Cc: David Lechner <dlechner@baylibre.com>
Cc: Julien Stephan <jstephan@baylibre.com>
Cc: Casey Connolly <casey.connolly@linaro.org>
Cc: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Michael Srba <Michael.Srba@seznam.cz>
Cc: Johan Jonker <jbx6244@gmail.com>
Cc: Jaehoon Chung <jh80.chung@samsung.com>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Guodong Xu <guodong@riscstar.com>
Cc: Raymond Mao <raymond.mao@riscstar.com>
Cc: Joy Zou <joy.zou@nxp.com>

---
Arnaud Ferraris (2):
      drivers: spmi: add driver for MediaTek's SPMI PMIF
      drivers: power: pmic: add driver for MediaTek PMICs over SPMI

 drivers/power/pmic/Kconfig    |   7 +
 drivers/power/pmic/Makefile   |   1 +
 drivers/power/pmic/mtk-spmi.c |  91 +++++++++++++
 drivers/spmi/Kconfig          |   7 +
 drivers/spmi/Makefile         |   1 +
 drivers/spmi/spmi-mtk-pmif.c  | 309 ++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 416 insertions(+)
---
base-commit: fd64f94c4404609b9abef32494396dbaaacec62c
change-id: 20260923-mt8196-spmi-6ca27ed6131a

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

