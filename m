Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76861606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D7ty3/D0;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=AuCYLY3b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 653DD80E86;
	Fri, 25 Dec 2026 02:29:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g2eAK1oLdO1y; Fri, 25 Dec 2026 02:29:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 626D180E43
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165781;
	b=Tq4hkyzqNHVRPhONSy8zIbpDalGbbPsRnZi0gCDMoKcG2RoZBG5CVDdPaOVdASI5S9pl
	 R2VwQjCi5y6Br8Dx/baAZB4frs90F7eOXiFAMeZQMun8yvW07sv+NJK5bswzTpSTc5NXF
	 CmOJXY8sm+Ey7mOS4qScss+qdZt/jo7fPpZeZDsr35CZdhnRlD0XIFNkZRDuxLigiPWlN
	 Vm7VJe+rGYhXLfHhcC37qef4ABDegFo5+ejFWwL4FZV3dzVDuXOC7NkwIqzdSIuYW/KZA
	 ZNm+mXlr5YQKl05hEFgbBPa3OawknS9XlkWICgTQWQV1SE9XdygEcQlrTqsngefWWxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165781;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XZ4ESH6pfCPRlpirfRrsd2CjKCJjYgwbQjm7BOYT8Ok=;
	b=tgsi3ZV6GQJ4NxcvvsAiIEIaD89OPZh67RgksJ5YOZOg8Wznw7R4Lug8AQK61RMAzj2g
	 jf8vUgWXIyI1mve0Ir+sNvBjuh/jlx8xB5Y48yBkoN/IX6g1jvDaFb7QR3jIQMwOfo2vA
	 p0srVVS9s94i9fYipg3KuojDVbJOxKjRQFDwjQbE7QHcKYZvosOgdneEWICCi9nCTzeuo
	 +S5suBoBP2rfZ3ihfj94VfPsNt+uNonRhnlBnajLQA159dcahpSLOmExG9pS8OANML+jO
	 LuQX1XZ2JqfrGCm3mp/V5/NAmyOuG0dLZNdDQ4WGEffuCait0k/MPwJ+7OU/yqQrkzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165781;
	bh=XZ4ESH6pfCPRlpirfRrsd2CjKCJjYgwbQjm7BOYT8Ok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D7ty3/D0Ya+zvuOlTufRx9v7Ute+f1VUVii2hGWrFaGVTZM8KwVpTY4Vm9+0ijJOe
	 422Nk7eHH8DbNSwTwJXIFfUMTDulFNhlLp6SU5Wa+N5VuUbwFhb+g24BW9L/+zrhtZ
	 6tZNzS6Ktau+LpWgjtPVwsGtUGOTBBNUzDExew/YKuW3HO+IhRDzzg/PZ2JtiYAqpU
	 OHIGHQH8lOF+GcAY83Pz5OsayYCOYB3j+8lS/T41/6oOg8y6Bozy1py/llcXg+JzAh
	 e5DXbL9S9UEnuQ7YNq0ulDezGX0MFDbqg2Z0nLqH2rWxDuKUaknMgQtbrus8NouJyT
	 UZ7gy419ufJsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 626D180E43;
	Fri, 25 Dec 2026 02:29:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1476F2A8
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:02:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 11E93400AE
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:02:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ta-zWcEYrZWf for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 15419400A8
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=AuCYLY3b
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 15419400A8
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798160517;
 bh=OY7MvUvD87dNylegw8Wy8JiJlqIJR3ExAPBb1HSE3/g=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=AuCYLY3bcCYpvLEH8yQJC1me0MghvKQURC+4T/12uh27LJ6NjB9QoiZQ/tKL+NOGH
 YVb+51I3GnwxtYmzfpDYhf0amIjqlw2egqBTsyZyDR1GofUPc87q+wyREDZjlsy85O
 R1YAfwOzsq8NpQUpm/n97GNhaEhiyPXt8ncnRyhFNmjyW2aD35t8+b2W1dnb3mukvG
 rDO+BQpAiECprddcELGvRgdqDZ1KbdLqqbPSaJ0iVsSyUP0I5R9odNVbDvduQLyvm3
 1r8E+GQbQ3VSi6YNnR9MHEVQYt5a2jBbK4LxOYvjyLLMC2btVqk5jZ3s8Eejf3yuU9
 CUM9iKAJeZ2xA==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id DCB1020F;
 Fri, 25 Dec 2026 10:01:57 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id A0086C02330;
 Fri, 25 Dec 2026 10:01:57 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH v2 1/3] fs: btrfs: fix memory leak in btrfs_lookup_path()
Date: Fri, 25 Dec 2026 10:01:55 +0900
Message-ID: <20261225010157.404767-2-mizo@atmark-techno.com>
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
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
Changes in v2:
- Add Reviewed-by from Qu Wenruo. No code changes.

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

