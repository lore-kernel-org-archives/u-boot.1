Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50E8606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CS7iBw8u;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=gM5MSFah
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78FE380BE9;
	Sat, 26 Dec 2026 10:35:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8y8gVvBeQftZ; Sat, 26 Dec 2026 10:35:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4DFE880CB2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798281308;
	b=bU1g8MPouX9SAEnJn0pE/SQXntnxEX7z6sYQXINseAyYuEwuXLR0rqc1/AfpIOytKUFw
	 FuSSb58RaRwLSS9+FfJI6JriRL0MgzZGe8KezuB2A+C4ea/jBj0Rrdf880i8vpCJ5P4Ev
	 8dV4V/VRaoHFjdOSXTw9JZPMg0KjfsuSejvUmnH/u6ZFzKMZketxk2M6xaepXjBDNzApA
	 wPIvtYamSLtytyxWEUOD+QOOyyTg/fULgiWLcWpkhPxEs4KPjd0pE0SIo0b+qFFs/nq91
	 tPU815ze2rKjeJP1oLbeESyXLki6iUcmGu3s9k8iY1NUpawkpY3nXKo1lL434gqTyLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281308;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YWPqnf1A9T3nG9TXQO8xukJlHrzAa8UxMoPMZiTEPt8=;
	b=ZRn469698mxNHKWKbEh6kLL/RVA2z3Snv4nMbG1vXbDspE+A6FOohlS7BmYgbyi+ZeuC
	 rPG+aiQFQojZe27wMrOByJS+6xSr8bppksoQlW7eESmT3nHe6RL8CuOY0JP3j0ofjRwb1
	 e7BHFX/aUjaCHAY9kscxXaPVLmr9aQ3QrYPJFU2WZ6QrUHjsvpKspPKTtMTWJZAoX6nrQ
	 qEWuIGng0L7Sv17N6dcCrAESIQy1QHhj+62QIMYGGzX3+SPoUR+VyMhhqRVVn0kk48nQo
	 MzVWHYf3QL+4k3JO1M1a1Tr57URdGsI7FBw0yRVBdAY2QLEKbV+bw/pKxfp5hkFvjgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798281308;
	bh=YWPqnf1A9T3nG9TXQO8xukJlHrzAa8UxMoPMZiTEPt8=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CS7iBw8uJ7vfnZb6W0WtvTIFAnJo/q3RK/tfrbANLYpjSEql5w08lYvW/K7Z0F+P4
	 gFPifVgvhwYm+XdJMx7xTnqz4jAqcCz4ZgMRdl7yHG2iHm43tLweAfidhkbHNreQjT
	 rMao2TmO+rwDN3hhJ+lXuBuuQjNrfwnxTk8VEvBC4fRJZ3OSzIy7tTwuqZKBUztX+b
	 SC7/x9lcOH3tBG5XTHWAgcHBC0LlL/2Dnoi0H8cphz0B346/GvKV5L5KoKULfbmzxK
	 CFLp8fTh1fgFDt0q+e1k/uBuAInmAnxXIkWh5L9Q7sE50jtI/zhOYvkbZvI6f7gp9z
	 IvjD6W9D+y1tQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DFE880CB2;
	Sat, 26 Dec 2026 10:35:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 403BE49D
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26736405C8
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6AhEXIPurjac for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:35:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5A21B405A9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=gM5MSFah
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5A21B405A9
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:01 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=gM5MSFahqFqVD0TrNynfd3B4EvBAMPzijrvCZe9ZwMDSXtTT2L+7aMxTa1Omja4TLZVIUJhGvC6RC6EnyR2UPX2XwJNZgQdG1ktWW3A8cHFmj/7dblk4nEvfIt57rtKfmLi2yBJU8m/IKGnhuAEKysd5RUKeiArM2IjjaFIBzcE=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=YWPqnf1A9T3nG9TXQO8xukJlHrzAa8UxMoPMZiTEPt8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798281260202397.1602776849362;
 Sat, 26 Dec 2026 02:34:20 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Subject: [PATCH v2 0/7] riscv: spacemit: k3: Enable USB fastboot in SPL and
 U-Boot proper
