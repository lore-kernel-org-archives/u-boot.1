Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E5C606A33D
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E23dB2I7;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=tqEVkJfr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 758DC60B78;
	Wed, 23 Dec 2026 14:17:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xDW8uBZpQjMd; Wed, 23 Dec 2026 14:17:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65DB360B5A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035452;
	b=bu5L4JOCjwSiWIVGCYoxjuG9YaGG0uC2Vzmq2Mc/U9hrriiNhgjRVf+5pIkbF8E+VoJI
	 wWGppwvO7pmyjz9umel4cQRVTl0ovOhI82FBdT/IFU8vmnzy21+5/FFyqkMb9IucgGcK1
	 EL2arCmABgyt/g/afHBcdr86mity9F4HLVZ3kKeY8xHEfElDWLKGI8TvgjY695xexB+S6
	 OAruIcomLt0NI/FMlU6Eg65iRQcd9TwvTuQzSSph1LgltIyvp7/yt9IlZr47m/ipMU/th
	 JS0m1eG1stmi9VGr04t9i8aMkcH3fkx9SdTfZnttGMHWa+8hBoXVjb3yEmuQ3DDOddA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=X0EcipgiifsHYnVvbMGCKiLA4EmQyt9yYFPzlKVSHGQ=;
	b=WfRrvxlINg7iHHxSvJ6RVKvKigiHxSabS3M31Vv+ljbMB1h19wZyR/lA254gAhYDe4s8
	 Uue+EbSaI8mAdzDDn8TRw2Wxmishqi2twt3q7kO6OGbfZNrzkTxH8yhzuPJ4Vymd1l0O6
	 cAf3qg+IaoKt8W4xMoD2gv3Zo99IeUerpOlg1b25NOj7mULLZhlncQ/HwYDnTT7eCHnyJ
	 HH4aU/+SoZaljsHPZQZ4J1B/+6sBk8Ete6PvjOA7WDr/rbv9VQV8dgyuvv8iZ+/fiGmwB
	 oD0sznC8YCUEP+B+ySGA+GiOE9uHNyV1DL5VB1j7ghGHcKRRzFYyLfG+Uguozob07/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=fris.de;
	dkim=pass header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=tqEVkJfr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035452;
	bh=X0EcipgiifsHYnVvbMGCKiLA4EmQyt9yYFPzlKVSHGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E23dB2I71XTS4DHNCjBW0j6woTBPqX4fP+u0qnp62x9NkmorR3w2fzSjWTEqKo3PU
	 /eyda5O3xXqcoA5Sftpkd60CACR8z4r1PxuOTj5YAFL+huUGoZJAJ+YaeipCYhKeHV
	 YoECB88y+mVSKn+27UGpfV9KuJoEMD2ogy47Qm6mAOkdtYy2WWFWsdBIMzM3Y1qOu5
	 2JvIQz28j1pQLXKqk8UhBmjPW2b3CrqdyP7ceGeVVvFl2S91iHp4u2ROdWgM1PXyqu
	 /+Qen6fzuMW0Uvtk8SW+X9RAEyR2kkWBGhKtwbPOwRXAaaDe0o9+5xiWnPKKvP0ie1
	 L5DH6rP24rNhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65DB360B5A;
	Wed, 23 Dec 2026 14:17:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 28D68105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1A88860B14
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UEbNvsVuwg66 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:17:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 07A0560B36
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=116.203.77.234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.203.77.234;
 helo=mail.fris.de; envelope-from=frieder@fris.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256
 header.s=mail header.b=tqEVkJfr
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 07A0560B36
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:21 +0000 (UTC)
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
 t=1798035438;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=X0EcipgiifsHYnVvbMGCKiLA4EmQyt9yYFPzlKVSHGQ=;
 b=tqEVkJfrMOd2Lo5AXRCecHneith/EsqNxFiUtidF0FBu0UNtI6RjkAPxfAYOyfRZETx0Ya
 pm26f+M2YsnBu00ZGM1ER+xbQMMRvRvgWyKGuabWAnkepDF67AhCafTaVWPbaqKSRjBRPE
 Ybe74dtO12tcT1GOuB7P65Ni3KXL47s6z8+EL54Rrr9pgr5udLome46P5Hix12wCpJAvTQ
 myKQwxDJs4RylkGkxDzY4o4/zWKRBNUECwU1IgRj8dlRc9m6TVFDF2CIA4VsLiooJ+Ag41
 KIOFpX54ZpFh+ksImN1+VdyHiji6h8bhMsVkfs5zQd61+jjrbtrJp0cks06L3A==
