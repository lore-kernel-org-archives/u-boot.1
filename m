Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC18606A32C
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RlrUBBJ/;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SodfNtEK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9750A60E98;
	Wed, 16 Dec 2026 11:48:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MAd5W2giMlc1; Wed, 16 Dec 2026 11:48:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 80208606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797421725;
	b=Gt6Xt5vjj0eILpcS2rUrArVvZuVD4CmD9kS8UeU+yye0MFvxbJajcujYmW539vEkml92
	 m6Hq70+YnLyKCwNIJ69yU0tDlpPDZRSCDK+Qlo4TakU1uV2ZExs+DVuV197uFEYPB8zgY
	 Kej5Yv0gYCtMFC5Kysaox6L4nburkNhr3OoA7oYAYAAloryptm+HyIilyXwwTo4cpseay
	 0sVFIrGIDzO1dN2lBh4TcgsxtIokCLThFx55GhmJpi4ViwWVXDXgoaKc4JtM5OMb90wJ+
	 YebZ6hkUOnK9pH/7kXjAUxeXXGWnmUe8iDSB6diOwKQl3h8SBVLJ0b5p3VxwItTEFQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797421725;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=N8eHDdqlVzIswRN378NgLAYMX0zttzeDH4rpu8eP2j4=;
	b=Nq6hhEFfJiw7Hm2uHzd4TvYpabZH5XnYxuS9VtwK+wHtxS/Y1wl849msBZfSom0vC6uR
	 rBapRudPBKvzPqGAY3uPFbIXyP0qCGrfehS8EpzK1gkx/yMerZYI7WeRgIBqQoaeS25lW
	 +1IskvSwFHCAt/mzNNzo9OaidUiItWwH2LnJfG2czzJDNK7nfp7otho3UXUZYc24XxoRg
	 8LSHAFwlPVztINBVQb4RKbY80rggYN8i2pkOP1dOnW1GwNW+KDRLpeM6lmePMgZy1iH0Q
	 l8ctiSDNyU9snCuKKLGtlG5VGx7vhQU8oAwZgCIuPPksfYOYcd8sPzIc+PUAQjUSs7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797421725;
	bh=N8eHDdqlVzIswRN378NgLAYMX0zttzeDH4rpu8eP2j4=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RlrUBBJ/v2Lj7VarUhVWzJsJtOSEd7Vl/VrCusQjchrT2qoVGyC5912XjsixX2bm6
	 bKAuZIvj04ShmUS2VIw2RXGxbze8ieMBOkdK5Cv+obz0aZNAtLvPGWfCbNWFiATGXt
	 4DNl+AIdAczguqCjJOYncAyk29hZii9jhLJVBJcGsoDX1JeJXmjsilE9IgFWHTL1mW
	 1N/CcNFa39ftzmp3zmE3Q+v6WoUP71MdnvU6285fvzrc/kDaP/LSucsDcqs0LDk7sk
	 H5685PvoWvWi2vX+n6kV/Jso1cW8SqlEjH0ZDDBgvZP5aSN1SSoNrIoBMb/8aVlggf
	 +3zLj5G7LLd6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80208606C2;
	Wed, 16 Dec 2026 11:48:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D2BA2364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C443040DA1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oqgR4rBxbK-1 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 11:48:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7CC5840D97
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=148.251.105.195
X-Greylist: delayed 155596 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 16 Dec 2026 11:48:41 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=collabora.com header.i=@collabora.com
 header.a=rsa-sha256 header.s=mail header.b=SodfNtEK
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.251.105.195;
 helo=bali.collaboradmins.com; envelope-from=arnaud.ferraris@collabora.com;
 receiver=<UNKNOWN> 
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7CC5840D97
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 11:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797421717;
 bh=n4tRFQb83LTSkQpNNvrGFzmaQGGRQWqlAHnep/eWHxQ=;
 h=From:Subject:Date:To:Cc:From;
 b=SodfNtEKO2OluL1JfqT9A+kTQEVh2p1+ui7EwTzIAJLD3K7cxDpGfyjk6xkVSBNeM
 7gzsIsyF2vPJp3xBt1YFGGHoCmubM4YCklPpe2D3CvvIRcL8WjC64XJMZctD80CSe7
 gF2TWZzCDUSMuNTaY1d0pbu2xZpstvkm57XxOxh1UD6rlSXWG/l2+TLL/CYSm2itfi
 a5WLHQg77vXM6Wpw8jqUdHSc2W+SGWHbmHFPEcko38+fJOhMNYgomezo6PKVePvOYn
 bTCQ46b27/1lBx+aOlApFv3K5xjBug9EXmk1FgXnDTjkiBxZwraZ9tGGQgstlGT1sb
 Z0v5hssu/kSOQ==