Date: Sat, 26 Dec 2026 18:33:13 +0800
Message-Id: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/1WPy26DMBREf8W667jyA2PDKv9RZeFrLsFtianto
 FYR/15BsulypNE5Mw8olCMV6NkDMq2xxHSDnqkTgzD525V4HKBnoIRqpZKGf2o++lIxpcrJolQ
 OB4/OwYnBkmmMPwft/fLM5Y4fFOqOeDUyfd9jifVZg8XXMPE49Exhg0E3uhmx0UJ0hjB03uoBh
 XFusMoJjS3RzkFfiIc0z7H2zLakFNqm6yzs2imWmvLv8WmVh+U1v/03f5VccKOMaUcpjDfjeYn
 XOWX/9VYpTHDZtu0Ppwf6USEBAAA=
X-Change-ID: 20261215-k3-fastboot-e7b128bdab88
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable USB fastboot on SpacemiT K3 so SPL can receive and boot the
next-stage FIT image over USB and U-Boot proper can provide the
fastboot command. Add the required cache maintenance setup, temporary
USB3 PHY initialization, USB devicetree nodes, EEPROM serial number
readout and configuration.

USB DMA on K3 is non-coherent and requires working cache maintenance.
RISC-V SPL skips reading the cache block size because the extension
validation checks CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM), but no SPL
counterpart exists. Fix SPL Zicbom/Zicboz detection by using
IS_ENABLED() instead, retain the required CPU properties in the SPL
devicetree, and initialize Zicbom cache maintenance before USB
transfers.

Even USB 2.0 operation on Port A requires USB3 PHY configuration.
Add temporary board-level initialization for the fastboot command in
U-Boot proper. SPL fastboot is only used for USB boot, where the
BootROM has already configured the PHY. Keep the USB devicetree nodes
in U-Boot until Port A support lands in upstream Linux, and replace
the temporary initialization once the kernel PHY support is ready.

To test, connect the host to the Port A USB Type-C connector (the
connector not used for board power), press the FDL button and boot the
board into USB boot mode, then run on the host:

  fastboot stage spl/u-boot-spl-mkimage.bin && fastboot continue
  fastboot boot u-boot.itb

The BootROM receives and starts SPL, then SPL receives the FIT image
and boots OpenSBI and U-Boot proper.

At the U-Boot prompt, run "fastboot usb 0" to test fastboot in U-Boot
proper.

This is based on the next branch and depends on [1] to allocate the SPL
malloc buffer in DRAM for USB initialization.

[1] https://lore.kernel.org/all/20261225-05-spacemit-sdhci-com260-v1-4-76fd472c3536@kernel.org/

---
Changes in v2:
- Add temporary Port A USB3 PHY initialization in U-Boot proper
- Update commit messages
- Collect tags
- Link to v1: https://patch.msgid.link/20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech

---
Junhui Liu (7):
      riscv: cpu: Fix Zicbom/Zicboz detection in SPL
      riscv: dts: spacemit: k3: Enable Zicbom detection for SPL
      riscv: spacemit: k3: spl: Enable Zicbom cache maintenance
      riscv: spacemit: k3: Initialize the Port A USB3 PHY for fastboot
      riscv: spacemit: k3: Read serial number from TLV EEPROM
      riscv: dts: spacemit: k3: Add USB3 Port A peripheral nodes
      configs: spacemit: k3: Enable USB fastboot in SPL and U-Boot proper

 arch/riscv/cpu/cpu.c                   |  4 +--
 arch/riscv/dts/spacemit-k3-u-boot.dtsi | 41 ++++++++++++++++++++++++
 board/spacemit/k3/Makefile             |  6 +++-
 board/spacemit/k3/board.c              | 57 ++++++++++++++++++++++++++++++++++
 board/spacemit/k3/spl.c                | 34 ++++++++++++++++----
 configs/spacemit_k3_defconfig          | 21 ++++++++++++-
 6 files changed, 153 insertions(+), 10 deletions(-)
---
base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
change-id: 20261215-k3-fastboot-e7b128bdab88
prerequisite-patch-id: 2b4bc3434fb430095ebc9a73db0588d72803b6ee

Best regards,
--  
Junhui Liu <junhui.liu@pigmoral.tech>

