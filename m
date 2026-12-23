Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BB9606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hxLTxw7L;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=a09v72e8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3BB9D80994;
	Wed, 23 Dec 2026 14:17:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id saqNjE9xqg1G; Wed, 23 Dec 2026 14:17:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3AA6580A8C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035449;
	b=Sb+kh9HYh8vILJHR5yh5XiuSoeVHcoKcvcxnzyHQdFvazSO2qHzDbBoGXDMdJYekpks4
	 f7vv6T5uS+UFRF+Cl4j1K2Pb1UaYZ8kNAT4OjBMUJkjn7RuYskz8RMwjLGqvSAmHMRD5L
	 8SQhWJuGdvQtTZl8nqD66IO8mftagVSsvww2IQKLJpzJhC/M9dcQBYciNeM0mrWbUJeFx
	 5cmiuxCasyQD1ldPdM7hCDQyjtPvdYg9Z2vv9GJswP455/SzBHHgEoW5D0KBvYRIP4OGh
	 OEy5Cx4nFhYg3bHxdcwHBbrQm30NtGhmbkZqT3gsmkomu84O9xyblifYHr0JdYG+dvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6SX4e/kLw+/zOYak2IJrJs3BIJu5vEfr389clwMnSJ4=;
	b=djuWziCJ+sdR6R3wTa36YD3zGTr2q5uj+dvnAtHNLTgCMXxHKDXk7BKInwuHfB7e7MQL
	 uxiq+rODH1xCGTTXZfPwgtT2UPI8p0xgh20BImleTBN9RixskONVoLuq2yfp+zxg+12ds
	 0VWN8q3htcE8eUWYBrjgEdpkoyKGXGcEkMZtgfd0yN5lZweMmGdGeO2pYRjmImIsHTN0Y
	 KbhoK3hdFFXOVqwA2G0OVcIhj9nww9OoWdG1eb4L8VNUTMivUBUtvOdyYObhGwNDGsKrX
	 bvS9bq6hArHvS/XIRVMYvtDyzIcaxm+SV621611FhrjDgSyNJpT5cpBuBBbmnFq6FZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035449;
	bh=6SX4e/kLw+/zOYak2IJrJs3BIJu5vEfr389clwMnSJ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hxLTxw7L1ynS1uJl/BCGYDIScUM9EkOxxNk0mdGn3dNtaMi1ZsGkwbOtZQM1WzaSX
	 d8PfWPtV8w3P1d1nBPPaySDlZrOkeryuJw0aEO3dFKsp+Re+ZQmBl3qAd+UbNX6WV/
	 SH1X1r3Eep0kIPZWcJnZzhH4gYgKS66wXTVksVJVR0eivjta1qIJ4zsEwxInuB8x4p
	 KcfjakDUehMINw38FM0Xuq12hIdqmulLWH9R4AFW7CWEgBP4YVLv/Zf3MRn5MQokEc
	 1Cfl+oNSC7y/DlzfcFaTmkkGUr5lfW9iU5pNKOe0ph5VMFj7AigyOd8ebXAp0qfb/G
	 +ebwvYzvtLk5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3AA6580A8C;
	Wed, 23 Dec 2026 14:17:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C9D4B3C4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BB91F60B43
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cBvWpLkb2qbK for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 074DE60B14
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=116.203.77.234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.203.77.234;
 helo=mail.fris.de; envelope-from=frieder@fris.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256
 header.s=mail header.b=a09v72e8
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 074DE60B14
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:21 +0000 (UTC)
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
 t=1798035438;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6SX4e/kLw+/zOYak2IJrJs3BIJu5vEfr389clwMnSJ4=;
 b=a09v72e8X3rN0PmJ1PS76oE3Ho5vjdZAF8ba16/cPkCzRdFR97W8EzCjcUORBjXMbS/9Df
 nttnPl08iVRwNuw/n9fGjhiiSTACuGd6g7D5TYhwCuPscOMJYdFiOCdaum9ONmJIwmxNwD
 5NucO96ZSA0G+TrOldqhtEiWWJ50gm2n+UV0Fdpr9F8DDhq0LDsSvNsUYsvmiUTw7CGhmD
 FNA/sNJu5zZK9fymlX1PrtAdtR/txbk3Z9c9D3YW40TJNLzLdwH3vOnRSnWl621yrSp5KB
 8Knaw3eE2F9NlU7d0MjBM75PedLZ1MZg5V2lgXxAIZcUL/cm1sTm2gP+57+Jrw==
Date: Wed, 23 Dec 2026 15:16:48 +0100
Subject: [PATCH 2/5] cmd: smbios: Print the Firmware Inventory Information
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-smbios-fw-inventory-v1-2-6adc9ce5b9e4@kontron.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4435;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=3daYI2mmtBKrUpppTRH79Y3WNHoNHCAkhpqGWi8QtZI=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVv7+mvJTX4uyy4WTJFVFnly+NiLU4WzL3yvrb49y29D5
 Q3HDbcjO0pZGMS4GGTFFFmk+C1e25rF+sgfq46CmcPKBDKEgYtTACZSG87I8KYjvcfk3kHhiitH
 7jN+NpGWyH92bPKN7oiJS8Um/ll+OZSR4UHChE8ashsjl6geYarTOHvXJanAZMPfGAtDy0Ipa5c
 edgA=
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

