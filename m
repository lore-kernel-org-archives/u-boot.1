Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28818606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wg9FiD41;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iaa1CYw1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E88254106A;
	Thu, 17 Dec 2026 13:15:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pMP36npgFPbo; Thu, 17 Dec 2026 13:15:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F2B241052
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797513342;
	b=RYWJKmZVsdLUG5mOIk59Wg8tQLUobJmEQIbwXB9e12xPL2xyK8hSsqyIaG16MrD9Iuwn
	 J/DkDIB2zkKQAqBwDba8o/C49WfkbHxHlW39AAXii9vVHcIEQ0Zxjo+ZErRNw7uejLUMU
	 dPlxr4XUt7N7LmKsxNEx/u0Gcl53ZiHEe7XTbLOX0fRz0Tkl2ZFI8nY7eUMLMD7+VD+g9
	 lO5I4SeIYB2gpqgr/KOybsHJDEz87HobA+LhR9KNkEjfk4RBKVoxwcOUFtxu59+k33jta
	 PvMG4mHX4XVz7xGNxzNgudz8TF/en2b+WeZ83GUilwW1Z+XCSFwwH5H7k2w/KFZZOzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797513342;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=h5L5pTcT4NZGLPFvBjwrlE1PiosRwc6deS7oCgxs150=;
	b=oOtxFQdM8u7inH7ITkhuj2KPs6CpMwPPbYD8UyBfgaDLKj1tQkO60ReLjvb5/gUs7j8C
	 1TM+79MXq4MfMhltn6h/B6punwSWC4gXXN+s6N79pZqXLOvZcfZ4Of/8/J9BcYLGKrHSs
	 ZD74ue3Cmdy+x+zSlAicvpKnCRbrCEPBIg99jnGi2+50JtzlSmYBT3ztq0rbpbakh6l3Y
	 JDgp/52Q4BehxgYIgHyY1E8XlqFA0zQrHn43YFd4NK+WNWaJ/wZOM+BHoyaSbCv94E9MP
	 LuejEy5w/z4MC4swVJHBlitwAgvaQO967KxefPBejkpwWHG8niStCbayUKtEuQ1/Hkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797513342;
	bh=h5L5pTcT4NZGLPFvBjwrlE1PiosRwc6deS7oCgxs150=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Wg9FiD41EpruH3+Dqh/6cUu0zUDuzn0JiE8eKVQXpksqtrMGkzei5aAdLYLg6MvIF
	 snU2aTIE5T+V63hsaSX3AMd6RXCOM3AQrEGaIJ0FgJI7tQuFu07fXkhxxc5VXuY5H7
	 pF+oopOMYAUtDWY3iSfh0EDAnRelaA2hmSBO/gt26WFM7Ki9W1f6tt/lOKDW50GMGR
	 vhNxQrG6h6e3rKxnnXkquNMbJe1ToVo6AiAIy8sluc5k5YQpGuMMa8ttt8d5dPZvJb
	 6xFoPpOfBEjb9UdCrCLMYw+ObPcoFyXWPWrDUgEvBN4qFiOO4b9SUXUP/bHTh20nLq
	 4VDiKE5bQT3Uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F2B241052;
	Thu, 17 Dec 2026 13:15:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E1D2E111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D385960AC9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PK84GeEUcNZ4 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:15:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F09A60F29
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=iaa1CYw1
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4F09A60F29
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:15:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id E321B4E419FA;
 Thu, 17 Dec 2026 13:15:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A84B1604ED;
 Thu, 17 Dec 2026 13:15:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 43ABE103C1D3F; Thu, 17 Dec 2026 14:15:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797513329; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=h5L5pTcT4NZGLPFvBjwrlE1PiosRwc6deS7oCgxs150=;
 b=iaa1CYw1tGX+nlEpiAwxyM86wZ/1c5nmAM+OZg/03LIV09OCP6apw2m8DWEup+s3eL8QFJ
 gqMQBMVG9SdpAWOLHjICVh+iGrec6Bvr1eHSwCHRUA364BgkLX92O5MDryJ854EanSeNn2
 MbtlYlpsjcs6qx3iT+rDwN2shyVDzsD79iJJKyW+a3eJvJqU/QpfvgbLtmg8XpVhAm3Bib
 juAD2k/aWPN958TycUlAEMUdfhX06N+z2eE2LQCCCUINQ1k+cln/tRVIkg/DzPrK05pnD3
 xAVLsWQyvHMJAKq9def02oBL7Y6JiWT9NpGBuT3P9gT4wGsMaIYWlu8XQD2YiA==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Subject: [PATCH v2 0/4] binman: xilinx-bootgen: add Zynq-7000 support
