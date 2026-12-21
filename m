Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D5D606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wVXGm6jL;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=U9Kua74X
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B0C740597;
	Mon, 21 Dec 2026 20:34:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cJNuEK56gOso; Mon, 21 Dec 2026 20:34:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 964644053A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797885282;
	b=Bf1t8Oi2PP1DaiO9HuthFJnNQ872hhsnkXPdvzAxKU3uf+rt6HI2oYBJQMkTlXcVza9/
	 4lFKDki35DO9avQc/DurAG06Lv+Yt7jWiEscqnpQ3IHwq2FIJLZGMBUGJWJSR8YTQsw5m
	 3d2F0pb0Uu8KZkxwGa55sXiefj6Hr261osMoZtCBapWdPWhna3i9qTePnRG9JCDbaMVjQ
	 is1CLztJE+zfczGPIfHgkiyCf6Ti8vCSO87YeV63xlDOjKhv5RE+0KhFhVP7CWOGU6GZ8
	 hE0fSlC/nQnfji4ZR7K7eo5ju9jPaKQT4lVSEXtr6b8uVXnAK33X+vCz86K/8VxHJOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797885282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=F2PR5asNEVXuWYahK4ZuCvmqqmCBX1wAPbaXSBowpL8=;
	b=pH/JTxA9IdlnFTmAIXKvSe4ZYG2UKu57dwJbxLy+NbYdzNri8VYkLA6dasGKqJjXLOYe
	 RScExpeXKEsiIxJhfqrqgNSbCtFlgcBIS0afk19OWmoBbfkFETd3yXGUywxG75Igm4joZ
	 CJCwDAOke6kkX2/ZWnuv21AUAxsXrhpX6HdeXK8cIcl01uimfr0pLHqWRuphuC+dGTD3y
	 TGYx0XaddOQCEEGgf4wXQTL1qTsAm/x7pTvVUwUQmvyFnA72dqx6NcEJznNJTRG7eflnr
	 Tw50UWv96Q/hImiPYMnoeIyx97uFmPCYR9f0fsS5P+IZUl6xuR1mIwcjcWc8AJrS97Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=U9Kua74X;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797885282;
	bh=F2PR5asNEVXuWYahK4ZuCvmqqmCBX1wAPbaXSBowpL8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wVXGm6jLx1R+Y5leIymFOu6OFtZ3Wr0NzVQUn23GIEobTbSBSM3GJBwL+rv0mNDXO
	 Tyov8NEyp725VvogvafFa46ZwWnz5rnCKwoAdQHmnzX/J9egDcBoi9sdLreylsuNkI
	 VoABZtsYTra/Rtub7v8BGk3nkSt6Rg/qO4oH8JKuyBRXfx/UsIdTxsOxbOADW0pBUT
	 PvmwUo0SSXgR0nRTtMbLZ29WX1FxFChgKRWrRfeP6qUkZphsotNLxAk30HF/dGdD43
	 tV5l48tQJb1n8X98/FMIhdcj786k35dAqDJFebdKsM6YPPGq/9QICUdNb+QpzbfeTe
	 GoiGaPoQTWqFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 964644053A;
	Mon, 21 Dec 2026 20:34:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 57BB02F5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 49EDA4055D
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f-q0rHKnGr5K for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 18:49:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B53B74034C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=199.233.217.200
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=199.233.217.200;
 helo=mail.netbsd.org; envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=U9Kua74X
Received: from mail.netbsd.org (mail.netbsd.org [199.233.217.200])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B53B74034C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 18:49:47 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797878986;
 bh=F2PR5asNEVXuWYahK4ZuCvmqqmCBX1wAPbaXSBowpL8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=U9Kua74X9UofmDU1zbPxZ0L4czBmHVYNaFERleOnxfiiQKUagHwSUZ68UBVaJOO6A
 Ttm8OueGJJyCeECep4vjJeLE7icqt6GniiHlUHUSA3Yry+YWkfLeSYuq09breni/jn
 plzf/9CM4K8Oaaf+bgqWL3BeksgmpKTivqhdl98w=
Date: Mon, 21 Dec 2026 19:46:33 +0100
Subject: [PATCH v3 4/6] fs: ffs: Create and extend regular files
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-bsd-ffs-v3-4-599863f51841@netbsd.org>
References: <20261221-bsd-ffs-v3-0-599863f51841@netbsd.org>
In-Reply-To: <20261221-bsd-ffs-v3-0-599863f51841@netbsd.org>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Mon, 21 Dec 2026 20:34:27 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow creating and extending regular files on FFS volumes. Write
data and allocation maps before the inode so relocated fragments
stay reserved until the inode points to the new storage. A failed
write can be partial.

Mark the volume dirty during allocation. Set FS_NEEDSFSCK on SUJ
volumes because the journal has no record of U-Boot's changes.
Refuse dirty volumes, snapshots, WAPBL and pending inode cleanup.
Leave truncation, directory creation and journal replay to the OS.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
Changes in v2:
- Use named offsets and sizes in the write path as well.
---
 fs/ffs/Kconfig |    8 +
 fs/ffs/ffs.c   | 1304 +++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/fs.c        |    3 +-
 include/ffs.h  |    2 +
 4 files changed, 1313 insertions(+), 4 deletions(-)

diff --git a/fs/ffs/Kconfig b/fs/ffs/Kconfig
index f5d8035906d..7fad627103f 100644
--- a/fs/ffs/Kconfig
+++ b/fs/ffs/Kconfig
@@ -6,3 +6,11 @@ config FS_FFS
 	help
 	  Read NetBSD FFSv1/FFSv2 and FreeBSD UFS1/UFS2 filesystems
 	  with the generic ls, size and load commands.
+
+config FS_FFS_WRITE
+	bool "Write support for BSD FFS"
+	depends on FS_FFS && BLK
+	select CRC32C
+	help
+	  Allow creating and extending regular files on clean FFS volumes.
+	  This also enables ffswrite when CMD_FFS is selected.
diff --git a/fs/ffs/ffs.c b/fs/ffs/ffs.c
index 87b6de9847d..f4f7d3cfc57 100644
--- a/fs/ffs/ffs.c
+++ b/fs/ffs/ffs.c
@@ -12,9 +12,11 @@
 #include <linux/errno.h>
 #include <linux/kernel.h>
 #include <linux/log2.h>
+#include <linux/math64.h>
 #include <linux/sizes.h>
 #include <linux/stat.h>
 #include <linux/string.h>
+#include <u-boot/crc.h>
 
 #define UFS1_MAGIC	0x011954
 #define UFS2_MAGIC	0x19540119
@@ -26,7 +28,16 @@
 #define UFS_PATH_MAX	SZ_1K
 #define UFS_MAXSYMLINKS	8
 #define UFS_IO_BUFSIZE	SZ_64K
+#define UFS_SUPER_MAXSIZE SZ_8K
 #define UFS_FLAGS_UPDATED 0x80
+#define FREEBSD_FS_SOFTDEP 0x0002
+#define FREEBSD_FS_NEEDSFSCK 0x0004
+#define FREEBSD_FS_SUJ 0x0008
+#define FREEBSD_FS_METACKHASH 0x0200
+#define FREEBSD_CK_SUPERBLOCK 0x0001
+#define FREEBSD_CK_CYLGRP 0x0002
+#define FREEBSD_CK_INODE 0x0004
+#define UFS2_INODE_CKHASH 244
 
 #define UFS_MAXFRAG	8
 #define UFS_MAXNAMLEN	255
@@ -41,16 +52,30 @@
 #define UFS_DIR_OLD_NAMLEN 6
 #define UFS_DIR_TYPE	6
 #define UFS_DIR_NAMLEN	7
