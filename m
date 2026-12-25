Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4D9606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=G/T9pqMI;
	dkim=pass (2048-bit key, unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=xB6ixRbk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87C97409CE;
	Fri, 25 Dec 2026 02:29:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7yREgrbxqJPe; Fri, 25 Dec 2026 02:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DCBAE40743
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165778;
	b=dwQ1XJ5hXk/dlEA7QelUEqW4N2hRuP7PLClOMJk5h7Ccqo3Q/XJq/CUmzMrI/C+bRDER
	 UPH8QE90XXrvVZ0CY4xdBY3j5K70KlhTbzhbaNZDdfNPBUF8XkU6JViNkeu65PdBkc6t3
	 Q29gFGcFyXO5EQ5XUxT8RL9ydIL65Yc7engggDc3jcUJzJpntiNDZ5e+oZc5QnFtNpFpU
	 Gic52Yqsdfia47ffEZ1rxSXLAVThuJyOQ5MfgdbIHCg7neKzdPePX3NN+YCNbQ0KzX8R3
	 U1S0LT/B5hpTc0S93GJ9LMBd+CuK+siRw+XaQ1Z/JD4+NlVJy4YzrvY7NeOtJf/FlRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aojxNeEfD0hFnQDfAmFfqfesiP4xJTDRrHtXHuNJj+Q=;
	b=mHFMb96WzfEJDRN39ddpyk+5O9S8QhEn124M7K76b403Pa1nRBMX5PVzvbDWsbhmBdqO
	 2FzmUXqI/c3Vo1arAaMmdjjFAX1p9UugqcsvU0znUOsflkFna3+xbeuWLNhkyiJQMCmQb
	 MlywwKjlBTN2UKqlMangaYVtZlTV44d0srKoZidnemH1qMuQYDv6yzkxpFMod2YL58euv
	 L7y9dbIjn/59T+PjQAdeXE3wp3lNrvJWPTPb8C68UuVw1yCz5sbkfNx9c1Z+wQqDl2YO9
	 Nnpyi5c+5eOXPTJQYOw9ndmeetwbHPE5oMtHKe4IG1XGjqZXoiIoG7YIBQRIlMbtjhw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165778;
	bh=aojxNeEfD0hFnQDfAmFfqfesiP4xJTDRrHtXHuNJj+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G/T9pqMIPu8gDe3NV09gDUPZnTvobWk3h2DApL9vy8yr8QtGo4KRO6xmdOhlJVP7a
	 mUy+A1Ry5aMVyB0PtSn0kE3z5fZF9eHZdDJfbyInMn+d6dY3Wp46+loH/WnOfnAXUC
	 2T5X93YT04O17WNJ5/3enQ1vtsslBtH+SV3F27+5NNsu5WxsNHwf55uDauc0601kCl
	 vDhs37dUIKqCMFamb99TdZmK42p2Ue2ubkGN/7uqLYT5NTfhyTrGRGwk0tlQKpungt
	 Vv4xFL7r2+QHd8/HcvqswlWifWXpoQgrGd/AU0tz+tcqzZ9tI8opMVcWQK3iRyT75G
	 sgZFcOw4fnPFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCBAE40743;
	Fri, 25 Dec 2026 02:29:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F0B3E2A8
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:02:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E215A60718
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:02:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jufPrqz6rTeZ for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1AB3A60678
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=xB6ixRbk
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1AB3A60678
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798160517;
 bh=CfJp86WoaytwC4QskP6mwKYKUh9ii9TLp7kqVwb7Ol0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=xB6ixRbkcpqMw+e2oXjvF8XRfP7JGwu8sA6TcESqXNHbUbVLEtvUlC5dhYmgMJYc2
 0IK2rCziEmOiRYx7Pf9X7pAXkHEl9/mGJfs7+BG6xqVjJFc7hrZAB9ih59gcy2ifTl
 qiC1VkTnAqVSGahxRGuEF/AzYQ0Tn9rWplwl2wbQ0LDPEyu5AQFfcAmdxwkQutjDJM
 O5XTonpITBR04NJTqwillW5tbFrjj18nRvyeQW5do52IrGiEDvcX209fJ6yEzxQRc0
 fS5wobh2sppkWkZryiC+bfKTzn3O9TiJezoP1SghDuGcWubF4EJ3ri8P4MOm/RpNoC
 18JgCSZi8eNLQ==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id E5CEB2AB;
 Fri, 25 Dec 2026 10:01:57 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id AC5B0C02331;
 Fri, 25 Dec 2026 10:01:57 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH v2 2/3] fs: btrfs: enforce the symlink recursion limit in
 btrfs_lookup_path()
Date: Fri, 25 Dec 2026 10:01:56 +0900
Message-ID: <20261225010157.404767-3-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225010157.404767-1-mizo@atmark-techno.com>
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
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
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
Changes in v2:
- Add Reviewed-by from Qu Wenruo. No code changes.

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

