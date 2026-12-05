Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DCC606A322
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 15:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qv0rNlPU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DICZy95n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CED681F2D;
	Sat,  5 Dec 2026 15:58:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fO96OaGNLsqs; Sat,  5 Dec 2026 15:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1756B81F20
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796486323;
	b=S8pUEh1GnQ+KHQOvx+Dy9SzKf4Rtc3vS6DgT4Lej2ych/cUFYftr7mSfkoXmj/OjPld0
	 BlZahONSuo1T5VpZVdJEHBZc22HlTMrACae6N5XC4mmta0nxuec/ZiFXx9lTGmB3Y4C19
	 niyHTwan7I3zHfFHdJN0lmrn5IUQuibtfAqTlZMwRPcaaroWcbmbFzQfn4UlDBDfatv7E
	 MKDTLMYZ8Zt6i8M8oEDnORg60d2ENSkK6HFa6m1p7aMe+aAu5b+7hq63CMRhDgyVLC6+D
	 Xso7Q7+PYFfK1wrP2SjVKol1l3rSGV9GvcbDXGlRDPIHlCUOmwK50eNXmfOOHAnzO/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796486323;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5sHKyIJ8JkUrfNpiT+5rI7pzIBDc39wDieN0k2PbrfU=;
	b=khvYN1e6w0pkvoXRSeC85LK7SijCCDzwUo9Lv05J/QFcsFn4H0YwIa6wkTp23YL2928j
	 vf/jb+BjpsVWviTVB21tHC8RXwgoxwujtKrsK7o0z604U7fEFycQ75tQ205rh3Ni5mi3u
	 nx0vne/zCjA19AEAv2eC/Ylt+BbEEIFGi/g3HwSVQMjQ0luebXqxGVvpUSsPkBLQHQ3ut
	 qZZLb1ilr+iBeYOJbQAnSn/HTTKCBBwXW2Ax4YI22GER4Lp2iIJZVE5l9dQwIrGxUoRh2
	 lVXXGrnivOTG2vFplTzMcpjoZnlp5e/olMIDwbxkkYpMHmhARAgXbn3QUj20hzn9ebw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796486323;
	bh=5sHKyIJ8JkUrfNpiT+5rI7pzIBDc39wDieN0k2PbrfU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qv0rNlPUkQamVwUkiN/OV4RWwP6npmR2sxugWfnrzxUFfVZ+kjqVf475DC0UUUjq1
	 a3YcRPGprk324W0cl0eOZkFSPcUS7Dwo6jIDOzaud/ds2dGsREftjf0SrQHzxC1c8+
	 hEVkFMB5Jg793JmPuh28lKUdrr0vuDab0sfum63UCSOCcKzrhmtGcFlEznJf07K3XA
	 3rHGqsmu9p9egGerDS/tlfYwtDlSI+31vOYEVdqdjdTTNk5YkUsNfP1ig15LBFhjcZ
	 wYrdGbmM3g95boRgpO/3KmTiqyCvI1x2eNDbW8l3mh5vubbdMDYWvPbx5MDIPo3ypS
	 oKzDNwutsTseg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1756B81F20;
	Sat,  5 Dec 2026 15:58:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 110F52C7
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0286840098
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fxzOL2fZOBYB for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 10:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A9AC040081
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DICZy95n
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A9AC040081
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 10:15:29 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so869723f8f.0
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 02:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796465728; x=1797070528;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5sHKyIJ8JkUrfNpiT+5rI7pzIBDc39wDieN0k2PbrfU=;
 b=DICZy95nWDs/STT+0ubvQMmlspJjOL5ZpX4jdF6vm2lyzc0R+h6FmNr5RVXLbCtniC
 t8UHN9G70pyMVQDaMJ9yHuA1+rWF5io9xwo38uRepFSjo+/wkIbi//gBKZoGJYhdzOK8
 JYVjhwtE8i9c91zblN/cN4Lvo5f7F41t3coS/RSsiuUaACoHGZnfu80Hr/ilpWOozH1E
 TXVCTqEyufkedTLhDplRyuwVn0fxZIsIOp4kPxRZNrQ6soEd6TS5sMEA0NTI6E6k8M+t
 okyrJhdaAjqs9YbvsdQ/x0wl5ausAqhdQsiu6WK6KzBl5tvsx+Q9/pwp+1mrKXaZieCc
 zjag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796465728; x=1797070528;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5sHKyIJ8JkUrfNpiT+5rI7pzIBDc39wDieN0k2PbrfU=;
 b=BWNwVJ+5SOfXXn9ReKPHiB8HLxuzcVctLwLoX7qlzbCvxnhmhgO6j4KmNuDZOws5s0
 vBWAZUeqZwXKkEJAsrRRSElc8MJ9a6pXMA5u8FVsK1Ec2WSa2BcobG7m1hjZ11OLdRq2
 y3n48a82lmKFb7sbqyxNGR8BsQmkrwIgCcW2e3tYCI7kjFXsOIExu18kgFTRZvQWzQRf
 koMzZZ8/hBn2jJ7ON0aIZQ1zmFT6iErfJI/zhsX0lP3NJf2QAVNQwea4OEH+LG4AIn/5
 LbZxzd/zeugMle6RNiUcpbaAaWUjSRYIpHDwu2wlKdieTlw1yxn2MXojUnTcYwx7DeZM
 hC7Q==
