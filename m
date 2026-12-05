Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F42A606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EX5k/u/G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nppk6frK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09FBF81F76;
	Sat,  5 Dec 2026 15:58:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V3nSNX8TwAlu; Sat,  5 Dec 2026 15:58:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3AE381EDD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486324;
	b=YeFm0Syt55b166Nf4BFwXvqVzGSOR5QRuxIURuhmF9gKEu5bRtR3BPoVeGPjC4BtQYmQ
	 ApfwIeefYhpYjZLDPZ2GuFfCLSRBZYwBZbtbEEUAsCjGQ/wn8F8EqJSYgTnT0GCJONOvw
	 4lOdwGzixnq0/cwyrSmXtOPgGBbT/35LUgobgIO9TVfYEpGiUwMbPuemS2WH8dlj+eXP1
	 snAK0f5qAJ5cVYdvEMUo5R3KrpAWt/QAfBpR32xftzIPCtRVYUQviFpHRbl/Sfh4eVv5y
	 kG8SbbIFY1pmVFNV0vFFrulw6uD9IS80nbWmfSzIBxzrUxkihaRjcAEDRMVMv6O2xrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=x10ROQ3KokqIgbdqQXhuRPF+UHwm44Y0G6SzfofLRUg=;
	b=biRB78aEBD2OzN5EJrC/e+OXnDzUYFsBNkcpfgy8bM2Uw+0X3CKibcLp5zEvzJj6VUN1
	 R05eZ7dBTEJQhTRRsy8uW7MmWXsOAxGjTSzOVv5ZxAO3Qpa/9laoRW+FmsI14/dVtdjnh
	 cw1qCwzk9nhDFmPmi2ZK2nW2NJ3Fh2hFLJDvVtpng2DDiBiPyxBvsQQorDuOascsuCXFR
	 UNAX9/G9l1QYxLmt2XDE/M1hvpLJUj2u3nkoA4hTyGijGWbJj4aUUDVjFVo4mjJBVQIuE
	 fMQafvLzVd5VITHq4ilhPkgHRcraNMxMKGghfJHVBqUAMluwCK0/WDkAvc/2PY/LgqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nppk6frK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486324;
	bh=x10ROQ3KokqIgbdqQXhuRPF+UHwm44Y0G6SzfofLRUg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EX5k/u/GHP86zucYaMQeDYA1AJQIkEwnBuuU6XdPP92lyBcGLxyLFICf/tGcCKxOp
	 E1BfVvYbCROHsmvCbATxZA4ZbE30T8/3iwF+RArVADjyZNEPftlJUcT926tzf5r4G3
	 2a32Nrp17IRiT1tJeI836PeLDtbWAO3Lbz+tLLj4sZBkTel97vaI09itjw9vtC0lD6
	 cB1VQX8VhyjJHRivuh8Pv3D72t5nC9rfLTdTr5VFO2v/UjMdgjkJA0g/Ke890I0w4U
	 NNlSqGqZpRSDHHwFmFZE4pmvD7GmoGjoR1wM05bYrFewIKgf8CfmZlTLsWrVDVsu5j
	 TyVVRw2YnMjIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3AE381EDD;
	Sat,  5 Dec 2026 15:58:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B68F82FF
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A82C481EE7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dONcvqcsTWiD for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8888881EE1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Nppk6frK
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8888881EE1
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:32 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so8490975e9.3
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465731; x=1797070531;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x10ROQ3KokqIgbdqQXhuRPF+UHwm44Y0G6SzfofLRUg=;
 b=Nppk6frKfT+BXgURD0RfLCMCCrivMmyiwu5esiD8UahXn91WnCyVVzAwMAEfdRF0H8
 Xst90z9dfb0HZbnlyLO2bEQR4ON1M+RyVC6PJC6ZnNbKDJBC4htkz6FObu09qdePYcvL
 kjHrim6pQBfy5SY2VKoogSQNCRCdBqwwQOYzoYQgzey45kY6XwxKl9bsu2fzVyeM4rrh
 /pI4jmYuJL3j/xp6RAwbMe1RwrOjl0xEZxySLTS2sld3rZTpvCcA6n5ruNjSNb9MqbyJ
 oLe8L0gwJbYuah4DGgQayg1rpqcbqCJ1aiiP+KoOP3jWtgVvOPICxep0tdqcRN4+ew7F
 wk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465731; x=1797070531;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=x10ROQ3KokqIgbdqQXhuRPF+UHwm44Y0G6SzfofLRUg=;
 b=z/5PGN5rs/nUSqsPloyuinjSmspa3+PUmVz+6siOCKUH8OeIfwIukCYIEHxolvnXkU
 dNbSRH24NyFNzXjfjSq56JxYAsXVrTiT/n5pB+KaYKfPXFo8z7DY2bThbMfvfVk5n670
 6sHWEnxCjejHzPiIZDXqz6ZfcnTtbWf7C/cxZjdmgce5tIDI++CSyAJma6RBdACeoZ+T
 ZMna3tqubwzAALwG4kvyig1FrjCPk5LKQOlBEdu9osbzsk6D9PfWMvNUCinvvzjXjuVa
 umQMLqe3xu6TpBmE+pdvCmxAE29LEhRJ3oQCwfko6ofsnz0OG5H0uBmtBCVKM5XX3Lq8
 ocIQ==