Date: Wed, 23 Dec 2026 15:16:47 +0100
Subject: [PATCH 1/5] smbios: Add Firmware Inventory Information (Type 45)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-smbios-fw-inventory-v1-1-6adc9ce5b9e4@kontron.com>
References: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
In-Reply-To: <20261223-smbios-fw-inventory-v1-0-6adc9ce5b9e4@kontron.com>
To: u-boot@lists.u-boot-project.org, Adriana Nicolae <adriana@arista.com>
Cc: Tom Rini <trini@konsulko.com>, Raymond Mao <raymondmaoca@gmail.com>, 
 Peng Fan <peng.fan@nxp.com>, Daniel Golle <daniel@makrotopia.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Vincent Jardin <vjardin@free.fr>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Frieder Schrempf <frieder.schrempf@kontron.com>
X-Developer-Signature: v=1; a=openpgp-sha256; l=9110;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=QdZL310Zk96AFJKVFE6sWu+Bo76YRYo+oqa/vmsfno4=;
 b=kA0DAAoWaXYbJRB8ghYByyZiAGsr1+ujF1CugkJHF7YKFQ5FD122CnMQuG2VkfNtwj5wcIUso
 oh1BAAWCgAdFiEEGg846z02XUwfxntaaXYbJRB8ghYFAmsr1+sACgkQaXYbJRB8ghYtBgEA33Bu
 dJGTp8SQMekDuZVVGLPyjPwU0gOWdjPnyN/O6M4BAPjI80AvOB2A3CyEuPO0cCymCm7cBogDZOr
 8eHbMqo8J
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frieder Schrempf <frieder.schrempf@kontron.com>

SMBIOS type 45 describes the firmware components of a system with their
name, version, ID, release date, manufacturer, lowest supported version,
image size, characteristics and state. An OS or an update tool such as
fwupd can read it to find out which firmware is running, including
components that are built separately from U-Boot, such as TF-A or DDR
training firmware.

Write one type 45 structure for each subnode of the "firmware" node in
the SMBIOS sysinfo node, with the values taken from the properties of
the subnode. Without a "firmware" node no structure is written.

Add two entries to the sandbox test devicetree.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
 arch/sandbox/dts/test.dts                   | 21 +++++++++
 doc/device-tree-bindings/sysinfo/smbios.txt | 39 +++++++++++++++++
 include/smbios.h                            | 18 ++++++++
 include/smbios_def.h                        | 29 ++++++++++++
 lib/smbios.c                                | 68 +++++++++++++++++++++++++++++
 5 files changed, 175 insertions(+)

