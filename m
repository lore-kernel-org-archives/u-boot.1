Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48753606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oQrf6M9C;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=WHIjqXiX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F75F80F2C;
	Fri, 25 Dec 2026 02:29:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 40-YF0Wuf2Ar; Fri, 25 Dec 2026 02:29:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 40F2880F3C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165792;
	b=WlqHtfWZVqrco9YSc8JOmyVyPlEnnshZeM0YwctR8JQlP/mb1+QDnel8ul76PZP9MCtG
	 kXjay9UveTvUzwtsnmEQSsVkqideK6W0Annmgr4VnMvRaNWZRiYjsoQ9muqm3jGkPICdv
	 BOxasU6he25PKVSdtM5csSN1MjwH9o9O4JRdDHSiUqUeV1tCZeq/Fq7rdVM6Fc+oT5LbR
	 gU7lt4ocq34h5lpf0W904xg14W4bCngfSoeseEQAbuPXfxT0H6YiKiShaGJFTE+qsHIsu
	 jj0ZbaxqT5nyTu+8AqZGYjC5a/kjlfdEy5wknLL93n4VU7LQm4+r4S20s8bLPq5WqMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sY6JGgmGtx0SzXrAK+3xmQARa1iW5eN3YuEi7zfIdvE=;
	b=s65MQTM6N4YZbL4fTh0bRWwk9o4bkiNCdC3lO1E46+95M8SJsYFlmEFptWBj1kltb3t9
	 wxvTCpidWuSdJGdFaJXPcj7uKHCpQvY7be091fAQ4+fhftseHLZnXqEsZ8/d3/cdUIZu7
	 3r1G5PB0lQzdR0bQeaLkHIEZiIIDLvu5MrItrqqBwft3zu4jnjYY2U+Du91g4IBdEoSZD
	 gyk2i2MfvOy+KreE8K9tA6lIJLUE4GccSPiLVhLJaYkGLlAjbrcX9B4f98ApjGqO2f/pA
	 d5embyZu6pjI3z1NBdPqkD8E+aXKnENGPS4Gvw0yIXwEjTYnpcoIJKZa8UOGrTvANLg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=atmark-techno.com;
	dkim=pass header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=WHIjqXiX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165792;
	bh=sY6JGgmGtx0SzXrAK+3xmQARa1iW5eN3YuEi7zfIdvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oQrf6M9C4M87XQGaW90U/6nEW4K4/izN8ltkmLrbp3YYNSC+LF54x/BvcoQddgXOV
	 JVzB6jt2j5OrTdM5rWtNID/E7heYcuP98m0dIWWXLB9LYlo2s9sKu+jrXSUhQxbI+q
	 JNpHyWcqS1Vtx+OmVUlaIF7TNY7R4k6JxSPNtxZuxQh8wmdA1VfThuDrGc5fiSdsbj
	 HtpZGRltilPkxsrdZPDA0L/4gRA54vDOJ/tHOBh5Bxgq1s9CWofDtopL16wmm7Qp2W
	 Zc2hn1fkBb1855H41npr0WSce98JoOZ0u387SOmGO/rMiaSi1QoCNR4iR72FsfbcCO
	 i9PRSoojdj69g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40F2880F3C;
	Fri, 25 Dec 2026 02:29:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 091CA3A4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE6EF80A55
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i6PSyPauMwiE for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C05DE809CE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=WHIjqXiX
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C05DE809CE
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798162898;
 bh=/t/HIKmJ9VLcI2w0/jnkEK4TzVfWB1WpSt3d7ZkaAjs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=WHIjqXiXNgcj8Ape107adO1QunXM8Je34jKu5cFwG+IIGmZN/fnEluGORaTD4p1km
 0Mjl05tXK/ggAPQc0/F4JW9OffW+kfMUM961woB2VyqjXxsLgw0g9OPQFFSh1ZuKHd
 8VGegUOXe/PrkjsRe9ktaq3pE+S/Ax8dcARiibGovFumiWce12f24g0xc1HV/jDwOi
 6Nb7LUjwQBBxUITSUogj/1+X820fh2kb2G36CZkEnGyXXRUgMLCHdhVMbbgApzhesL
 HkWIcl4/Tv+nNq1Xt/8YSpnVEhfAdHdORwO6bW9wF+UywzF1rPiPvPtrAnDnnjc69R
 MSVIo8TLBpXnA==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id A3F37310;
 Fri, 25 Dec 2026 10:41:38 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id 673AAC02331;
 Fri, 25 Dec 2026 10:41:38 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH v3 3/3] fs: btrfs: limit the total number of symlinks per path
 lookup
Date: Fri, 25 Dec 2026 10:41:37 +0900
Message-ID: <20261225014137.437401-4-mizo@atmark-techno.com>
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
Changes in v3:
- Drop the wrapper and pass the address of a local symlink_limit
  from each of the four callers to btrfs_lookup_path().