X-Gm-Message-State: APuU4Z/m/yao7BE8rmew4T3qMU6Y4sal5zOWHPTYnwvqtOE6Jq89W+c/
 m8BCEVRqZPkhpcPPNPrjv955navkW5sq9Yl2er1cgRHr2eXBijIY7fiw
X-Gm-Gg: AZFdTZfTffDAZx5LjnYk0U6hUUkzjQ2z3irdYT5/NUPrtTlo9FlTIoFFM4y4Vvy4F4W
 Wi2Vgoy2Ep+v+DVeVd/fgISJUVoTabQHwZQY5IGDowMpXe1bjYbbsUmLpNBTaf3OMKcfJQtPuCu
 ipKnLdxhWBhkeRXn+OB/2ual858xl75T7t9lDgKxBdjjmxRdWUz3wnySHZtUQc7fwj1054dr6Q2
 nj0Y0IwOMB/kzAlc+kxmLIwcLGz77bIj5iWZqpcGw8CvtK+cEXWOQD5jaWqufrwfPgQ/OTmBuJr
 /IEugCufaQfhXG2bYTejZQqJdBuwLHzNGyhUAgqH4iy0/g5VfMeUAI1Su4n9BYzP0xP7pWSSsDO
 P0gmMeorIX4KbuLNgT8Np+CW6bz1hTHxROynUj0a/RZQhXoQHCWTOVjUuPOf7h9CZSJYpNMK7Ds
 4INAD2pFHfqyDt2S7/PARC6JiiECMbphCxKHzoOVuSi7E4Oi+EsGS2ohrcOK1Jkzhug6wf+30W4
 M+w0G9nuONhLhMOppBBelmOZV0FE9Cw6X4aSKem6aBBWQZqau+bKu+fYV+VkEJ87jMGUJDCqCD1
 aAtF0wyeSVTVxHg4GK3WULFkvxn9Jta0cK+RDw==
X-Received: by 2002:a05:600c:1d05:b0:4bb:53e4:a7cc with SMTP id
 5b1f17b1804b1-4bbeb8d1ffbmr81777595e9.30.1796465730863; 
 Sat, 05 Dec 2026 02:15:30 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:29 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:42 +0000
Subject: [PATCH 07/11] mtd: Add optional SLC writes for partitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-7-6d7d588365af@gmail.com>
References: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
In-Reply-To: <20261205-chip-nand-v1-0-6d7d588365af@gmail.com>
To: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, 
 Daniel Golle <daniel@makrotopia.org>, Michal Simek <michal.simek@amd.com>, 
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Padmarao Begari <padmarao.begari@amd.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <contact@paulk.fr>, Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=8279;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=GtYDzp05ksR/KQbFDnFTLUrM870L+58gEwMOPcr0o7I=;
 b=mtPKaLJvS0bfZnfeHOGuTevl2fwcb3ZOH+btuo5ggbk9nbcRODPXCNLn6UzweIkdNYkZ1BgrI
 8GK79vafu4sBLD0wmPWpnMUVveIesNuXoSDXBnHOul4N9cPx7i05AjC
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Sat, 05 Dec 2026 15:58:29 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SLC emulation added in the previous patch only reads: U-Boot can
boot from a UBI that Linux keeps in SLC mode, but can't flash one.
NextThing Co.'s tools flashed the CHIP's root filesystem from U-Boot,
in SLC mode, and doing that with mainline needs writes as well.

Add MTD_SLC_ON_MLC_WRITE. With it, an SLC partition also gets write,
erase, block_isreserved and block_markbad hooks, and stays writeable.
Writes take the same path as reads, now shared as part_slc_io(): SLC
page n of an eraseblock goes to the parent's page for group 0, pair n,
so the other page of each pair is never programmed. An erase covers
the parent eraseblocks behind the SLC ones, and a failed address is
mapped back into the partition. Without the option nothing changes:
the partition stays read-only and erase returns -EROFS.

