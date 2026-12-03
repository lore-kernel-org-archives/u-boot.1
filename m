Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B59606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 05:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G1SX6sn6;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ABxTGtbU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFA13610C6;
	Thu,  3 Dec 2026 05:03:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SFg3rgjJmbAq; Thu,  3 Dec 2026 05:03:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 07BF7607F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796274237;
	b=caPrXwY7P6KehctyG351srV+d7uhz2vBsr1zWGfQLIZLyq/NXAGWpacpXrVvF8/u3Nyb
	 2DMwFrQimYB/fvwMkH1cGPFQy6Cq44xVbEsmsfOxnbWH81Tsa9Ti5Xe1T5tkb4wikf9wg
	 br2aySgNQs1AeZzjvo+1xZcpuiOiVgRGOpwSGh5rfZ55ECfcdZFdxW3dbQSmE4oOMiRcR
	 FZpUU6YemBH9NO0E/mMvDaduhFgJkwz88+PPPP/PsYfk73J7go90HttcaH8N90BL0eJU7
	 U4ixd0R7+8LPLFSBq2jgM01XX2qgyux82x7qW5Hy1O4dEItZK90l2uWCxl+IWgDDo8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796274237;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:To:
	 Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4hinoJD1rC37DBdH6NWZ4rRxHmzXH6wVfoIx4MxN+64=;
	b=NoXgooYsbZCM51kGM/dRKYoOpc+B8BqwRhANfPJcFjcT4NNkx6XgNbz2tIF4jM+cMZj5
	 F2ZuOHs2IWzDNRXgEFhmR58ZbhH9xgwaoFj1OUqxnrQXBTrMsG5/oxXG+c2TIctbaTLCO
	 HY+MwIZCVX7x2JTW1CshDuhttai4BT828Ls8GQm7iMBj14gfmzDV9ZnB32Fw0nVtU6JPX
	 dx42Uh3wAn9tCqoiX5SLWEwAUihwBI466Dl8srDzk9TFT6Ty4QWiZj/K2jEJF0IEujv6T
	 r0KuU4ccL+U5Abct17UG4dNhYB9Z7zefHr0nt2hvdVWl30NMuaRGN0N/t0GAjWrMy6A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796274237;
	bh=4hinoJD1rC37DBdH6NWZ4rRxHmzXH6wVfoIx4MxN+64=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G1SX6sn6VJH/Xq5aO/Jn4dGmVqVqv4a8qPgM4R+2k4dH+XMEh684Q2qgCM3+a6gqB
	 pmmEWTdF/zp5wWEI64FOOON9QyWsvFyOfloSGBWwB8w24MmY7oOEGIN9FLVOLKesYo
	 EEjDuoVSa9gKYisHvb58gWj2meKAKBJIZVy+Nk0lD50lDOvvxWHTWKamiyDCyHLJgl
	 /SjTSARV/UNjWQXaczKAj2wVnV52YxQNY1OgCBlaxOhcTaFjCkHhMrKmS95Y4G+pK8
	 gHxuKNGhHGFZ9SCjarj7p66kXtp3ktFvxU+MNKAccvl4jBugV9w+jTTKMDPxRILBw4
	 O8q3KP/QbM7uA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 07BF7607F2;
	Thu,  3 Dec 2026 05:03:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B48C2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 212A9400DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QJWo5rnIQLK7 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 02:22:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 749EF4009D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1245"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1245; helo=mail-dl1-x1245.google.com;
 envelope-from=3u9iqawgkbpo7bifg8mgaiiaf8.6igo-5iinfcmnm.o-5iin-jlid86n.ila@flex--dholmesm.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=ABxTGtbU
Received: from mail-dl1-x1245.google.com (mail-dl1-x1245.google.com
 [IPv6:2607:f8b0:4864:20::1245])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 749EF4009D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:13 +0000 (UTC)
Received: by mail-dl1-x1245.google.com with SMTP id
 a92af1059eb24-1b5bbce6a34so2720068c88.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 18:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796264532; x=1796869332;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4hinoJD1rC37DBdH6NWZ4rRxHmzXH6wVfoIx4MxN+64=;
 b=ABxTGtbUto2NmNdr6wLn1nzp1ab3iIQE8AEDomWzqgM11csmT/OrVlFWlxhJFYJog3
 lJxkqwBpSP8WugSKSNUANNWZlFxu/Bu9rt4zNMaxkaF77N9SpIQLxwxM9I6XXM4dZbtJ
 Je32HI4gBzMD6w4qC5irIlWC44gUyutFsCLeNoTO3xmMcdwdD2N0vyYwQBrvFb/EqlwY
 XTWZb0zo5Ds7PdCucWpON08D/MHjKGPrPIBVbptQ3eM+z/BpzkUNZe2wxVbCjaRTPnX4
 wCfFB2xYAZiM7SQ8xvOVZDaQcM38j/okIdGvPl4wv7iReV1ZXPsfB39s0sC+0Ws8nS90
 Wh6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796264532; x=1796869332;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4hinoJD1rC37DBdH6NWZ4rRxHmzXH6wVfoIx4MxN+64=;
 b=wJZRYIKi+nFTssOVuv0xNC5cXUyMK9JXCibhwZda3IiY0iGFCQHOqak78ImKy4VmXX
 M2tkNWxvb649PuQuHqbNl0Gi+xczzU4Apa60kuA+d+aXE8iGcCAD/JKE6r7AnFO7NgF4
 Ypi+1jLpZQ9xQBk0jAeoGTYpEDjtbN8QT4FRG0yqwiyv2I9bEFes791HZY0mqK0wQiSx
 UwZ0mbOvwKwU50tsaM4JcuezHUpr2U4e5xYKLRH8ZwHSIYvSO3gQIR1bm2fx2BxXCFel
 z5gRIS9LfDuBKk4FA+v/HGMWEqpIiIwOd7hjppxhmEWoz8hy8Y37yTCJcYeMXmkyWS3l
 YRjA==
