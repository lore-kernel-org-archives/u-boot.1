Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E351606A33F
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 15:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pm2ovB4O;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Pgts/o08
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5130D811DB;
	Fri, 11 Dec 2026 15:52:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yeSk6dRlIRsK; Fri, 11 Dec 2026 15:52:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 66CB081172
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797004325;
	b=Q7cBwXn8E8/PBR8ozV2mJ8OX0ctYLOYIFVmFn6oNv4A1kSDbg3QOxxGh1WSxMzBS7ucS
	 naERzzyUWYjzto0QC2hoF0iDa4XqyX0O2mZoYnp4nZh2Y7OTyu/pcf6YgfrhE6rQhzCyB
	 O7bkh5AIoFt86p0iM1V4JE2mNV1wudERsf++v6L4h6fcLcho3hUxPG/qdTNahRjJEGLEC
	 WNIeyJseDhc6UubZ+7v9NBJxT/KRkJq0UgQDXiZHMHSm9nRmjyWj89hCAOSbqqqd4PXYv
	 tGbbUdsZJGMmLgDFVeVf7ZO1lI6EhzQcoaXo6VCakyNpnAr30IyezVLD5GDVcUMnVbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797004325;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6Au57XkJDxO5NMkvVK/zwuAkzRKZecptodRqXv8RpBM=;
	b=Bof8F29xe/+ylljEbF1RVhq1XIzZqoRsaqmDDAnVMTuppCdxth4uk6iXvIAp47hrCwRf
	 0X5T8TlVkD7ZCPTtnmtM7OGobjsLSFC/ppzo+/1qg3Q1eXQLwOEsKCgsZkc6k9wojwHVF
	 2s2p4rGNut1dwqQ3vlOfiivEXYpl7131jEmSf24MFul2iecLayIoSrdqAMad1X9qOk/01
	 xW1uOSYT/nKwtM+HBj3JSuPmOIrAk4td+FqMwcxeZAMJA8afR0JsPsuBRk4Yy9W9sW1Qg
	 ItflSw7yYYopAkyjd/B3siB3FF8xDoSF64KfR8vAzWaPAFyOrWIiC4+oSJSLCfS8sLw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797004325;
	bh=6Au57XkJDxO5NMkvVK/zwuAkzRKZecptodRqXv8RpBM=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pm2ovB4OH5p4+XxiltlPo0kaWd4XRGHGTrVTPWaryAhk5DXrjbnjnZILUScA7aqqP
	 VCA7RwL+DD9FB2SM/OTJG352Y2xzNZF0KJPutap5r13qFW/oxTcATHHqaESPEPr4vc
	 SlMEQltg8JLaRJb12WchEH+nO4raWz/LIHF+MRDpQ3Mw115TTK5NSIhxyQf69fU9Sw
	 Pifw5W9AcGILxY66bzWWXTW4w4KYQcZWkIjG0UVTz+HRJA2WkXBqdWPdGZocWsFmIj
	 6FpGspejpczcYJIemYCL/nERgi6DyhNXm58+o4p32HyaWavUODtMwGKkRuNIqT7/Pk
	 0DmyuO/Hnli1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66CB081172;
	Fri, 11 Dec 2026 15:52:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AA31364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3CACF605A7
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9oW70X-8JNzK for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 15:52:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0065F60AAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.bonnefille@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=Pgts/o08
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0065F60AAC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:52:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9F8FA4E41970;
 Fri, 11 Dec 2026 15:51:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7400660223;
 Fri, 11 Dec 2026 15:51:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 12FA711ED0669; Fri, 11 Dec 2026 16:51:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797004318; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=6Au57XkJDxO5NMkvVK/zwuAkzRKZecptodRqXv8RpBM=;
 b=Pgts/o081j+52hNsrJjKccNde7iPRWb3B8h9gqGPdjlnDeRZEO4c4r+mNjz1LIy39KGdVT
 k/tTIJlyOnTC1M6fqfZ6zQ8eNuy4hr9kXd5TCLuBGXcZiTbA5bkUKDPKwvAmmE38ePCpNa
 Q+JnphTSiAaSgke3pS67yNbQFkV3W8vgA5bkSZqdzfwZmbmH0sWQCus+dgIZFM9NRR5G+w
 HWlzRo6ASBNvm9iEM7KK/7YQr5KUMW8U8hkWujHj1KslXSvfBqviMmhVmi+Hh6aS8mvKzX
 2pJiVha3YMOrd2Nmia1rEyJg8Pn37UYy7iPOabrwY5xalnjqQ8lbV0H9wpMqxQ==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Subject: [PATCH 0/3] binman: xilinx-bootgen: add Zynq-7000 support
Date: Fri, 11 Dec 2026 16:51:52 +0100
Message-Id: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAyA4VchPbNkbciMvgrhUKFgPUxcgYhk7
 +7U43f4/wNMkorBpTogyaamj1iAdQX9jeMkTodiIE8BCdG99/g8ee+d6RR5WZO4EQMTnwekhqG
 Ec5JRX79p2/1t6/Uu/fI9Qc4f82beW3YAAAA=
X-Change-ID: 20261211-zynq7000-signature-f16a2a9d124a
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1132;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=49kG/7Q3Gk9J9pCfHjqHIrokafprebXmkgSGHH0p9Oc=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWTLyEhtF99uaPPLZLfJ7PjZW08d+f+UsyQ6X3TZhQ8az
 BM37nxyuKOUhUGMi0FWTJHlgn9qicDiE8Yp6WETYeawMoEMYeDiFICJPN/D8D/ymknM25qWYp+p
 X2x4Z2jOWm5bvYvrkpK2t/hUcz/xOTcZ/or7m1YfCb7q9+Nta9WGWsYawR0xBeYvcn7eEflwb9L
 MeD4A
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

This series also fixed an issue I encountered in Yocto when using the
arm-oe-linux-gnueabi-* toolchain.

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
Thomas Bonnefille (3):
      binman: etype: xilinx-bootgen: fix host triplet parsing
      binman: btool: bootgen: support the zynq architecture
      binman: etype: xilinx-bootgen: add Zynq-7000 support

 tools/binman/btool/bootgen.py        | 19 +++++++---
 tools/binman/etype/xilinx_bootgen.py | 67 ++++++++++++++++++++++++++++--------
 2 files changed, 68 insertions(+), 18 deletions(-)
---
base-commit: b087acc3a35723739373fe074066cd17a95c123b
change-id: 20261211-zynq7000-signature-f16a2a9d124a

Best regards,
--  
Thomas Bonnefille <thomas.bonnefille@bootlin.com>