The option is meant for a U-Boot that flashes, for example one loaded
over FEL that runs fastboot. A U-Boot that boots from such a partition
should leave it off: 'ubi part' attaches read-write when it can, and
UBI may then write to the partition at every boot.

Based on the write side of the emulated SLC mode in Linux, commit
9e3307a16953 ("mtd: Add support for emulated SLC mode on MLC NANDs")
by Boris Brezillon.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on a CHIP with the Hynix NAND, through fastboot (next patches):
erasing the 4088 MiB SLC partition and writing a 1.4 GB UBI image into
it, twice. Reading five of its eraseblocks back from the U-Boot in
NAND, with ECC, page by page: the lower pages hold the image and all
128 upper pages are still erased. Linux and U-Boot attach and boot
from it.
---
 drivers/mtd/Kconfig   |  13 ++++++
 drivers/mtd/mtdpart.c | 107 ++++++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 109 insertions(+), 11 deletions(-)

diff --git a/drivers/mtd/Kconfig b/drivers/mtd/Kconfig
index 58b5b3399f8..50c13a2ec38 100644
--- a/drivers/mtd/Kconfig
+++ b/drivers/mtd/Kconfig
@@ -49,6 +49,19 @@ config MTD_VIRT_CONCAT
 
 	  If unsure, say N.
 
+config MTD_SLC_ON_MLC_WRITE
+	bool "Allow writes to MLC NAND partitions in SLC mode"
+	depends on MTD_PARTITIONS
+	help
+	  A partition marked "slc" in mtdparts or "slc-mode" in the device
+	  tree uses only the first page of each pair of an MLC NAND, as in
+	  Linux. U-Boot always reads such partitions. With this option it
+	  also erases and writes them, for example to flash a UBI image with
+	  'fastboot flash'.
+
+	  Leave it off in a U-Boot that boots from such a partition: UBI
+	  would attach it read-write and could write to it on every boot.
+
 config MTD_BLOCK
 	bool "Enable block device access to MTD devices"
 	select BLK
diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index 7152573ba0e..6072873da02 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -525,7 +525,8 @@ static int part_block_markbad(struct mtd_info *mtd, loff_t ofs)
  * page n of an eraseblock is the parent page returned by
  * mtd_pairing_info_to_wunit() for { .group = 0, .pair = n }.
  *
- * Only reads are supported: SLC partitions are read-only in U-Boot.
+ * Reads are always supported. Writes and erases need
+ * CONFIG_MTD_SLC_ON_MLC_WRITE; without it SLC partitions are read-only.
  */
 static loff_t part_slc_to_parent(struct mtd_info *mtd, loff_t ofs)
 {
@@ -533,8 +534,8 @@ static loff_t part_slc_to_parent(struct mtd_info *mtd, loff_t ofs)
 	       (loff_t)mtd_div_by_eb(ofs, mtd) * mtd->parent->erasesize;
 }
 