diff --git a/arch/sandbox/dts/test.dts b/arch/sandbox/dts/test.dts
index 47793d7ead9..841923965b0 100644
--- a/arch/sandbox/dts/test.dts
+++ b/arch/sandbox/dts/test.dts
@@ -2198,6 +2198,27 @@
 
 	sysinfo {
 		compatible = "sandbox,sysinfo-sandbox";
+
+		smbios {
+			firmware {
+				boot-firmware {
+					component-name = "Boot firmware";
+					id = "sandbox-firmware";
+					version = "1.2.3-rc.1";
+					release-date = "12/23/2026";
+					manufacturer = "U-Boot";
+					lowest-supported-version = "1.0.0";
+					image-size = /bits/ 64 <0x200000>;
+					updatable;
+					state = <4>;
+				};
+
+				secure-monitor {
+					component-name = "Secure monitor";
+					version = "2.12";
+				};
+			};
+		};
 	};
 
 	sysinfo-gpio {
diff --git a/doc/device-tree-bindings/sysinfo/smbios.txt b/doc/device-tree-bindings/sysinfo/smbios.txt
index b5223228025..3c474aed61f 100644
--- a/doc/device-tree-bindings/sysinfo/smbios.txt
+++ b/doc/device-tree-bindings/sysinfo/smbios.txt
@@ -21,6 +21,7 @@ Available subnodes for each table type are:
   - 1 : system
   - 2 : baseboard
   - 3 : chassis
+  - 45 : firmware
 
 Within each subnode the following tables are recognised:
 
@@ -45,6 +46,32 @@ Within each subnode the following tables are recognised:
 
   - manufacturer: Product manufacturer for chassis
 
+"firmware" subnode:
+
+  Each subnode of "firmware" describes one firmware component and results in
+  one Firmware Inventory Information (Type 45) structure, in the order of the
+  subnodes. Optional properties of each subnode:
+
+  - component-name: Name of the firmware component
+  - version:      Version of the firmware component
+  - version-format: Format of the version (u32), 0 (free-form, default),
+                      1 (MAJOR.MINOR), 2 (32-bit hex) or 3 (64-bit hex)
+  - id:           Firmware ID of the component, e.g. the name of the project
+                      that releases it
+  - id-format:    Format of the ID (u32), 0 (free-form, default) or 1 (UEFI
+                      ESRT firmware class GUID)
+  - release-date: Release date of the firmware component
+  - manufacturer: Manufacturer of the firmware component
+  - lowest-supported-version: Lowest version the firmware component can be
+                      updated to, in the format of "version"
+  - image-size:   Size of the firmware image in bytes (u64); unknown if not
+                      set
+  - updatable:    Boolean, the firmware component can be updated
+  - write-protected: Boolean, the firmware component is write-protected
+  - state:        State of the firmware component (u32) as defined by the
+                      SMBIOS specification, e.g. 4 (enabled); 2 (unknown) by
+                      default
+
 
 Example:
 
@@ -73,5 +100,17 @@ sysinfo {
 		chassis {
 			manufacturer = "Google";
 		};
+
+		/* Type 45 tables */
+		firmware {
+			boot-firmware {
+				component-name = "Boot firmware";
+				id = "coral-bootloader";
+				version = "1.4.0";
+				manufacturer = "Google";
+				updatable;
+				state = <4>;
+			};
+		};
 	};
 };
diff --git a/include/smbios.h b/include/smbios.h
index 39090d3ba18..fda9cddab9f 100644
--- a/include/smbios.h
+++ b/include/smbios.h
@@ -32,6 +32,7 @@ enum {
 	SMBIOS_MEMORY_DEVICE = 17,
 	SMBIOS_MEMORY_ARRAY_MAPPED_ADDRESS = 19,
 	SMBIOS_SYSTEM_BOOT_INFORMATION = 32,
+	SMBIOS_FIRMWARE_INVENTORY_INFORMATION = 45,
 	SMBIOS_END_OF_TABLE = 127
 };
 
@@ -424,6 +425,23 @@ struct __packed smbios_type32 {
 	char eos[SMBIOS_STRUCT_EOS_BYTES];
 };
 