Received: from johnny.home (unknown [100.64.1.83])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: aferraris)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 0936D17E0620;
 Wed, 16 Dec 2026 12:48:36 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH v3 0/2] drivers: add support for MediaTek PMICs over SPMI
Date: Wed, 16 Dec 2026 12:48:28 +0100
Message-Id: <20261216-mt8196-spmi-v3-0-6d8c38ae3c6b@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NQQ7CIBBFr9KwFsMMDbauvIdxQYFaTCsNVKJpe
 nehRpO6fJn/3swkGG9NIMdiJt5EG6y7J+C7gqhO3q+GWp2YIEPBauR0mCqoBQ3jYKlQEg9GC+A
 gSTJGb1r7XGvny4fDo7kZNeVEXnQ2TM6/1ncR8u5bLjflCJRRrREFLxkXNZyU63vZOC/3yg0k1
 yP+fEBgWx+TX/J0qlpZ8RL//WVZ3ljv5SH8AAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3417;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=n4tRFQb83LTSkQpNNvrGFzmaQGGRQWqlAHnep/eWHxQ=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrInqTThjKPlhP+hmr+4VY/zbE8b8QNjeld8YXX
 5FGQuG7aoGJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCayJ6kwAKCRDT67WWa7mR
 lqVFD/9beQ010R9CljAnrMUkXuKlLpalwyBdHCR5zXqeIOHIshqUTbh79QX42BCywIM3fsXwbU4
 ZO/ozpgibA2ramq5x+1cFQmzURTLikr0tW/0T7QXezw6tYLvup/FOzy76KLB0YKcsS7sdIAG+/x
 QSw6GKazIUJBNTE0yX+m+2HPs6FkZlpO/zv3q+YSmngXgPQjySM17fnrZhTDwUZt+6VQOVSvV/5
 qFxLllJeT64WJ80xL7ZVdlD9EjGl8HuQMHP/csNwPZtVFph7Jya4TbeIAiSE86mnusAHyPxDgi1
 dBqyzdxckBSpnkyb9H5GXxkPTycGtt9K9PbG34AjVoGgz7xyj6YeNAro+7tz3VhL15RiuX8MTXw
 zVIxmF/v8NngmhJzX2XwcTC8B1PehkhAwg1X7I0NVHfiBIJWDx++k2HPk+kZk73Fx+o3uLOMhVC
 wSInff/C6sFbvrgSyWuaUJsZXNLtXqGWDWaF4zrPP2mqLI51Tc4os6T3y1d/hdcxbO9qw6w1J8Y
 enmH09YuPVaON0inoojDGiWgX+XJQ4MhZ7W6ZAouyslNMXFrgjjoEp/wcEkTMJ+xf6No54fU6cA
 YaIplPGc4Eir9di50MMso1L5HhkpqVV/KdAUBrKh1Vr6Kw7ZQ7AITQ2xZZ+MKgJpF72HIUbH+Xp
 KItM9G9oa2Imm+g==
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
Changes in v3:
- spmi: add missing includes and const qualifier
- spmi: drop unneeded fields from platform data structure (and drop
  mt8196 plat data as it's now identical to mt8195)
- spmi: factor idle wait loop and preliminary checks for bus operations
  into a dedicated function
- spmi: add retry loop in read op based on what the Linux driver does
- pmic: fix missing const qualifier and use dev_dbg() instead of debug()
- Link to v2: https://patch.msgid.link/20261210-mt8196-spmi-v2-0-430268fa8342@collabora.com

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
 drivers/power/pmic/mtk-spmi.c |  92 ++++++++++++
 drivers/spmi/Kconfig          |   9 ++
 drivers/spmi/Makefile         |   1 +
 drivers/spmi/spmi-mtk-pmif.c  | 324 ++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 434 insertions(+)
---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20260923-mt8196-spmi-6ca27ed6131a

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