+#define UFS_DT_REG	8
+#define UFS_MAXSNAP	20
+#define UFS_MAXCONTIG	64
+#define UFS_CRC32C_POLY	0x82f63b78
 
 enum ufs_inode_offset {
+	UFS_NLINK = 2,
 	UFS1_SIZE = 8,
 	UFS1_DB = 40,
+	UFS1_FLAGS = 100,
+	UFS1_BLOCKS = 104,
+	UFS1_GEN = 108,
 	UFS2_SIZE = 16,
+	UFS2_BLOCKS = 24,
+	UFS2_GEN = 80,
+	UFS2_FLAGS = 88,
 	UFS2_DB = 112,
 };
 
 enum ufs_super_offset {
+	SB_SBLKNO = 8,
+	SB_CBLKNO = 12,
 	SB_IBLKNO = 16,
+	SB_DBLKNO = 20,
 	SB_CGOFFSET = 24,
 	SB_CGMASK = 28,
 	SB_OLD_SIZE = 36,
@@ -58,30 +83,78 @@ enum ufs_super_offset {
 	SB_BSIZE = 48,
 	SB_FSIZE = 52,
 	SB_FRAG = 56,
+	SB_SBSIZE = 104,
+	SB_CSSIZE = 156,
+	SB_CGSIZE = 160,
+	SB_OLD_CPG = 180,
 	SB_IPG = 184,
 	SB_FPG = 188,
+	SB_OLD_CSUM = 192,
+	SB_CLEAN = 209,
 	SB_OLD_FLAGS = 211,
+	SB_UNREFS = 864,
 	SB_SBLOCKLOC = 1000,
+	SB_TOTAL_NBFREE = 1016,
+	SB_TOTAL_NIFREE = 1024,
+	SB_TOTAL_NFFREE = 1032,
 	SB_SIZE = 1080,
+	SB_CSADDR = 1096,
+	SB_PENDING_BLOCKS = 1104,
+	SB_PENDING_INODES = 1112,
+	SB_SNAPSHOT_INODES = 1116,
+	SB_MTIME = 1208,
+	SB_SUJFREE = 1216,
+	SB_CKHASH = 1304,
+	SB_METACKHASH = 1308,
+	SB_FLAGS = 1312,
+	SB_CONTIGSUMSIZE = 1316,
 	SB_MAXSYMLINKLEN = 1320,
+	SB_MAXFILESIZE = 1328,
+	SB_OLD_NRPOS = 1360,
 	SB_MAGIC = 1372,
 };
 
+enum ufs_cg_offset {
+	CG_MAGIC = 4,
+	CG_NUMBER = 12,
+	CG_NDBLK = 20,
+	CG_CSUM = 24,
+	CG_FRAGSUM = 52,
+	CG_IUSEDOFF = 92,
+	CG_FREEOFF = 96,
+	CG_CLUSTERSUMOFF = 104,
+	CG_CLUSTERMAPOFF = 108,
+	CG_NCLUSTERBLKS = 112,
+	CG_NIBLK = 116,
+	CG_INITEDIBLK = 120,
+	CG_CKHASH = 132,
+};
+
+#define UFS_CG_MAGIC	0x090255
+#define UFS_CSUM_SIZE	16
+#define UFS_CSUM_NBFREE	4
+#define UFS_CSUM_NIFREE	8
+#define UFS_CSUM_NFFREE	12
+
 struct ufs_mount {
 	struct blk_desc *blk;
 	struct disk_partition part;
 	u8 *sector;
 	u64 cached_sector;
-	u64 fs_bytes;
+	u64 fs_bytes, max_file_size;
+	u32 super_offset, super_size;
 	u32 iblkno, cgoffset, cgmask, ncg;
 	u32 bsize, fsize, frag, ipg, fpg;
 	u32 inode_size, ptr_size, inline_link_size;
-	bool big_endian, v2, old_dir;
+	bool big_endian, v2, old_dir, write_ok, inode_ckhash;
 };
 
 struct ufs_inode {
+	u32 number;
+	u64 offset;
 	u64 size;
 	u16 mode;
+	u32 flags;
 	u8 blocks[(UFS_NDIRECT + UFS_NINDIRECT) * sizeof(u64)];
 };
 
@@ -155,6 +228,34 @@ static int read_bytes(u64 offset, void *buf, unsigned int len)
 	return 0;
 }
 
+static u32 metadata_ckhash(u8 *raw, unsigned int len, unsigned int field)
+{
+	u32 table[256];
+
+	memset(raw + field, 0, sizeof(u32));
+	crc32c_init(table, UFS_CRC32C_POLY);
+	return crc32c_cal(U32_MAX, (const char *)raw, len, table);
+}
+
+static bool superblock_hash_valid(u32 offset, u32 len)
+{
+	u8 *raw;
+	u32 stored;
+	bool valid = false;
+
+	if (len < SB_MAGIC + sizeof(u32) || len > UFS_SUPER_MAXSIZE)
+		return false;
+	raw = malloc(len);
+	if (!raw)
+		return false;
+	if (!read_bytes(offset, raw, len)) {
+		stored = disk32(raw + SB_CKHASH);
+		valid = metadata_ckhash(raw, len, SB_CKHASH) == stored;
+	}
+	free(raw);
+	return valid;
+}
+
 void ffs_close(void)
 {
 	free(mount.sector);
@@ -227,8 +328,46 @@ int ffs_probe(struct blk_desc *blk, struct disk_partition *part)
 			continue;
 		mount.fs_bytes = fragments << ilog2(mount.fsize);
 		last_sector = (mount.fs_bytes - 1) >> blk->log2blksz;
-		if (last_sector < part->size)
+		if (last_sector < part->size) {
+			if (CONFIG_IS_ENABLED(FS_FFS_WRITE)) {
+				u32 flags = disk32(sb + SB_FLAGS);
+				u32 hashes = disk32(sb + SB_METACKHASH);
+				/* NetBSD quota2 shares the metadata hash flag. */
+				bool freebsd_hashes = magic == UFS2_MAGIC &&
+					((hashes & FREEBSD_CK_SUPERBLOCK) ||
+					 (flags & FREEBSD_FS_SUJ)) &&
+					(flags & FREEBSD_FS_METACKHASH) &&
+					!(flags & ~(FREEBSD_FS_METACKHASH |
+						    FREEBSD_FS_SOFTDEP | FREEBSD_FS_SUJ)) &&
+					!(hashes & ~(FREEBSD_CK_SUPERBLOCK |
+						     FREEBSD_CK_CYLGRP |
+						     FREEBSD_CK_INODE));
+
+				mount.write_ok = sb[SB_CLEAN] == 1 &&
+					sb[SB_OLD_FLAGS] == UFS_FLAGS_UPDATED &&
+					(!flags || freebsd_hashes);
+				if (freebsd_hashes &&
+				    (disk64(sb + SB_PENDING_BLOCKS) ||
+				     disk32(sb + SB_PENDING_INODES) ||
+				     ((hashes & FREEBSD_CK_SUPERBLOCK) &&
+				      !superblock_hash_valid(locations[i],
+							     disk32(sb + SB_SBSIZE)))))
+					mount.write_ok = false;
+				/* Only FreeBSD fsck can release these inodes. */
+				if ((flags & (FREEBSD_FS_SOFTDEP | FREEBSD_FS_SUJ)) &&
+				    (disk64(sb + SB_UNREFS) || disk32(sb + SB_SUJFREE)))
+					mount.write_ok = false;
+				mount.super_offset = locations[i];
+				mount.super_size = disk32(sb + SB_SBSIZE);
+				mount.max_file_size = disk64(sb + SB_MAXFILESIZE);
+				mount.inode_ckhash = freebsd_hashes &&
+					(hashes & FREEBSD_CK_INODE);
+				for (int n = 0; n < UFS_MAXSNAP; n++)
+					if (disk32(sb + SB_SNAPSHOT_INODES + n * sizeof(u32)))
+						mount.write_ok = false;
+			}
 			return 0;
+		}
 		mount.fs_bytes = 0;
 	}
 	ffs_close();