Decode the type 45 structures and check the entries of the sandbox
test devicetree.

Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
 cmd/smbios.c                 | 35 +++++++++++++++++++++++++++++++++++
 test/py/tests/test_smbios.py | 22 ++++++++++++++++++++++
 2 files changed, 57 insertions(+)

diff --git a/cmd/smbios.c b/cmd/smbios.c
index 3fafa46d0a5..53098c189d6 100644
--- a/cmd/smbios.c
+++ b/cmd/smbios.c
@@ -262,6 +262,17 @@ static const struct str_lookup_table md_tech_strings[] = {
 	{ SMBIOS_MD_TECH_OPTANE,	"Intel Optane persistent memory" },
 };
 
+static const struct str_lookup_table fw_state_strings[] = {
+	{ SMBIOS_FW_STATE_OTHER,		"Other" },
+	{ SMBIOS_FW_STATE_UNKNOWN,		"Unknown" },
+	{ SMBIOS_FW_STATE_DISABLED,		"Disabled" },
+	{ SMBIOS_FW_STATE_ENABLED,		"Enabled" },
+	{ SMBIOS_FW_STATE_ABSENT,		"Absent" },
+	{ SMBIOS_FW_STATE_STANDBY_OFFLINE,	"Stand-by Offline" },
+	{ SMBIOS_FW_STATE_STANDBY_SPARE,	"Stand-by Spare" },
+	{ SMBIOS_FW_STATE_UNAVAILABLE_OFFLINE,	"Unavailable Offline" },
+};
+
 /**
  * smbios_get_string() - get SMBIOS string from table
  *
@@ -734,6 +745,27 @@ static void smbios_print_type19(struct smbios_type19 *table)
 	printf("\tExtended Ending Address: 0x%016llx\n", table->ext_end_addr);
 }
 
+static void smbios_print_type45(struct smbios_type45 *table)
+{
+	printf("Firmware Inventory Information\n");
+	smbios_print_str("Firmware Component Name", table,
+			 table->component_name);
+	smbios_print_str("Firmware Version", table, table->version);
+	printf("\tFirmware Version Format: 0x%02x\n", table->version_format);
+	smbios_print_str("Firmware ID", table, table->id);
+	printf("\tFirmware ID Format: 0x%02x\n", table->id_format);
+	smbios_print_str("Release Date", table, table->release_date);
+	smbios_print_str("Manufacturer", table, table->manufacturer);
+	smbios_print_str("Lowest Supported Firmware Version", table,
+			 table->lowest_supported_version);
+	printf("\tImage Size: 0x%016llx\n", table->image_size);
+	printf("\tCharacteristics: 0x%04x\n", table->characteristics);
+	smbios_print_lookup_str(fw_state_strings, table->state,
+				ARRAY_SIZE(fw_state_strings), "State");
+	printf("\tNumber of Associated Components: %u\n",
+	       table->num_assoc_components);
+}
+
 static void smbios_print_type127(struct smbios_type127 *table)
 {
 	printf("End Of Table\n");
@@ -825,6 +857,9 @@ static int do_smbios(struct cmd_tbl *cmdtp, int flag, int argc,
 		case SMBIOS_MEMORY_ARRAY_MAPPED_ADDRESS:
 			smbios_print_type19((struct smbios_type19 *)pos);
 			break;
+		case SMBIOS_FIRMWARE_INVENTORY_INFORMATION:
+			smbios_print_type45((struct smbios_type45 *)pos);
+			break;
 		case SMBIOS_END_OF_TABLE:
 			smbios_print_type127((struct smbios_type127 *)pos);
 			break;
diff --git a/test/py/tests/test_smbios.py b/test/py/tests/test_smbios.py
index 3b85a7cc661..7cc34e5ca2f 100644
--- a/test/py/tests/test_smbios.py
+++ b/test/py/tests/test_smbios.py
@@ -40,6 +40,28 @@ def test_cmd_smbios_sandbox(ubman):
     assert 'DMI type 4,' in output
     assert 'DMI type 127,' in output
 
+@pytest.mark.buildconfigspec('cmd_smbios')
+@pytest.mark.buildconfigspec('sandbox')
+def test_cmd_smbios_sandbox_firmware(ubman):
+    """Check the firmware inventory (type 45) on the sandbox"""
+    output = ubman.run_command('smbios')
+    entries = output.split('DMI type 45,')[1:]
+    assert len(entries) == 2
+    assert 'Firmware Component Name: Boot firmware' in entries[0]
+    assert 'Firmware Version: 1.2.3-rc.1' in entries[0]
+    assert 'Firmware ID: sandbox-firmware' in entries[0]
+    assert 'Release Date: 12/23/2026' in entries[0]
+    assert 'Manufacturer: U-Boot' in entries[0]
+    assert 'Lowest Supported Firmware Version: 1.0.0' in entries[0]
+    assert 'Image Size: 0x0000000000200000' in entries[0]
+    assert 'Characteristics: 0x0001' in entries[0]
+    assert 'State: Enabled' in entries[0]
+    assert 'Firmware Component Name: Secure monitor' in entries[1]
+    assert 'Firmware Version: 2.12' in entries[1]
+    assert 'sandbox-firmware' not in entries[1]
+    assert 'Image Size: 0xffffffffffffffff' in entries[1]
+    assert 'State: Unknown' in entries[1]
+
 @pytest.mark.buildconfigspec('cmd_smbios')
 @pytest.mark.buildconfigspec('sysinfo_smbios')
 @pytest.mark.buildconfigspec('generate_smbios_table_verbose')

-- 
2.56.1