- Define BTRFS_MAX_SYMLINKS for the limit shared by all four callers.

Changes in v2:
- New patch to count symlinks across all path components.

 fs/btrfs/btrfs.c | 14 ++++++++++----
 fs/btrfs/ctree.h |  2 +-
 fs/btrfs/inode.c |  9 +++++----
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/btrfs.c b/fs/btrfs/btrfs.c
index f5f6d638ffd..263db098f00 100644
--- a/fs/btrfs/btrfs.c
+++ b/fs/btrfs/btrfs.c
@@ -15,6 +15,8 @@
 #include "crypto/hash.h"
 #include "disk-io.h"
 
+#define BTRFS_MAX_SYMLINKS 40
+
 struct btrfs_fs_info *current_fs_info;
 
 int btrfs_probe(struct blk_desc *fs_dev_desc,
@@ -54,13 +56,14 @@ int btrfs_opendir(const char *dirname, struct fs_dir_stream **dirsp)
 	struct btrfs_root *root;
 	u64 ino;
 	u8 type;
+	int symlink_limit = BTRFS_MAX_SYMLINKS;
 	int ret;
 
 	*dirsp = NULL;
 	ASSERT(fs_info);
 
 	ret = btrfs_lookup_path(fs_info->fs_root, BTRFS_FIRST_FREE_OBJECTID,
-				dirname, &root, &ino, &type, 40);
+				dirname, &root, &ino, &type, &symlink_limit);
 	if (ret < 0)
 		return ret;
 	if (type != BTRFS_FT_DIR)
@@ -181,12 +184,13 @@ int btrfs_exists(const char *file)
 	struct btrfs_root *root;
 	u64 ino;
 	u8 type;
+	int symlink_limit = BTRFS_MAX_SYMLINKS;
 	int ret;
 
 	ASSERT(fs_info);
 
 	ret = btrfs_lookup_path(fs_info->fs_root, BTRFS_FIRST_FREE_OBJECTID,
-				file, &root, &ino, &type, 40);
+				file, &root, &ino, &type, &symlink_limit);
 	if (ret < 0)
 		return 0;
 
@@ -202,10 +206,11 @@ int btrfs_size(const char *file, loff_t *size)
 	u64 isize;
 	u64 ino;
 	u8 type;
+	int symlink_limit = BTRFS_MAX_SYMLINKS;
 	int ret;
 
 	ret = btrfs_lookup_path(fs_info->fs_root, BTRFS_FIRST_FREE_OBJECTID,
-				file, &root, &ino, &type, 40);
+				file, &root, &ino, &type, &symlink_limit);
 	if (ret < 0) {
 		debug("Cannot lookup file %s\n", file);
 		return ret;
@@ -231,11 +236,12 @@ int btrfs_read(const char *file, void *buf, loff_t offset, loff_t len,
 	loff_t real_size;
 	u64 ino;
 	u8 type;
+	int symlink_limit = BTRFS_MAX_SYMLINKS;
 	int ret;
 
 	ASSERT(fs_info);
 	ret = btrfs_lookup_path(fs_info->fs_root, BTRFS_FIRST_FREE_OBJECTID,
-				file, &root, &ino, &type, 40);
+				file, &root, &ino, &type, &symlink_limit);
 	if (ret < 0) {
 		error("Cannot lookup file %s", file);
 		return ret;
diff --git a/fs/btrfs/ctree.h b/fs/btrfs/ctree.h
index cd3fd669f9a..8e5a459977c 100644
--- a/fs/btrfs/ctree.h
+++ b/fs/btrfs/ctree.h
@@ -1226,7 +1226,7 @@ int btrfs_next_dir_entry(struct btrfs_root *root, u64 ino, u64 *offset,
 /* inode.c */
 int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			struct btrfs_root **root_ret, u64 *ino_ret,
-			u8 *type_ret, int symlink_limit);
+			u8 *type_ret, int *symlink_limit);
 int btrfs_read_extent_inline(struct btrfs_path *path,
 			     struct btrfs_file_extent_item *fi, char *dest);
 int btrfs_read_extent_reg(struct btrfs_path *path,
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index e08c51a534d..4b5d1882769 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -243,7 +243,7 @@ out:
  */
 int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			struct btrfs_root **root_ret, u64 *ino_ret,
-			u8 *type_ret, int symlink_limit)
+			u8 *type_ret, int *symlink_limit)
 {
 	struct btrfs_fs_info *fs_info = root->fs_info;
 	struct btrfs_root *next_root;
@@ -300,12 +300,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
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
@@ -319,9 +319,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 			}
 			target[ret] = '\0';
 
+			(*symlink_limit)--;
 			ret = btrfs_lookup_path(root, ino, target, &next_root,
 						&next_ino, &next_type,
-						symlink_limit - 1);
+						symlink_limit);
 			free(target);
 			if (ret < 0)
 				return ret;
-- 
2.47.3

