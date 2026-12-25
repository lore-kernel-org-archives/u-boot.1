Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DAB606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dYjuj90p;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=wlJXvoqD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3FD8A40743;
	Fri, 25 Dec 2026 02:29:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Lo8vWF3j-8r; Fri, 25 Dec 2026 02:29:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8BEB440982
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165785;
	b=c2MaoXvnse9zoONrCmOGgQqQqJsw0oZQplx2Zowi9OH4ORrrqgtdF/NQYAifgV9rPqIx
	 5yIwP4u4kV9jswJjzCUu19jeOvvTITXpF82GajAtVm7ly3ScB+m67U7qpRpTbUhvgMNws
	 ahPQW902NCckClCN8QzaiKgAS5/oKKefPA+W/I6gMBFZ1yxhwl0wUn7rJ7Cm6GAJePUYt
	 ++QEXZIJg45gKH3KCRGPKYuZ3z2/95PpvcsqWn/aW+bk/e1FFQSgLczNS/CNh61JozBQi
	 91qnS3RT9Fe/W8rhZolhkHFkf/wp29eND4U2+RdxaZO2xd963fLdi03OE3sZVuMXnag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W7Lt59CPFHyWouj5JQDbeXlDv5nNX7Ci6zS32M9OTtg=;
	b=qZSPe3b5mYA+Zq1PI1jQaIk9RLKrHpVvW0Gn2D9ucC7jzZx0hQCXXIlPx1Yshw/MBtXp
	 /AuYslWwUW7saX5tAg5kJUCcl6O2J9OeNfvgZC+Apq6tsWXDQqqocbq4fptxQQB8DsGR0
	 u0UsVOW+11jJM+9GdTYcV+mB1tTyzPXiTZfWkHiblUyM6eBYszVg8T/RNYaO2139MikZ6
	 rBv0ngpbaJeVDQ6GlT2yGA0ZV/CWALCCP34+2GgH3zyKcuS37LINmdZYPye1/C08fmPyi
	 /wIpRrzeudGA/FxHiMMsfWgktpDXuZKq/Od3Ic89K//jxAlrmsrXzn18wuUhU4J8jhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165785;
	bh=W7Lt59CPFHyWouj5JQDbeXlDv5nNX7Ci6zS32M9OTtg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dYjuj90ppfnfnfgxyOVdPw2ZYzcOb8P1a+WVIW9c6Qm/f8x4Johte02IIE1/kFcyz
	 fr4yIE756cRAIRaEv+u9C2SjhMWzubWzXW19z6FaVZW62LyG1XPZulIO1Dn835nZ8g
	 vGB+CnAyk0jLwrez8WF3kbSpSueAWJ6+j0WUniHhVBhf41XURfzfjD6hPc2IkrsEik
	 4fZ9uR6u+Ln5dUSnlBdMlIyLvMzbUKng9Or12fmYEF9PDzdB3/mu/tWcgwC4nY6m68
	 bfwdHp95Jnw/KmT295hMZhVXXg0bgpKIUZalvk9uVUvK1SeL/IG/IfXdHMtUFMDuMu
	 oiGpvSWBWV2dQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8BEB440982;
	Fri, 25 Dec 2026 02:29:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3406B2A8
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:02:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1A0C78089E
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:02:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZpXZz4J0OPt1 for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CCFB280893
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=wlJXvoqD
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CCFB280893
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798160518;
 bh=buHw3isC+ihw3hH0WDFP3HMQuHX+9fq9VRnqI2QK+1Y=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=wlJXvoqD6i87jXTZxmOwbvpQdy5HegBujwhwXEqUs8NXtSj6mq29nJk8aKu1fLqjj
 oUhUkyA0iKeM5ipSKG3FHraPndbb9guexK7IZvtE5JFKIOFQWJ+wdTOnlx4iYRlQ+C
 DrdnSfuYXoNv5w4+IW31XqHd5oPaWDjpP/sKRRiF71jsCLlFU6IvLyxatqEub/k8FV
 bdoHi5kX/jvjJWB4EgLlE1zWBJP3Ogh+BF5xNd3MEP9FbFope57lWvUPdGqm0apg6O
 lbDSBbFy+KBbLS7Xy3hHuCKBIPmATDZ55hG2efrSFfSNB8StKPC5GtgLLBQPLzDHMG
 J5kBA17QjNJKg==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id F20C8310;
 Fri, 25 Dec 2026 10:01:57 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id B903CC0247A;
 Fri, 25 Dec 2026 10:01:57 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per path
 lookup
Date: Fri, 25 Dec 2026 10:01:57 +0900
Message-ID: <20261225010157.404767-4-mizo@atmark-techno.com>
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

U-Boot can resolve a path that Linux rejects with ELOOP when several
path components are symlinks. btrfs_lookup_path() passes the remaining
limit by value, so each component can use the full allowance again
once the previous recursive lookup returns.

Share a single counter across all components and recursive calls in
each lookup. Decrement it for every symlink followed. This matches
how Linux applies MAXSYMLINKS and bounds the work spent following
symlinks even when the recursion stays shallow.

Suggested-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
Changes in v2:
- New patch to count symlinks across all path components.

 fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index e08c51a534d..345f442dec4 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -236,14 +236,9 @@ out:
 	return ret;
 }
 
-/*
- * Resolve a full path @filename. The start point is @ino of @root.
- *
- * The result will be filled into @root_ret, @ino_ret and @type_ret.
- */
-int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
-			struct btrfs_root **root_ret, u64 *ino_ret,
-			u8 *type_ret, int symlink_limit)
+static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
+			       const char *filename, struct btrfs_root **root_ret,
+			       u64 *ino_ret, u8 *type_ret, int *symlink_limit)
 {
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct btrfs_root *next_root;
@@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 				return PTR_ERR(next_root);
 			root = next_root;
 			ino = btrfs_root_dirid(&root->root_item);
-		} else if (type == BTRFS_FT_SYMLINK && symlink_limit >= 0) {
+		} else if (type == BTRFS_FT_SYMLINK && *symlink_limit >= 0) {
 			/* Child inode is a symlink */
 
 			char *target;
 
-			if (symlink_limit == 0) {
+			if (*symlink_limit == 0) {
 				error("%s: Too much symlinks!", __func__);
 				return -EMLINK;
 			}
@@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			}
 			target[ret] = '\0';
 
-			ret = btrfs_lookup_path(root, ino, target, &next_root,
-						&next_ino, &next_type,
-						symlink_limit - 1);
+			(*symlink_limit)--;
+			ret = __btrfs_lookup_path(root, ino, target, &next_root,
+						  &next_ino, &next_type,
+						  symlink_limit);
 			free(target);
 			if (ret < 0)
 				return ret;
@@ -349,6 +345,19 @@ next:
 	return ret;
 }
 
+/*
+ * Resolve a full path @filename. The start point is @ino of @root.
+ *
+ * The result will be filled into @root_ret, @ino_ret and @type_ret.
+ */
+int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
+		      struct btrfs_root **root_ret, u64 *ino_ret,
+		      u8 *type_ret, int symlink_limit)
+{
+	return __btrfs_lookup_path(root, ino, filename, root_ret, ino_ret,
+				   type_ret, &symlink_limit);
+}
+
 /*
  * Read out inline extent.
  *
-- 
2.47.3