+struct __packed smbios_type45 {
+	struct smbios_header hdr;
+	u8 component_name;
+	u8 version;
+	u8 version_format;
+	u8 id;
+	u8 id_format;
+	u8 release_date;
+	u8 manufacturer;
+	u8 lowest_supported_version;
+	u64 image_size;
+	u16 characteristics;
+	u8 state;
+	u8 num_assoc_components;
+	char eos[SMBIOS_STRUCT_EOS_BYTES];
+};
+
 struct __packed smbios_type127 {
 	u8 type;
 	u8 length;
diff --git a/include/smbios_def.h b/include/smbios_def.h
index ae50e1a808e..7f60c0f7319 100644
--- a/include/smbios_def.h
+++ b/include/smbios_def.h
@@ -441,4 +441,33 @@
 /* Partition Width */
 #define SMBIOS_MAMA_PW_DEF	1 /* not partitioned */
 
+/* Firmware Inventory Information (Type 45) */
+
+/* Firmware Version Format */
+#define SMBIOS_FW_VERSION_FORMAT_FREE_FORM	0
+#define SMBIOS_FW_VERSION_FORMAT_MAJOR_MINOR	1
+#define SMBIOS_FW_VERSION_FORMAT_HEX32		2
+#define SMBIOS_FW_VERSION_FORMAT_HEX64		3
+
+/* Firmware ID Format */
+#define SMBIOS_FW_ID_FORMAT_FREE_FORM	0
+#define SMBIOS_FW_ID_FORMAT_UEFI_GUID	1
+
+/* Firmware Characteristics */
+#define SMBIOS_FW_CHAR_UPDATABLE	1 /* BIT(0) */
+#define SMBIOS_FW_CHAR_WRITE_PROTECTED	2 /* BIT(1) */
+
+/* Firmware State */
+#define SMBIOS_FW_STATE_OTHER			1
+#define SMBIOS_FW_STATE_UNKNOWN			2
+#define SMBIOS_FW_STATE_DISABLED		3
+#define SMBIOS_FW_STATE_ENABLED			4
+#define SMBIOS_FW_STATE_ABSENT			5
+#define SMBIOS_FW_STATE_STANDBY_OFFLINE		6
+#define SMBIOS_FW_STATE_STANDBY_SPARE		7
+#define SMBIOS_FW_STATE_UNAVAILABLE_OFFLINE	8
+
+/* Firmware Image Size */
+#define SMBIOS_FW_IMAGE_SIZE_UNKNOWN	0xffffffffffffffffULL
+
 #endif /* _SMBIOS_DEF_H_ */
diff --git a/lib/smbios.c b/lib/smbios.c
index afde6401ae5..786cff02215 100644
--- a/lib/smbios.c
+++ b/lib/smbios.c
@@ -1975,6 +1975,73 @@ static int smbios_write_type32(ulong *current, int *handle,
 	return len;
 }
 
+static int smbios_write_type45_1entry(ulong *current, int handle,
+				      struct smbios_ctx *ctx)
+{
+	struct smbios_type45 *t;
+	int len = sizeof(*t);
+	u16 characteristics = 0;
+
+	t = map_sysmem(*current, len);
+	memset(t, 0, len);
+	fill_smbios_header(t, SMBIOS_FIRMWARE_INVENTORY_INFORMATION, len,
+			   handle);
+	smbios_set_eos(ctx, t->eos);
+
+	t->component_name = smbios_add_prop(ctx, "component-name", NULL);
+	t->version = smbios_add_prop(ctx, "version", NULL);
+	t->version_format =
+		ofnode_read_u32_default(ctx->node, "version-format",
+					SMBIOS_FW_VERSION_FORMAT_FREE_FORM);
+	t->id = smbios_add_prop(ctx, "id", NULL);
+	t->id_format = ofnode_read_u32_default(ctx->node, "id-format",
+					       SMBIOS_FW_ID_FORMAT_FREE_FORM);
+	t->release_date = smbios_add_prop(ctx, "release-date", NULL);
+	t->manufacturer = smbios_add_prop(ctx, "manufacturer", NULL);
+	t->lowest_supported_version =
+		smbios_add_prop(ctx, "lowest-supported-version", NULL);
+	t->image_size = ofnode_read_u64_default(ctx->node, "image-size",
+						SMBIOS_FW_IMAGE_SIZE_UNKNOWN);
+	if (ofnode_read_bool(ctx->node, "updatable"))
+		characteristics |= SMBIOS_FW_CHAR_UPDATABLE;
+	if (ofnode_read_bool(ctx->node, "write-protected"))
+		characteristics |= SMBIOS_FW_CHAR_WRITE_PROTECTED;
+	t->characteristics = characteristics;
+	t->state = ofnode_read_u32_default(ctx->node, "state",
+					   SMBIOS_FW_STATE_UNKNOWN);
+
+	len = t->hdr.length + smbios_string_table_len(ctx);
+	*current += len;
+	unmap_sysmem(t);
+
+	return len;
+}
+
+static int smbios_write_type45(ulong *current, int *handle,
+			       struct smbios_ctx *ctx)
+{
+	struct smbios_ctx ctx_bak;
+	ofnode parent = ctx->node;
+	ofnode child;
+	int hdl_base = *handle;
+	int len = 0;
+	int i = 0;
+
+	if (!ofnode_valid(parent))
+		return 0;
+
+	memcpy(&ctx_bak, ctx, sizeof(ctx_bak));
+
+	ofnode_for_each_subnode(child, parent) {
+		ctx->node = child;
+		*handle = hdl_base + i++;
+		len += smbios_write_type45_1entry(current, *handle, ctx);
+		memcpy(ctx, &ctx_bak, sizeof(*ctx));
+	}
+
+	return len;
+}
+
 static int smbios_write_type127(ulong *current, int *handle,
 				struct smbios_ctx *ctx)
 {
@@ -2008,6 +2075,7 @@ static struct smbios_write_method smbios_write_funcs[] = {
 	{ smbios_write_type17, "memory-device"},
 	{ smbios_write_type19, "memory-array-mapped-address"},
 #endif
+	{ smbios_write_type45, "firmware", },
 	{ smbios_write_type32, },
 	{ smbios_write_type127 },
 };

-- 
2.56.1