Date: Thu, 17 Dec 2026 14:15:12 +0100
Message-Id: <20261217-zynq7000-signature-v2-0-1a6a1e1db0fc@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBBEf4Xs2ZpuQzB68j8Mh7YssEZbaQsRC
 f9uwbuXSV4yM2+BSIEpwqVYINDEkb3LoA4F2F67jgQ3mUFJVaFCFJ/ZDScppYjcOZ3GQKLFSit
 9blCVGvLwFajl9356q38cR3Mnm7anrdFzTD7Mu3XCrfdXMKGQwtgSLWLOVl+N9+nB7mj9E+p1X
 b9GFfKryAAAAA==
X-Change-ID: 20261211-zynq7000-signature-f16a2a9d124a
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 =?utf-8?q?K=C3=B6ry_Maicent?= <kory.maincent@bootlin.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes?= <jeremie.dautheribes@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, 
 Marek Vasut <marex@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2475;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=FjfPQHh6eE3gw4l4Af7P6CQacvAv88DoqIn6MPpZYF0=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWQrP8hN2PA89LvN9ouPurfuCzTIWdwTUD8nmTd1y/W02
 +teGy6J7ShlYRDjYpAVU2S54J9aIrD4hHFKethEmDmsTCBDGLg4BWAiR7kZGX67tlufD/nueC/q
 yq5JpVO477I11sqdL5M3257+9IMLx0lGhknVtboTrV4ayLLMCv4ZkPw1clrNdC8ua8WK6qWGt1o
 X8wMA
X-Developer-Key: i=thomas.bonnefille@bootlin.com; a=openpgp;
 fpr=D04F657410A3C83364675691DCB1F04923B3C43A
X-Last-TLS-Session-Version: TLSv1.3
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

The binman 'xilinx-bootgen' etype and 'bootgen' bintool only support
ZynqMP: the BIF hardcodes destination_cpu=a53-0 and always adds a
[pmufw_image] partition. Zynq-7000 (Cortex-A9) has neither, so bootgen
cannot build a usable image for it.

Make the architecture selectable and add Zynq-7000 support, without
changing behaviour for existing ZynqMP boards.

This series also fixes an issue I encountered in Yocto when using the
arm-oe-linux-gnueabi-* toolchain.

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
Changes in v2:
- Reject the ZynqMP-only options (auth-params, fsbl-config, keysrc-enc and
  pmufw-filename) for 'zynq' instead of ignoring them
- Keep pmufw-filename required for 'zynqmp' and report it as missing
- Add tests covering the new Zynq code paths and the error cases
- Link to v1: https://patch.msgid.link/20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com

To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Miquèl Raynal <miquel.raynal@bootlin.com>
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Cc: Quentin Schulz <quentin.schulz@cherry.de>
Cc: "Jérémie Dautheribes (Schneider Electric)" <jeremie.dautheribes@bootlin.com>
Cc: Marek Vasut <marex@nabladev.com>

---
Thomas Bonnefille (4):
      binman: etype: xilinx-bootgen: fix host triplet parsing
      binman: btool: bootgen: support the zynq architecture
      binman: etype: xilinx-bootgen: add Zynq-7000 support
      binman: test: add code coverage for Xilinx Zynq

 tools/binman/btool/bootgen.py                      | 28 ++++++--
 tools/binman/etype/xilinx_bootgen.py               | 83 ++++++++++++++++++----
 tools/binman/ftest.py                              | 50 +++++++++++++
 tools/binman/test/security/key_zynq.key            | 27 +++++++
 .../test/security/xilinx_bootgen_sign_bad_arch.dts | 22 ++++++
 .../test/security/xilinx_bootgen_sign_no_pmufw.dts | 20 ++++++
 .../test/security/xilinx_bootgen_sign_zynq.dts     | 21 ++++++
 .../security/xilinx_bootgen_sign_zynq_invalid.dts  | 23 ++++++
 8 files changed, 252 insertions(+), 22 deletions(-)
---
base-commit: b087acc3a35723739373fe074066cd17a95c123b
change-id: 20261211-zynq7000-signature-f16a2a9d124a

Best regards,
--  
Thomas Bonnefille <thomas.bonnefille@bootlin.com>

