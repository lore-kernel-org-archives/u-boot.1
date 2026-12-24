Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F267606A32A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qTK/XlUv;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=gTl3QG83
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2741060B5A;
	Thu, 24 Dec 2026 15:02:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BdrSEaqEtcTp; Thu, 24 Dec 2026 15:02:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5B2CD60B17
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124542;
	b=KZKvA9uFssqSV6c1BIUxiWZqYihYuJtG6pApmL7CaOn4+q9I7iv0q3AASLFCkV+Cs/Ip
	 jxQMjKU6xBqa8tuITOaZYTqey5myHlOzl/QJyOpxVdMOK7g0/LXJrUdF9fc2F1F5nQIgZ
	 Wte9/jU1jCpu5GCqiDcfK3Dd7UWR6izsKf2b2t2iAY32hTlzGwjLZjgOE8EzdCIi5kcPi
	 DoGjPR7ESDEU8qvlOThOVIv9lrtP+K/eF6gvwBvQ+QpCSAvOJiFA9nAedkr3GqLkTzdi8
	 eRxj1FErID3HeBJ5Umg2vSst2nad2gNtoaQVQ7gAWY3GznPfugC1OCJvtxmz7wM6r9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124542;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=w0RErsjBtaWVClr/c6zuxSepN84pslTBT0bkvP2JVSU=;
	b=VqJhCi9iAYOb7uh4UsQ8ZUhu7DGwPBMw4sUQ3Q3S48HzMDBxwsPDD60LEtWPFH9lWUs7
	 Amgc1FEiFHLKRZuOjCGlRP58yFqDmfJYYYWsF57IWRhz+p+Ozj+AA48NDNGKg3bftFTY8
	 HrfsrSalT1IbtVaX8t7MOFJvYbv7l4q9RM8jk+WaypPbDVtkGqgcliBj3KXtoQBhx9PmV
	 NNYuh1Y4GFQgT9ljBDYW/iLkqKlFCiQ5EwenmaPg7uDtwHI0xIcEWuFjiT4ObYSI7HVPP
	 bWQw4AQhVBlWO/n2EEwWbb3K218B3rM9TGyKourPBIa25YFFeyII8QyO5Rg7Oi8GJoA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=gTl3QG83;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124542;
	bh=w0RErsjBtaWVClr/c6zuxSepN84pslTBT0bkvP2JVSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qTK/XlUvlfy3ybJYF4uleOgjCq/g8iHGQJmbw9sqntf5omh2CDevXeF7+c/VGOLGT
	 Dey4P9Zwm9HvOwoP8bqhm4zxjLFCM4vtqNkSXUCHih9NzmcBlSpVWcdpOt2E8PKbwN
	 W98IsN+Y9piaegev440/tPaMXfFzrUEPwGzHja3BjV5YkJrnzq6hKk7ZkiYolICPTf
	 tY/DWIoV9ewnZo8/5cNzMl6wb/Ms6duTil4+yRWKi2kONxV0vD1UJ5QlafDT/Y02BB
	 NPetofnhxulNeeDEM2GVijhFrMYvuEXt8cq7uuMKjjP1um6xTFwciBL8szNzeSfd8I
	 8NtNyZ2kRy1ZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B2CD60B17;
	Thu, 24 Dec 2026 15:02:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C4726C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0D16460B71
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cpQAaxca_78Y for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:49:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F1ABE60B1A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=gTl3QG83
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F1ABE60B1A
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798094530;
 bh=PMdx1/V25teaya1+c5hzAZctJ0r9j/zoYLRinyRC7Sg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=gTl3QG83x1l2bEMh2N/yqeKnSiqWs+Y9UbcTtKrAlmUk949jOK3lu6O64Xdphk1Jx
 EuqApt+sIMUPpKAdpYAdnQNIQf2uwNlIxvqCDtxGg6QdI31qryazmAOSwyjj188Y93
 HqeFNOi3zix45hz55Z4gNvvLyxSwqYVg/Uf15PYYeOce1y8Qcax+rbA0p4Y1PI7xrk
 aMd93boewxpH21uHG4/h7n/uttNggfRk55a6SiFuCc50L9detf/r9aHy2CQyxqbhU6
 1iK01oFd1LH2VESEqI2CDhlERvGgIoytKQcynwse4OkflSmmRnFvrAyEtoN9JiwpfT
 3SgU3N8Iy5GYg==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id E7CE232F;
 Thu, 24 Dec 2026 15:42:09 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id AE267C02330;
 Thu, 24 Dec 2026 15:42:09 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH 1/2] fs: btrfs: fix memory leak in btrfs_lookup_path()
Date: Thu, 24 Dec 2026 15:42:08 +0900
Message-ID: <20261224064209.321099-2-mizo@atmark-techno.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Repeatedly loading a file through a symlink can exhaust the heap and
cause subsequent reads to fail. btrfs_lookup_path() allocates a sector
for the symlink target but only frees it if btrfs_readlink() fails.

Free the target buffer as soon as the recursive lookup returns, whether
it succeeds or fails.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
 fs/btrfs/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 53f1059e1ef..ff766e5c9a5 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -322,6 +322,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			ret = btrfs_lookup_path(root, ino, target, &next_root,
 						&next_ino, &next_type,
 						symlink_limit);
+			free(target);
 			if (ret < 0)
 				return ret;
 			root = next_root;
-- 
2.47.3