-static int part_slc_read_oob(struct mtd_info *mtd, loff_t from,
-			     struct mtd_oob_ops *ops)
+static int part_slc_io(struct mtd_info *mtd, loff_t from, bool read,
+		       struct mtd_oob_ops *ops)
 {
 	struct mtd_info *parent = mtd->parent;
 	int npairs = mtd_wunit_per_eb(parent) / mtd_pairing_groups(parent);
@@ -583,7 +584,10 @@ static int part_slc_read_oob(struct mtd_info *mtd, loff_t from,
 		if (adjops.ooblen > oobavail - adjops.ooboffs)
 			adjops.ooblen = oobavail - adjops.ooboffs;
 
-		ret = parent->_read_oob(parent, pos + pageofs, &adjops);
+		if (read)
+			ret = parent->_read_oob(parent, pos + pageofs, &adjops);
+		else
+			ret = parent->_write_oob(parent, pos + pageofs, &adjops);
 		if (ret < 0)
 			break;
 
@@ -599,6 +603,9 @@ static int part_slc_read_oob(struct mtd_info *mtd, loff_t from,
 		info.pair++;
 	}
 
+	if (!read)
+		return ret < 0 ? ret : 0;
+
 	if (unlikely(mtd_is_eccerr(ret)))
 		mtd->ecc_stats.failed += parent->ecc_stats.failed - stats.failed;
 	else
@@ -608,6 +615,12 @@ static int part_slc_read_oob(struct mtd_info *mtd, loff_t from,
 	return ret < 0 ? ret : max_bitflips;
 }
 
+static int part_slc_read_oob(struct mtd_info *mtd, loff_t from,
+			     struct mtd_oob_ops *ops)
+{
+	return part_slc_io(mtd, from, true, ops);
+}
+
 static int part_slc_read(struct mtd_info *mtd, loff_t from, size_t len,
 			 size_t *retlen, u_char *buf)
 {
@@ -630,9 +643,70 @@ static int part_slc_block_isbad(struct mtd_info *mtd, loff_t ofs)
 					 part_slc_to_parent(mtd, ofs));
 }
 
+static int part_slc_write_oob(struct mtd_info *mtd, loff_t to,
+			      struct mtd_oob_ops *ops)
+{
+	return part_slc_io(mtd, to, false, ops);
+}
+
+static int part_slc_write(struct mtd_info *mtd, loff_t to, size_t len,
+			  size_t *retlen, const u_char *buf)
+{
+	struct mtd_oob_ops ops = {
+		.mode = MTD_OPS_PLACE_OOB,
+		.len = len,
+		.datbuf = (u_char *)buf,
+	};
+	int ret;
+
+	ret = part_slc_write_oob(mtd, to, &ops);
+	*retlen = ops.retlen;
+
+	return ret;
+}
+
+/* An SLC eraseblock is a whole eraseblock of the parent */
 static int part_slc_erase(struct mtd_info *mtd, struct erase_info *instr)
 {
-	return -EROFS;
+	struct mtd_info *parent = mtd->parent;
+	struct erase_info adj = *instr;
+	u64 first, last;
+	int ret;
+
+	if (!CONFIG_IS_ENABLED(MTD_SLC_ON_MLC_WRITE))
+		return -EROFS;
+
+	first = mtd_div_by_eb(instr->addr, mtd);
+	last = mtd_div_by_eb(instr->addr + instr->len + mtd->erasesize - 1,
+			     mtd);
+	adj.addr = part_slc_to_parent(mtd, instr->addr);
+	adj.len = (last - first) * parent->erasesize;
+
+	ret = parent->_erase(parent, &adj);
+	instr->state = adj.state;
+	if (adj.fail_addr != MTD_FAIL_ADDR_UNKNOWN)
+		instr->fail_addr = (u64)mtd_div_by_eb(adj.fail_addr - mtd->offset,
+						      parent) * mtd->erasesize;
+
+	return ret;
+}
+
+static int part_slc_block_isreserved(struct mtd_info *mtd, loff_t ofs)
+{
+	return mtd->parent->_block_isreserved(mtd->parent,
+					      part_slc_to_parent(mtd, ofs));
+}
+
+static int part_slc_block_markbad(struct mtd_info *mtd, loff_t ofs)
+{
+	int ret;
+
+	ret = mtd->parent->_block_markbad(mtd->parent,
+					  part_slc_to_parent(mtd, ofs));
+	if (!ret)
+		mtd->ecc_stats.badblocks++;
+
+	return ret;
 }
 
 /* Size of a partition in the address space of its parent */
@@ -915,18 +989,29 @@ static struct mtd_info *allocate_partition(struct mtd_info *master,
 		slave->size = (u64)mtd_div_by_eb(slave->size, master) *
 			      slave->erasesize;
 
-		/* Only reads are emulated */
-		slave->flags &= ~MTD_WRITEABLE;
 		slave->_read = part_slc_read;
 		slave->_read_oob = part_slc_read_oob;
-		slave->_write = NULL;
-		slave->_write_oob = NULL;
 		slave->_panic_write = NULL;
 		slave->_erase = part_slc_erase;
-		slave->_block_isreserved = NULL;
 		slave->_block_isbad = master->_block_isbad ?
 				      part_slc_block_isbad : NULL;
-		slave->_block_markbad = NULL;
+		if (CONFIG_IS_ENABLED(MTD_SLC_ON_MLC_WRITE)) {
+			slave->_write = master->_write_oob ?
+					part_slc_write : NULL;
+			slave->_write_oob = master->_write_oob ?
+					    part_slc_write_oob : NULL;
+			slave->_block_isreserved = master->_block_isreserved ?
+						   part_slc_block_isreserved : NULL;
+			slave->_block_markbad = master->_block_markbad ?
+						part_slc_block_markbad : NULL;
+		} else {
+			/* Only reads are emulated */
+			slave->flags &= ~MTD_WRITEABLE;
+			slave->_write = NULL;
+			slave->_write_oob = NULL;
+			slave->_block_isreserved = NULL;
+			slave->_block_markbad = NULL;
+		}
 		slave->_lock = NULL;
 		slave->_unlock = NULL;
 		slave->_is_locked = NULL;

-- 
2.56.1

