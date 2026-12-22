Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69558606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 13:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qZWioFFw;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=my9oNfRE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B0EA8086C;
	Tue, 22 Dec 2026 13:06:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mmu1PheKjPxX; Tue, 22 Dec 2026 13:06:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 645238087E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797944817;
	b=LPW6oyASbcIFVrz5Wuzo5hyuA03IZbhiB3Mz9/QkNyMeQKr3FmJ15iA8fJRXFpyUnSR5
	 u68VpINg+ciAA0Pe/Qrraq4tg2kjiCezFfncgG0O6QLhE4FNuIS/gwDZjaFxV2XBfkkLz
	 mpbcG0yqTRQYKJlx083jWqMwbXhxTcv5G01yY6si4od5TcD7IsW3OEu2DlBbRKt1mdP/F
	 2Me4GVi9CdZsKTwqc8Mi91ttsyVusbklA3BELWoRDc5a1THhzdPo2slLE79mdK7TsF5rx
	 ySzOn+ev9/l3VzOQ1fz8L57Uh1sezuDuu6y1lKW6K1vKid9yTYYe+H2E3epL3ceCNaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944817;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vC88XAqGWVstbueQei21sjSskrGQwifuA3jcKhgoaq0=;
	b=KsTPiGpYWm9pN73v+FWS/S52gD63G0R70LxRPOGeM4zKz+9cKCxH1SeB8psnGxn8yavl
	 6n5cIp8mdhlqh7xaMFG2dYguMuasaawIc3WmxqJ4tAxvI8Kt3YwBx73NtPK9NbrArQaqA
	 8lkJBIceVNW3T13cmDSim+SMxoSJlxCQqgWNBw/pd/FR8GGpKBIq/br5BohF5yeS1V8UE
	 bt/QkkzvRGzFcqnTBawdktJaorRml+iEVLWg6X3Xz3n3PFhjs67gVMMiUHnd4qNW84thL
	 zJB7tcR+PHQuzU2PNcLaMzFgwit1DGbryMk2ETSc2I2GSlhL1Xc4wGrUtNC0nT2GZvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=my9oNfRE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797944817;
	bh=vC88XAqGWVstbueQei21sjSskrGQwifuA3jcKhgoaq0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qZWioFFwrbXvzv6VuLh8fFY0eWMquNYjdHDjjDHZ9dWMD132dgJQiVHfOhnPLhGyz
	 MisAJ/UG8Q3FmtmLMKpUFSzvqylO5jMDiiGIY0YY1YjCWCbIE5+sBbO/b0Fk1qB7/q
	 U8W59eL/AIo4bvEq9TnmYJsKc0KRhnLoE2pKIu51Dx4w7vyxwcGQ09cQCIvc5vZ7BI
	 PRbsDTvRjq2iixkhLl4qmq6B22PoS/2OFgBvLLHyhYmOgKC7bgN9Io0rQC3pThU2g5
	 dg8CEk1XOEJEnu8nHw6khhVNSv8JzTrGIPqAsx6e5Ms0wMkt8y1AqPrgpb5sD8DXvJ
	 YEugQwxpLk47A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 645238087E;
	Tue, 22 Dec 2026 13:06:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B73A93B1
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:06:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E6F08087E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:06:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LJuhGK_QCZyW for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 13:06:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DA9068086C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=116.203.77.234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.203.77.234;
 helo=mail.fris.de; envelope-from=frieder@fris.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256
 header.s=mail header.b=my9oNfRE
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DA9068086C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 13:06:53 +0000 (UTC)
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
 t=1797944809;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=vC88XAqGWVstbueQei21sjSskrGQwifuA3jcKhgoaq0=;
 b=my9oNfREtlrh71he77xxfUzoG7ZkMbbBJR2epaDIjlTcr28LOrmaliik6jQlV4E2xtKSWh
 N4mlJEu48bHJWQcNfuApnYhdleZOtkWzI3OdrN2dlN+PUOAOUeoysddU2ZfC3GNIeWqg8r
 ifjmXbC5u0GOh1txeYJp+JPoF0Zi7xGTP0cRcrsHCCKRytkdz/NRBfGg/oh4X2IhvJK22J
 4Gn5P1YCfQ2a4gZD0of9Ny/vdg8p31CHpBsswWE6qYCpfNo+OrUOjAriDSAw3XrmNdOlvX
 5LV6G1mXjdBtZLi6KbIY/y2swrze914GsEncZOhXxpC/xrwiDYkNzjInMTkpuQ==
To: Tom Rini <trini@konsulko.com>,
	u-boot@lists.u-boot-project.org
Cc: Frieder Schrempf <frieder.schrempf@kontron.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Johan Jonker <jbx6244@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>
Subject: [RFC PATCH] boot: fdt: Add firmware ID and version to /chosen
Date: Tue, 22 Dec 2026 14:06:40 +0100
Message-ID: <20261222130642.363748-1-frieder@fris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frieder Schrempf <frieder.schrempf@kontron.com>

The /chosen node tells the OS the U-Boot version (u-boot,version), but
not which firmware release U-Boot is part of. A firmware image also
contains components that are built separately from U-Boot, such as TF-A,
DDR training and trusted firmware, and a new release of any of them
leaves u-boot,version as it is. The OS has no other way to read their
versions.

An update system needs to know whether the running firmware is the one
an update was built for, and whether it is new enough.

Add the options FDT_CHOSEN_FIRMWARE_ID and FDT_CHOSEN_FIRMWARE_VERSION.
If set, U-Boot adds them as u-boot,firmware-id and
u-boot,firmware-version to /chosen. Both are empty by default, so that
builds which are not part of a firmware release do not claim one.

