Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B26606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vsqKfeT4;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=ee4lW5Lv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ACE3940B69;
	Wed, 23 Dec 2026 14:17:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tks6WIA37urS; Wed, 23 Dec 2026 14:17:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BE39140B66
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798035450;
	b=jdfHjYC/xXOSunfdeZTOFq3tS9TX7UNusX++JD8S+Rg6UeYud3WP2xVTBGgDad7DdHVM
	 i18QJzUltMLy52Poitb3iKvaEIiE88f8ZlqRWoVDys18cHSFGHcABo/arZIivLuqoKC/v
	 oD+EZyHM519o7WFzDIMT8NuVCuMHqD6HjjztDku/wxjJbBSrFJX/r8nomrwm5V4s6r7dP
	 T6p6dOhzCk+hiTCQYIQqUsYTCGmyMD/A3Dldjbt42K2t09vu/GEhijFPdzKDIxsQKpt0y
	 Iv4vtFigcb4cy2Sl02e9vykeypOlV7vgp4WIbcPqkJD0Jd5eayyCvlOP6jcWZil4vRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798035450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=w5okJEO89An/x+SAbjpWGB9MBsnU8X6Mb7ram7ml4eo=;
	b=qj59IZXaEfxr0A+EhmDeDvNCrzmWW7sEiXN/mnk9EsS9IgOaQ+yg6dXsDCt4nqFj7jb6
	 L4B3XvEZ1WlAV4ksYzJAeTJkP7FILXjN6vlT4FltT+wr4hnmWQfFjjGuuEdUGyvOdik6J
	 HPl462eFLIECC6ol9aED7oqZEiAOksU082c7qmEe/aBA0heynOlBhcELOT4T7k9k6d0hJ
	 5ri03SZGwzqiHdmujwHPWV1LL5rp7MHz0Okq6rBbWWL6bUQj1aDhGU6YYqXPD1jeXrrq0
	 BdkRcO0lYnRvj5iWFnz9oSYUJ7KcGd1nhk1oZgLrs4R4TKI+qLzitcuwuaOMsYg8O/A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798035450;
	bh=w5okJEO89An/x+SAbjpWGB9MBsnU8X6Mb7ram7ml4eo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vsqKfeT49Qlw3Uo6LG4Pi/fX2TIO27lv68ikxW3kuXpVoXtP092/iuW/lZROoeqGE
	 k0m1Tpnqq2ZunLbc0dEvYzgn4oVXibL5kta5AJfuLsM7ycgBbX5KATM/l7WbeSHoBC
	 N8eLK4ci3rkvDVhRa4mhd6jNUEhhLRDHh+NUUa2JwOR+naKJnaWJ2ZZUv6g44NHCPk
	 y8ZERq9mriKRdrnU/+0NldRPpYEj4IoskTOM5W1p0DDuAxR4yAOJGkfAAbcc4IT58s
	 RicHboZBnDQpH1jM/D5b6OgmkJVYhe0M7v4of4jOnehuBoEq+ZquwMhRvi9gapXHGA
	 I8Mg2b8bfrhvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE39140B66;
	Wed, 23 Dec 2026 14:17:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 00CCC352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DA7FA40198
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0XboypytxLWk for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 07655403D9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=116.203.77.234
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=116.203.77.234;
 helo=mail.fris.de; envelope-from=frieder@fris.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=fris.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=fris.de header.i=@fris.de header.a=rsa-sha256
 header.s=mail header.b=ee4lW5Lv
Received: from mail.fris.de (mail.fris.de [116.203.77.234])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 07655403D9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:17:21 +0000 (UTC)
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
 t=1798035438;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=w5okJEO89An/x+SAbjpWGB9MBsnU8X6Mb7ram7ml4eo=;
 b=ee4lW5LvGocZqNAYfZG3EHGstHpMt6E6gOB5Jgooy46RDCZYZCZ9a8+aySg5+Snz2LDVlU
 0OjmD3DTsETLBkXhMdTuAPEmmx9+NT40e1mcNvORMmNQQcueAT8yeqiQ40PkLHo9xZKVhV
 KU3d9cGi8vT+ufmYf2KDpjdzazhak2WVrS9g/eAro7tk4I+M05wN8Us62VxyRXQ7myAi3n
 0BU21Fy/XPRj97xFWbFrC3UHZUybTeghKIyMJY1QsDIOd93EQnSeqLPM9+AEN44cXoUhgk
 t9rrCq4GQQPN3b8M/YFhDVbz10H5jbyjW7sswOZH+Nj3udXEEZc1/SHW78D3ZA==
