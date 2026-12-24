Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B68606A322
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jjCSfCbs;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=A1Js57m5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D980860B3F;
	Thu, 24 Dec 2026 15:02:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rxuwW-G0BUps; Thu, 24 Dec 2026 15:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4E4CD60ADC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124538;
	b=bpDzDuSMrg71PLkXB7nzEPffgSBpz34/pf9hEL38/SsCTrBjKc5co8QA49ZlLbsZb/FG
	 +O6oTLYlh+K4rC0zAurWEx/7VN7ubrWpaMblGPVocYFOInlWUfgwejYC2Ge2RQREuAHgR
	 uAiKQwRFgLE/RkVDl0w7v8M7x7koLJL5XNn3nmY7Iciw+NBg+ebFWStz304Zt3/F0Oe8k
	 dweyKmzf3JVJP1ArMAOCuWSU9cmZEwTujVSCewkxNDReEyllSHNaHQ5jPu2rjvlWWUXWW
	 oJFUowt4xc4rDSMP4SKVlY0wRisZZyzQpamjb0qyyfhi7O3JSthpyq2z310OgvG7SLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ubnd3iKl47qPJZpHCotQg77WEeVGazElJF5cDmXJ3P8=;
	b=tSOGTF/IAo52OHzenCbZaawAvZuY67mkSIB25LPLOpyifodbeLg0S4ktk7SP6GnauG5r
	 5WJm1LFg8xAEHvyOBlaaY3ICsb6paWcjBTIv2p8jyvZBsyEHQrb+cngCX2gCndOSZhpWo
	 0JXFA6OVOspuQuTpjatYNv6ws8dol+tPA0e6MHDZmo16BaJTaaSWCfN3vwSfxp72pepOJ
	 trL//hCCXXyawIaW1FbXiIPm66aHQZ3Hu09o3YeHB5ykRdLnhtxp9YjvjfsSDQKVY35LN
	 sjuwaE66U2KpzBN7xLlDqiiEE03HP/tleGO10gqtpKMXRdjmSBTqw48/kj7u+qdoSig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124538;
	bh=ubnd3iKl47qPJZpHCotQg77WEeVGazElJF5cDmXJ3P8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jjCSfCbsh0Uqgj7eLCAsQn4QY1v0TyWooyRBkgWPG2v9XXpbtzthYfqUBDQ7+Obb1
	 saEv07QUNbRlhf0EL5edlycvRw6CZdVizEH42NhkaaECp9VWx7cbPttvQReHqsEdBH
	 y1Crr2Ox52DOh5mz/u51v1/LTip3z24EEcw9nGDRJJtJpHTLoqDKPVBw8mIgr2bTjX
	 uc4B3L6o1jbxAFN9w+k3qgXspUDcDdKjEG85br5IYr0Q2ZzxWJcQe1FZR2gqQxKy3X
	 LwFznixXeYg4BLmFVaMx9v26DPFW5lSgB67ZIyYWTrObZcBgB3AJpq26i3/1DVsp6R
	 +yM0DRN3hYNEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E4CD60ADC;
	Thu, 24 Dec 2026 15:02:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 01E3E6C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DC75A400FF
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OZSZse_G0nLw for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:49:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C1AAC4008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
X-Greylist: delayed 428 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 24 Dec 2026 06:49:20 UTC
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=A1Js57m5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C1AAC4008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798094530;
 bh=4E4kpKR0dbuIf72KC058o9jEdevvE18uh7D2SHO8nIk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=A1Js57m5Reh8iOSifd9ikR9+4SA9j2u/krNfTa8g7JxjUxXlx0EB8y87qWv6AyzQf
 xGc/Pv8yK1u09IYHRqbFubLPPeXpngEoMzDCmLrtt+U1+DOGezAj7Iu5SY06tuhw7s
 WX3cLLMb0POpQ9sxLHeNOXQbGOU4c/BHBdZO5dGLftUBabEwoyoeCuEQ5wy/p+q2+/
 p1hbpmD/hKXU1Lt680rIa6FIMqjVcP3+sJPA2Cb29bkR7HS4sZjIJjI2SSzTEtLo00
 vd8dmTY14bTbcaEXjREv1LvOg55CklMgzLjQnByPGZjZXOgOqt/n3jixfPaCCEVkqm
 wzF8rwD9krSHA==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id F2F4A3D0;
 Thu, 24 Dec 2026 15:42:09 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id BAB27C02331;
 Thu, 24 Dec 2026 15:42:09 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH 2/2] fs: btrfs: enforce the symlink recursion limit in
 btrfs_lookup_path()
Date: Thu, 24 Dec 2026 15:42:09 +0900
Message-ID: <20261224064209.321099-3-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224064209.321099-1-mizo@atmark-techno.com>
References: <20261224064209.321099-1-mizo@atmark-techno.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:02:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A symlink loop can exhaust the stack because btrfs_lookup_path() passes
the same symlink limit to each recursive call. The limit therefore never
reaches zero.

Decrement the limit on each recursive call so that the existing check
prevents recursion beyond the depth specified by the caller.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
 fs/btrfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index ff766e5c9a5..e08c51a534d 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -321,7 +321,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 
 			ret = btrfs_lookup_path(root, ino, target, &next_root,
 						&next_ino, &next_type,
-						symlink_limit);
+						symlink_limit - 1);
 			free(target);
 			if (ret < 0)
 				return ret;
-- 
2.47.3

