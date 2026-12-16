Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77AE606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 05:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fLw/R5Jy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=eko8TnDQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A966540EE8;
	Wed, 16 Dec 2026 05:10:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zCDhQBRkrB6K; Wed, 16 Dec 2026 05:10:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D826A40EC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797397859;
	b=eUPjnp500B9IdXEIe16SGQgKTAXXznnXJiGrBHeL/LdBOzX7BB4hfK9N2UsLipNNa9YW
	 VSQZmAlaRHaeXP+v75eF9v0CqrahTZ6KNrpxjpR8IiDiu73PknJZ2T0fWJo7BUJUzjvPd
	 XEJ00pdyPhgbLxGvxjKt7JFAjl9/K35sBvNM5xb24RY5WqRRzKS6n0zmZ7f+WKIUOI8tK
	 KOtmiRNu56Lx71TRr1amfKT6+feMj1BoYwJCnEQUHNImh99l20EbA3ak3WO8yfQqYSzIG
	 nwkhQoOzcacWExQr5Q7LaBf2hYvT182Sy1IswYyfD2Gq4ItxnjJkgglfWJTl1HoTW5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797397859;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=droFPFE/eBkNutRZEJQz8gXcilQWxIv0k+1ptOfRV+g=;
	b=SMYKR0rL4RIqWRzvd/b1FUxgSBQL/dDvaILtEgbnUjsTFCIlOkLbTo30aanAWqABDHSJ
	 I0a5ryV8517sCHMJRK2Lw5MQL5cP6J1JNnxXi18JRhYXDWFAeXVmYUcd/fEbJGvWBYIIN
	 LCUb0cIU1IBxanaCok+uX9sncbtivrOtbSxTKB+2NWROXPyOWeb+bn3A4a4zTHyyNAZNo
	 t3O0rjO2/SIWYZ/HoCqIvv41ZmSsmY+yJZjgg7VVUQz3ITCXAzRORi17xuOyFia+UFk6L
	 pizYKktMDTegNzDR+xnDBxiKlBWw1JZLoKqY1sJf1/Ea207EPd4Ax1SCjkIPT6kG1CQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797397859;
	bh=droFPFE/eBkNutRZEJQz8gXcilQWxIv0k+1ptOfRV+g=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fLw/R5Jy4yQ9rkQ/JSsGy/D62Tkpb8ssr6PKv+Q73J1QCbTvO9XTUn6zIEYiV8mpW
	 XZud6N97RFReCo3ZgMU+5+MFQ8K6p81xuRWLfxf9+HFKNGryLxb2T9EX6XVG/bjKu9
	 lvdgyyB55Py/7UZtLQRmto6u4Mq50maJIBhksUMf2zjk/4l6G4XI62AryQwHBx6RlJ
	 pHmivxIPvdOazjG53JdHgbx0pFQcVfug+Zvq/ekoqPJKOtZMEOTPgd4vtwQlCjpP3M
	 KY68kTjWSIGOentV10WgEWXBovnCtIvstN+KRAtUbmIXUFhOa8arbtDxNIWuhFCj/l
	 Ryb7o3vxVnQXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D826A40EC7;
	Wed, 16 Dec 2026 05:10:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AF9C7762
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A09AB40677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i7peJba3dRmf for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 05:10:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7436840634
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=eko8TnDQ
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7436840634
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:47 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=eko8TnDQfcgAeQ9k/MF9vmZFVQV7C4hbY0MCz4/ciQsqJerbuP16X0M1WUl7esHPxFNRXmu7FsaiVPbkjCvGx8GBWDhkqJ4wOYZbXP1CNtucBoUbzSY/fOACvseBvb2SLuABusWwVeUFglkch4nwxks0s44ZwhYQs22WrDh70H8=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=droFPFE/eBkNutRZEJQz8gXcilQWxIv0k+1ptOfRV+g=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797397805510321.9032114462984;
 Tue, 15 Dec 2026 21:10:05 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Subject: [PATCH 0/6] riscv: spacemit: k3: Enable USB fastboot in SPL and
 U-Boot proper