Date: Wed, 23 Dec 2026 15:16:49 +0100
Subject: [PATCH 3/5] boot: fdt: Reserve the SMBIOS tables for non-EFI boots
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-smbios-fw-inventory-v1-3-6adc9ce5b9e4@kontron.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5337;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=H3QIcfW3l1+SZOQarb+XRDpIGNTSPi8U5amUhZdv4B4=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVv7+mtj/RtPl1//8yxp1ZnNgYLz3b9P2ln2hdXG85UjF
 +PbveWVHaUsDGJcDLJiiixS/Bavbc1ifeSPVUfBzGFlAhnCwMUpABMpdmH4X7/g5hPmJQ/6pmS8
 NWNOM8pYFRbLJ/5rVeR9UW3+sL7fJYwMU8PLH0ikOsuvtG9N254Z4xG1d3mGH8+zbtujH2qWrFB
 jBQA=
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

From: Frieder Schrempf <frieder.schrempf@kontron.com>

fdt_chosen() passes the address of the SMBIOS tables in the
smbios3-entrypoint property, but the memory is only reserved in the EFI
memory map. An OS booted with booti, bootm or bootz sees it as free
memory and may overwrite the tables before it reads them.

Add a memory reservation that covers the entry point and the structure
table. Skip it if the same reservation exists, as fdt_chosen() can run
more than once on the same devicetree.

Fixes: 209bbc4e0032 ("boot/bootfdt: Add smbios3-entrypoint to FDT for non-EFI boots")
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
---
 boot/fdt_support.c | 36 ++++++++++++++++++++++++++++++++++++
 include/smbios.h   | 12 ++++++++++++
 lib/smbios.c       | 22 ++++++++++++++++++++++
 test/cmd/fdt.c     | 16 ++++++++++++++++
 4 files changed, 86 insertions(+)

diff --git a/boot/fdt_support.c b/boot/fdt_support.c
index 2941df55996..c0ca75166bd 100644
--- a/boot/fdt_support.c
+++ b/boot/fdt_support.c
@@ -334,6 +334,37 @@ __weak const char *board_fdt_chosen_bootargs(const struct fdt_property *fdt_ba)
 	return env_get("bootargs");
 }
 
+/**
+ * fdt_reserve_smbios() - Reserve the memory of the SMBIOS tables
+ *
+ * Only an EFI boot passes the OS a memory map that marks the SMBIOS tables
+ * as reserved. Add a memory reservation to the FDT, so that the tables are
+ * also protected for booti, bootm and bootz. Skip it if the same
+ * reservation already exists.
+ *
+ * @fdt:	FDT to update
+ * @addr:	address of the SMBIOS 3.0 entry point
+ * Return:	0 if OK, negative libfdt error code on failure
+ */
+static int fdt_reserve_smbios(void *fdt, ulong addr)
+{
+	ulong start, size;
+	u64 rsv_start, rsv_size;
+	int i, num;
+
+	if (smbios_table_range(addr, &start, &size))
+		return -FDT_ERR_BADVALUE;
+
+	num = fdt_num_mem_rsv(fdt);
+	for (i = 0; i < num; i++) {
+		if (!fdt_get_mem_rsv(fdt, i, &rsv_start, &rsv_size) &&
+		    rsv_start == start && rsv_size == size)
+			return 0;
+	}
+
+	return fdt_add_mem_rsv(fdt, start, size);
+}
+
 int fdt_chosen(void *fdt)
 {
 	struct abuf buf = {};
@@ -408,6 +439,11 @@ int fdt_chosen(void *fdt)
 			if (err < 0) {
 				printf("WARNING: could not set smbios3-entrypoint %s.\n",
 				fdt_strerror(err));
+			} else {
+				err = fdt_reserve_smbios(fdt, smbiosaddr);
+				if (err < 0)
+					printf("WARNING: could not reserve SMBIOS tables %s.\n",
+					       fdt_strerror(err));
 			}
 		}
 	}
