Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64480606A31F
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yfilYoMh;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=2NJrvULi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2349860B3B;
	Wed, 23 Dec 2026 14:17:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TFIMvYtZK2Fg; Wed, 23 Dec 2026 14:17:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 542D260B31
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035447;
	b=ZaeL2DsM8N1vYJh+0oxzCzRMaCVpUrcO0T/wiqYHdt3ob2l21gwiqOQodbIbPZlzUiiH
	 Rrb/Tly1Fh/7ebZyxQpWL5cNYvFH5lzZ1hmInHe/8S/tyqMKwcKmdXo8ihnAeNem3bVSj
	 Xr4aVxuInZYRSItY+PonX9iZ4oVMpf931GXzzWlUwhiSAOsM1e3T3KQLf/YO4cHussax1
	 85pmBmQUZRefcaji8hZ3Bfpw7vvsDYzPelzdb6+v8iOtphiPoCvgbBqQ6yqvspTcaxF3e
	 vyr6eu70lcjSVzXNm6Tau+XqZ2M8jDiWhVku7MZNdgFEbIvfb7eGaZWlLweInLWFKrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035447;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=v9gSvbOGE9Ga0bToHoHL6OUL8whmW3rpgynwmzPOzng=;
	b=OCiwbj5+aCEvqkUpu7S51ppSklB0HDLIBRluJ/0tSe7GNS7WlDypRbMbbDTaenNlc2rN
	 nvCArWf5GuCeMnuw6TvfVQFsUaiXM6EhrTZtimTFJaGP1uVBmQNZyRDehvsuvBzog7Z6a
	 sav8dsfYztA86V9/ccTVd9X7UGQIf8P8ErWlL1DHa82d/+WyQZ7YpiuFb1Pov1BU876aF
	 xkw7S/+HSwF0x+MCsI2jN9l/t5eaxtDJzFkHOV7IabiSvIVVnrffjq0K/Ojba/i3TbewV
	 MpvpmKj8fEogvPq+EBr8JvaHQ+Fczjf6Cy409BduPyIFSdZsTDEJEJvDMKb8pC8prAQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035447;
	bh=v9gSvbOGE9Ga0bToHoHL6OUL8whmW3rpgynwmzPOzng=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yfilYoMhrdlQ204p2lFQhYZCf+4C+uHz8PArtWo8sAhyHDnKJxNQe/nkrwgJZV/fq
	 ot6nHqX8TnukgtmxqC2sXZeEXHqW/GcvncBc7nKA7MEKPBFptg9hM+Y6JUQxX7RXka
	 mHORC4VzlLj0Y7fnFkUmNNxNMtLbX/L9XueNcxmGuE+KAOOJxSW8tI9cNEpLQQ0OjD
	 aD9eWwFf8+AaDm7HhpNV3/V0G7SC77Br9D2+m6xQPGETYXvDugt9laZ4FR7Shffnqf
	 M3MJ5q7uQRl4Nb8BYfgdbq/2d22B1M5Bpaj5LMOhSUZC1j2j7paE8J2U1TxxX7ao/A
	 r/LNdm5N28JBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 542D260B31;
	Wed, 23 Dec 2026 14:17:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C919C35E
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BA8E5403DE
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rYBujiJQZQA for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0761B40198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=116.203.77.234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.203.77.234;
 helo=mail.fris.de; envelope-from=frieder@fris.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256
 header.s=mail header.b=2NJrvULi
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0761B40198
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:21 +0000 (UTC)
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
 t=1798035437;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=v9gSvbOGE9Ga0bToHoHL6OUL8whmW3rpgynwmzPOzng=;
 b=2NJrvULiJ0BZ9k0PhpJDXPgWjd+vgP3f0rVF3yPDPnNBSUpK/mnoXW95nPDBflAwSznHiM
 /MD++9oVMvV5DNgso9ZG069BMi89F+0yXvNf5e8oofJG3N8Bf0H2J0HbYVWmm/GFzA0ytd
 oEyUGX13PVTRBQhrLUN6pevx+/cAboyqqpYFGJZPFjIIhFZzLjhNgFjy8O0vGCNewlMAth
 qLLNf343drxe1VnWeoWE41kJ9AHt3eZzgkZO8IRfMIPQbfqcjFitTjOd8SnKPT6RrtgllR
 nfx/RGDsIoKpl2980D9u9kgOs16j9Q3t3NbGncvi8EOEaOaO5w9AXEiYmXCi1w==
