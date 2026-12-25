Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C059606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=prhui5dY;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=uw682prL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5977240AB8;
	Fri, 25 Dec 2026 02:29:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P0ymGMct_kgP; Fri, 25 Dec 2026 02:29:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ABC8540A91
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165790;
	b=FydiQK9pBBDHrLAXEcscZmI9KNcwp1PppUAATbrBPHCKTuH/iITwnIBqqujYpF4cOer+
	 X98mT1jjFFG4agG4NGnXuUOj12UL0XqefRW0yGswK+T3W/G/qVyLY312mpT6PuS0x+6/k
	 pkCQtYlL0I9EgU/Ct8aFJN20XhS0Nmxxe3V+K5JsyBdBBvQ/YHoL4gUk1zKmvHQVpVKZe
	 fLGyq34zYx5DD2OcyQny1qfeQJdxxsHTyPM9RCjtkFFedJmeNojuSthx7DxPVDHIdyP3Q
	 VbgIdo1tMr3W4WYXZdNdTqtLuJXQGQj7yKcIoXbf6ImUREvr7C7ECKnXWq7zpmBaMUg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165790;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nBxRooO3x3upaFzIlNqEz6PVBJAugWfuQdEcSFvlH/4=;
	b=r6Vi8ZYSXFkbMnQvcNgEb4jEBhAs7AyUDpEJdI+ObYULq2uYQ1DB2rrJNBFLecbl3MAr
	 J+Fnk51tJ27Tu1CFwJWAlBGJwC1NdJq6Apt07lVilSYYW/NKuJ4ndpkc8lblH6UPL6zs2
	 q1SDuIuSh/7k1ohDBtYf5+62wSrp2q1pZeMrMBXToMjr6jymOSy8xq/MdzYh7bEqKPSPP
	 Kdol4Lr5mqNmLxFk67gIzdTteelUdmqkRNBsecV1DF1h/CE8+C0ABP/nR1byp20O0SUrD
	 ME4MUXM7UHRiMFT9lrqpMH5owxcZJSMcWhOjDQ8vDOIMTRgYXh+0glau7Of86iW7ffQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165790;
	bh=nBxRooO3x3upaFzIlNqEz6PVBJAugWfuQdEcSFvlH/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=prhui5dYx2NSuE2SDGFsgz+7AqMZSwVRRLCRj8Ipz9CGIY2KHWzJYKL9vQsbTXD8M
	 DM0ePXZA0UYhluMvKbz58wi5K2XHeRLkle61hK2QEI8rt+/V8tYamIV5mpYOToaKcw
	 AzM6eDMsUis6SRxc1Bnb3MVdfKles30Al7Q2GJD6OQ5meKiZ89BfvN6omRQ4ZwaoOl
	 P2pjdzVs+7pPpav0ruC/jzr/gEDeJi7sQHwhpMPhBbFRm1qBdzMdZOH4crMaD1RgCM
	 p5HyeL8hUNva4KipWrJvH4+YvpDF7qefPZchpkmRUqLLTLY0WhVDcdhITJQiethMIb
	 ATSovjUbw4Pww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ABC8540A91;
	Fri, 25 Dec 2026 02:29:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ED2292FE
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D33FA400AE
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7YQpXp25Rds for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C03FF400A8
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=uw682prL
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C03FF400A8
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798162898;
 bh=bwx8iVersjtMXc43JVpnr87Bl9pXQNuYrs9Z1gWcVbk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=uw682prLvtsuj51h9w+msDy0K0MEIRpKk6cWf7jXY8FjZen3peWvS+qeiA+ZX0jrd
 s0qKGrtvwmeUuZ9/QTDYnQdkxd7C9akiFfJ+mzohD0+rRzOIMhybF8KaOuQZr624D1
 Zur7GwU6x3E48Cu74c65KvvKfQxCz0oGoUqv1FOZhu6SR2qveaVKw4DlOjFpkSiyIn
 /csZVbPdpn5/GWiDyEz9EL8pmGaj96Mv2hp1d9MyTL4eVvpsFwSKP1CY3OY6o7cA7k
 JOhk3lQWItYk+jqeXsebE7V0fF5CQozavqXyeNgnD0Q+Qb2ETmJXXV/BUi+FrINe38
 fWzPRKBPcp8hA==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id 723441F1;
 Fri, 25 Dec 2026 10:41:38 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id F144CC0232B;
 Fri, 25 Dec 2026 10:41:37 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH v3 0/3] fs: btrfs: fix symlink target leak and limit symlink
 traversal
Date: Fri, 25 Dec 2026 10:41:34 +0900
Message-ID: <20261225014137.437401-1-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225010157.404767-1-mizo@atmark-techno.com>
References: <20261225010157.404767-1-mizo@atmark-techno.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 02:29:34 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes a memory leak in btrfs_lookup_path() and limits the
total number of symlinks followed during a single path lookup, matching
Linux.

Changes in v3:
- Patches 1 and 2 are unchanged.
- Patch 3 removes the wrapper. As Qu suggested, the four callers now
  pass a local counter by reference to btrfs_lookup_path().
- Use BTRFS_MAX_SYMLINKS for the common limit of 40.

Changes in v2:
- Add Reviewed-by tags from Qu Wenruo to patches 1 and 2. No code changes.
- Add patch 3 to count symlinks across all path components.

Daisuke Mizobuchi (3):
  fs: btrfs: fix memory leak in btrfs_lookup_path()
  fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
  fs: btrfs: limit the total number of symlinks per path lookup

 fs/btrfs/btrfs.c | 14 ++++++++++----
 fs/btrfs/ctree.h |  2 +-
 fs/btrfs/inode.c |  8 +++++---
 3 files changed, 16 insertions(+), 8 deletions(-)

-- 
2.47.3