X-Gm-Message-State: AB4q+uH+okVam3CxF277nfqSL8+SpB6qxSuPFz6+YCHAjyLkdtf/zz5B
 UIVdkv9eJW0uV53Y1NHvOLxr9q3C7+c071tg629eu/XrX8nYU2qQ1rnM
X-Gm-Gg: AZFdTZf0GLxZVPNNsbMM1gDtHOXXxv+eK7jB1gsJHSofBXb9Kc1aQdNTi5GzowNgnvT
 cL4iHpLWrFaOYnShL/tFFrIfQGTMT7kIwDPkIWCY8+1WuwItYQ7Z+liML6hgV+2vBKQyEGwSTLD
 05OieJoic9a3Nqm+zE0pap8TuDT7dRc/pKWANLNIGQbQmQvST19TqtnFCPL+aGNywYpLxt43Amg
 OKpt/E2IIzHM44MqHprCC7aH5TXnUzQQynQ700ih//iXK3RhsdZNDih6u/RtgDDXCQwP9uj9Krj
 j89+Jd/LAF2pGdjut8Wmad43Y7oqqa6MrX2tfiZpAOUw/vNDrkEjsGyOxWmDd8JBDSLCLp42eP0
 q1oslGfarC/7yyYN4fnCjofn4BXo5Y03bqVUgigNU1A+ucqY6jvq8NoQVk9ptxWp8nGk1iGayFD
 X8WQoek82bBvzkG9KRGn32ofIIAvEVn87cnbZNKEfOw6FY+yGedseOHaf9YQiwKeA7UvLLcU7nQ
 D6LO+HsO9r7LbeutfbF2BYbgIJKs87FRuolkmmkgb0zC3YxgafphLjzSPtQQyPDJVIWyedeCqwz
 5vsxEkW6YfXu71HPBmeunWI9s+ex1CWWxaHKwg==
X-Received: by 2002:a05:6000:178a:b0:495:5c83:51b9 with SMTP id
 ffacd0b85a97d-4d1eae45647mr9181199f8f.50.1796465727810; 
 Sat, 05 Dec 2026 02:15:27 -0800 (PST)