Date: Wed, 16 Dec 2026 13:09:33 +0800
Message-Id: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/y3MQQqDMBBA0asMszbQpFRDrlK6yOio04JpM1EK4
 t1L1eWHx19ROQsrBlgx8yIqacIAtgJsxzgNbKTDAOgurrbO3szravqohVIqhhuyzlMXyXusAN+
 Ze/nut/vjaJ3pyW35L06R+TOLSjnZtv0AQb36h4QAAAA=
X-Change-ID: 20261215-k3-fastboot-e7b128bdab88
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2463;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=9/qcYkTfoLTYOS5w6t0Mw7GQ0THhG19i+Kq609HKLpU=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVZPmUr1ZFab0rOGP0nnHW/IOxM7q2POrdeGALw+dNR
 27zKd+e11HKwiDGxSArpsjC5S/+z1qH59sRgdb7MHNYmUCGMHBxCsBESk4zMrRad2w+e9Aw9P+3
 rkmP3VPEeQ8nmNXmsuUv6YuQuH6f0Yzhf/ruzvMWsqrFmw1fqfjP4nhza6/7y4lVDdpfFUt4/db
 bsgIA
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable USB fastboot on SpacemiT K3 so SPL can receive and boot the
next-stage FIT image over USB and U-Boot proper can provide the
fastboot command. Add the required cache maintenance setup, USB
devicetree nodes, EEPROM serial number readout and configuration.

USB DMA on K3 is non-coherent and requires working cache maintenance.
RISC-V SPL skips reading the cache block size because the extension
validation checks CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM), but no SPL
counterpart exists. Fix SPL Zicbom/Zicboz detection by using
IS_ENABLED() instead, retain the required CPU properties in the SPL
devicetree, and initialize Zicbom cache maintenance before USB
transfers.

Even USB 2.0 operation on Port A requires USB3 PHY configuration.
Until a USB3 PHY driver and bindings are available in upstream Linux,
use temporary U-Boot devicetree nodes and rely on the BootROM to
configure the PHY, limiting fastboot to the USB boot path.

To test, connect the host to the Port A USB Type-C connector (the
connector not used for board power), press the FDL button and boot the
board into USB boot mode, then run on the host:

  fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
  fastboot boot u-boot.itb

The BootROM receives and starts SPL, then SPL receives the FIT image
and boots OpenSBI and U-Boot proper. At the U-Boot prompt, run
"fastboot usb 0" to test fastboot in U-Boot proper.

This is based on the next branch.

---
Junhui Liu (6):
      riscv: cpu: Fix Zicbom/Zicboz detection in SPL
      riscv: dts: spacemit: k3: spl: Keep cpu@0
      riscv: spacemit: k3: spl: Enable Zicbom cache maintenance
      riscv: dts: spacemit: k3: Add USB3 Port A peripheral nodes
      riscv: spacemit: k3: Read serial number from TLV EEPROM
      configs: spacemit: k3: Enable USB fastboot in SPL and U-Boot proper

 arch/riscv/cpu/cpu.c                   |  4 ++--
 arch/riscv/dts/spacemit-k3-u-boot.dtsi | 41 ++++++++++++++++++++++++++++++++++
 board/spacemit/k3/Makefile             |  6 ++++-
 board/spacemit/k3/board.c              | 17 ++++++++++++++
 board/spacemit/k3/spl.c                | 34 +++++++++++++++++++++++-----
 configs/spacemit_k3_defconfig          | 21 ++++++++++++++++-
 6 files changed, 113 insertions(+), 10 deletions(-)
---
base-commit: 6b001d2df11c2caa92ae0ddef031ba0db9d35c3b
change-id: 20261215-k3-fastboot-e7b128bdab88

Best regards,
--  
Junhui Liu <junhui.liu@pigmoral.tech>