Subject: [PATCH 0/5] smbios: Add Firmware Inventory Information (Type 45)
Date: Wed, 23 Dec 2026 15:16:46 +0100
Message-Id: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB0wEULpVcRFEic6hSaSsWoR7
 95Yl2/x/wFCmUngWR2QaWXhFAtUXYGfbBwJeSgG3WijtG5R3o6TYNiQ40pxSfmL9mHtYLxXbeO
 glHOmwPv/2vW35eNe5JdrBef5A8ocRnN3AAAA
X-Change-ID: 20261223-smbios-fw-inventory-a8aad6cc130b
To: u-boot@lists.u-boot-project.org, Adriana Nicolae <adriana@arista.com>
Cc: Tom Rini <trini@konsulko.com>, Raymond Mao <raymondmaoca@gmail.com>, 
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Vincent Jardin <vjardin@free.fr>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Frieder Schrempf <frieder.schrempf@kontron.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2557;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=WvoRb7F52bPj48WI+2hdVX98k1tN5aIjOR6JH1Xkk/U=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVv7+qN5Rnv2M6rvjt07Tf54SHfh5M2hgnu43J0fNYXPe
 H3d6eTRjlIWBjEuBlkxRRYpfovXtmaxPvLHqqNg5rAygQxh4OIUgInkLWJkWDFtz56n27cV3GXj
 jy800Sh/OGO6WujF3b/bcyvm3VpYxMLwPzZ5atI/Bc15uo1J8jIhp/qXXOdborSIb63K76M9d+J
 5GQE=
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series lets U-Boot describe the firmware components of a system in
SMBIOS Type 45 (Firmware Inventory Information) structures. The
components are listed in a new "firmware" node in the SMBIOS sysinfo
node of the devicetree. This way, a board can also report firmware that
is built separately from U-Boot, such as TF-A or DDR training firmware,
and an OS or an update tool such as fwupd can read which versions are
running.

Patch 1 writes the Type 45 structures and documents the new devicetree
properties. Patch 2 decodes them in the smbios command.

The other patches fix issues found while using this on boards that boot
with booti, bootm or bootz:

Patch 3 reserves the memory of the SMBIOS tables in the FDT. Only an EFI
boot marks them as reserved in the memory map, so the OS could overwrite
the tables before it reads them.

Patch 4 lets the SMBIOS sysinfo driver probe without cache information.
Only armv8 provides it, so on all other architectures the driver failed
to probe and the values from the "smbios" node were ignored. Patch 5
adds a test for this on sandbox.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
Frieder Schrempf (5):
      smbios: Add Firmware Inventory Information (Type 45)
      cmd: smbios: Print the Firmware Inventory Information
      boot: fdt: Reserve the SMBIOS tables for non-EFI boots
      sysinfo: smbios: Probe without cache and processor information
      test: dm: Add a test for the SMBIOS sysinfo driver

 arch/sandbox/dts/test.dts                   | 25 ++++++++
 boot/fdt_support.c                          | 36 ++++++++++++
 cmd/smbios.c                                | 35 +++++++++++
 configs/sandbox_defconfig                   |  1 +
 doc/device-tree-bindings/sysinfo/smbios.txt | 39 +++++++++++++
 drivers/sysinfo/smbios.c                    | 19 ++++--
 include/smbios.h                            | 30 ++++++++++
 include/smbios_def.h                        | 29 ++++++++++
 lib/smbios.c                                | 90 +++++++++++++++++++++++++++++
 test/cmd/fdt.c                              | 16 +++++
 test/dm/Makefile                            |  1 +
 test/dm/sysinfo-smbios.c                    | 45 +++++++++++++++
 test/py/tests/test_smbios.py                | 22 +++++++
 13 files changed, 384 insertions(+), 4 deletions(-)
---
base-commit: 904d52b8cc8ae5e7983fc2a328a1fde200702c93
change-id: 20261223-smbios-fw-inventory-a8aad6cc130b

Best regards,
--  
Frieder Schrempf <frieder.schrempf@kontron.com>