Tested with the sandbox fdt_test_chosen, with both options set and with
both empty.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
Use case: an A/B update system (RAUC) checks before installing a bundle
that the running firmware is the release the bundle was built for (same
ID) and new enough (SemVer precedence). Firmware built outside a release
sets neither option and is reported as unreleased.

Some related existing interfaces which do not fit:

  - u-boot,version / CONFIG_LOCALVERSION: describes U-Boot only and does
    not change with the other components of the image.
  - The firmware-version node (doc/device-tree-bindings/firmware/
    firmware-version.txt): holds the lowest supported version of
    incoming EFI capsules per image GUID, not the version that is
    running. Our boards boot Linux with booti through bootstd and get
    their firmware by other means (factory, uuu, RAUC).
  - SMBIOS: no kernel reads the SMBIOS tables from the DT.
---
 boot/Kconfig       | 22 ++++++++++++++++++++++
 boot/fdt_support.c | 21 +++++++++++++++++++++
 test/cmd/fdt.c     | 12 ++++++++++++
 3 files changed, 55 insertions(+)

diff --git a/boot/Kconfig b/boot/Kconfig
index f251fd3acbe..7ad68b30227 100644
--- a/boot/Kconfig
+++ b/boot/Kconfig
@@ -2019,6 +2019,28 @@ config OF_STDOUT_VIA_ALIAS
 	  incorrect when used with device tree as this option does not
 	  exist / should not be used.
 
+config FDT_CHOSEN_FIRMWARE_ID
+	string "Firmware ID in the device tree's /chosen node"
+	default ""
+	help
+	  Name of the firmware release that this U-Boot is part of, for
+	  example the name of the project that builds and releases the
+	  firmware image with all its components. If set, U-Boot adds it as
+	  the "u-boot,firmware-id" property to the /chosen node of the
+	  device tree passed to the OS. Leave it empty for builds that are
+	  not part of a release.
+
+config FDT_CHOSEN_FIRMWARE_VERSION
+	string "Firmware version in the device tree's /chosen node"
+	default ""
+	help
+	  Version of the firmware release that this U-Boot is part of. Unlike
+	  "u-boot,version", it covers the whole firmware image, including
+	  components that are built separately from U-Boot, such as the
+	  secure monitor and other firmware blobs. If set, U-Boot adds it as
+	  the "u-boot,firmware-version" property to the /chosen node of the
+	  device tree passed to the OS.
+
 config FDT_FIXUP_PARTITIONS
 	bool "Overwrite MTD partitions in DTS through defined in 'mtdparts'"
 	help
diff --git a/boot/fdt_support.c b/boot/fdt_support.c
index 2941df55996..b5abb563712 100644
--- a/boot/fdt_support.c
+++ b/boot/fdt_support.c
@@ -395,6 +395,27 @@ int fdt_chosen(void *fdt)
 		return err;
 	}
 
+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID) {
+		err = fdt_setprop_string(fdt, nodeoffset, "u-boot,firmware-id",
+					 CONFIG_FDT_CHOSEN_FIRMWARE_ID);
+		if (err < 0) {
+			printf("WARNING: could not set u-boot,firmware-id %s.\n",
+			       fdt_strerror(err));
+			return err;
+		}
+	}
+
+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION) {
+		err = fdt_setprop_string(fdt, nodeoffset,
+					 "u-boot,firmware-version",
+					 CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
+		if (err < 0) {
+			printf("WARNING: could not set u-boot,firmware-version %s.\n",
+			       fdt_strerror(err));
+			return err;
+		}
+	}
+
 	if (CONFIG_IS_ENABLED(GENERATE_SMBIOS_TABLE)) {
 		/* Inject SMBIOS address when we have a valid address.
 		* This is useful for systems using booti/bootm instead of bootefi.
diff --git a/test/cmd/fdt.c b/test/cmd/fdt.c
index f0b35cc3bb7..3813d880fcd 100644
--- a/test/cmd/fdt.c
+++ b/test/cmd/fdt.c
@@ -1297,6 +1297,12 @@ static int fdt_test_chosen(struct unit_test_state *uts)
 		ut_assert_nextline("\tsmbios3-entrypoint = <0x%08x 0x%08x>;",
 				   upper_32_bits(smbiosaddr),
 				   lower_32_bits(smbiosaddr));
+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION)
+		ut_assert_nextline("\tu-boot,firmware-version = \"%s\";",
+				   CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID)
+		ut_assert_nextline("\tu-boot,firmware-id = \"%s\";",
+				   CONFIG_FDT_CHOSEN_FIRMWARE_ID);
 	ut_assert_nextlinen("\tu-boot,version = "); /* Ignore the version string */
 	if (env_bootargs)
 		ut_assert_nextline("\tbootargs = \"%s\";", env_bootargs);
@@ -1325,6 +1331,12 @@ static int fdt_test_chosen(struct unit_test_state *uts)
 		ut_assert_nextline("\tsmbios3-entrypoint = <0x%08x 0x%08x>;",
 				   upper_32_bits(smbiosaddr),
 				   lower_32_bits(smbiosaddr));
+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION)
+		ut_assert_nextline("\tu-boot,firmware-version = \"%s\";",
+				   CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
+	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID)
+		ut_assert_nextline("\tu-boot,firmware-id = \"%s\";",
+				   CONFIG_FDT_CHOSEN_FIRMWARE_ID);
 	ut_assert_nextlinen("\tu-boot,version = "); /* Ignore the version string */
 	if (env_bootargs)
 		ut_assert_nextline("\tbootargs = \"%s\";", env_bootargs);
-- 
2.56.1