X-Gm-Message-State: APuU4Z+0kRBSvchXx6pa+nP9hSGyGZG5HDB7wjsTa9hDp5k8o55zhiRZ
 DZZQe9QVSqlPlXWAkUjy+da8vP2Ubow0UkWiJP0zwT4OID+62objfR2VVY0erZT29ZTyhIGfRuY
 Or+NQzqj2Km/WrVbP3Isn3X4/qbrVAY+POf4nnV4x2OyIfmoC35gb4gJ9RWqFSh1A3OKQMr3a9d
 a9WStkGuw8h6PlOBriPKLEdbRs8aOH83FfG688U7+zo1Jk8NslvO93ZcSr024=
X-Received: from dlgx13-n1.prod.google.com
 ([2002:a05:701a:cccd:10b0:1b2:6857:3972])
 (user=dholmesm job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:8458:10b0:1b5:cacc:bc7b with SMTP id
 a92af1059eb24-1b5caccbcb4mr1836445c88.3.1796264531859; 
 Wed, 02 Dec 2026 18:22:11 -0800 (PST)
Date: Thu, 03 Dec 2026 02:21:11 GMT
In-Reply-To: <20261203022028.04-00-dholmesm@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203022028.04-00-dholmesm@google.com>
Message-ID: <20261203022028.04-03-dholmesm@google.com>
Subject: [PATCH 3/4] qfw/acpi: Skip absent ACPI bloblist and size from
 table-loader
From: Dan Holmes-Mitra <dholmesm@google.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Thu, 03 Dec 2026 05:03:38 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When QEMU is launched with ACPI disabled (for example -M virt,acpi=off),
etc/table-loader is not exposed over fw_cfg, yet evt_write_acpi_tables()
still created an empty BLOBLISTT_ACPI_TABLES entry.

In addition, when CONFIG_BLOBLIST_TABLES is enabled, all ALLOCATE files
(such as 128 KiB etc/acpi/tables plus optional TPM log and RSDP) are
placed into the bloblist, exceeding the fixed 64 KiB reservation, while
a fixed 256 KiB reservation overflows smaller CONFIG_BLOBLIST_SIZE_RELOC
budgets (such as 0x20000 or 0x40000).

Check for etc/table-loader before creating BLOBLISTT_ACPI_TABLES, keep
the 64 KiB reservation when CONFIG_BLOBLIST_TABLES is disabled, and sum
the aligned ALLOCATE entry sizes from etc/table-loader when enabled.

Signed-off-by: Dan Holmes-Mitra <dholmesm@google.com>
---
 drivers/misc/qfw_acpi.c | 53 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 51 insertions(+), 2 deletions(-)

diff --git a/drivers/misc/qfw_acpi.c b/drivers/misc/qfw_acpi.c
index 580bef4adb..9553d89e06 100644
--- a/drivers/misc/qfw_acpi.c
+++ b/drivers/misc/qfw_acpi.c
@@ -326,13 +326,62 @@ void acpi_write_rsdp(struct acpi_rsdp *rsdp, struct acpi_rsdt *rsdt,
 }
 
 #ifndef CONFIG_X86
+static u32 qfw_acpi_blob_size(struct udevice *dev, struct fw_file *loader)
+{
+	struct bios_linker_entry *entries;
+	u32 size, total = 0;
+	int i;
+
+	if (!IS_ENABLED(CONFIG_BLOBLIST_TABLES))
+		return SZ_64K;
+
+	size = be32_to_cpu(loader->cfg.size);
+	entries = malloc(size);
+	if (!entries)
+		return SZ_64K;
+
+	qfw_read_entry(dev, be16_to_cpu(loader->cfg.select), size, entries);
+	for (i = 0; i < size / sizeof(*entries); i++) {
+		struct bios_linker_entry *entry = entries + i;
+		struct fw_file *file;
+		u32 align;
+
+		if (le32_to_cpu(entry->command) !=
+		    BIOS_LINKER_LOADER_COMMAND_ALLOCATE)
+			continue;
+		file = qfw_find_file(dev, entry->alloc.file);
+		if (!file)
+			continue;
+		align = le32_to_cpu(entry->alloc.align);
+		if (align && !(align & (align - 1))) {
+			if (align > SZ_4K)
+				total += align - SZ_4K;
+			total = ALIGN(total, align);
+		}
+		total += be32_to_cpu(file->cfg.size);
+	}
+	free(entries);
+
+	return max_t(u32, ALIGN(total, SZ_4K), SZ_64K);
+}
+
 static int evt_write_acpi_tables(void)
 {
+	struct udevice *dev;
+	struct fw_file *loader;
 	ulong addr, end;
 	void *ptr;
 
-	/* Reserve 64K for ACPI tables, aligned to a 4K boundary */
-	ptr = bloblist_add(BLOBLISTT_ACPI_TABLES, SZ_64K, 12);
+	if (qfw_get_dev(&dev) || qfw_read_firmware_list(dev))
+		return 0;
+
+	loader = qfw_find_file(dev, "etc/table-loader");
+	if (!loader)
+		return 0;
+
+	/* Reserve space for ACPI tables, aligned to a 4K boundary */
+	ptr = bloblist_add(BLOBLISTT_ACPI_TABLES,
+			   qfw_acpi_blob_size(dev, loader), 12);
 	if (!ptr)
 		return -ENOBUFS;
 	addr = map_to_sysmem(ptr);
-- 
2.56.1.911.g883d8bcb20-goog

