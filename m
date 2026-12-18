Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A45606A680
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 15:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YuZlzb4Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B98740C00;
	Fri, 18 Dec 2026 15:43:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hLpYKuO2IUji; Fri, 18 Dec 2026 15:43:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B24740BA6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608603;
	b=TfvcSMGP1C4zhk4J5HWhzcq0dioKYercnAEadpOuqaX80hGbDxdWI3KIUoMY5B9thgcZ
	 EthhBPCOZ+pXiqusawTufEWsJu9p0/BAzc19UUevG3R2k6XRFNQRH+xoIoLpRSDFq59FT
	 wdryq2jT/dXz2HNYExwt35mjycQIM4eWd/5ngsNttJvUlv4N7HU3sqPuPI8TkxZ5z6jvW
	 AeuGnCsIw3CZMbshWO1iKeYLQiIxtDUMkF3h7n4ewD+xB5A51yX0tvoDZq6lRjmjFcA+6
	 iPPFmoKZuv+SHkekr+OSR5Av5jc+1M33J5joyVT/czDnKMeh/SEmop3cksg6u0pi4AQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608603;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=CaotPlDdzu5hRKJNL2gPb+7y6zVclHwbteYK7SFEmrs=;
	b=JEzoR6NW8c3Q7Ry31TBfC9gybdksELAH/4UqkNugHz4HdjOTmgalJjDaWUNlKRU85XNg
	 UoAyp55kEQ5eADlDdw9IpWu90HEjnghArBtQJY4nv/tOfU8ImDeCtNC3FL/68vBrYU352
	 s1xIVeZfgehK1Ly7d0w1b2ZSO2/0mnL62y6eXIo+u4SXz9O3aM+HSbcd8X5rk/pG4OSxm
	 6p2nccP0FRW+NRfFuJON0op15PzbAZn7hXP+ja/SezWvM1QOUlZaTIdxRH/b2Hq1sy02V
	 lIqg4VOjsxaupod8kSkyKWPu0Eh6uXpeLTYLlROnYUeyrZFZMnrb8ag52hyh2Ci3Icg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797608603;
	bh=CaotPlDdzu5hRKJNL2gPb+7y6zVclHwbteYK7SFEmrs=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YuZlzb4YqruGkppKzAjGGKrJz4ge084GlgPbAbpaA8heMsmAWGVx1htpCnbJ4Ftqa
	 i3VyWC/1ilXnHqaakvzCHq0RCzYp68AIRQpVKmw9HX+F7NkTGWrz5pdGseqEb4rz9l
	 VzjcixGfR0QniBdM0dEbPvY8OCZxolori3GmuP59e0CjzZkoQ1x53Az3JvPXpcDS93
	 iuPVlPqD4emJqIqBqFViDZZeAYpLqhhlvvweMRE48K1qv6zkDQ9Ybw9plZyMSDdP11
	 ODXBIgA234ZPuge1GafgEkgyukV6p9Q8iKtY59oYw/rAWizZUa45Vv/NAZ6z0xWQBT
	 z4y7G9KcCQjwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B24740BA6;
	Fri, 18 Dec 2026 15:43:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5AD71475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:43:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 40A988206C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:43:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t1hotEUWvH3y for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:43:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DBBEF81FA7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DBBEF81FA7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:43:19 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xeYOu-000000003cg-0fS0;
 Fri, 18 Dec 2026 15:43:14 +0000
Date: Fri, 18 Dec 2026 15:43:11 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>,
 Daniel Golle <daniel@makrotopia.org>, Carlo Caione <ccaione@baylibre.com>,
 Jonas Karlman <jonas@kwiboo.se>, Michal Simek <michal.simek@amd.com>,
 =?iso-8859-1?Q?Rapha=EBl?= Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Peng Fan <peng.fan@nxp.com>, Padmarao Begari <padmarao.begari@amd.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 0/4] dm: core: ofnode: release flat trees after a boot attempt
Message-ID: <cover.1797604151.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With OFNODE_MULTI_TREE and a flat devicetree, every tree passed to
oftree_from_fdt() takes one of CONFIG_OFNODE_MULTI_TREE_MAX entries in
the ofnode registry (4 by default, one of them for the control FDT) and
keeps it until oftree_reset(), which runs once after relocation.

Each boot attempt registers two trees: image_setup_libfdt() the
devicetree for EVT_FT_FIXUP, and bootmeth_vbe_ft_fixup() the FIT. A
second attempt at other addresses fills the registry. From then on the
FIT is refused and the boot fails with "ERROR: fdt fixup event failed:
-22", or the devicetree is refused and the fixup event is skipped
without a message. "bootflow scan -b" walking over several FIT images is
the easiest way to get there; sandbox shows it in its flat-tree test
runs as "Too many registered device trees".

Patch 1 lets oftree_dispose() release the entry of a flat tree. Entries
are counted, since oftree_from_fdt() hands out the existing entry for a
tree it already knows, and they keep their index, since an ofnode
carries it. Patch 2 tests that. Patch 3 makes the two callers above
dispose of what they register. Patch 4 turns the silently skipped fixup
event into a boot failure.

The buffer oftree_new() allocates for a flat tree is still not freed by
oftree_dispose(); that is a separate change.

Tested on sandbox with the dm, bootstd, bootm, imagemap, cedit, vbe and
FIT tests, and with a bootstd test that boots four FIT images in a row
in one flat-tree test run.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Daniel Golle (4):
  dm: core: ofnode: release a flat tree in oftree_dispose()
  test: dm: ofnode: check that a disposed tree frees its entry
  boot: release the devicetrees registered for the fixup event
  boot: fail if the devicetree cannot be registered for fixups

 boot/image-fdt.c      | 16 +++++++-----
 boot/vbe_request.c    | 51 +++++++++++++++++++++++++------------
 drivers/core/ofnode.c | 58 ++++++++++++++++++++++++++++++++++--------
 include/dm/ofnode.h   |  4 +++
 test/dm/ofnode.c      | 59 +++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 155 insertions(+), 33 deletions(-)


base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
-- 
2.56.1