Received: from [127.0.0.1] ([2001:470:18d9::108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm10865023f8f.53.2026.12.05.02.15.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 02:15:27 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Sat, 05 Dec 2026 10:14:41 +0000
Subject: [PATCH 06/11] mtd: Add read-only SLC emulation for partitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-chip-nand-v1-6-6d7d588365af@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796465690; l=10940;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=fV3o694tAT0zsdB14XhX9o/t1e6xuzCk2JpLTB6as+0=;
 b=elQgnTsIEhOVbJkQkv0eaGm0RqbmkZJWrVrcVEBA/NyV3/cWzDsm6qpzvCcN4Q3k21BzUNRkZ
 erYwDTS30LlBtGRmDXDhleykPLRY70Awh8aaYBx8Y9OjghORKQAuZpC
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UBI and UBIFS are only safe on an MLC NAND when the partition runs in
SLC mode: only the first page of each pair is used, so programming a
page can never disturb data written earlier in its pair. Linux
supports this per partition, with the MTD_SLC_ON_MLC_EMULATION flag
set by the "slc-mode" device tree property or by an "slc" suffix in
the mtdparts= command line, and mainline UBI refuses MLC partitions
without it. For U-Boot to boot from such a UBI (ubi part, ubifsload)
it has to read the partition the same way.

Add the flag and, for partitions that have it, the read side of the
emulation: every eraseblock of the parent appears as an eraseblock of
erasesize / ngroups in the partition, and SLC page n of an eraseblock
is read from the parent's page given by mtd_pairing_info_to_wunit()
for group 0, pair n. ECC statistics, bad block checks and the
partition size follow the same mapping. The flag comes from the
"slc-mode" property of fixed partitions, or from an "slc" suffix in
mtdparts, as in Linux; cmd/mtdparts.c accepts the suffix and keeps the
raw offsets and sizes.

Only reads are emulated. An SLC partition is read-only in U-Boot:
erase returns -EROFS and the write hooks are not set, so U-Boot can
never program a page of it. If the parent has no pairing scheme, or
the partition isn't aligned to eraseblocks, the partition is
registered without emulation and read-only, with an error message.

Based on Linux commit 9e3307a16953 ("mtd: Add support for emulated
SLC mode on MLC NANDs") and commit 1998053c8e80 ("mtd: partitions:
ofpart: Parse the slc-mode property"), both by Boris Brezillon.

Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

tested on a CHIP with the Hynix NAND: all 128 SLC pages of a block
read from the right MLC pages, reads cross partition boundaries
correctly, and bad blocks map through. End to end, Linux 7.3.6
formatted and filled the UBI partition in SLC mode (2 MiB
eraseblocks, 2064384-byte LEBs), and U-Boot attaches that UBI
read-only, loads the kernel and device tree from its UBIFS and boots
the board from NAND.

The next patch adds erase and writes, behind an option.
---
 cmd/mtdparts.c                 |   7 ++
 drivers/mtd/mtdpart.c          | 176 ++++++++++++++++++++++++++++++++++++++++-
 include/linux/mtd/partitions.h |   1 +
 include/mtd/mtd-abi.h          |   1 +
 4 files changed, 183 insertions(+), 2 deletions(-)

diff --git a/cmd/mtdparts.c b/cmd/mtdparts.c
index 571b79f091d..d9d9d550f64 100644
--- a/cmd/mtdparts.c
+++ b/cmd/mtdparts.c
@@ -657,6 +657,13 @@ static int part_parse(const char *const partdef, const char **ret, struct part_i
 		p += 2;
 	}
 
+	/*
+	 * SLC emulation is handled by the MTD partitions (drivers/mtd/mtdpart.c);
+	 * the partitions defined here keep the raw (MLC) offsets and sizes.
+	 */
+	if (strncmp(p, "slc", 3) == 0)
+		p += 3;
+
 	/* check for next partition definition */
 	if (*p == ',') {
 		if (size == SIZE_REMAINING) {
diff --git a/drivers/mtd/mtdpart.c b/drivers/mtd/mtdpart.c
index b148ab0f7fa..7152573ba0e 100644
--- a/drivers/mtd/mtdpart.c
+++ b/drivers/mtd/mtdpart.c
@@ -150,6 +150,12 @@ static int mtd_parse_partition(const char **_mtdparts,
 		mtdparts += 2;
 	}
 
+	/* Check if the partition uses SLC emulation on MLC NAND */
+	if (strncmp(mtdparts, "slc", 3) == 0) {
+		partition->add_flags |= MTD_SLC_ON_MLC_EMULATION;
+		mtdparts += 3;
+	}
+
 	/* Check for a potential next partition definition */
 	if (*mtdparts == ',') {
 		if (partition->size == MTD_SIZE_REMAINING) {
@@ -512,6 +518,136 @@ static int part_block_markbad(struct mtd_info *mtd, loff_t ofs)
 	return res;
 }
 
+/*
+ * SLC emulation on MLC NAND (MTD_SLC_ON_MLC_EMULATION), as in Linux: only the
+ * first page of each pair (group 0) is used, so every eraseblock of the parent
+ * shows up as an eraseblock of erasesize / ngroups in the partition, and SLC
+ * page n of an eraseblock is the parent page returned by
+ * mtd_pairing_info_to_wunit() for { .group = 0, .pair = n }.
+ *
+ * Only reads are supported: SLC partitions are read-only in U-Boot.
+ */
+static loff_t part_slc_to_parent(struct mtd_info *mtd, loff_t ofs)
+{
+	return mtd->offset +
+	       (loff_t)mtd_div_by_eb(ofs, mtd) * mtd->parent->erasesize;
+}
+
+static int part_slc_read_oob(struct mtd_info *mtd, loff_t from,
+			     struct mtd_oob_ops *ops)
+{
+	struct mtd_info *parent = mtd->parent;
+	int npairs = mtd_wunit_per_eb(parent) / mtd_pairing_groups(parent);
+	struct mtd_ecc_stats stats = parent->ecc_stats;
+	struct mtd_oob_ops adjops = *ops;
+	struct mtd_pairing_info info;
+	unsigned int oobavail;
+	int max_bitflips = 0;
+	int wunit, ret = 0;
+	u32 ebofs, pageofs;
+	loff_t base, pos;
+
+	if (from >= mtd->size)
+		return -EINVAL;
+	if (ops->datbuf && from + ops->len > mtd->size)
+		return -EINVAL;
+
+	ebofs = mtd_mod_by_eb(from, mtd);
+	base = part_slc_to_parent(mtd, from);
+	info.group = 0;
+	info.pair = mtd_div_by_ws(ebofs, mtd);
+	pageofs = mtd_mod_by_ws(ebofs, mtd);
+	oobavail = mtd_oobavail(mtd, ops);
+
+	ops->retlen = 0;
+	ops->oobretlen = 0;
+
+	while (ops->retlen < ops->len || ops->oobretlen < ops->ooblen) {
+		if (info.pair >= npairs) {
+			info.pair = 0;
+			base += parent->erasesize;
+		}
+
+		wunit = mtd_pairing_info_to_wunit(parent, &info);
+		if (wunit < 0) {
+			ret = wunit;
+			break;
+		}
+		pos = mtd_wunit_to_offset(parent, base, wunit);
+
+		adjops.len = ops->len - ops->retlen;
+		if (adjops.len > mtd->writesize - pageofs)
+			adjops.len = mtd->writesize - pageofs;
+
+		adjops.ooblen = ops->ooblen - ops->oobretlen;
+		if (adjops.ooblen > oobavail - adjops.ooboffs)
+			adjops.ooblen = oobavail - adjops.ooboffs;
+
+		ret = parent->_read_oob(parent, pos + pageofs, &adjops);
+		if (ret < 0)
+			break;
+
+		max_bitflips = max(max_bitflips, ret);
+		ops->retlen += adjops.retlen;
+		ops->oobretlen += adjops.oobretlen;
+		if (adjops.datbuf)
+			adjops.datbuf += adjops.retlen;
+		if (adjops.oobbuf)
+			adjops.oobbuf += adjops.oobretlen;
+		adjops.ooboffs = 0;
+		pageofs = 0;
+		info.pair++;
+	}
+
+	if (unlikely(mtd_is_eccerr(ret)))
+		mtd->ecc_stats.failed += parent->ecc_stats.failed - stats.failed;
+	else
+		mtd->ecc_stats.corrected +=
+			parent->ecc_stats.corrected - stats.corrected;
+
+	return ret < 0 ? ret : max_bitflips;
+}
+
+static int part_slc_read(struct mtd_info *mtd, loff_t from, size_t len,
+			 size_t *retlen, u_char *buf)
+{
+	struct mtd_oob_ops ops = {
+		.mode = MTD_OPS_PLACE_OOB,
+		.len = len,
+		.datbuf = buf,
+	};
+	int ret;
+
+	ret = part_slc_read_oob(mtd, from, &ops);
+	*retlen = ops.retlen;
+
+	return ret;
+}
+
+static int part_slc_block_isbad(struct mtd_info *mtd, loff_t ofs)
+{
+	return mtd->parent->_block_isbad(mtd->parent,
+					 part_slc_to_parent(mtd, ofs));
+}
+
+static int part_slc_erase(struct mtd_info *mtd, struct erase_info *instr)
+{
+	return -EROFS;
+}
+
+/* Size of a partition in the address space of its parent */
+static u64 part_parent_size(struct mtd_info *part)
+{
+	u64 size = part->size;
+
+	if (part->flags & MTD_SLC_ON_MLC_EMULATION) {
+		do_div(size, part->erasesize);
+		size *= part->parent->erasesize;
+	}
+
+	return size;
+}
+
 static inline void free_partition(struct mtd_info *p)
 {
 	kfree(p->name);
@@ -580,7 +716,7 @@ static struct mtd_info *allocate_partition(struct mtd_info *master,
 
 	/* set up the MTD object for this partition */
 	slave->type = master->type;
-	slave->flags = master->flags & ~part->mask_flags;
+	slave->flags = (master->flags & ~part->mask_flags) | part->add_flags;
 	slave->size = part->size;
 	slave->writesize = master->writesize;
 	slave->writebufsize = master->writebufsize;
@@ -762,6 +898,40 @@ static struct mtd_info *allocate_partition(struct mtd_info *master,
 		}
 	}
 
+	if (slave->flags & MTD_SLC_ON_MLC_EMULATION) {
+		int ngroups = mtd_pairing_groups(master);
+
+		if (master->type != MTD_MLCNANDFLASH || !master->pairing ||
+		    ngroups < 2 || mtd_is_partition(master) ||
+		    mtd_mod_by_eb(slave->offset, master) ||
+		    mtd_mod_by_eb(slave->size, master)) {
+			pr_err("mtd: partition \"%s\": SLC emulation needs eraseblock-aligned partitions of an MLC NAND with a known pairing scheme -- force read-only\n",
+			       part->name);
+			slave->flags &= ~(MTD_SLC_ON_MLC_EMULATION | MTD_WRITEABLE);
+			goto out_register;
+		}
+
+		slave->erasesize = master->erasesize / ngroups;
+		slave->size = (u64)mtd_div_by_eb(slave->size, master) *
+			      slave->erasesize;
+
+		/* Only reads are emulated */
+		slave->flags &= ~MTD_WRITEABLE;
+		slave->_read = part_slc_read;
+		slave->_read_oob = part_slc_read_oob;
+		slave->_write = NULL;
+		slave->_write_oob = NULL;
+		slave->_panic_write = NULL;
+		slave->_erase = part_slc_erase;
+		slave->_block_isreserved = NULL;
+		slave->_block_isbad = master->_block_isbad ?
+				      part_slc_block_isbad : NULL;
+		slave->_block_markbad = NULL;
+		slave->_lock = NULL;
+		slave->_unlock = NULL;
+		slave->_is_locked = NULL;
+	}
+
 out_register:
 	return slave;
 }
@@ -876,7 +1046,7 @@ int add_mtd_partitions(struct mtd_info *master,
 
 		add_mtd_device(slave);
 
-		cur_offset = slave->offset + slave->size;
+		cur_offset = slave->offset + part_parent_size(slave);
 	}
 
 	return 0;
@@ -939,6 +1109,8 @@ int add_mtd_partitions_of(struct mtd_info *master)
 			part.mask_flags |= MTD_WRITEABLE;
 		if (ofnode_read_bool(child, "lock"))
 			part.mask_flags |= MTD_POWERUP_LOCK;
+		if (ofnode_read_bool(child, "slc-mode"))
+			part.add_flags |= MTD_SLC_ON_MLC_EMULATION;
 
 		part.offset = offset;
 		part.size = size;
diff --git a/include/linux/mtd/partitions.h b/include/linux/mtd/partitions.h
index 1959a695855..628018d3d40 100644
--- a/include/linux/mtd/partitions.h
+++ b/include/linux/mtd/partitions.h
@@ -40,6 +40,7 @@ struct mtd_partition {
 	uint64_t size;			/* partition size */
 	uint64_t offset;		/* offset within the master MTD space */
 	uint32_t mask_flags;		/* master MTD flags to mask out for this partition */
+	uint32_t add_flags;		/* flags to add to the partition */
 	struct nand_ecclayout *ecclayout;	/* out of band layout for this partition (NAND only) */
 };
 
diff --git a/include/mtd/mtd-abi.h b/include/mtd/mtd-abi.h
index ea244fbaeb0..96850aff93a 100644
--- a/include/mtd/mtd-abi.h
+++ b/include/mtd/mtd-abi.h
@@ -94,6 +94,7 @@ struct mtd_write_req {
 #define MTD_BIT_WRITEABLE	0x800	/* Single bits can be flipped */
 #define MTD_NO_ERASE		0x1000	/* No erase necessary */
 #define MTD_POWERUP_LOCK	0x2000	/* Always locked after reset */
+#define MTD_SLC_ON_MLC_EMULATION 0x4000	/* Emulate SLC behavior on MLC NANDs */
 
 /* Some common devices / combinations of capabilities */
 #define MTD_CAP_ROM		0

-- 
2.56.1