diff --git a/include/smbios.h b/include/smbios.h
index fda9cddab9f..8e29c4274b4 100644
--- a/include/smbios.h
+++ b/include/smbios.h
@@ -484,6 +484,18 @@ static inline void fill_smbios_header(void *table, int type,
  */
 ulong write_smbios_table(ulong addr);
 
+/**
+ * smbios_table_range() - Get the memory range of SMBIOS tables
+ *
+ * The range covers the SMBIOS 3.0 entry point and the structure table.
+ *
+ * @addr:	address of the SMBIOS 3.0 entry point
+ * @startp:	returns the start address of the range
+ * @sizep:	returns the size of the range in bytes
+ * Return:	0 if OK, -EINVAL if there is no SMBIOS 3.0 entry point at @addr
+ */
+int smbios_table_range(ulong addr, ulong *startp, ulong *sizep);
+
 /**
  * smbios_entry() - Get a valid struct smbios_entry pointer
  *
diff --git a/lib/smbios.c b/lib/smbios.c
index 786cff02215..b4698ea2b3f 100644
--- a/lib/smbios.c
+++ b/lib/smbios.c
@@ -2080,6 +2080,28 @@ static struct smbios_write_method smbios_write_funcs[] = {
 	{ smbios_write_type127 },
 };
 
+int smbios_table_range(ulong addr, ulong *startp, ulong *sizep)
+{
+	struct smbios3_entry *se;
+	ulong tables, start, end;
+
+	se = map_sysmem(addr, sizeof(*se));
+	if (memcmp(se->anchor, "_SM3_", 5)) {
+		unmap_sysmem(se);
+		return -EINVAL;
+	}
+	tables = map_to_sysmem((void *)(uintptr_t)se->struct_table_address);
+	end = tables + se->table_maximum_size;
+	unmap_sysmem(se);
+
+	start = min_t(ulong, addr, tables);
+	end = max_t(ulong, end, addr + sizeof(*se));
+	*startp = start;
+	*sizep = end - start;
+
+	return 0;
+}
+
 ulong write_smbios_table(ulong addr)
 {
 	ofnode parent_node = ofnode_null();
diff --git a/test/cmd/fdt.c b/test/cmd/fdt.c
index f0b35cc3bb7..be345f95a15 100644
--- a/test/cmd/fdt.c
+++ b/test/cmd/fdt.c
@@ -9,6 +9,7 @@
 #include <env.h>
 #include <fdt_support.h>
 #include <mapmem.h>
+#include <smbios.h>
 #include <asm/global_data.h>
 #include <dm/uclass.h>
 #include <linux/libfdt.h>
@@ -1335,6 +1336,21 @@ static int fdt_test_chosen(struct unit_test_state *uts)
 	ut_assert_nextline("};");
 	ut_assert_console_end();
 
+	/* Test that the SMBIOS tables are reserved once, next to the initrd */
+	ut_assertok(run_commandf("fdt rsvmem print"));
+	ut_assert_nextline("index\t\t   start\t\t    size");
+	ut_assert_nextline("------------------------------------------------");
+	if (CONFIG_IS_ENABLED(GENERATE_SMBIOS_TABLE)) {
+		ulong start, size;
+
+		ut_assertok(smbios_table_range(smbiosaddr, &start, &size));
+		ut_assert_nextline("    %x\t%016lx\t%016lx", 0, start, size);
+		ut_assert_nextline("    %x\t%016x\t%016x", 1, 0x1234, 0x5678 - 1);
+	} else {
+		ut_assert_nextline("    %x\t%016x\t%016x", 0, 0x1234, 0x5678 - 1);
+	}
+	ut_assert_console_end();
+
 	return 0;
 }
 FDT_TEST(fdt_test_chosen, UTF_CONSOLE);

-- 
2.56.1