@@ -266,7 +405,10 @@ static int get_inode(u32 number, struct ufs_inode *inode)
 	ret = read_bytes(offset, raw, mount.inode_size);
 	if (ret)
 		return ret;
+	inode->number = number;
+	inode->offset = offset;
 	inode->mode = disk16(raw);
+	inode->flags = disk32(raw + (mount.v2 ? UFS2_FLAGS : UFS1_FLAGS));
 	inode->size = disk64(raw + (mount.v2 ? UFS2_SIZE : UFS1_SIZE));
 	memcpy(inode->blocks, raw + (mount.v2 ? UFS2_DB : UFS1_DB),
 	       (UFS_NDIRECT + UFS_NINDIRECT) * mount.ptr_size);
@@ -497,6 +639,1162 @@ int ffs_read(const char *path, void *buf, loff_t offset, loff_t len,
 	return ret;
 }
 
+#if CONFIG_IS_ENABLED(FS_FFS_WRITE)
+static int write_bytes(u64 offset, const u8 *buf, unsigned int len,
+		       loff_t *actual)
+{
+	struct blk_desc *blk = mount.blk;
+
+	if (offset > mount.fs_bytes || len > mount.fs_bytes - offset)
+		return -EIO;
+	while (len) {
+		u64 sector = offset >> blk->log2blksz;
+		u32 off = offset & (blk->blksz - 1);
+		u32 count = min_t(u32, len, blk->blksz - off);
+
+		mount.cached_sector = U64_MAX;
+		if ((off || count != blk->blksz) &&
+		    blk_dread(blk, mount.part.start + sector, 1, mount.sector) != 1)
+			return -EIO;
+		memcpy(mount.sector + off, buf, count);
+		if (blk_dwrite(blk, mount.part.start + sector, 1, mount.sector) != 1)
+			return -EIO;
+		buf += count;
+		offset += count;
+		len -= count;
+		*actual += count;
+	}
+	return 0;
+}
+
+static int overwrite_inode(const struct ufs_inode *inode, const u8 *buf,
+			   u64 pos, u64 len, loff_t *actual)
+{
+	while (len) {
+		u32 skip = pos & (mount.bsize - 1);
+		u32 chunk = min_t(u64, len, mount.bsize - skip);
+		u64 frag, offset;
+		int ret;
+
+		ret = map_block(inode, pos >> ilog2(mount.bsize), &frag);
+		if (ret)
+			return ret;
+		if (!frag)
+			return -EOPNOTSUPP;
+		if (fragment_offset(frag, &offset) || offset >= mount.fs_bytes ||
+		    skip + chunk > mount.fs_bytes - offset)
+			return -EIO;
+		offset += skip;
+		pos += chunk;
+		len -= chunk;
+
+		ret = write_bytes(offset, buf, chunk, actual);
+		if (ret)
+			return ret;
+		buf += chunk;
+	}
+	return 0;
+}
+
+static void store64(u8 *raw, u64 size)
+{
+	if (mount.big_endian)
+		put_unaligned_be64(size, raw);
+	else
+		put_unaligned_le64(size, raw);
+}
+
+static void store16(u8 *raw, u16 value)
+{
+	if (mount.big_endian)
+		put_unaligned_be16(value, raw);
+	else
+		put_unaligned_le16(value, raw);
+}
+
+static void store32(u8 *raw, u32 value)
+{
+	if (mount.big_endian)
+		put_unaligned_be32(value, raw);
+	else
+		put_unaligned_le32(value, raw);
+}
+
+static bool disk_bit(const u8 *map, u32 bit)
+{
+	return map[bit / BITS_PER_BYTE] & BIT(bit % BITS_PER_BYTE);
+}
+
+static void set_disk_bit(u8 *map, u32 bit)
+{
+	map[bit / BITS_PER_BYTE] |= BIT(bit % BITS_PER_BYTE);
+}
+
+static void clear_disk_bit(u8 *map, u32 bit)
+{
+	map[bit / BITS_PER_BYTE] &= ~BIT(bit % BITS_PER_BYTE);
+}
+
+static void add32(u8 *raw, s32 delta)
+{
+	store32(raw, disk32(raw) + delta);
+}
+
+static int validate_cg(u8 *cg, u32 cgsize, u32 group, u32 hashes)
+{
+	if (disk32(cg + CG_MAGIC) != UFS_CG_MAGIC ||
+	    disk32(cg + CG_NUMBER) != group)
+		return -EIO;
+	if (hashes & FREEBSD_CK_CYLGRP) {
+		u32 stored = disk32(cg + CG_CKHASH);
+
+		if (metadata_ckhash(cg, cgsize, CG_CKHASH) != stored)
+			return -EIO;
+	}
+	return 0;
+}
+
+static void store_block_ptr(u8 *raw, u64 address)
+{
+	if (mount.v2)
+		store64(raw, address);
+	else
+		store32(raw, address);
+}
+
+#define UFS_TXN_CGS	8
+#define UFS_TXN_WRITES	8
+
+struct ufs_txn_cg {
+	u8 *data;
+	u64 offset, summary_offset;
+	u32 group, low, first, mapoff, count;
+	bool dirty;
+};
+
+struct ufs_txn_write {
+	u8 *data;
+	u64 offset;
+	u32 len;
+};
+
+struct ufs_txn {
+	u64 retired_frag;
+	u32 retired_count;
+	u8 *sb;
+	u32 sbsize, hashes, cgsize, sblk, cblk, dblk, cs_frags, limit, nwrites;
+	u64 summary_offset, nbfree, nffree, nifree;
+	struct ufs_txn_cg cgs[UFS_TXN_CGS];
+	struct ufs_txn_write writes[UFS_TXN_WRITES];
+};
+
+static void txn_end(struct ufs_txn *txn)
+{
+	for (u32 i = 0; i < UFS_TXN_CGS; i++)
+		free(txn->cgs[i].data);
+	for (u32 i = 0; i < txn->nwrites; i++)
+		free(txn->writes[i].data);
+	free(txn->sb);
+}
+
+static int txn_begin(struct ufs_txn *txn)
+{
+	u32 cs_size;
+	u8 *sb;
+	int ret;
+
+	memset(txn, 0, sizeof(*txn));
+	txn->sbsize = mount.super_size;
+	if (txn->sbsize < SB_MAGIC + sizeof(u32) ||
+	    txn->sbsize > UFS_SUPER_MAXSIZE)
+		return -EIO;
+	sb = malloc(txn->sbsize);
+	if (!sb)
+		return -ENOMEM;
+	txn->sb = sb;
+	ret = read_bytes(mount.super_offset, sb, txn->sbsize);
+	if (ret)
+		return ret;
+	if (!mount.v2 && (disk32(sb + SB_OLD_CPG) != 1 ||
+			  disk32(sb + SB_OLD_NRPOS) != 1))
+		return -EOPNOTSUPP;
+	txn->cgsize = disk32(sb + SB_CGSIZE);
+	txn->sblk = disk32(sb + SB_SBLKNO);
+	txn->cblk = disk32(sb + SB_CBLKNO);
+	txn->dblk = disk32(sb + SB_DBLKNO);
+	txn->limit = disk32(sb + SB_CONTIGSUMSIZE);
+	cs_size = disk32(sb + SB_CSSIZE);
+	if (txn->cgsize < CG_CKHASH + sizeof(u32) || txn->cgsize > mount.bsize ||
+	    txn->sblk > txn->cblk || txn->cblk >= txn->dblk ||
+	    txn->dblk >= mount.fpg ||
+	    mount.fpg > S32_MAX || txn->limit > UFS_MAXCONTIG ||
+	    (u64)mount.ncg * UFS_CSUM_SIZE > cs_size ||
+	    cs_size > mount.fs_bytes || cs_size > S32_MAX ||
+	    fragment_offset(disk64(sb + SB_CSADDR), &txn->summary_offset) ||
+	    txn->summary_offset > mount.fs_bytes - cs_size)
+		return -EIO;
+	txn->cs_frags = DIV_ROUND_UP(cs_size, mount.fsize);
+	txn->hashes = disk32(sb + SB_FLAGS) & FREEBSD_FS_METACKHASH ?
+		      disk32(sb + SB_METACKHASH) : 0;
+	txn->nbfree = disk64(sb + SB_TOTAL_NBFREE);
+	txn->nffree = disk64(sb + SB_TOTAL_NFFREE);
+	txn->nifree = disk64(sb + SB_TOTAL_NIFREE);
+	return 0;
+}
+
+static int txn_cg(struct ufs_txn *txn, u32 group, struct ufs_txn_cg **out)
+{
+	u64 skew = mount.v2 ? 0 : (u64)mount.cgoffset * (group & ~mount.cgmask);
+	struct ufs_txn_cg *cg = NULL;
+	u8 summary[UFS_CSUM_SIZE];
+	int ret;
+
+	if (group >= mount.ncg)
+		return -EIO;
+	for (u32 i = 0; i < UFS_TXN_CGS; i++) {
+		if (txn->cgs[i].data && txn->cgs[i].group == group) {
+			*out = &txn->cgs[i];
+			return 0;
+		}
+		if (!cg && !txn->cgs[i].dirty)
+			cg = &txn->cgs[i];
+	}
+	if (!cg)
+		return -EIO;
+	if (!cg->data) {
+		cg->data = malloc(txn->cgsize);
+		if (!cg->data)
+			return -ENOMEM;
+	}
+	cg->group = U32_MAX;
+	if (skew + txn->dblk >= mount.fpg ||
+	    fragment_offset((u64)group * mount.fpg + skew + txn->cblk,
+			    &cg->offset))
+		return -EIO;
+	ret = read_bytes(cg->offset, cg->data, txn->cgsize);
+	if (ret)
+		return ret;
+	ret = validate_cg(cg->data, txn->cgsize, group, txn->hashes);
+	if (ret)
+		return ret;
+	cg->count = disk32(cg->data + CG_NDBLK);
+	cg->mapoff = disk32(cg->data + CG_FREEOFF);
+	/* All but the first group hold data before their superblock copy. */
+	cg->low = group ? skew + txn->sblk : 0;
+	cg->first = skew + txn->dblk + (group ? 0 : txn->cs_frags);
+	cg->summary_offset = txn->summary_offset + (u64)group * UFS_CSUM_SIZE;
+	if (cg->count > mount.fpg || cg->mapoff < CG_CKHASH + sizeof(u32) ||
+	    cg->mapoff > txn->cgsize ||
+	    DIV_ROUND_UP(cg->count, BITS_PER_BYTE) > txn->cgsize - cg->mapoff)
+		return -EIO;
+	ret = read_bytes(cg->summary_offset, summary, sizeof(summary));
+	if (ret)
+		return ret;
+	if (memcmp(summary, cg->data + CG_CSUM, sizeof(summary)))
+		return -EIO;
+	cg->group = group;
+	*out = cg;
+	return 0;
+}
+
+static bool data_frag(const struct ufs_txn_cg *cg, u32 local)
+{
+	return (local < cg->low || local >= cg->first) && local < cg->count;
+}
+
+static bool free_frag(const struct ufs_txn_cg *cg, u32 local)
+{
+	return data_frag(cg, local) && disk_bit(cg->data + cg->mapoff, local);
+}
+
+static bool block_free(const struct ufs_txn_cg *cg, u32 base)
+{
+	for (u32 i = 0; i < mount.frag; i++)
+		if (!free_frag(cg, base + i))
+			return false;
+	return true;
+}
+
+static void frag_account(struct ufs_txn_cg *cg, u32 base, s32 cnt)
+{
+	u32 run = 0;
+
+	for (u32 i = 0; i <= mount.frag; i++) {
+		if (i < mount.frag && base + i < cg->count &&
+		    disk_bit(cg->data + cg->mapoff, base + i)) {
+			run++;
+			continue;
+		}
+		if (run && run < mount.frag)
+			add32(cg->data + CG_FRAGSUM + run * sizeof(u32), cnt);
+		run = 0;
+	}
+}
+
+/* A positive count frees a block, a negative count allocates it. */
+static int cluster_account(struct ufs_txn *txn, struct ufs_txn_cg *cg,
+			   u32 block, s32 cnt)
+{
+	u8 *raw = cg->data;
+	u32 sumoff = disk32(raw + CG_CLUSTERSUMOFF);
+	u32 mapoff = disk32(raw + CG_CLUSTERMAPOFF);
+	u32 count = disk32(raw + CG_NCLUSTERBLKS);
+	u32 limit = txn->limit, back = 0, forward = 0, total;
+	bool was_free = cnt < 0;
+	u8 *map, *sum;
+
+	if (!limit)
+		return 0;
+	if (mapoff > txn->cgsize || sumoff > mapoff ||
+	    (limit + 1) * sizeof(u32) > mapoff - sumoff ||
+	    sumoff + sizeof(u32) < cg->mapoff + DIV_ROUND_UP(cg->count, BITS_PER_BYTE) ||
+	    count > cg->count / mount.frag ||
+	    DIV_ROUND_UP(count, BITS_PER_BYTE) > txn->cgsize - mapoff || block >= count)
+		return -EIO;
+	map = raw + mapoff;
+	sum = raw + sumoff;
+	if (disk_bit(map, block) != was_free)
+		return -EIO;
+	while (back < limit && back < block &&
+	       disk_bit(map, block - back - 1))
+		back++;
+	while (forward < limit && forward < count - block - 1 &&
+	       disk_bit(map, block + forward + 1))
+		forward++;
+	total = min(limit, back + forward + 1);
+	if ((cnt < 0 && !disk32(sum + total * sizeof(u32))) ||
+	    (cnt > 0 && back && !disk32(sum + back * sizeof(u32))) ||
+	    (cnt > 0 && forward && !disk32(sum + forward * sizeof(u32))))
+		return -EIO;
+	add32(sum + total * sizeof(u32), cnt);
+	if (back)
+		add32(sum + back * sizeof(u32), -cnt);
+	if (forward)
+		add32(sum + forward * sizeof(u32), -cnt);
+	if (cnt > 0)
+		set_disk_bit(map, block);
+	else
+		clear_disk_bit(map, block);
+	return 0;
+}
+
+static int check_run(const struct ufs_txn_cg *cg, u32 local, u32 n, bool free)
+{
+	if (!n || local % mount.frag + n > mount.frag)
+		return -EIO;
+	for (u32 i = 0; i < n; i++)
+		if (!data_frag(cg, local + i) ||
+		    disk_bit(cg->data + cg->mapoff, local + i) != free)
+			return -EIO;
+	return 0;
+}
+
+static int cg_alloc(struct ufs_txn *txn, struct ufs_txn_cg *cg, u32 local, u32 n)
+{
+	u32 base = local - local % mount.frag;
+	u8 *cs = cg->data + CG_CSUM;
+	int ret = check_run(cg, local, n, true);
+
+	if (ret)
+		return ret;
+	cg->dirty = true;
+	if (block_free(cg, base)) {
+		if (!disk32(cs + UFS_CSUM_NBFREE) || !txn->nbfree)
+			return -EIO;
+		ret = cluster_account(txn, cg, base / mount.frag, -1);
+		if (ret)
+			return ret;
+		add32(cs + UFS_CSUM_NBFREE, -1);
+		add32(cs + UFS_CSUM_NFFREE, mount.frag);
+		txn->nbfree--;
+		txn->nffree += mount.frag;
+	} else {
+		frag_account(cg, base, -1);
+	}
+	if (disk32(cs + UFS_CSUM_NFFREE) < n || txn->nffree < n)
+		return -EIO;
+	for (u32 i = 0; i < n; i++)
+		clear_disk_bit(cg->data + cg->mapoff, local + i);
+	add32(cs + UFS_CSUM_NFFREE, -(s32)n);
+	txn->nffree -= n;
+	frag_account(cg, base, 1);
+	return 0;
+}
+
+static int cg_free(struct ufs_txn *txn, struct ufs_txn_cg *cg, u32 local, u32 n)
+{
+	u32 base = local - local % mount.frag;
+	u8 *cs = cg->data + CG_CSUM;
+	int ret = check_run(cg, local, n, false);
+
+	if (ret)
+		return ret;
+	cg->dirty = true;
+	frag_account(cg, base, -1);
+	for (u32 i = 0; i < n; i++)
+		set_disk_bit(cg->data + cg->mapoff, local + i);
+	add32(cs + UFS_CSUM_NFFREE, n);
+	txn->nffree += n;
+	frag_account(cg, base, 1);
+	if (!block_free(cg, base))
+		return 0;
+	add32(cs + UFS_CSUM_NFFREE, -(s32)mount.frag);
+	add32(cs + UFS_CSUM_NBFREE, 1);
+	txn->nffree -= mount.frag;
+	txn->nbfree++;
+	return cluster_account(txn, cg, base / mount.frag, 1);
+}
+
+/* Use the smallest suitable run before splitting a free block. */
+static int cg_find(const struct ufs_txn_cg *cg, u32 n, u32 *local)
+{
+	const u8 *cs = cg->data + CG_CSUM;
+	u32 best = U32_MAX, best_len = U32_MAX, full = U32_MAX;
+	bool whole = n == mount.frag;
+
+	if (!disk32(cs + UFS_CSUM_NBFREE) &&
+	    (whole || disk32(cs + UFS_CSUM_NFFREE) < n))
+		return -ENOSPC;
+	for (u32 base = 0; base < cg->count && best_len != n;
+	     base += mount.frag) {
+		u32 run = 0;
+
+		if (block_free(cg, base)) {
+			if (full == U32_MAX)
+				full = base;
+			if (whole)
+				break;
+			continue;
+		}
+		if (whole)
+			continue;
+		for (u32 i = 0; i <= mount.frag; i++) {
+			if (i < mount.frag && free_frag(cg, base + i)) {
+				run++;
+				continue;
+			}
+			if (run >= n && run < best_len) {
+				best = base + i - run;
+				best_len = run;
+			}
+			run = 0;
+		}
+	}
+	if (!whole && best != U32_MAX) {
+		*local = best;
+		return 0;
+	}
+	if (full == U32_MAX)
+		return -ENOSPC;
+	*local = full;
+	return 0;
+}
+
+static int txn_alloc(struct ufs_txn *txn, u32 pref, u32 n, u64 *frag)
+{
+	for (u32 i = 0; i < mount.ncg; i++) {
+		u32 group = (pref + i) % mount.ncg, local;
+		struct ufs_txn_cg *cg;
+		u64 offset;
+		int ret;
+
+		ret = txn_cg(txn, group, &cg);
+		if (ret)
+			return ret;
+		ret = cg_find(cg, n, &local);
+		if (ret == -ENOSPC)
+			continue;
+		if (ret)
+			return ret;
+		*frag = (u64)group * mount.fpg + local;
+		if ((!mount.v2 && *frag > S32_MAX) ||
+		    fragment_offset(*frag, &offset) || offset > mount.fs_bytes ||
+		    (u64)n * mount.fsize > mount.fs_bytes - offset)
+			return -EIO;
+		return cg_alloc(txn, cg, local, n);
+	}
+	return -ENOSPC;
+}
+
+static int txn_free(struct ufs_txn *txn, u64 frag, u32 n)
+{
+	struct ufs_txn_cg *cg;
+	u32 local;
+	u64 group = div_u64_rem(frag, mount.fpg, &local);
+	int ret;
+
+	if (group >= mount.ncg)
+		return -EIO;
+	ret = txn_cg(txn, group, &cg);
+	if (ret)
+		return ret;
+	return cg_free(txn, cg, local, n);
+}
+
+/* The transaction owns data even on failure. */
+static int txn_add_write(struct ufs_txn *txn, u64 frag, u8 *data, u32 len)
+{
+	struct ufs_txn_write *write;
+
+	if (txn->nwrites == UFS_TXN_WRITES ||
+	    fragment_offset(frag, &txn->writes[txn->nwrites].offset)) {
+		free(data);
+		return -EIO;
+	}
+	write = &txn->writes[txn->nwrites++];
+	write->data = data;
+	write->len = len;
+	return 0;
+}
+
+static int reserve_inode(struct ufs_txn *txn, struct ufs_txn_cg *cg,
+			 u64 *address, u32 *number)
+{
+	u8 *raw = cg->data;
+	u32 count = mount.v2 ? disk32(raw + CG_INITEDIBLK) : mount.ipg;
+	u32 map = disk32(raw + CG_IUSEDOFF);
+	u32 end = disk32(raw + CG_FREEOFF);
+	u32 inopb = mount.bsize / mount.inode_size;
+	u32 group = cg->group;
+	u64 local;
+	u32 n;
+	int ret;
+
+	if (count > mount.ipg || map < CG_CKHASH + sizeof(u32) ||
+	    end > txn->cgsize || map > end ||
+	    DIV_ROUND_UP(mount.ipg, BITS_PER_BYTE) > end - map ||
+	    (mount.v2 && count % inopb))
+		return -EIO;
+	if (!disk32(raw + CG_CSUM + UFS_CSUM_NIFREE))
+		return -ENOSPC;
+	for (n = 0; n < count; n++)
+		if ((u64)group * mount.ipg + n > UFS_ROOT_INO &&
+		    !disk_bit(raw + map, n))
+			break;
+	local = mount.iblkno + (u64)(n / inopb) * mount.frag;
+	if (!mount.v2)
+		local += (u64)mount.cgoffset * (group & ~mount.cgmask);
+	if (n == count) {
+		u8 *zeros;
+
+		if (!mount.v2 || count >= mount.ipg ||
+		    count >= disk32(raw + CG_NIBLK))
+			return -ENOSPC;
+		if (local >= mount.fpg)
+			return -EIO;
+		zeros = calloc(1, mount.bsize);
+		if (!zeros)
+			return -ENOMEM;
+		ret = txn_add_write(txn, (u64)group * mount.fpg + local, zeros,
+				    mount.bsize);
+		if (ret)
+			return ret;
+		store32(raw + CG_INITEDIBLK, count + inopb);
+	}
+	if ((u64)group * mount.ipg + n > U32_MAX || local >= mount.fpg ||
+	    fragment_offset((u64)group * mount.fpg + local, address))
+		return -EIO;
+	*address += (n % inopb) * mount.inode_size;
+	*number = group * mount.ipg + n;
+	set_disk_bit(raw + map, n);
+	return 0;
+}
+
+static int txn_alloc_inode(struct ufs_txn *txn, u32 pref, u32 *number,
+			   u64 *offset)
+{
+	for (u32 i = 0; i < mount.ncg; i++) {
+		u32 group = (pref + i) % mount.ncg;
+		struct ufs_txn_cg *cg;
+		u8 *cs;
+		int ret;
+
+		ret = txn_cg(txn, group, &cg);
+		if (ret)
+			return ret;
+		ret = reserve_inode(txn, cg, offset, number);
+		if (ret == -ENOSPC)
+			continue;
+		if (ret)
+			return ret;
+		cg->dirty = true;
+		cs = cg->data + CG_CSUM;
+		if (!disk32(cs + UFS_CSUM_NIFREE) || !txn->nifree)
+			return -EIO;
+		add32(cs + UFS_CSUM_NIFREE, -1);
+		txn->nifree--;
+		return 0;
+	}
+	return -ENOSPC;
+}
+
+struct ufs_new_file {
+	const char *name;
+	u64 dir_offset;
+	u16 slot, reclen;
+	u8 directory[UFS_DIRBLKSIZ];
+};
+
+static void update_ckhash(u8 *sb, u32 sbsize, u32 hashes)
+{
+	if (hashes & FREEBSD_CK_SUPERBLOCK)
+		store32(sb + SB_CKHASH, metadata_ckhash(sb, sbsize, SB_CKHASH));
+}
+
+static int txn_flush_cgs(struct ufs_txn *txn)
+{
+	loff_t unused = 0;
+	int ret = 0;
+
+	for (u32 i = 0; !ret && i < UFS_TXN_CGS; i++) {
+		struct ufs_txn_cg *cg = &txn->cgs[i];
+
+		if (!cg->dirty)
+			continue;
+		if (txn->hashes & FREEBSD_CK_CYLGRP)
+			store32(cg->data + CG_CKHASH,
+				metadata_ckhash(cg->data, txn->cgsize, CG_CKHASH));
+		ret = write_bytes(cg->offset, cg->data, txn->cgsize, &unused);
+		if (!ret)
+			ret = write_bytes(cg->summary_offset, cg->data + CG_CSUM,
+					  UFS_CSUM_SIZE, &unused);
+		if (!ret)
+			cg->dirty = false;
+	}
+	return ret;
+}
+
+static int txn_commit(struct ufs_txn *txn, u64 inode_offset, u8 *raw,
+		      const struct ufs_new_file *file)
+{
+	u8 *sb = txn->sb;
+	u32 flags = disk32(sb + SB_FLAGS);
+	loff_t unused = 0;
+	int ret;
+
+	if (!mount.v2 && (txn->nbfree > S32_MAX || txn->nffree > S32_MAX ||
+			  txn->nifree > S32_MAX))
+		return -EIO;
+	if (mount.inode_ckhash)
+		store32(raw + UFS2_INODE_CKHASH,
+			metadata_ckhash(raw, UFS2_INODE_SIZE, UFS2_INODE_CKHASH));
+
+	/* SUJ has no records for this update. Request a full fsck. */
+	sb[SB_CLEAN] = 0;
+	if (flags & FREEBSD_FS_SUJ) {
+		store32(sb + SB_FLAGS, flags | FREEBSD_FS_NEEDSFSCK);
+		store64(sb + SB_MTIME, disk64(sb + SB_MTIME) + 1);
+	}
+	update_ckhash(sb, txn->sbsize, txn->hashes);
+	mount.write_ok = false;
+	ret = write_bytes(mount.super_offset, sb, txn->sbsize, &unused);
+	/* map_new_block queues parents first, followed by the data. */
+	for (u32 i = txn->nwrites; !ret && i; i--) {
+		struct ufs_txn_write *write = &txn->writes[i - 1];
+
+		ret = write_bytes(write->offset, write->data, write->len, &unused);
+	}
+	if (!ret)
+		ret = txn_flush_cgs(txn);
+	if (!ret)
+		ret = write_bytes(inode_offset, raw, mount.inode_size, &unused);
+	if (!ret && txn->retired_count) {
+		ret = txn_free(txn, txn->retired_frag, txn->retired_count);
+		if (!ret)
+			ret = txn_flush_cgs(txn);
+	}
+	if (!ret && file)
+		ret = write_bytes(file->dir_offset, file->directory,
+				  sizeof(file->directory), &unused);
+	if (ret)
+		return ret;
+	store64(sb + SB_TOTAL_NBFREE, txn->nbfree);
+	store64(sb + SB_TOTAL_NFFREE, txn->nffree);
+	store64(sb + SB_TOTAL_NIFREE, txn->nifree);
+	if (!mount.v2) {
+		store32(sb + SB_OLD_CSUM + UFS_CSUM_NBFREE, txn->nbfree);
+		store32(sb + SB_OLD_CSUM + UFS_CSUM_NFFREE, txn->nffree);
+		store32(sb + SB_OLD_CSUM + UFS_CSUM_NIFREE, txn->nifree);
+	}
+	store32(sb + SB_FLAGS, flags);
+	sb[SB_CLEAN] = 1;
+	update_ckhash(sb, txn->sbsize, txn->hashes);
+	ret = write_bytes(mount.super_offset, sb, txn->sbsize, &unused);
+	if (!ret)
+		mount.write_ok = true;
+	return ret;
+}
+
+static int prepare_new_file(const char *path, struct ufs_new_file *file,
+			    struct ufs_inode *dir)
+{
+	const char *slash = strrchr(path, '/');
+	size_t parent_len = slash ? slash - path : 0;
+	char parent[UFS_PATH_MAX];
+	u32 needed, number;
+	u64 cursor = 0;
+	char existing[UFS_MAXNAMLEN + 1];
+	int ret;
+
+	file->name = slash ? slash + 1 : path;
+	if (parent_len >= sizeof(parent) || strlen(file->name) > UFS_MAXNAMLEN)
+		return -ENAMETOOLONG;
+	if (!file->name[0] || !strcmp(file->name, ".") ||
+	    !strcmp(file->name, ".."))
+		return -EINVAL;
+	memcpy(parent, path, parent_len);
+	parent[parent_len] = '\0';
+	ret = lookup(parent, dir);
+	if (ret)
+		return ret;
+	if (!S_ISDIR(dir->mode))
+		return -ENOTDIR;
+	if (dir->flags || dir->size % UFS_DIRBLKSIZ)
+		return -EOPNOTSUPP;
+	while (!(ret = next_entry(dir, &cursor, &number, existing)))
+		if (!strcmp(existing, file->name))
+			return -EEXIST;
+	if (ret != -ENOENT)
+		return ret;
+	needed = round_up(UFS_DIR_HDRLEN + strlen(file->name) + 1, UFS_DIR_ALIGN);
+	for (u64 pos = 0; pos < dir->size; pos += UFS_DIRBLKSIZ) {
+		u32 off = 0;
+
+		ret = read_inode(dir, pos, file->directory, UFS_DIRBLKSIZ);
+		if (ret)
+			return ret;
+		while (off < UFS_DIRBLKSIZ) {
+			u8 *entry = file->directory + off;
+			u32 span, used = 0;
+			u64 frag;
+
+			if (UFS_DIRBLKSIZ - off < UFS_DIR_HDRLEN)
+				return -EIO;
+			span = disk16(entry + UFS_DIR_RECLEN);
+			if (span < UFS_DIR_HDRLEN || span % UFS_DIR_ALIGN ||
+			    span > UFS_DIRBLKSIZ - off)
+				return -EIO;
+			if (disk32(entry)) {
+				u32 count = dir_namelen(entry);
+
+				if (!count || count > UFS_MAXNAMLEN)
+					return -EIO;
+				used = round_up(UFS_DIR_HDRLEN + count + 1, UFS_DIR_ALIGN);
+				if (used > span)
+					return -EIO;
+			}
+			if (span - used >= needed) {
+				ret = map_block(dir, pos / mount.bsize, &frag);
+				if (ret)
+					return ret;
+				if (!frag || fragment_offset(frag, &file->dir_offset))
+					return -EIO;
+				file->dir_offset += pos % mount.bsize;
+				if (used)
+					store16(entry + UFS_DIR_RECLEN, used);
+				file->slot = off + used;
+				file->reclen = span - used;
+				return 0;
+			}
+			off += span;
+		}
+	}
+	return -ENOSPC;
+}
+
+struct ufs_indirect_node {
+	u8 *data;
+	u64 fragment;
+};
+
+static u32 block_frags(u64 size, u64 lbn)
+{
+	u64 start = lbn << ilog2(mount.bsize);
+
+	if (size <= start)
+		return 0;
+	if (lbn >= UFS_NDIRECT || size - start >= mount.bsize)
+		return mount.frag;
+	return DIV_ROUND_UP(size - start, mount.fsize);
+}
+
+static int map_new_block(struct ufs_txn *txn, u8 *raw, u64 lbn, u32 pref,
+			 u64 *blocks, u8 **slot)
+{
+	struct ufs_indirect_node nodes[UFS_NINDIRECT] = { 0 };
+	u8 *ptr = raw + (mount.v2 ? UFS2_DB : UFS1_DB);
+	u32 level, slots[UFS_NINDIRECT], depth;
+	int ret;
+
+	if (lbn < UFS_NDIRECT) {
+		*slot = ptr + lbn * mount.ptr_size;
+		return 0;
+	}
+	ret = indirect_path(lbn - UFS_NDIRECT, &level, slots);
+	if (ret)
+		return ret;
+	ptr += (UFS_NDIRECT + level) * mount.ptr_size;
+	for (depth = 0; depth <= level; depth++) {
+		struct ufs_indirect_node *node = &nodes[depth];
+		u64 offset;
+
+		node->fragment = block_ptr(ptr);
+		node->data = calloc(1, mount.bsize);
+		if (!node->data) {
+			ret = -ENOMEM;
+			goto out;
+		}
+		if (node->fragment) {
+			if (node->fragment % mount.frag ||
+			    fragment_offset(node->fragment, &offset) ||
+			    offset > mount.fs_bytes ||
+			    mount.bsize > mount.fs_bytes - offset) {
+				ret = -EIO;
+				goto out;
+			}
+			ret = read_bytes(offset, node->data, mount.bsize);
+		} else {
+			ret = txn_alloc(txn, pref, mount.frag, &node->fragment);
+			*blocks += mount.frag * (mount.fsize / SZ_512);
+		}
+		if (ret)
+			goto out;
+		store_block_ptr(ptr, node->fragment);
+		ptr = node->data + slots[depth] * mount.ptr_size;
+	}
+	*slot = ptr;
+	for (depth = 0; depth <= level; depth++) {
+		ret = txn_add_write(txn, nodes[depth].fragment, nodes[depth].data,
+				    mount.bsize);
+		nodes[depth].data = NULL;
+		if (ret)
+			break;
+	}
+out:
+	for (depth = 0; depth < UFS_NINDIRECT; depth++)
+		free(nodes[depth].data);
+	return ret;
+}
+
+static int grow_tail(struct ufs_txn *txn, u8 *raw, u64 size, u64 tail,
+		     u32 want, const u8 *buf, u32 boff, u32 len, u64 *blocks)
+{
+	u8 *slot = raw + (mount.v2 ? UFS2_DB : UFS1_DB) + tail * mount.ptr_size;
+	u32 used = size - (tail << ilog2(mount.bsize));
+	u32 have = DIV_ROUND_UP(used, mount.fsize), local, group;
+	u64 old = block_ptr(slot), frag, offset;
+	struct ufs_txn_cg *cg;
+	bool extend;
+	u8 *data;
+	int ret;
+
+	if (!old || want <= have || want > mount.frag ||
+	    fragment_offset(old, &offset) || offset > mount.fs_bytes ||
+	    used > mount.fs_bytes - offset)
+		return -EIO;
+	group = div_u64_rem(old, mount.fpg, &local);
+	ret = txn_cg(txn, group, &cg);
+	if (ret)
+		return ret;
+	data = calloc(1, mount.bsize);
+	if (!data)
+		return -ENOMEM;
+	ret = read_bytes(offset, data, used);
+	if (ret)
+		goto fail;
+	if (buf)
+		memcpy(data + boff, buf, len);
+	extend = local % mount.frag + want <= mount.frag &&
+		 !check_run(cg, local + have, want - have, true);
+	if (extend) {
+		frag = old;
+		ret = cg_alloc(txn, cg, local + have, want - have);
+	} else {
+		ret = txn_alloc(txn, group, want, &frag);
+		/* Keep the old run reserved until the inode points elsewhere. */
+		txn->retired_frag = old;
+		txn->retired_count = have;
+	}
+	if (ret)
+		goto fail;
+	store_block_ptr(slot, frag);
+	*blocks += (want - have) * (mount.fsize / SZ_512);
+	return txn_add_write(txn, frag, data, want * mount.fsize);
+fail:
+	free(data);
+	return ret;
+}
+
+static int write_block(const struct ufs_inode *inode, struct ufs_new_file *file,
+		       u32 pref, u64 lbn, u32 boff, const u8 *buf, u32 len)
+{
+	u32 size_off = mount.v2 ? UFS2_SIZE : UFS1_SIZE;
+	u32 blocks_off = mount.v2 ? UFS2_BLOCKS : UFS1_BLOCKS;
+	u32 bshift = ilog2(mount.bsize);
+	u64 size, end, blocks, inode_offset, tail;
+	bool mapped_tail;
+	struct ufs_txn txn;
+	u8 raw[UFS2_INODE_SIZE] = { 0 };
+	int ret;
+
+	ret = txn_begin(&txn);
+	if (ret)
+		goto out;
+	if (file) {
+		u32 gen_off = mount.v2 ? UFS2_GEN : UFS1_GEN;
+		u32 namelen = strlen(file->name);
+		u8 *entry = file->directory + file->slot;
+		u32 ino, gen;
+
+		ret = txn_alloc_inode(&txn, pref, &ino, &inode_offset);
+		if (!ret)
+			ret = read_bytes(inode_offset, raw, mount.inode_size);
+		if (ret)
+			goto out;
+		if (disk16(raw)) {
+			ret = -EIO;
+			goto out;
+		}
+		gen = disk32(raw + gen_off) + 1;
+		memset(raw, 0, sizeof(raw));
+		store16(raw, S_IFREG | 0644);
+		store16(raw + UFS_NLINK, 1);
+		store32(raw + gen_off, gen ? gen : 1);
+		memset(entry, 0, file->reclen);
+		store32(entry, ino);
+		store16(entry + UFS_DIR_RECLEN, file->reclen);
+		if (mount.old_dir) {
+			store16(entry + UFS_DIR_OLD_NAMLEN, namelen);
+		} else {
+			entry[UFS_DIR_TYPE] = UFS_DT_REG;
+			entry[UFS_DIR_NAMLEN] = namelen;
+		}
+		memcpy(entry + UFS_DIR_HDRLEN, file->name, namelen);
+		goto commit;
+	}
+
+	inode_offset = inode->offset;
+	ret = read_bytes(inode_offset, raw, mount.inode_size);
+	if (ret)
+		goto out;
+	if (mount.inode_ckhash &&
+	    disk32(raw + UFS2_INODE_CKHASH) !=
+	    metadata_ckhash(raw, sizeof(raw), UFS2_INODE_CKHASH)) {
+		ret = -EIO;
+		goto out;
+	}
+	size = disk64(raw + size_off);
+	blocks = mount.v2 ? disk64(raw + blocks_off) : disk32(raw + blocks_off);
+	end = (lbn << bshift) + boff + len;
+	tail = size ? (size - 1) >> bshift : 0;
+	ret = -EIO;
+	if (!len || boff + len > mount.bsize || size != inode->size)
+		goto out;
+
+	mapped_tail = (size & (mount.bsize - 1)) && tail < UFS_NDIRECT &&
+		      block_ptr(inode->blocks + tail * mount.ptr_size);
+	if (mapped_tail && tail <= lbn &&
+	    (tail == lbn || block_frags(size, tail) < mount.frag)) {
+		u32 want = mount.frag;
+
+		if (tail == lbn)
+			want = DIV_ROUND_UP(max_t(u64, size - (tail << bshift),
+						  boff + len), mount.fsize);
+		ret = grow_tail(&txn, raw, size, tail, want, tail == lbn ? buf : NULL,
+				boff, len, &blocks);
+		if (ret)
+			goto out;
+	}
+	if (!mapped_tail || tail != lbn) {
+		u32 n = mount.frag;
+		u8 *slot, *data;
+		u64 frag;
+
+		/* Only the final block of a file may be a fragment run. */
+		if (lbn < UFS_NDIRECT)
+			n = block_frags(max(size, end), lbn);
+		ret = map_new_block(&txn, raw, lbn, pref, &blocks, &slot);
+		if (ret)
+			goto out;
+		if (block_ptr(slot)) {
+			ret = -EIO;
+			goto out;
+		}
+		data = calloc(n, mount.fsize);
+		if (!data) {
+			ret = -ENOMEM;
+			goto out;
+		}
+		memcpy(data + boff, buf, len);
+		ret = txn_alloc(&txn, pref, n, &frag);
+		if (ret) {
+			free(data);
+			goto out;
+		}
+		ret = txn_add_write(&txn, frag, data, n * mount.fsize);
+		if (ret)
+			goto out;
+		store_block_ptr(slot, frag);
+		blocks += n * (mount.fsize / SZ_512);
+	}
+	if ((mount.v2 ? blocks > S64_MAX : blocks > U32_MAX) || end > S64_MAX) {
+		ret = -EIO;
+		goto out;
+	}
+	if (mount.v2)
+		store64(raw + blocks_off, blocks);
+	else
+		store32(raw + blocks_off, blocks);
+	if (end > size)
+		store64(raw + size_off, end);
+commit:
+	ret = txn_commit(&txn, inode_offset, raw, file);
+out:
+	txn_end(&txn);
+	return ret;
+}
+
+static int set_inode_size(const struct ufs_inode *inode, u64 size)
+{
+	loff_t unused = 0;
+	u8 raw[UFS2_INODE_SIZE];
+	int ret;
+
+	ret = read_bytes(inode->offset, raw, mount.inode_size);
+	if (ret)
+		return ret;
+	if (mount.inode_ckhash &&
+	    disk32(raw + UFS2_INODE_CKHASH) !=
+	    metadata_ckhash(raw, sizeof(raw), UFS2_INODE_CKHASH))
+		return -EIO;
+	store64(raw + (mount.v2 ? UFS2_SIZE : UFS1_SIZE), size);
+	if (mount.inode_ckhash)
+		store32(raw + UFS2_INODE_CKHASH,
+			metadata_ckhash(raw, sizeof(raw), UFS2_INODE_CKHASH));
+	return write_bytes(inode->offset, raw, mount.inode_size, &unused);
+}
+
+static int inode_write(struct ufs_inode *inode, const u8 *buf, u64 offset,
+		       u64 len, loff_t *actual)
+{
+	u32 bshift = ilog2(mount.bsize), pref = inode->number / mount.ipg;
+	int ret;
+
+	if (offset > inode->size) {
+		/* Clear stale bytes after the end of file in its last fragment. */
+		u64 lbn = inode->size >> bshift;
+		u64 stop = (lbn << bshift) + (u64)block_frags(inode->size, lbn) *
+			   mount.fsize;
+		loff_t unused = 0;
+		u8 *zeros;
+		u64 frag;
+
+		stop = min(stop, offset);
+		if (stop > inode->size) {
+			ret = map_block(inode, lbn, &frag);
+			if (ret)
+				return ret;
+			if (!frag)
+				stop = inode->size;
+		}
+		if (stop > inode->size) {
+			zeros = calloc(1, stop - inode->size);
+			if (!zeros)
+				return -ENOMEM;
+			ret = overwrite_inode(inode, zeros, inode->size,
+					      stop - inode->size, &unused);
+			free(zeros);
+			if (ret)
+				return ret;
+		}
+	}
+	while (len) {
+		u64 lbn = offset >> bshift, frag;
+		u32 boff = offset & (mount.bsize - 1);
+		u32 chunk = min_t(u64, len, mount.bsize - boff);
+		loff_t done = 0;
+
+		ret = map_block(inode, lbn, &frag);
+		if (ret)
+			return ret;
+		if (frag && boff + chunk <=
+		    block_frags(inode->size, lbn) * mount.fsize) {
+			ret = overwrite_inode(inode, buf, offset, chunk, &done);
+			if (!ret && offset + chunk > inode->size)
+				ret = set_inode_size(inode, offset + chunk);
+		} else {
+			ret = write_block(inode, NULL, pref, lbn, boff, buf, chunk);
+		}
+		if (ret)
+			return ret;
+		*actual += chunk;
+		buf += chunk;
+		offset += chunk;
+		len -= chunk;
+		ret = get_inode(inode->number, inode);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+static int create_file(const char *path, struct ufs_inode *inode)
+{
+	struct ufs_new_file file;
+	struct ufs_inode dir;
+	int ret;
+
+	ret = prepare_new_file(path, &file, &dir);
+	if (ret == -ENOSPC) {
+		u8 block[UFS_DIRBLKSIZ] = { 0 };
+		loff_t unused = 0;
+
+		store16(block + UFS_DIR_RECLEN, UFS_DIRBLKSIZ);
+		ret = inode_write(&dir, block, dir.size, sizeof(block), &unused);
+		if (!ret)
+			ret = prepare_new_file(path, &file, &dir);
+	}
+	if (ret)
+		return ret;
+	ret = write_block(NULL, &file, dir.number / mount.ipg, 0, 0, NULL, 0);
+	if (ret)
+		return ret;
+	return lookup(path, inode);
+}
+
+int ffs_write(const char *path, void *buf, loff_t offset, loff_t len,
+	      loff_t *actual)
+{
+	u64 fanout = mount.bsize / mount.ptr_size;
+	u64 max_size = (UFS_NDIRECT + fanout + fanout * fanout +
+			fanout * fanout * fanout) * mount.bsize;
+	struct ufs_inode inode;
+	int ret;
+
+	*actual = 0;
+	if (!mount.write_ok)
+		return -EROFS;
+	if (mount.max_file_size)
+		max_size = min(max_size, mount.max_file_size);
+	if (offset < 0 || len < 0 || len > S64_MAX - offset)
+		return -EINVAL;
+	if (offset + len > max_size)
+		return -EFBIG;
+	ret = lookup(path, &inode);
+	if (ret == -ENOENT && !len && offset)
+		return -EINVAL;
+	if (ret == -ENOENT)
+		ret = create_file(path, &inode);
+	else if (!ret && (!S_ISREG(inode.mode) || inode.flags))
+		ret = -EINVAL;
+	if (ret)
+		return ret;
+	if (!len)
+		return (u64)offset > inode.size ? -EINVAL : 0;
+	return inode_write(&inode, buf, offset, len, actual);
+}
+#endif
+
 int ffs_opendir(const char *path, struct fs_dir_stream **stream)
 {
 	struct ufs_dir *dir = calloc(1, sizeof(*dir));
diff --git a/fs/fs.c b/fs/fs.c
index e450600c30f..5e030970485 100644
--- a/fs/fs.c
+++ b/fs/fs.c
@@ -437,7 +437,8 @@ static struct fstype_info fstypes[] = {
 		.close = ffs_close,
 		.exists = ffs_exists,
 		.uuid = fs_uuid_unsupported,
-		.write = fs_write_unsupported,
+		.write = CONFIG_IS_ENABLED(FS_FFS_WRITE) ? ffs_write :
+			 fs_write_unsupported,
 		.ln = fs_ln_unsupported,
 		.unlink = fs_unlink_unsupported,
 		.mkdir = fs_mkdir_unsupported,
diff --git a/include/ffs.h b/include/ffs.h
index 4eae5f8386f..1f513d9b61c 100644
--- a/include/ffs.h
+++ b/include/ffs.h
@@ -20,5 +20,7 @@ int ffs_read(const char *path, void *buf, loff_t offset, loff_t len,
 int ffs_opendir(const char *path, struct fs_dir_stream **stream);
 int ffs_readdir(struct fs_dir_stream *stream, struct fs_dirent **entry);
 void ffs_closedir(struct fs_dir_stream *stream);
+int ffs_write(const char *path, void *buf, loff_t offset, loff_t len,
+	      loff_t *actual);
 
 #endif

-- 
2.56.1

