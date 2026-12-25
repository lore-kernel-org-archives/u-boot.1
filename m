Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4122606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e3HmC/H/;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=oREF3e5I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C035D80E27;
	Fri, 25 Dec 2026 02:29:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m0F7R-ZYA1h0; Fri, 25 Dec 2026 02:29:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1E66780E81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165787;
	b=fFYO4kV+WbbmBw5GaMUB8uw7KPaD8EjOvnpN7f2m5gwYwwreZRLUaAlMSXoA/arLIGQL
	 NR5wP6U1yB8ZK3yrk6KaHogpX7gBWYrq7E1th+TookEAyp/THjr4o+SIJM6yvTklzJ37W
	 HXztjrsyG94OerTQ9LzivTp2s3TBx9g/L/DwT9W9nu4rgO+PSzYOH8YGGcKzPtNyv8OA/
	 SXM6rbgoU8t6mjbBe+XLF7xMvCzgnQ4qp+m0jzUkzVbrHO3PLuL4vDgmlR46Vw8DJ1CXE
	 yZb9enf6FuUYay8gdSL+Nowc/bFoBoRMn57fo7R4T897KYyPSC80V9+WPY0dO9LBI/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165787;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=a1Ss3ben2VqzP7eQ4c0cTEyvq9kHkWau+Le2oFHPWT0=;
	b=sc42N54yYrrB3bGfy1YraVUgvnRem6J+xhA167EHLWBeHuPDwZnRrO9nZ0fybhyjZxrH
	 SNtbyW1NVIJSR+v/2Z+jJ8fCDuTLvCs9kZLWfHDNKcCQMHisTAz1NogBiBvYl6jzyuuRp
	 j5AXc3/HVOyM/SGWaKEcf/y0TnBnFV2yaMPZBVRFYMV4m1qbOl3D0Zp5SRqslFYFezjRE
	 eUE9iZVnQKkWp6ur1wbMbdmzRGwsba3q7ttnuSyTQqQWioXfspkHqI3ocW6xGOM9leGHA
	 LQT3FMxPBVfxw4pnZa6NV7gVqLnT6QSjms1IVIGCKeXvj/8ozBVT/mh6POi3Pk2It3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165787;
	bh=a1Ss3ben2VqzP7eQ4c0cTEyvq9kHkWau+Le2oFHPWT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e3HmC/H/HG6KJaDMlnrM7RiHH0tDz92skSDjsEn+ezTdArjCX7/Fyjqu+DdjLOu7y
	 fbYVAhQ25y26lUpOXKhqHcmIUHCNrrbYGgpQND652fp7bM6wrqTfCJ041GXzfzEKIG
	 EaYNHDce4yHtdc4kkhNL81cG81/eiuE6vSozWsTeuhlblgZu2pdslmsPiCZuQ4VKOU
	 86M2DW4JU/QW+SZlf7cLbC+Ue6sNHe9yb2q94kZSSvS6a2Wl45EqcWbUPatSSYul3T
	 kIKax6cmsY53zsurfmb0ejXHor9TmilQ3HSFae73irrurlBdFQgG2GNg+xut1RbU1h
	 pTbfCvoX1L7vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E66780E81;
	Fri, 25 Dec 2026 02:29:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9810E3A4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 95C7A60762
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qlImDxr2K0ao for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C801860726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=oREF3e5I
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C801860726
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798162898;
 bh=g+R/pANb31RbhyGG3UzSlY+o5/rG3pLkro3O5NW7UF8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=oREF3e5IVHJS7iv7RBLl1ww9nVkRDn4OuDlVSJAu5yFrM4kqBK7rrh5rGO6dRipo3
 SJXgGeMFH9FeXyOyv5iTw5F5PuDkJe+wa5z8HMMsxWZQ8oQUsZ1sYa7wx7XdaeFw5w
 87tVrSpgKG1xshMi6cNfXM5MNjBHCFywrYVKGFOlg8zilZyvwCCMrvJKAmrXPRdBdJ
 cEwnqykm7lhpZGr2CunbYoZ4HZ6Rxe487JmpneebsaIn9aRGcyziQ4S5tv9L485Hyl
 ZN0cQ+oMDF9XBWANB47bW/u5Ezywx2WK+aHmFrYvbcRs+qRipJswzaj1S8ITjEsFwz
 nGIbrqayHmEBQ==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id 8823920F;
 Fri, 25 Dec 2026 10:41:38 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id 4D0C0C0232E;
 Fri, 25 Dec 2026 10:41:38 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH v3 1/3] fs: btrfs: fix memory leak in btrfs_lookup_path()
Date: Fri, 25 Dec 2026 10:41:35 +0900
Message-ID: <20261225014137.437401-2-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225014137.437401-1-mizo@atmark-techno.com>
References: <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225014137.437401-1-mizo@atmark-techno.com>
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

Repeatedly loading a file through a symlink can exhaust the heap and
cause subsequent reads to fail. btrfs_lookup_path() allocates a sector
for the symlink target but only frees it if btrfs_readlink() fails.

Free the target buffer as soon as the recursive lookup returns, whether
it succeeds or fails.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
Changes in v3:
- No changes.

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

